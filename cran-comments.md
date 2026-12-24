## Patch release: 1.0.1

This update fixes a fault in 1.0.0: `savePedigreeDiagram()` could write a
blank or partly drawn `.pdf` or `.png` file, with no error, when the computer
was slow to load the picture. It now waits for the picture to load.

1.0.0 was published on 2026-12-23. This update follows it closely because the
fault is silent: a user can keep or send the wrong file without knowing.

No exported function's name or arguments change.

## R CMD check results

On this Mac:

    0 errors | 0 warnings | 1 note

    * checking CRAN incoming feasibility ... NOTE
    Maintainer: 'R. Mark Sharp <rmsharp@me.com>'

    Days since last update: 1

The number of days is as of the check, on 2026-12-24.

## Check time

A CRAN check runs 22 of the package's 113 test files. With all of them, an
earlier build read 980 seconds on win-builder R-devel, over the 10-minute
limit. The 91 files left out are named in `tests/testthat/slowTestFiles.txt`;
every one of the 38 exported functions is still called by a test that CRAN
runs (a run-time trace chose the list, and a test of the list checks it).
Continuous integration and local runs set `NOT_CRAN=true` and run all 113
files.

## Test environments

* Local, macOS 27.3 (aarch64-apple-darwin23), R 4.6.2: `R CMD check
  --as-cran`, 1 NOTE (above); the tests it runs
  `[ FAIL 0 | WARN 0 | SKIP 29 | PASS 2719 ]`. All 113 test files: no
  failures, warnings or skips.

[TO RUN before the upload, on the tarball to be uploaded: GitHub Actions,
win-builder (R-devel, R-release, R-oldrelease) and R-hub]

## Downstream dependencies

There are none: `tools::package_dependencies("pedkindraw", reverse = TRUE)`
finds none on CRAN.
