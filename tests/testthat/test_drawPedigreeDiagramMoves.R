## Copyright(c) 2017-2026 R. Mark Sharp
## This file is part of pedkindraw
## pedkindraw's own tests, not copied from nprcgenekeepr (pedkindraw S107, CRAN
## plan Phase H4; R175, finding 4 of S103's hand test). The vignettes, the
## README and drawPedigreeDiagram()'s help say how to move around a drawing
## (test_drawPedigreeDiagramMovesDocs.R reads them); this file holds each
## statement in Chrome, so that a change in visNetwork's or vis.js's handling
## shows here before the documents are wrong. pedkindraw sets no
## visInteraction(): every move is vis.js's default. The README's 12-animal
## drawing is saved as a web page (htmlwidgets::saveWidget(): 960 by 500
## pixels in a 40-pixel padding) with 1,500 pixels of space added above and
## below it, so the page scrolls; the padding is the place beside the drawing.
## The mouse events go through Chrome's DevTools, as a user's do. Chrome hands
## a page a trackpad's two-finger swipe as wheel events, and a pinch as wheel
## events with the Ctrl key set; S107 sent such events (macOS 27.2, Chrome
## 158.0.8127.37): up or down zoomed, sideways alone did nothing, with Ctrl
## zoomed. Mark's two-finger swipe zoomed a drawing in S103's hand test.

.movesPed <- function() {
  ped <- data.frame(
    id   = c("A", "B", "C", "D", "E", "F", "G", "H", "I", "J", "K", "L"),
    sire = c(NA, NA, "A", "A", "A", NA, NA, "C", "G", "G", "H", "H"),
    dam  = c(NA, NA, "B", "B", "B", NA, NA, "F", "D", "D", "I", "I"),
    sex  = c("M", "F", "M", "F", "F", "F", "M", "M", "F", "F", "M", "F"),
    stringsAsFactors = FALSE
  )
  ped$gen <- findGeneration(ped$id, ped$sire, ped$dam)
  ped
}

## Open the drawing's page in the shared Chrome, with helpers in the page:
## where(id) an animal's place in the window, blank() the empty point of the
## drawing farthest from every node, state() the zoom, the view and every
## node's position, the selection, the "Select by id" box and A's color.
.movesPage <- function(envir = parent.frame()) {
  skip_on_cran()
  skip_if_no_chrome()
  diagram <- drawPedigreeDiagram(makePedigreeMatingLayout(.movesPed()))
  folder <- withr::local_tempdir(.local_envir = envir)
  file <- file.path(folder, "page.html")
  htmlwidgets::saveWidget(diagram, file, selfcontained = FALSE)
  text <- paste(readLines(file, warn = FALSE), collapse = "\n")
  space <- "<div style=\"height: 1500px;\"></div>"
  text <- sub("(<body[^>]*>)", paste0("\\1", space), text)
  text <- sub("</body>", paste0(space, "</body>"), text, fixed = TRUE)
  writeLines(text, file)
  chromeParent <- chromote::default_chromote_object()
  if (chromeParent$default_timeout < 60) {
    chromeParent$default_timeout <- 60
  }
  if (!isTRUE(.chromoteParentTeardownRegistered$done)) {
    withr::defer(.closeChrome(chromeParent), envir = testthat::teardown_env())
    .chromoteParentTeardownRegistered$done <- TRUE
  }
  page <- chromote::ChromoteSession$new(width = 1000L, height = 800L)
  withr::defer(page$close(), envir = envir)
  page$go_to(paste0("file://", file), timeout_ = 60)
  .movesHelpers(page)
  page
}

.movesHelpers <- function(page) {
  .appWaitFor(page, paste0("!!(document.querySelector('[id^=graph]') && ",
                           "document.querySelector('[id^=graph]').chart)"))
  .appJs(page, paste0(
    "window.net = document.querySelector('[id^=graph]').chart; ",
    "window.box = function() { ",
    "  return net.canvas.frame.canvas.getBoundingClientRect(); }; ",
    "window.where = function(id) { ",
    "  const d = net.canvasToDOM(net.getPositions([id])[id]); ",
    "  return [box().left + d.x, box().top + d.y]; }; ",
    "window.blank = function() { ",
    "  const r = box(), ps = net.getPositions(); let best = null; ",
    "  for (let fx = 0.05; fx < 0.96; fx += 0.03) ",
    "  for (let fy = 0.05; fy < 0.96; fy += 0.03) { ",
    "    const d = {x: r.width * fx, y: r.height * fy}; ",
    "    if (net.getNodeAt(d) !== undefined) continue; ",
    "    const c = net.DOMtoCanvas(d); let m = Infinity; ",
    "    for (const k in ps) m = Math.min(m, Math.hypot(ps[k].x - c.x, ",
    "                                                   ps[k].y - c.y)); ",
    "    if (!best || m > best.m) best = {x: r.left + d.x, ",
    "                                     y: r.top + d.y, m: m}; } ",
    "  return [best.x, best.y]; }; ",
    "window.state = function() { ",
    "  const v = net.getViewPosition(); ",
    "  return {scale: net.getScale(), view: [v.x, v.y], ",
    "    positions: net.getPositions(), ",
    "    selected: net.getSelection().nodes, ",
    "    box: document.querySelector('[id^=nodeSelect]').value, ",
    "    colorA: JSON.stringify(net.body.data.nodes.get('A').color), ",
    "    colorK: JSON.stringify(net.body.data.nodes.get('K').color), ",
    "    scrollY: window.scrollY}; }; true"))
  invisible(page)
}

