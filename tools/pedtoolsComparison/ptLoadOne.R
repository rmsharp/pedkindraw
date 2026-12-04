## Copyright(c) 2017-2026 R. Mark Sharp
## This file is part of pedkindraw
##
## One load measurement for ptFootprint.R, in a fresh R process started with
## R_LIBS naming the package's library and no renv: the resident memory (ps,
## MiB) and the number of loaded namespaces before and after
## loadNamespace(<package>), and the seconds it took, on one line:
##   <rss before> <rss after> <seconds> <namespaces before> <namespaces after>
## With a second argument "names", prints the namespaces the load added.
##   Rscript ptLoadOne.R <package> [names]
args <- commandArgs(trailingOnly = TRUE)
rssMb <- function() {
  as.numeric(system(paste("ps -o rss= -p", Sys.getpid()), intern = TRUE)) /
    1024.0
}
before <- loadedNamespaces()
rss0 <- rssMb()
t0 <- proc.time()[["elapsed"]]
invisible(loadNamespace(args[[1L]]))
seconds <- proc.time()[["elapsed"]] - t0
rss1 <- rssMb()
after <- loadedNamespaces()
if (length(args) > 1L && identical(args[[2L]], "names")) {
  cat(sort(setdiff(after, before)), "\n")
} else {
  cat(rss0, rss1, seconds, length(before), length(after), "\n")
}
