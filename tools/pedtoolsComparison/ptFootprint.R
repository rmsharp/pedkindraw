## Copyright(c) 2017-2026 R. Mark Sharp
## This file is part of pedkindraw
##
## The memory footprint section of
## docs/research/pedkindraw-pedtools-comparison-2026-12.md (pedkindraw S112),
## all but the peak memory of each timed call (ptRunTiming.R records that):
##   install  each package's own installed folder and its hard dependencies
##            (Depends, Imports, LinkingTo, followed down; base packages
##            left out), each found in the libraries below and measured with
##            du -L (renv's library holds links into renv's cache);
##   load     a fresh R process's resident memory (ps) and the namespaces
##            loaded, before and after loadNamespace(), 5 runs each, the
##            median kept (ptLoadOne.R);
##   objects  utils::object.size() of the pedigree as each package holds it,
##            and of pedkindraw's sparse kinship matrix up to 10,000 animals
##            (at 30,000 its computation peaks near 21 GB: the speed
##            vignette's tools/timing/results/timing.csv).
## Run from anywhere with no renv active, so that the load runs measure R
## and the package alone:
##   PKD_LIB=<lib> PT_LIB=<lib> RENV_LIB=<renv's library> \
##     Rscript tools/pedtoolsComparison/ptFootprint.R <repo root> <out folder>
args <- commandArgs(trailingOnly = TRUE)
if (length(args) != 2L) stop("usage: ptFootprint.R <repo root> <out folder>")
root <- normalizePath(args[[1L]])
out <- args[[2L]]
dir.create(out, showWarnings = FALSE, recursive = TRUE)
pkdLib <- Sys.getenv("PKD_LIB")
ptLib <- Sys.getenv("PT_LIB")
renvLib <- Sys.getenv("RENV_LIB")
libs <- c(pkdLib, ptLib, renvLib, .Library)
.libPaths(c(pkdLib, ptLib, renvLib)) # nolint: undesirable_function_linter.
here <- file.path(root, "tools", "pedtoolsComparison")
timing <- file.path(root, "tools", "timing")

## ---- install ----------------------------------------------------------------
cran <- utils::available.packages(repos = "https://cloud.r-project.org")
desc <- read.dcf(file.path(pkdLib, "pedkindraw", "DESCRIPTION"))
pkdRow <- matrix(NA_character_, 1L, ncol(cran),
  dimnames = list(NULL, colnames(cran))
)
shared <- intersect(colnames(cran), colnames(desc))
pkdRow[1L, shared] <- desc[1L, shared]
db <- rbind(cran, pkdRow)
rownames(db) <- db[, "Package"]
basePkgs <- rownames(utils::installed.packages(priority = "base"))
hardDeps <- function(pkg) {
  d <- tools::package_dependencies(pkg, db,
    which = c("Depends", "Imports", "LinkingTo"), recursive = TRUE
  )[[1L]]
  sort(setdiff(d, c(basePkgs, pkg)))
}
folderOf <- function(pkg, preferred) {
  for (lib in c(preferred, libs)) {
    f <- file.path(lib, pkg)
    if (dir.exists(f)) return(f)
  }
  NA_character_
}
duKb <- function(folder) {
  as.numeric(strsplit(system2("du", c("-skL", shQuote(folder)), stdout = TRUE),
    "\t", fixed = TRUE)[[1L]][[1L]])
}
installRows <- list()
for (set in list(
  list(name = "pedkindraw", pkgs = "pedkindraw", lib = pkdLib),
  list(name = "pedtools", pkgs = "pedtools", lib = ptLib),
  list(name = "pedtools + ribd", pkgs = c("pedtools", "ribd"), lib = ptLib)
)) {
  deps <- sort(unique(unlist(lapply(set$pkgs, hardDeps))))
  deps <- setdiff(deps, set$pkgs)
  for (pkg in c(set$pkgs, deps)) {
    f <- folderOf(pkg, set$lib)
    installRows[[length(installRows) + 1L]] <- data.frame(
      set = set$name, package = pkg, own = pkg %in% set$pkgs,
      recommended = !is.na(db[pkg, "Priority"]) &&
        identical(unname(db[pkg, "Priority"]), "recommended"),
      version = if (is.na(f)) NA_character_ else
        read.dcf(file.path(f, "DESCRIPTION"), fields = "Version")[[1L]],
      folder = f, kb = if (is.na(f)) NA_real_ else duKb(f),
      stringsAsFactors = FALSE
    )
  }
}
install <- do.call(rbind, installRows)
utils::write.csv(install, file.path(out, "install.csv"), row.names = FALSE)
cat("== install (KiB on disk)\n")
print(install[, c("set", "package", "own", "recommended", "version", "kb")],
  row.names = FALSE)