.movesState <- function(page) .appJs(page, "state()")

.movesMouse <- function(page, type, at, ...) {
  page$Input$dispatchMouseEvent(type = type, x = at[[1L]], y = at[[2L]], ...)
  invisible(NULL)
}

.movesWheel <- function(page, at, deltaY) {
  .movesMouse(page, "mouseWheel", at, deltaX = 0, deltaY = deltaY)
  Sys.sleep(0.4)
}

.movesDrag <- function(page, from, by = c(120, 60)) {
  .movesMouse(page, "mouseMoved", from)
  .movesMouse(page, "mousePressed", from, button = "left", buttons = 1L,
              clickCount = 1L)
  for (step in seq_len(10L)) {
    .movesMouse(page, "mouseMoved", unlist(from) + by * step / 10,
                button = "left", buttons = 1L)
    Sys.sleep(0.03)
  }
  .movesMouse(page, "mouseReleased", unlist(from) + by, button = "left",
              clickCount = 1L)
  Sys.sleep(0.4)
}

.movesClick <- function(page, at) {
  for (type in c("mousePressed", "mouseReleased")) {
    .movesMouse(page, type, at, button = "left", clickCount = 1L)
  }
  Sys.sleep(0.5)
}

## The window scrolled so the drawing's canvas starts 300 pixels down.
.movesScrollTo <- function(page) {
  .appJs(page, paste0("window.scrollTo(0, window.scrollY + ",
                      "box().top - 300); true"))
  Sys.sleep(0.3)
}

test_that("in Chrome, the wheel or a two-finger swipe zooms a drawing in and
           out at the pointer, instead of scrolling the page, and scrolls the
           page with the pointer beside the drawing", {
  page <- .movesPage()
  .movesScrollTo(page)
  at <- .appJs(page, "blank()")
  under <- function() .appJs(page, sprintf(paste0(
    "(() => { const c = net.DOMtoCanvas({x: %f - box().left, ",
    "y: %f - box().top}); return [c.x, c.y]; })()"), at[[1L]], at[[2L]]))
  before <- .movesState(page)
  point <- under()
  .movesWheel(page, at, -120)
  zoomedIn <- .movesState(page)
  expect_gt(zoomedIn$scale, before$scale)
  ## The point under the pointer stays there, to within half a pixel (S107
  ## measured 0.07 of the drawing's units, about a twentieth of a pixel).
  expect_lt(max(abs(unlist(under()) - unlist(point))) * zoomedIn$scale, 0.5)
  expect_identical(zoomedIn$scrollY, before$scrollY)
  expect_identical(zoomedIn$positions, before$positions)
  .movesWheel(page, at, 120)
  .movesWheel(page, at, 120)
  zoomedOut <- .movesState(page)
  expect_lt(zoomedOut$scale, zoomedIn$scale)
  expect_identical(zoomedOut$scrollY, before$scrollY)
  ## Beside the drawing: in the page's padding, 20 pixels from the window's
  ## left edge, at the drawing's middle height.
  beside <- list(20, .appJs(page, "box().top + box().height / 2"))
  .movesWheel(page, beside, 120)
  scrolled <- .movesState(page)
  expect_gt(scrolled$scrollY, zoomedOut$scrollY)
  expect_identical(scrolled$scale, zoomedOut$scale)
})

test_that("in Chrome, a drag that starts on blank space moves the picture,
           and one that starts on an animal moves that symbol alone", {
  page <- .movesPage()
  .movesScrollTo(page)
  before <- .movesState(page)
  .movesDrag(page, .appJs(page, "blank()"))
  panned <- .movesState(page)
  expect_false(identical(panned$view, before$view))
  expect_identical(panned$scale, before$scale)
  expect_identical(panned$positions, before$positions)

  .movesDrag(page, .appJs(page, "where('H')"))
  dragged <- .movesState(page)
  expect_identical(dragged$view, panned$view)
  others <- setdiff(names(before$positions), "H")
  expect_identical(dragged$positions[others], panned$positions[others])
  moved <- unlist(dragged$positions$H) - unlist(panned$positions$H)
  ## 120 and 60 window pixels, in the drawing's units at its zoom.
  expect_equal(unname(moved), c(120, 60) / dragged$scale, tolerance = 0.05)
})

test_that("in Chrome, a click on an animal highlights it and the animals joined
           to it and shows its id in 'Select by id', a click on blank space
           ends it, and a reload shows the whole drawing again", {
  page <- .movesPage()
  .movesScrollTo(page)
  first <- .movesState(page)
  .movesClick(page, .appJs(page, "where('H')"))
  clicked <- .movesState(page)
  expect_identical(clicked$selected, list("H"))
  expect_identical(clicked$box, "H")
  ## K, H's offspring, keeps its color; A, joined to H only through C and F's
  ## parents, is grayed.
  expect_identical(clicked$colorK, first$colorK)
  expect_false(identical(clicked$colorA, first$colorA))
  .movesClick(page, .appJs(page, "blank()"))
  ended <- .movesState(page)
  expect_identical(ended$selected, list())
  expect_identical(ended$box, "")
  expect_identical(ended$colorA, first$colorA)

  .movesWheel(page, .appJs(page, "blank()"), -120)
  expect_gt(.movesState(page)$scale, first$scale)
  page$Page$reload()
  .appWaitFor(page, "document.readyState === 'complete'")
  .movesHelpers(page)
  expect_identical(.movesState(page)$scale, first$scale)
})
