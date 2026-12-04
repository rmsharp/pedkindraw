## Copyright(c) 2017-2026 R. Mark Sharp
## This file is part of pedkindraw
##
## One timed run of a case in ptCases.R, in a fresh process, as
## tools/timing/timeOne.R does for the speed vignette: put the case's library
## first (PKD_LIB for pedkindraw, PT_LIB for pedtools and ribd), load the
## case's packages, build its inputs, then print "CALL START" and time the
## one call (reportTimedCall(), tools/timing/timingHarness.R). Run from the
## project's root (renv active), normally by ptRunTiming.R through
## runLimited():
##   PKD_LIB=<lib> PT_LIB=<lib> Rscript tools/pedtoolsComparison/ptTimeOne.R \
##     <case id> <pedigree name>
## A case stops when its package was loaded from any other folder.
args <- commandArgs(trailingOnly = TRUE)
if (length(args) != 2L) stop("usage: ptTimeOne.R <case id> <pedigree name>")
timing <- file.path("tools", "timing")
# nolint start: undesirable_function_linter.
source(file.path(timing, "comparisonFormats.R"))
source(file.path(timing, "timingHarness.R"))
source(file.path(timing, "measure.R"))
source(file.path("tools", "pedtoolsComparison", "ptCases.R"))
# nolint end
# nolint start: object_usage_linter.
case <- Find(function(k) identical(k$id, args[[1L]]), ptCases())
if (is.null(case)) stop("no case '", args[[1L]], "'")
libVar <- if (identical(case$package, "pedkindraw")) "PKD_LIB" else "PT_LIB"
lib <- Sys.getenv(libVar)
if (!nzchar(lib) || !dir.exists(file.path(lib, case$package))) {
  stop(libVar, " (", lib, ") holds no ", case$package, call. = FALSE)
}
.libPaths(c(lib, .libPaths())) # nolint: undesirable_function_linter.
p <- readComparisonPedigree(
  file.path(timing, "data", paste0(args[[2L]], ".csv"))
)
## As timeOne.R: load Matrix for every case, and the case's own packages,
## so that no timed call includes loading a package.
loadNamespace("Matrix")
for (package in c(case$loads, case$package)) loadNamespace(package)
from <- normalizePath(dirname(getNamespaceInfo(case$package, "path")))
if (!identical(from, normalizePath(lib))) {
  stop(case$package, " was loaded from ", from, ", not ", libVar, " (", lib,
    ")",
    call. = FALSE
  )
}
x <- case$prepare(p)
set.seed(1L)
reportTimedCall(
  case$call(x),
  c("pedkindraw", "pedtools", "ribd", "kinship2", "visNetwork", "chromote")
)
# nolint end
