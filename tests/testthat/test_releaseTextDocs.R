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
## Mark picked (the plan's D10). 1.0.1 (pedkindraw S121) is the first release
## after it: the fix for a blank saved picture, its notes to CRAN those of an
## update. The documents are read from the source tree with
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

## NEWS.md's sections, newest first: each "# " heading and the lines to the
## next.
.newsSections <- function() {
  lines <- strsplit(.docsText("NEWS.md"), "\n", fixed = TRUE)[[1L]]
  lines <- lines[cumsum(startsWith(lines, "# ")) > 0L]
  unname(split(lines, cumsum(startsWith(lines, "# "))))
}

## The NEWS.md section or sections whose heading is a version's, as a release
## writes it: none when NEWS has no such release.
.newsSectionsOf <- function(version) {
  Filter(function(section) {
    identical(section[[1L]], paste("# pedkindraw", version))
  }, .newsSections())
}

## NEWS.md's first section.
.firstNewsSection <- function() .newsSections()[[1L]]

## NEWS.md's newest released section: the first whose heading is not a
## development version's.
.releasedNewsSection <- function() {
  released <- Filter(function(section) {
    !endsWith(section[[1L]], "(development version)")
  }, .newsSections())
  expect_gt(length(released), 0L)
  released[[1L]]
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
## The documentation was written for the first release, so its NEWS section is
## read by its heading: a later release need not have a Documentation section.
test_that("1.0.0's NEWS Documentation section names the README, the vignettes
  and the website", {
  first <- .newsSectionsOf("1.0.0")
  expect_length(first, 1L)
  section <- .docsSection(paste(first[[1L]], collapse = "\n"),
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

test_that("the version is 1.0.1 or later", {
  expect_true(package_version(.releaseVersion()) >= "1.0.1")
})

test_that("NEWS.md's 1.0.1 section names the blank saved picture's fix", {
  patch <- .newsSectionsOf("1.0.1")
  expect_length(patch, 1L)
  .docsSay(.docsFlat(paste(unlist(patch), collapse = "\n")),
           c("savePedigreeDiagram()", ".pdf", ".png", "blank"), "NEWS.md")
})

## The notes pasted into CRAN's upload form: CRAN holds 1.0.0, so no later
## release is new to it.
test_that("cran-comments.md is about the newest release, an update", {
  version <- sub("^# pedkindraw ", "", .releasedNewsSection()[[1L]])
  comments <- .docsFlat(.docsText("cran-comments.md"))
  .docsSay(comments, version, "cran-comments.md")
  expect_false(grepl("new (submission|package)", comments, ignore.case = TRUE),
               label = "cran-comments.md calls the package new")
})
