## Copyright(c) 2017-2026 R. Mark Sharp
## This file is part of pedkindraw
## pedkindraw's own tests, not copied from nprcgenekeepr (pedkindraw S85, plan
## Phase 17i1, docs/planning/pedkindraw-timing-plan.md sections 5.7, 5.8 and
## 6; R153, R158, R159). The speed vignette, vignettes/speed.Rmd, runs no
## code (CRAN rebuilds vignettes; tools/ is not in the package) and follows
## section 5.8's outline; its tables are checked cell for cell by
## tools/checkSpeedTables.R (tests in tools/timing/tests/), and these tests
## hold its words: the outline, the method, a definition of every computation
## the records time, what each drawing row times, the judgment of how large a
## drawing can be read, and what the numbers cannot tell. S106 (CRAN plan
## Phase H3; R175, finding 2 of S103's hand test) added the computation
## tables' headings, the paragraph above them and a guard on its claim.
##
## The documents are read from the source tree with helper-docs.R's helpers
## and the tests skip without it (R CMD check runs them from a folder with no
## vignettes/). In the source tree a missing page fails rather than skips.

## The page's text. testthat's functions and helper-docs.R's are not seen by
## lintr here.
# nolint start: object_usage_linter.
.speedPage <- function() {
  skip_if_not(dir.exists(test_path("..", "..", "vignettes")),
              "no vignettes folder in this tree")
  file <- test_path("..", "..", "vignettes", "speed.Rmd")
  expect_true(file.exists(file), label = "the speed vignette's file exists")
  if (!file.exists(file)) return("")
  .docsText("vignettes", "speed.Rmd")
}

## Where each of `marks` first appears in `text`, expecting every one found
## and in the order given; the positions come back invisibly (S106's
## REFACTOR: the outline test and the computation headings test shared it).
.speedInOrder <- function(text, marks) {
  at <- vapply(marks, function(m) regexpr(m, text, fixed = TRUE)[[1L]], 0L)
  expect_true(all(at > 0L), label = toString(trimws(marks[at < 0L])))
  expect_false(is.unsorted(at))
  invisible(at)
}
# nolint end

test_that("the speed vignette is titled 'Speed and size limits', is built by
           knitr and runs no code", {
  text <- .speedPage()
  .docsSay(text, c("title: \"Speed and size limits\"",
                   "VignetteIndexEntry{Speed and size limits}",
                   "VignetteEngine{knitr::rmarkdown}",
                   "rmarkdown::html_vignette"), "the speed vignette")
  expect_false(grepl("```{r", text, fixed = TRUE))
  expect_false(grepl("`r ", text, fixed = TRUE))
})

test_that("its sections follow the plan's outline, in order", {
  text <- .speedPage()
  headings <- c("## The machine and the method", "## Computation",
                "## Drawing", "## What these numbers cannot tell you",
                "## Where next")
  .speedInOrder(text, paste0("\n", headings, "\n"))
})

test_that("the opening says what the page answers, from one machine, and that
           a script checks every number", {
  text <- .speedPage()
  opening <- substr(text, 1L, regexpr("\n## ", text, fixed = TRUE)[[1L]])
  script <- file.path("tools", "checkSpeedTables.R")
  .docsSay(.docsFlat(opening),
           c("how large a pedigree", "one machine", script, "runs no code"),
           "the speed vignette's opening")
})

test_that("the method states each run's limits, its start and the median", {
  section <- .docsFlat(.docsSection(.speedPage(), "The machine and the method"))
  .docsSay(section, c("fresh R process", "warm-up", "median", "120 seconds",
                      "32 GB", "half of the CPU", "before the clock"),
           "'The machine and the method'")
})

test_that("each computation the records time has a one-line definition", {
  section <- .docsFlat(.docsSection(.speedPage(), "Computation"))
  records <- utils::read.csv(
    text = .docsText("tools", "timing", "results", "timing.csv"),
    stringsAsFactors = FALSE
  )
  for (computation in unique(records$computation)) {
    .docsSay(section, paste0("- **", computation, "**: "), "'Computation'")
  }
})

