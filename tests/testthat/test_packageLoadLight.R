## Copyright(c) 2026 R. Mark Sharp
## This file is part of pedkindraw
##
## Loading pedkindraw does not load Matrix (plan R186, pedkindraw S124);
## kinship() loads it when a sparse matrix is asked for. The test session has
## Matrix loaded already, so each block starts an R of its own. That R loads
## an installed pedkindraw: pkgload::load_all() loads every package DESCRIPTION
## imports, whatever NAMESPACE says.

## The library holding the pedkindraw under test: the one R CMD check installed
## it in or, under testthat::test_local(), a temporary one the source files are
## installed into, once for this file.
testedLibrary <- local({
  lib <- NULL
  function() {
    if (is.null(lib)) {
      root <- dirname(system.file("DESCRIPTION", package = "pedkindraw"))
      if (dir.exists(file.path(root, "Meta"))) {
        lib <<- dirname(root)
      } else {
        into <- tempfile("lib")
        dir.create(into)
        out <- system2(file.path(R.home("bin"), "R"),
                       c("CMD", "INSTALL", "--no-test-load", "-l",
                         shQuote(into), shQuote(root)),
                       stdout = TRUE, stderr = TRUE)
        if (!is.null(attr(out, "status"))) {
          stop("installing pedkindraw failed:\n",
               paste(out, collapse = "\n"), call. = FALSE)
        }
        lib <<- into
      }
    }
    lib
  }
})

## The lines an Rscript of its own prints when it loads pedkindraw and then
## runs `code`.
linesFromFreshR <- function(code) {
  script <- tempfile(fileext = ".R")
  on.exit(unlink(script))
  writeLines(c(sprintf(".libPaths(%s)", deparse1(.libPaths())),
               sprintf("library(pedkindraw, lib.loc = %s)",
                       deparse1(testedLibrary())),
               code),
             script)
  out <- system2(file.path(R.home("bin"), "Rscript"),
                 c("--vanilla", shQuote(script)), stdout = TRUE, stderr = TRUE)
  if (!is.null(attr(out, "status"))) {
    stop("the child R failed:\n", paste(out, collapse = "\n"), call. = FALSE)
  }
  out
}

test_that("loading pedkindraw does not load Matrix", {
  out <- linesFromFreshR('cat("Matrix" %in% loadedNamespaces(), "\\n")')
  expect_identical(trimws(out), "FALSE")
})

test_that("kinship() gives its sparse classes when Matrix is not yet loaded", {
  ## A and B are founders; C and D are their offspring.
  out <- linesFromFreshR(c(
    'sire <- c(NA, NA, "A", "A")',
    'dam <- c(NA, NA, "B", "B")',
    "k <- kinship(c(\"A\", \"B\", \"C\", \"D\"), sire, dam, c(0L, 0L, 1L, 1L),",
    "             sparse = TRUE)",
    'cat(class(k)[1L], k["C", "D"], sum(k), "\\n")',
    'f <- kinship(c("A", "B"), c(NA, NA), c(NA, NA), c(0L, 0L), sparse = TRUE)',
    'cat(class(f)[1L], sum(f), "\\n")'
  ))
  expect_identical(trimws(out), c("dgCMatrix 0.25 4.5", "ddiMatrix 1"))
})
