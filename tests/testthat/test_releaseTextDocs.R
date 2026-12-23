## Copyright(c) 2017-2026 R. Mark Sharp
## This file is part of pedkindraw
## pedkindraw's own tests, not copied from nprcgenekeepr (pedkindraw S96, plan
## Phase 17m, docs/planning/cran-submission-plan.md): the release text agrees
## with DESCRIPTION's version. A release's version has three parts (1.0.0); a
## development version has a fourth, 9000 or more (1.0.0.9000), and only it is
## "(development version)" in NEWS.md. CRAN's page for the package shows the
## README and NEWS of the release it holds, so neither may say the package is
## not on CRAN. Since CRAN published 1.0.0 (2026-12-23; plan Phase 17q,
## pedkindraw S116) the README offers CRAN's copy first and shows the badges
## Mark picked (the plan's D10). The documents are read from the source tree with
## helper-docs.R's helpers, and the tests skip without it (R CMD check runs
## them from a folder with no DESCRIPTION, NEWS.md or README).

# nolint start: object_usage_linter.
## DESCRIPTION's Version field, from the source tree.
.releaseVersion <- function() {
  file <- test_path("..", "..", "DESCRIPTION")
  if (!file.exists(file)) skip("DESCRIPTION is not in this tree")
  unname(read.dcf(file, fields = "Version")[1L, 1L])
}

## TRUE for a development version: a fourth part, 9000 or more.
.isDevelopmentVersion <- function(version) {
  parts <- strsplit(version, ".", fixed = TRUE)[[1L]]
  length(parts) == 4L && as.integer(parts[[4L]]) >= 9000L
}

## NEWS.md's first section: its first "# " heading and the lines to the next.
.firstNewsSection <- function() {
  lines <- strsplit(.docsText("NEWS.md"), "\n", fixed = TRUE)[[1L]]
  starts <- which(startsWith(lines, "# "))
  end <- if (length(starts) > 1L) starts[[2L]] - 1L else length(lines)
  lines[starts[[1L]]:end]
}

## NEWS.md's newest released section: the first whose "# " heading is not a
## development version's, with the lines to the next heading.
.releasedNewsSection <- function() {
  lines <- strsplit(.docsText("NEWS.md"), "\n", fixed = TRUE)[[1L]]
  starts <- which(startsWith(lines, "# "))
  released <- which(!endsWith(lines[starts], "(development version)"))
  expect_gt(length(released), 0L)
  first <- released[[1L]]
  end <- if (first < length(starts)) starts[[first + 1L]] - 1L else length(lines)
  lines[starts[[first]]:end]
}
# nolint end

test_that("NEWS.md's first heading names DESCRIPTION's version, as a
  development version only when it is one", {
  version <- .releaseVersion()
  heading <- .firstNewsSection()[[1L]]
  expected <- paste("# pedkindraw", version)
  if (.isDevelopmentVersion(version)) {
    expected <- paste(expected, "(development version)")
  }
  expect_identical(heading, expected)
})

test_that("a release's NEWS and README do not say it is not on CRAN", {
  version <- .releaseVersion()
  release <- !.isDevelopmentVersion(version)
  notOnCran <- "not (yet )?on CRAN|not on CRAN yet"
  news <- .docsFlat(paste(.firstNewsSection(), collapse = "\n"))
  expect_false(release && grepl(notOnCran, news),
               label = "the release's NEWS says it is not on CRAN")
  for (readme in c("README.Rmd", "README.md")) {
    install <- .docsFlat(.docsSection(.docsText(readme), "Installation"))
    expect_false(release && grepl(notOnCran, install),
                 label = paste(readme, "'s Installation says not on CRAN"))
  }
})

## The README has an item of its own, one whose first words are "the README"
## after NEWS's "New: " or none: the US spelling item names the README among
## the documents it covers ("The help pages, vignettes, README and NEWS").
test_that("NEWS's Documentation section names the README, the vignettes and
  the website", {
  section <- .docsSection(paste(.releasedNewsSection(), collapse = "\n"),
                          "Documentation")
  items <- grep("^\\* ", strsplit(section, "\n", fixed = TRUE)[[1L]],
                value = TRUE)
  expect_true(any(grepl("^\\* (New: )?[Tt]he README", items)),
              label = "NEWS.md has an item that begins with the README")
  .docsSay(.docsFlat(section), c("vignette(\"pedkindraw\"",
                                 "vignette(\"drawing\"", "vignette(\"speed\"",
                                 "https://rmsharp.github.io/pedkindraw/"),
           "NEWS.md")
})

test_that("the README's Installation gives CRAN's copy before GitHub's", {
  for (readme in c("README.Rmd", "README.md")) {
    install <- .docsSection(.docsText(readme), "Installation")
    cran <- regexpr('install.packages("pedkindraw")', install, fixed = TRUE)
    github <- regexpr('pak::pak("rmsharp/pedkindraw")', install, fixed = TRUE)
    expect_true(cran > 0L && github > 0L && cran < github,
                label = paste(readme, "gives CRAN first, then GitHub"))
  }
})

test_that("the README shows the eight badges, each with its link", {
  cranPage <- "https://CRAN.R-project.org/package=pedkindraw"
  check <- paste0("https://github.com/rmsharp/pedkindraw/actions/workflows/",
                  "R-CMD-check.yaml")
  ## Each badge's picture and the page it opens.
  badges <- list(
    c("https://www.repostatus.org/badges/latest/active.svg",
      "https://www.repostatus.org/#active"),
    c("https://img.shields.io/badge/lifecycle-stable-brightgreen.svg",
      "https://lifecycle.r-lib.org/articles/stages.html"),
    c("https://img.shields.io/badge/License-MIT-yellow.svg", "LICENSE"),
    c("https://www.r-pkg.org/badges/version/pedkindraw", cranPage),
    c("https://cranlogs.r-pkg.org/badges/pedkindraw", cranPage),
    c("https://cranlogs.r-pkg.org/badges/grand-total/pedkindraw", cranPage),
    c(paste0(check, "/badge.svg"), check),
    c(paste0("https://img.shields.io/badge/",
             "doi-10.32614%2FCRAN.package.pedkindraw-green.svg"),
      "https://doi.org/10.32614/CRAN.package.pedkindraw")
  )
  for (readme in c("README.Rmd", "README.md")) {
    text <- .docsFlat(.docsText(readme))
    for (badge in badges) {
      .docsSay(text, paste0("](", badge[[1L]], ")](", badge[[2L]], ")"),
               readme)
    }
  }
})
