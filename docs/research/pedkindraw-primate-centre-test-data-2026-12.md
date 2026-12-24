# Can the primate centres' public test data be used in pedkindraw?

**Date:** 2026-12-24 (pedkindraw session S122). **For:** Mark, to decide whether anything goes into pedkindraw.
**Measured with:** pedkindraw at `37a4774` (version 1.0.1), and the `develop` branches of
`LabKey/snprcEHRModules` (`9553219`), `LabKey/onprcEHRModules` (`5cfeec2`) and `LabKey/wnprc-modules` (`b2e1a67`).
The three were cloned into a scratch folder; nothing from them was run or copied into this repository.

## Answer

- **The SNPRC and WNPRC tables are not worth adding.** They are tiny, shallow placeholder records. pedkindraw reads
  and draws them, but they show nothing the data already here does not.
- **ONPRC has no table, but its test code builds a 14-animal family with expected results.** That is worth having as
  a test: pedkindraw gives all the values their test states. **This is the one thing I would use.**
- **Nothing blocks reuse outright.** The files read here are under Apache 2.0, or (ONPRC's module) carry it in the
  file read. A copy in pedkindraw would need the notices kept and the source credited.

## What each repository holds

| | SNPRC | WNPRC | ONPRC |
|---|---|---|---|
| Table used | `snprc_ehr/test/sampledata/study/referenceStudy/study/datasets/dataset1012.tsv` (demographics) | `WNPRC_EHR/resources/referenceStudy/study/datasets/dataset1012.tsv` (demographics) | none: the reference study has only its manifest and metadata |
| Animals with a row | 44 | 44 | 10, created by `AbstractGenericONPRC_EHRTest.java:130` `createBirthRecords()` |
| Parents that have a row | 2 | 0 | 6 of 10 |
| Animals after `addParents()` | 100 | 114 | 14 |
| Generations | 3 | 2 | 5 |
| Related pairs / inbred animals | 179 / 1 | 107 / 0 | 52 / 3 |

A "parent that has a row" is a sire or dam that is itself listed as an animal. Each of SNPRC and WNPRC also has a
birth table (`dataset1007.tsv`, 41 rows), not run here.

**The two centres' tables are largely one template.** 40 of the 44 ids are the same, apart from capitals, and their sex
agrees. Among those 40 the sire differs for 7, the dam for 9, the birth date for 39, the death date for 8 and the
species for all 40.

## Are these real animals?

**They appear to be made up.** Ids are `TEST` or `test` followed by digits, and SNPRC's `origin` column holds
placeholder Latin words ("ipsum", "maecenas"). Some dates are impossible: in SNPRC's demographics `TEST6390238` sires
an animal at 1.8 years old. ONPRC's ids are `9999` plus a number, with dates counted back from the day the test runs;
one animal is born the same day as its dam. I found no statement in the repositories saying the data is made up, and
I searched only READMEs and licence files for one, so this is a reading of the data, not a confirmation.

## What pedkindraw does with them

**Checker.** `checkPedigree()` reports one kind of problem for SNPRC and WNPRC: parents with no row (56 and 70).
After `addParents()` it reports none. It reports none for ONPRC's family with the four unrecorded parents included.
It does not read birth dates, so **the impossible parent ages go unreported**. That is its documented scope (a short
checker). nprcgenekeepr does have an age check (`R/checkParentAge.R`, used by `qcStudbook()`); it was not run here.

**Kinship: ONPRC's expected values.** `ONPRC_EHRTest.java:1319-1345` (same Apache 2.0 notice) states what LabKey's
system should show for this family. pedkindraw gives the same:

| Pair or animal | LabKey's test expects | pedkindraw |
|---|---|---|
| kinship 999910, 99998 | 0.359375 | 0.359375 |
| kinship 999910, 99992 | 0.25 | 0.25 |
| kinship 99995, 99992 | 0.25 | 0.25 |
| kinship 99996, 99997 | 0.15625 | 0.15625 |
| kinship 99998, 99997 | 0.234375 | 0.234375 |
| inbreeding 999910 | 0.09375 | 0.09375 |
| inbreeding 99995 | 0 | 0 |
| inbreeding 99997 | 0.125 | 0.125 |
| inbreeding 99998 | 0.25 | 0.25 |
| inbreeding 99999 | 0 | 0 |

A kinship coefficient is the chance that one gene copy drawn from each of two animals descends from the same
ancestral copy. The inbreeding coefficient is that number for an animal's own two parents.

Their test also counts the kinship report's rows: 30 among the six animals it asks about (pedkindraw: 30 related
ordered pairs) and 48 before limiting (pedkindraw: 48, counting the ten animals with records and leaving out the four
unrecorded parents). The nprcgenekeepr half: its `kinship()` is the source of pedkindraw's copy, but it was not run on
this family.

**Drawing.** All three drew and saved as PNG.

- ONPRC's family is readable, and its three matings between relatives are marked. Animal 99992 is drawn four times,
  joined by "Same animal, again" lines.
- The SNPRC and WNPRC drawings are one very wide row of small families. The ids are too small to read in a 3000-pixel
  PNG, another case of the backlog's "A colony's ids are under a point high".
- SNPRC's layout warned of one line that could not be fully routed clear of an animal.

## Licences

| Repository | What was found |
|---|---|
| SNPRC | `LICENSE` at the root: Apache 2.0 |
| WNPRC | `LICENSE` at the root: Apache 2.0. `COPYRIGHT` says parts are copyrighted by the Board of Regents of the University of Wisconsin System and "used with permission" |
| ONPRC | No licence file at the root, and GitHub reports none. The test file holding the family starts with an Apache 2.0 notice, "Copyright (c) 2016-2026 LabKey Corporation". Two of its billing modules declare Apache 2.0; `onprc_ehr/module.properties` declares no licence |

pedkindraw is MIT. Apache 2.0 allows redistribution if the licence and notices travel with the copy and changes are
stated. CRAN's policy says ownership of copyright "of all components of the package must be clear and unambiguous".
Whether a list of who is whose parent is protected at all is a legal question this document does not answer; crediting
the source costs little either way.

## Compared with what pedkindraw already has

pedkindraw ships a 375-animal rhesus pedigree with obfuscated ids and a twin table (`inst/extdata/`), and its tests
hold nine saved pedigrees (`tests/testthat/fixtures/`). Beside these:

- the SNPRC and WNPRC tables add only a sample of LabKey's column names (`Id`, `sire`, `dam`, `gender`, `birth`,
  `death`, `species`);
- ONPRC's family adds expected values **written by someone else**, on a small pedigree with half sibs, a
  father-daughter mating and a child of that mating.

## Recommendation

1. **Add one test** that types in ONPRC's 14 animals and checks the ten values above, with a comment naming the file,
   commit, licence and copyright holder. No file is copied, and nothing goes into the package's data.
2. Add no centre data to `inst/extdata`.

## Limits

- Only the tip of each repository's `develop` branch, on 2026-12-24.
- `LabKey/ehrModules`, the base the three build on, was not looked at.
- The searches looked for tables with sire or dam columns (`.tsv`, `.csv`, `.txt`, spreadsheet headings) and for the
  words in test code. Zip files were listed by file name, not opened.
- The family was typed from the test's Java calls. Parents for animals 99991-99994 come from its `parentage` rows; I
  took those to count as sire and dam, which the matching values support.
- nprcgenekeepr's session S1201 concerns the same data; its findings were not read.
