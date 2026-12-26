## Copyright(c) 2017-2026 R. Mark Sharp
## This file is part of pedkindraw
## pedkindraw's own test (backlog "A test that checks ONPRC's family",
## pedkindraw S123). kinship() is checked against values written by someone
## else. The family and the expected values were typed from two test files of
## LabKey/onprcEHRModules at commit 5cfeec2, under
## onprc_ehr/test/src/org/labkey/test/tests/onprc_ehr/:
##   AbstractGenericONPRC_EHRTest.java, createBirthRecords() (the family)
##   ONPRC_EHRTest.java, testGeneticsPipeline() (the values)
## Copyright (c) 2016-2026 LabKey Corporation, Apache License, Version 2.0
## (http://www.apache.org/licenses/LICENSE-2.0). No file is copied.
## The ids are theirs. 999911 to 999914 are parents named only in their
## parentage rows; their sexes follow from being named as sire or dam. See
## docs/research/pedkindraw-primate-centre-test-data-2026-12.md.
library(testthat)

onprc <- data.frame(
  id = c("999911", "999912", "999913", "999914", "99991", "99992", "99993",
         "99994", "99995", "99996", "99997", "99998", "99999", "999910"),
  sire = c(NA, NA, NA, NA, "999911", NA, NA,
           "999914", "99992", "99992", "99992", "99992", "99994", "99998"),
  dam = c(NA, NA, NA, NA, NA, "999912", "999912",
          "999913", "99991", "99991", "99993", "99995", "99995", "99993"),
  sex = c("M", "F", "F", "M", "F", "M", "F",
          "M", "F", "M", "M", "M", "F", "F"),
  stringsAsFactors = FALSE
)
onprc$gen <- findGeneration(onprc$id, onprc$sire, onprc$dam)
kmat <- kinship(onprc$id, onprc$sire, onprc$dam, onprc$gen)

test_that("kinship() gives the kinship ONPRC's test expects", {
  expect_identical(kmat["999910", "99998"], 0.359375)
  expect_identical(kmat["999910", "99992"], 0.25)
  expect_identical(kmat["99995", "99992"], 0.25)
  expect_identical(kmat["99996", "99997"], 0.15625)
  expect_identical(kmat["99998", "99997"], 0.234375)
})

test_that("kinship() gives the inbreeding ONPRC's test expects", {
  ## An animal's kinship with itself is (1 + F) / 2, F its inbreeding.
  inbred <- c("999910", "99995", "99997", "99998", "99999")
  expect_identical(
    2 * diag(kmat)[inbred] - 1,
    c("999910" = 0.09375, "99995" = 0, "99997" = 0.125, "99998" = 0.25,
      "99999" = 0)
  )
})
