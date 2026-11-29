## Copyright(c) 2017-2026 R. Mark Sharp
## This file is part of pedkindraw
## pedkindraw's own tests, not copied from nprcgenekeepr (pedkindraw S107, CRAN
## plan Phase H4; R175, finding 4 of S103's hand test: a two-finger swipe
## zooms, a drag on blank space moves the picture, a drag that starts on an
## animal moves that symbol alone, and the documents said only "zoom" or "drag
## to move the picture"). Mark's picks (S107): the two vignettes, the README and
## drawPedigreeDiagram()'s help say it, with everything measured in Chrome
## (test_drawPedigreeDiagramMoves.R holds each statement there); no navigation
## buttons, and no line in the app. Each place is read with its spaces and line
## breaks made one space, so a phrase is found wherever the source wraps it.

## The words every place says: zoom, move the picture, move one symbol, and
## the wheel zooming a drawing under the pointer instead of scrolling the page.
.movesWords <- c(
  "two-finger swipe",
  "a drag that starts on blank space moves the picture",
  "a drag that starts on an animal moves that symbol alone",
  "instead of scrolling the page"
)

test_that("the drawing vignette says how to move around a drawing, how to
           scroll past one, and how to see it whole again", {
  text <- .docsFlat(.docsText("vignettes", "drawing.Rmd"))
  .docsSay(text, c(.movesWords, "put the pointer beside it",
                   "or click it, to highlight the animals joined to it",
                   "reload the page"), "drawing.Rmd")
  expect_false(grepl("drag to move the picture", text, fixed = TRUE),
               label = "drawing.Rmd's old 'drag to move the picture'")
})

test_that("the getting-started vignette and the README say how to move around
           a drawing, in the README's source and the page made from it", {
  for (file in list(c("vignettes", "pedkindraw.Rmd"), "README.Rmd",
                    "README.md")) {
    text <- .docsFlat(do.call(.docsText, as.list(file)))
    where <- file[[length(file)]]
    .docsSay(.docsAfter(text, "In the drawing", 600L), .movesWords, where)
  }
})

test_that("drawPedigreeDiagram()'s help says how to move around the drawing
           and what a click does, and no longer that a click does nothing", {
  text <- .docsFlat(.docsText("man", "drawPedigreeDiagram.Rd"))
  .docsSay(text, c(.movesWords, paste("A click on an animal highlights it",
                                      "and the animals joined to it")),
           "drawPedigreeDiagram.Rd")
  expect_false(grepl("A click does nothing", text, fixed = TRUE),
               label = "drawPedigreeDiagram.Rd's 'A click does nothing'")
})