## CRAN plan Phase H3 (pedkindraw S106; R175, finding 2 of S103's hand test:
## the first table was headed "The computations the packages share", which
## read as if the second table's were not, though 9 of its 15 are in all three
## packages). Each table's heading is above its marker, in order, and the
## paragraph above the first says what each holds and why they are split.
test_that("the computation tables' headings say what each holds, and the
           paragraph above them says the first two are not split by which
           packages have a computation", {
  section <- .docsSection(.speedPage(), "Computation")
  marks <- c("\n### The main computations\n",
             "<!-- speed-table: computation-study -->",
             "\n### Every other computation kinship2 or Pedixplorer also has\n",
             "<!-- speed-table: computation-paired -->",
             "\n### The functions only pedkindraw has\n",
             "<!-- speed-table: computation-pedkindraw -->")
  at <- .speedInOrder(section, marks)
  expect_false(grepl("the packages share", section, fixed = TRUE))
  paragraph <- .docsFlat(substr(section, 1L, max(at[[1L]], 0L)))
  .docsSay(paragraph,
           c("The first table holds the main computations",
             "every other computation that kinship2 or Pedixplorer also has",
             "`bitSize()`", "the functions only pedkindraw has",
             "not split by which packages have a computation"),
           "the paragraph above the computation tables")
})

## The paragraph's claim, read from the page's own tables (which
## tools/checkSpeedTables.R holds to the records): each of the first two holds
## a computation all three packages have and one that only pedkindraw and one
## of the other two have. It holds already; it guards the claim if the timing
## records are ever run again.
test_that("each of the first two computation tables holds a computation all
           three packages have and one only one of the other two has", {
  lines <- strsplit(.speedPage(), "\n", fixed = TRUE)[[1L]]
  three <- c("kinship2", "Pedixplorer", "pedkindraw")
  for (name in c("computation-study", "computation-paired")) {
    start <- which(lines == paste0("<!-- speed-table: ", name, " -->"))
    expect_length(start, 1L)
    after <- lines[-seq_len(start[1L])]
    after <- after[match(TRUE, startsWith(after, "|")):length(after)]
    table <- after[seq_len(match(FALSE, startsWith(after, "|")) - 1L)]
    rows <- table[-(1:2)]
    cells <- lapply(strsplit(rows, "|", fixed = TRUE),
                    function(r) trimws(r[-1L]))
    computation <- vapply(cells, `[`, "", 1L)
    package <- vapply(cells, `[`, "", 2L)
    held <- split(package, factor(computation, levels = unique(computation)))
    allThree <- vapply(held, function(p) setequal(p, three), TRUE)
    oneOther <- vapply(held, function(p) {
      length(p) == 2L && "pedkindraw" %in% p
    }, TRUE)
    expect_true(any(allThree), label = paste(name, "has one in all three"))
    expect_true(any(oneOther), label = paste(name, "has one in only two"))
  }
})

test_that("the drawing section says what each drawing row times, the saves
           not timed at 3,000 and a save's slow run", {
  section <- .docsFlat(.docsSection(.speedPage(), "Drawing"))
  .docsSay(section, c("in Chrome", "built before the clock",
                      "`makePedigreeDiagramData()` alone", "not timed",
                      "one slow run", "median"), "'Drawing'")
})

test_that("the drawing section gives the judgment of how large a drawing can
           be read (R158) and says the drawing began as nprcgenekeepr's", {
  section <- .docsFlat(.docsSection(.speedPage(), "Drawing"))
  .docsSay(section, c("1,000 animals", "zoomed in", "copy of nprcgenekeepr's",
                      "`runPedigreeApp()`"), "'Drawing'")
})

test_that("'What these numbers cannot tell you' names another machine, less
           memory, another browser and another pedigree's shape", {
  section <- .docsFlat(.docsSection(.speedPage(),
                                    "What these numbers cannot tell you"))
  .docsSay(section, c("Another machine", "memory", "browser", "shape"),
           "'What these numbers cannot tell you'")
})

test_that("NEWS.md names the speed vignette", {
  .docsSay(.docsFlat(.docsText("NEWS.md")), "vignette(\"speed\"", "NEWS.md")
})
