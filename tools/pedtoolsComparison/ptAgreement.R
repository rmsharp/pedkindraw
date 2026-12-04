## Copyright(c) 2017-2026 R. Mark Sharp
## This file is part of pedkindraw
##
## The agreement section of
## docs/research/pedkindraw-pedtools-comparison-2026-12.md (pedkindraw S112):
## does each pair of timed calls in ptCases.R answer the same question on the
## same pedigree? One process loads pedkindraw (PKD_LIB) and pedtools and ribd
## (PT_LIB), runs both calls of each pair and prints one line per comparison:
## "pedigree | computation | result". Run from the project's root:
##   PKD_LIB=<lib> PT_LIB=<lib> Rscript tools/pedtoolsComparison/ptAgreement.R \
##     [pedigree names]
## The default pedigrees are the ladder up to 3,000 animals and rhesus375
## (two dense 3,000-animal kinship matrices and their difference fit in a few
## hundred MB).
args <- commandArgs(trailingOnly = TRUE)
timing <- file.path("tools", "timing")
# nolint start: undesirable_function_linter.
source(file.path(timing, "comparisonFormats.R"))
source(file.path(timing, "measure.R"))
source(file.path("tools", "pedtoolsComparison", "ptCases.R"))
.libPaths(c(Sys.getenv("PKD_LIB"), Sys.getenv("PT_LIB"), .libPaths()))
# nolint end
# nolint start: object_usage_linter.
for (pkg in c("pedkindraw", "pedtools", "ribd")) loadNamespace(pkg)
cat("pedkindraw", format(utils::packageVersion("pedkindraw")), "from",
  dirname(getNamespaceInfo("pedkindraw", "path")), "\n")
cat("pedtools", format(utils::packageVersion("pedtools")), "ribd",
  format(utils::packageVersion("ribd")), "from",
  dirname(getNamespaceInfo("pedtools", "path")), "\n")
