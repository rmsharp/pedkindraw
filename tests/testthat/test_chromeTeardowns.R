## Copyright(c) 2017-2026 R. Mark Sharp
## This file is part of pedkindraw
## pedkindraw's own tests, not copied from nprcgenekeepr (pedkindraw S105, CRAN
## plan Phase H2; R175, finding 1 of S103's hand test: RStudio's Test Package
## printed "Unhandled promise error: Chromote: timed out waiting for response
## to command Browser.close" twice). chromote 0.5.1's Chromote$close() leaves
## a timer on its "Browser.close" command when Chrome's answer is lost, and the
## timer prints that line once R's event loop runs past it, which RStudio's
## console does after the tests end. .closeChrome() (R/savePedigreeDiagram.R)
## closes without the timer. The browsers the tests share are closed once,
## when the suite ends (withr::defer() on testthat::teardown_env()), and each
## of those closes must be .closeChrome(). Measured S105 (macOS 27.2, Chrome
## 158): the whole suite, then 90 s of R's event loop, printed the line 79
## times at bf26fa6, and once with only .closeChrome() changed (a shared
## browser's close, about 60 s after the suite). The test reads the tests, so
## CRAN need not run it (slowTestFiles.txt).

## The code lines of the test and helper files in `dir` (this file left out)
## that defer a call to the end of the test run, as "file:line: code".
.teardownLines <- function(dir = testthat::test_path()) {
  files <- list.files(dir, pattern = "^(test|helper).*[.][Rr]$")
  files <- setdiff(files, "test_chromeTeardowns.R")
  found <- lapply(files, function(file) {
    lines <- readLines(file.path(dir, file), warn = FALSE)
    code <- sub("#.*$", "", lines)
    at <- which(grepl("teardown_env()", code, fixed = TRUE))
    if (length(at) == 0L) return(character(0))
    paste0(file, ":", at, ": ", trimws(lines[at]))
  })
  unlist(found)
}

test_that("every browser the tests share is closed with .closeChrome() when
           the suite ends", {
  closes <- grep("close", .teardownLines(), value = TRUE, fixed = TRUE)
  ## 20 at S105: the shared browser of helper-savePedigreeDiagram.R, and
  ## chromote's shared default browser, whose close 2 helpers and 17 test
  ## files register (the first to run registers it).
  expect_gte(length(closes), 20L)
  expect_identical(grep("$close(", closes, value = TRUE, fixed = TRUE),
                   character(0))
})
