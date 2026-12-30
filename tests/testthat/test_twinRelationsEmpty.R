## pedkindraw's own tests (S125): a twins table with no rows draws as no
## twins table does, and checkTwinRelations() names the rows of a table
## that has an empty cell.

emptyTwinsPed <- function() {
  data.frame(
    id = c("F1", "F2", "S1", "S2"),
    sire = c(NA, NA, "F1", "F1"),
    dam = c(NA, NA, "F2", "F2"),
    sex = c("M", "F", "F", "F"),
    gen = c(0L, 0L, 1L, 1L),
    stringsAsFactors = FALSE
  )
}

twinRows <- function(id1 = "S1", id2 = "S2", code = "MZ twin") {
  data.frame(id1 = id1, id2 = id2, code = code, stringsAsFactors = FALSE)
}

## The two ways a table with no rows arises: a data frame trimmed to nothing,
## and a CSV file holding only its header line (read as logical columns).
noRowTables <- function() {
  list(
    trimmed = twinRows()[0L, ],
    headerOnlyFile = utils::read.csv(text = "id1,id2,code\n")
  )
}

test_that("a twins table with no rows gives the layout no table gives", {
  ped <- emptyTwinsPed()
  for (edgeStyle in c("direct", "rectilinear")) {
    without <- makePedigreeMatingLayout(ped, edgeStyle = edgeStyle)
    for (name in names(noRowTables())) {
      expect_identical(
        makePedigreeMatingLayout(ped, edgeStyle = edgeStyle,
                                 twinRelations = noRowTables()[[name]]),
        without,
        info = paste(edgeStyle, name)
      )
    }
  }
})

test_that("a twins table with no rows gives the diagram data no table gives", {
  ped <- emptyTwinsPed()
  without <- makePedigreeDiagramData(ped)
  for (name in names(noRowTables())) {
    expect_identical(makePedigreeDiagramData(ped, noRowTables()[[name]]),
                     without, info = name)
  }
})

test_that("checkTwinRelations names the row of a missing cell", {
  ped <- emptyTwinsPed()
  message <- "empty id1, id2 or code in row(s): 1."
  for (bad in list(twinRows(id1 = NA), twinRows(id2 = NA),
                   twinRows(code = NA))) {
    expect_error(checkTwinRelations(ped, bad), message, fixed = TRUE)
  }
})

test_that("checkTwinRelations names the row of a blank cell", {
  ped <- emptyTwinsPed()
  message <- "empty id1, id2 or code in row(s): 1."
  for (bad in list(twinRows(id1 = ""), twinRows(id2 = "  "),
                   twinRows(code = ""))) {
    expect_error(checkTwinRelations(ped, bad), message, fixed = TRUE)
  }
})

test_that("checkTwinRelations names every row with an empty cell", {
  bad <- twinRows(id1 = c("S1", "S1", NA), id2 = c("", "S2", "S2"),
                  code = c("MZ twin", "MZ twin", "MZ twin"))
  expect_error(checkTwinRelations(emptyTwinsPed(), bad),
               "empty id1, id2 or code in row(s): 1, 3.", fixed = TRUE)
})

test_that("checkTwinRelations names the empty cells of a CSV file", {
  ped <- emptyTwinsPed()
  for (line in c("S1,,MZ twin", "S1,S2,", ",S2,MZ twin")) {
    bad <- utils::read.csv(text = paste0("id1,id2,code\n", line, "\n"))
    expect_error(checkTwinRelations(ped, bad),
                 "empty id1, id2 or code in row(s): 1.", fixed = TRUE,
                 info = line)
  }
})