names <- if (length(args) > 0L) {
  args
} else {
  c("rhesus375", "synthetic_300", "synthetic_1000", "synthetic_3000")
}
say <- function(name, what, result) {
  cat(sprintf("%-15s | %-34s | %s\n", name, what, result))
}
sameSet <- function(a, b) {
  a <- unique(as.character(a))
  b <- unique(as.character(b))
  if (setequal(a, b)) {
    sprintf("same %d ids", length(a))
  } else {
    sprintf(
      "differ: %d ids, %d ids; %d only pedkindraw's, %d only pedtools'",
      length(a), length(b), length(setdiff(a, b)), length(setdiff(b, a))
    )
  }
}
## Largest absolute difference between two kinship matrices, matched by id;
## NA cells (pedkindraw's X kinship for an animal of unknown sex) counted.
kinshipDiff <- function(k1, k2) {
  ids <- rownames(k1)
  if (!setequal(ids, rownames(k2))) {
    return("differ: not the same ids")
  }
  k2 <- k2[ids, ids]
  na <- sum(is.na(k1) != is.na(k2))
  sprintf(
    "%d by %d; largest difference %g; NA cells that differ %d",
    nrow(k1), ncol(k1), max(abs(as.matrix(k1) - k2), na.rm = TRUE), na
  )
}
for (name in names) {
  p <- readComparisonPedigree(file.path(timing, "data", paste0(name, ".csv")))
  x <- toPedtools(p)
  probands <- ptProbands(p)
  ## Kinship and X kinship.
  g <- pedkindraw::findGeneration(p$id, p$sire, p$dam)
  say(name, "Kinship, autosomal", kinshipDiff(
    pedkindraw::kinship(p$id, p$sire, p$dam, g), ribd::kinship(x)
  ))
  sparse <- pedkindraw::kinship(p$id, p$sire, p$dam, g, sparse = TRUE)
  say(name, "Kinship, sparse against ribd", kinshipDiff(
    as.matrix(sparse), ribd::kinship(x)
  ))
  say(name, "Kinship, X chromosome", kinshipDiff(
    pedkindraw::kinship(p$id, p$sire, p$dam, g, chrtype = "x", sex = p$sex),
    ribd::kinship(x, Xchrom = TRUE)
  ))
  ## Inbreeding: ribd's against 2 * pedkindraw's diagonal - 1.
  k <- pedkindraw::kinship(p$id, p$sire, p$dam, g)
  f1 <- 2.0 * diag(k) - 1.0
  f2 <- ribd::inbreeding(x)[p$id]
  say(name, "Inbreeding (2 x kinship diagonal - 1)", sprintf(
    "largest difference %g over %d animals; %d inbred",
    max(abs(f1 - f2)), length(f1), sum(f2 > 0.0)
  ))
  ## Generation depth: pedtools counts a founder as 1, pedkindraw as 0.
  d <- pedtools::generations(x, what = "depth")
  if (is.list(d)) d <- unlist(unname(d))
  d <- d[p$id]
  say(name, "Generation depth (pedtools - 1)", if (identical(
    unname(as.integer(d) - 1L), as.integer(g)
  )) {
    sprintf("same for all %d animals", length(g))
  } else {
    sprintf("differ for %d of %d animals", sum(d - 1L != g), length(g))
  })
  ## Family trees: the same partition of the animals?
  fam <- pedkindraw::findPedigreeNumber(p$id, p$sire, p$dam)
  comps <- pedtools::connectedComponents(
    p$id, ifelse(is.na(p$sire), "0", p$sire), ifelse(is.na(p$dam), "0", p$dam)
  )
  keyPkd <- sort(vapply(split(p$id, fam), function(v) {
    paste(sort(v), collapse = " ")
  }, ""))
  keyPt <- sort(vapply(comps, function(v) {
    paste(sort(as.character(v)), collapse = " ")
  }, ""))
  say(name, "Family trees", if (identical(unname(keyPkd), unname(keyPt))) {
    sprintf("same %d trees", length(keyPkd))
  } else {
    sprintf("differ: %d trees, %d trees", length(keyPkd), length(keyPt))
  })
  say(name, "Largest family tree (drawing input)", sameSet(
    largestTree(p)$id, labels(largestTreePed(p))
  ))
  say(name, "Founders", sameSet(
    pedkindraw::getFounders(p), pedtools::founders(x)
  ))
  say(name, "Probands and their ancestors", sameSet(
    pedkindraw::trimPedigree(p, probands)$id,
    pedtools::ancestors(x, probands, inclusive = TRUE)
  ))
  say(name, "Probands and their descendants", sameSet(
    pedkindraw::getDescendantPedigree(p, probands)$id,
    pedtools::descendants(x, probands, inclusive = TRUE)
  ))
  say(name, "Offspring of the probands", sameSet(
    pedkindraw::getOffspring(p, probands),
    unlist(lapply(probands, function(i) pedtools::children(x, i)))
  ))
  removed <- pedkindraw::removeAnimals(p, probands)
  rx <- pedtools::removeIndividuals(x, probands,
    remove = "exact", verbose = FALSE
  )
  rdf <- if (pedtools::is.ped(rx)) {
    as.data.frame(rx)
  } else {
    do.call(rbind, lapply(rx, as.data.frame))
  }
  lostParent <- sum(xor(is.na(removed$sire), is.na(removed$dam)))
  say(name, "Remove the probands (animals left)", sameSet(removed$id, rdf$id))
  say(name, "Remove the probands (parent links)", sprintf(
    paste(
      "pedkindraw keeps %d sire and %d dam links, pedtools %d and %d",
      "(%d animals left with one parent in pedkindraw)"
    ),
    sum(!is.na(removed$sire)), sum(!is.na(removed$dam)),
    sum(rdf$fid != "0"), sum(rdf$mid != "0"), lostParent
  ))
}
# nolint end