for (s in unique(install$set)) {
  r <- install[install$set == s, ]
  cat(sprintf(
    paste(
      "%-16s own %6.0f KiB; %2d hard dependencies (%d ship with R)",
      "%7.0f KiB; total %7.0f KiB\n"
    ),
    s, sum(r$kb[r$own]), sum(!r$own), sum(r$recommended & !r$own),
    sum(r$kb[!r$own], na.rm = TRUE), sum(r$kb, na.rm = TRUE)
  ))
}

## ---- load -------------------------------------------------------------------
loadOne <- file.path(here, "ptLoadOne.R")
loadRows <- list()
for (target in list(
  list(pkg = "pedkindraw", lib = paste(pkdLib, renvLib, sep = ":")),
  list(pkg = "pedtools", lib = ptLib),
  list(pkg = "ribd", lib = ptLib)
)) {
  for (i in 1L:5L) {
    line <- system2(file.path(R.home("bin"), "Rscript"), c(loadOne, target$pkg),
      stdout = TRUE, env = c(
        paste0("R_LIBS=", target$lib), paste0("R_LIBS_USER=", target$lib),
        paste0("R_PROFILE_USER=", nullfile())
      )
    )
    v <- as.numeric(strsplit(utils::tail(line, 1L), " ", fixed = TRUE)[[1L]])
    loadRows[[length(loadRows) + 1L]] <- data.frame(
      package = target$pkg, run = i, rssBeforeMb = v[[1L]],
      rssAfterMb = v[[2L]], seconds = v[[3L]], namespacesBefore = v[[4L]],
      namespacesAfter = v[[5L]]
    )
  }
}
load <- do.call(rbind, loadRows)
utils::write.csv(load, file.path(out, "load.csv"), row.names = FALSE)
cat("\n== load (median of 5 fresh processes)\n")
for (pkg in unique(load$package)) {
  r <- load[load$package == pkg, ]
  cat(sprintf(
    paste(
      "%-10s R alone %5.1f MiB; after loading %5.1f MiB (+%5.1f); %.3f s;",
      "namespaces %d -> %d\n"
    ),
    pkg, stats::median(r$rssBeforeMb), stats::median(r$rssAfterMb),
    stats::median(r$rssAfterMb - r$rssBeforeMb), stats::median(r$seconds),
    as.integer(stats::median(r$namespacesBefore)),
    as.integer(stats::median(r$namespacesAfter))
  ))
}
cat("loaded with pedkindraw:", system2(file.path(R.home("bin"), "Rscript"),
  c(loadOne, "pedkindraw", "names"), stdout = TRUE, env = c(
    paste0("R_LIBS=", pkdLib, ":", renvLib),
    paste0("R_PROFILE_USER=", nullfile())
  )), "\n")
cat("loaded with ribd:", system2(file.path(R.home("bin"), "Rscript"),
  c(loadOne, "ribd", "names"), stdout = TRUE, env = c(
    paste0("R_LIBS=", ptLib), paste0("R_PROFILE_USER=", nullfile())
  )), "\n")

## ---- objects ----------------------------------------------------------------
# nolint start: undesirable_function_linter.
source(file.path(timing, "comparisonFormats.R"))
source(file.path(timing, "measure.R"))
source(file.path(here, "ptCases.R"))
# nolint end
mib <- function(x) as.numeric(utils::object.size(x)) / 2.0^20.0
objRows <- list()
for (name in c("rhesus375", "synthetic_300", "synthetic_1000", "synthetic_3000",
  "synthetic_10000", "synthetic_30000", "synthetic_100000")) {
  p <- readComparisonPedigree(file.path(timing, "data", paste0(name, ".csv")))
  frame <- p[, c("id", "sire", "dam", "sex")]
  x <- toPedtools(p)
  sparse <- if (nrow(p) <= 10000L) {
    g <- pedkindraw::findGeneration(p$id, p$sire, p$dam)
    k <- pedkindraw::kinship(p$id, p$sire, p$dam, g, sparse = TRUE)
    c(mib(k), Matrix::nnzero(k))
  } else {
    c(NA_real_, NA_real_)
  }
  objRows[[length(objRows) + 1L]] <- data.frame(
    pedigree = name, animals = nrow(p), frameMb = mib(frame),
    pedtoolsMb = mib(x), trees = if (pedtools::is.ped(x)) 1L else length(x),
    denseKinshipMb = 8.0 * nrow(p)^2.0 / 2.0^20.0,
    sparseKinshipMb = sparse[[1L]], sparseNonzero = sparse[[2L]]
  )
}
objects <- do.call(rbind, objRows)
utils::write.csv(objects, file.path(out, "objects.csv"), row.names = FALSE)
cat("\n== objects (MiB, utils::object.size())\n")
print(objects, row.names = FALSE, digits = 4L)
