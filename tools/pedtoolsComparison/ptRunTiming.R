## Copyright(c) 2017-2026 R. Mark Sharp
## This file is part of pedkindraw
##
## The timed runs of docs/research/pedkindraw-pedtools-comparison-2026-12.md,
## in the speed vignette's way (tools/timing/runTiming.R): for each case in
## ptCases.R and each size, smallest first, one warm-up run that is also the
## capacity test (120 s counted from the call's start, 32 GB), then three
## measured runs; every run is a fresh process (ptTimeOne.R under
## runLimited()), started when at least half the CPU is idle (at most 10
## minutes' wait; the idle share, load and free memory it started at are
## kept). A case stops at its first failing size. Run from the project's
## root:
##   PKD_LIB=<lib> PT_LIB=<lib> Rscript tools/pedtoolsComparison/ptRunTiming.R \
##     --out=<folder> [--cases=pkd_kin,pt_kin] [--runs=3] \
##     [--pedigrees=rhesus375,synthetic_300] [--idle=50]
## --pedigrees keeps only the named rungs of each ladder; --idle sets the idle
## share each run waits for (0 for a smoke run, whose numbers are not used).
## PKD_LIB holds pedkindraw installed from the CRAN tarball; PT_LIB pedtools,
## ribd and their dependencies from CRAN. Writes <out>/runs.csv (every run)
## and <out>/cells.csv (each case and size: the median of the measured runs).
args <- commandArgs(trailingOnly = TRUE)
timing <- file.path("tools", "timing")
here <- file.path("tools", "pedtoolsComparison")
# nolint start: undesirable_function_linter.
source(file.path(timing, "comparisonFormats.R"))
source(file.path(timing, "timingHarness.R"))
source(file.path(timing, "measure.R"))
source(file.path(here, "ptCases.R"))
# nolint end
# nolint start: object_usage_linter.
out <- scriptOption(args, "out", "")
if (!nzchar(out)) stop("give --out=<folder>")
dir.create(out, showWarnings = FALSE, recursive = TRUE)
wanted <- scriptOption(args, "cases", "")
nRuns <- as.integer(scriptOption(args, "runs", "3"))
idleFloor <- as.numeric(scriptOption(args, "idle", "50"))
onlyPedigrees <- scriptOption(args, "pedigrees", "")
cases <- ptCases()
if (nzchar(wanted)) {
  ids <- strsplit(wanted, ",", fixed = TRUE)[[1L]]
  cases <- Filter(function(k) k$id %in% ids, cases)
}
ladders <- list(
  computation = c(
    "rhesus375", "synthetic_300", "synthetic_1000", "synthetic_3000",
    "synthetic_10000", "synthetic_30000", "synthetic_100000"
  ),
  drawing = c("rhesus375", "synthetic_300", "synthetic_1000", "synthetic_2000")
)
if (nzchar(onlyPedigrees)) {
  keep <- strsplit(onlyPedigrees, ",", fixed = TRUE)[[1L]]
  ladders <- lapply(ladders, function(l) l[l %in% keep])
}
script <- file.path(here, "ptTimeOne.R")
runsFile <- file.path(out, "runs.csv")
cellsFile <- file.path(out, "cells.csv")
appendCsv <- function(row, file) {
  utils::write.table(row, file,
    sep = ",", row.names = FALSE,
    col.names = !file.exists(file), append = file.exists(file)
  )
}
oneRun <- function(k, name, kind) {
  q <- waitForQuiet(idleFloor)
  memFree <- currentMemoryFree()
  r <- runLimited(script, c(k$id, name), timeLimit = 120.0, memLimit = 32.0e9)
  row <- data.frame(
    case = k$id, package = k$package, computation = k$computation,
    pedigree = name, kind = kind, started = timeStamp(r$launched),
    quiet = q$quiet, idle = q$idle, load = q$load, memFree = memFree,
    status = r$status,
    message = r$message, seconds = r$seconds, heapPeakMb = r$heapPeakMb,
    preRssMb = r$preRssMb, maxRssMb = r$maxRssBytes / 2.0^20.0,
    realSeconds = r$realSeconds, loaded = paste(r$loaded, collapse = " "),
    stringsAsFactors = FALSE
  )
  appendCsv(row, runsFile)
  cat(sprintf(
    paste(
      "%s %-15s %-17s %-6s %-6s %8.3f s  idle %5.1f%%  load %6.1f",
      "free %4.0f%%  %s\n"
    ),
    timeStamp(), k$id, name, kind, r$status, r$seconds, q$idle, q$load,
    memFree, r$message
  ))
  flush(stdout())
  r
}
for (k in cases) {
  for (name in ladders[[k$kind]]) {
    warm <- oneRun(k, name, "warmup")
    runs <- if (identical(warm$status, "ok")) {
      lapply(seq_len(nRuns), function(i) oneRun(k, name, "run"))
    } else {
      list(warm)
    }
    s <- summarizeRuns(runs)
    appendCsv(data.frame(
      case = k$id, package = k$package, computation = k$computation,
      pedigree = name, status = s$status, message = s$message,
      seconds = s$seconds, heapPeakMb = s$heapPeakMb, preRssMb = s$preRssMb,
      maxRssMb = s$maxRssBytes / 2.0^20.0, runs = s$runs,
      stringsAsFactors = FALSE
    ), cellsFile)
    ## rhesus375 (pedkindraw's inst/extdata/obfuscated_rhesus_mhc_ped.csv)
    ## stands beside the synthetic ladder: its failure does not end it.
    if (!identical(s$status, "ok") && !identical(name, "rhesus375")) break
  }
}
# nolint end
