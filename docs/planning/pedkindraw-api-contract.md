# pedkindraw: API contract (standalone pedigree package, plan Phase 4)

> **Copied into pedkindraw (pedkindraw S5, 2026-11-11).** Copied unchanged from nprcgenekeepr's
> `docs/planning/pedkindraw-api-contract.md` at nprcgenekeepr commit `3d262d628`,
> by step H1 of `docs/planning/planning-handover-plan.md`.
> From here on this copy is the live one: pedkindraw's sessions update it, and nprcgenekeepr's copy is frozen.
> Step H2 of the hand-over plan (pedkindraw S6) brought it up to date: sections 3 (one line), 4, 5, 9 and 10.
> **Paths in this file name nprcgenekeepr's files** (`R/`, `tests/`, `BACKLOG.md`, `methodology/`,
> `tools/pedigreeComparison/` and so on), except these five, copied into pedkindraw at the same paths:
> `docs/planning/standalone-pedigree-package-plan.md`, `docs/planning/pedkindraw-api-contract.md`,
> `docs/research/pedigree-package-comparison-2026-11.md`,
> `docs/research/kinship2-feature-gap-analysis-2026-09-20.md` and
> `docs/research/pedigree-diagram-package-split-scoping-2026-09-02.md`. Text added in pedkindraw (H2 on) says whose
> file a path names: "pedkindraw's", "nprcgenekeepr's" or `nprcgenekeepr:<path>`.
> A line number cited in one of these five is its line in nprcgenekeepr. In this copy the lines down to the end of
> section 3 sit lower by this note (16 lines, counting the blank line above); below that, H2's edits moved
> them further, so find a cited line by its words.

**Date:** 2026-11-03 · **Session:** S1128 · **Type:** design session
(`methodology/workstreams/ARCHITECTURE_WORKSTREAM.md` §Interface Catalog). No package code was written or changed.
**Plan:** `docs/planning/standalone-pedigree-package-plan.md` (rulings R1-R9; this session adds R10-R13).
**Evidence:** `docs/research/pedigree-package-comparison-2026-11.md` (findings 1-35).
**Measured at:** `8c7805f63` (the S1128 claim; `R/` identical to `39e82eaaa`). kinship2 source read from its CRAN
tarball `kinship2_1.9.6.2.tar.gz`; Terry Therneau's older package from `kinship_1.1.3.tar.gz` (CRAN archive).
**Repository:** https://github.com/rmsharp/pedkindraw, public, created empty by Claude this session (R12).
**Status:** DONE for Phase 4, with the license open by Mark's ruling R11 (section 2) until S1149 (plan R14: MIT).
Section 10 lists what is still open.

---

## 1. Context

**What the package is for** (R1, Mark, S742): a standalone near-equivalent of kinship2 that carries this
package's drawing, annotation and interactivity. nprcgenekeepr may use it later; that is not the primary goal.
The comparison found what is left to offer is the drawing, not the computation (doc section 10).

**Who calls it.** (1) A user with a pedigree CSV and, optionally, a twins CSV: reads them with `read.csv()` and
hands in the data frames (R7). (2) A user holding a kinship2 `pedigree` or a Pedixplorer `Pedigree` object:
converts it first (R7, section 4.5). (3) nprcgenekeepr, only if Mark later decides it should (R8).

**Hard constraints carried from the plan.** Copy, not move (R8): nprcgenekeepr is unchanged. Strict TDD in the new
repository. At most 5 files per commit. `qcStudbook()` and `groupAddAssign()` stay in nprcgenekeepr (R9). The
drift rule while two copies exist (plan section 5).

---

## 2. Rulings made this session

| # | Ruling | By |
|---|---|---|
| R10 | Name: **pedkindraw**. Checked free this session: CRAN (current and archived names, any case), Bioconductor (release and devel, software and experiment data), GitHub (any owner). | Mark (his own name; Claude had offered pedkeepr, pedkin, pedigreeDraw) |
| R11 | The parts derived from kinship2 or from Therneau's `kinship` package (section 3) are **rewritten from the published methods**, not copied; their results must still match nprcgenekeepr's. Fallback: copy them under **GPL (>= 2)**, or **ask the original authors** (Terry Therneau; Jason Sinnwell, kinship2's maintainer) first. The license is ruled once the rewrite exists. Mark's reason: kinship2's code under an MIT license is not appropriate. Claude gave no legal opinion. | Mark |
| R12 | Repository `rmsharp/pedkindraw`, **public**, created empty by Claude with `gh repo create` (no README, description or license). | Mark |
| R13 | The file readers stay out: `readTwinRelations()` and its chain (`readDelimitedFile`, `readWithFinalNewline`, `lacksFinalNewline`, `muffleIncompleteFinalLine`, `readExcelPOSIXToCharacter`) and `toCharacter()`, which only the readers reach. The copied code then needs 32 outside packages instead of 47 (installed dependencies, base left out; the readers add `readxl`, `stringi` and 13 they pull in). | Mark |

---

## 3. Code that derives from kinship2 or Therneau's `kinship` package (input to R11)

Found by reading this repository's files against both tarballs, and by searching all 37 copy-set files for port,
credit and license wording. Both source packages' `DESCRIPTION` files say `License: GPL (>= 2)`. "Copied" means the
text matches, line for line or nearly; "re-expressed" means the same algorithm, structure or names in new
statements. Whether either counts as derived for license purposes is not answered here.

| Where (nprcgenekeepr) | From | How | Evidence |
|---|---|---|---|
| `kinship()` base: `R/kinship.R:107-248` (dense path), `:313-441` (`kinshipGeneral()`, the fallback) | Therneau's `kinship.s` v1.5, 2003, in the CRAN package `kinship` (last version 1.1.3, 2012; "Terry Therneau ... for all other functions") | Copied, then changed | Our `:91` quotes its `$Id:` line. Same arguments `id, father.id, mother.id`; the error "All id values must be unique"; the n + 1 stand-in for an unknown parent; the depth loop with `mom`/`dad` and its two update lines; five comment lines word for word, "guarranteed" included (`:186-190`, `:403-407`). `kinshipGeneral()` is that function nearly line for line plus additions; the S1059 dense path swapped the n + 1 row for a vector and kept the rest. None of those comments are in kinship2 1.9.6.2. |
| `kinship()`, X chromosome: `R/kinship.R:127-140`, `:198-214`, `:327-342`, `:413-420` | kinship2 1.9.6.2 `kinship.default()` | Copied, then changed (2026-08-13, `7bbc62733`) | Founder value `(3 - sex)/2`; a male takes his mother's row with self-kinship 1; unknown sex gives NA; the error "invalid sex vector"; `match.arg(casefold(chrtype), c("autosome", "x"))`. |
| `kinship()`, MZ twins: `R/kinship.R:155-179`, `:238-240`, `:367-401`, `:430-434`; `R/mzTwinGroups.R` | kinship2 1.9.6.2 `kinship.pedigree()` | Copied (2026-08-13, `4a9140370`); the grouping loop moved into `mzTwinGroups()` (S1063) | The two `tapply()` blocks match character for character, names `mzmat`, `mzgrp`, `mzindex`, `havemz` included; `kmat[mzindex] <- (diag(kmat))[mzindex[, 1]]`. |
| `shrinkPedigree()` and its helpers: `R/shrinkPedigree.R:98-368` | kinship2 `pedigree.shrink()`, `bitSize()`, `findUnavailable()`, `excludeUnavailFounders()`, `excludeStrayMarryin()`, `findAvailNonInform()`, `findAvailAffected()` | Re-expressed (2026-08-14, `f68a24ffc`); comments call the helpers "internal port[s]" | Same tiers in the same order and the same bit-size formula; `shrinkPedigree()` follows `pedigree.shrink()`'s control flow and names (`idTrimmed`, `idList` with `unavail`/`noninform`/`affected`, `bitSizeOriginal`, the `nChange`/`nNew`/`nOld` loop, `isTrimmed`, `affstatus`); one error nearly word for word ("NA values not allowed in genotyped vector." against "... in avail vector."). The statements are new: ids in a data frame instead of renumbered row indices; ties broken by sorting instead of `runif()`. |
| Layout solver `.solveJointQP()`: `R/makePedigreeDiagramData.R:1414` on, terms 1-2 and the anchoring row | kinship2 1.9.6.2 `alignped4()` | Re-expressed (S675) | Spousal pull `sqrt(w) * (x_a - x_b)`, child centering `sqrt(k^-1.5)` against the parents' midpoint, defaults 2 and 1.5 ("kinship2's own default, ported directly", `:1396`), one anti-degeneracy row, `t(pmat) %*% pmat`. Terms 3-4 (union centering, duplicate proximity) are new. |
| `comparePedigreeStructure()` mate pairs: `R/comparePedigreeStructure.R:21` | kinship2 `align.pedigree()`'s unexported `spouselist` step | Re-expressed, "verbatim" by its own comment | One condition (`findex > 0 & mindex > 0`) and removing duplicate pairs. Test support; moves with the engine (plan Phase 8). |

Not kinship2: `R/positionTreeApportion.R` was cross-checked against d3-hierarchy (ISC license; its own note at `:18-24`
calls the check "GPL-avoiding"). The plan's R3 "port `familycheck` and `ibdMatrix`" is new work and, under R11, is
written from those functions' documented behaviour, not from kinship2's source.

**What R11's rewrite means here.** Each derived part is written again in pedkindraw from the published method:
kinship by K. Lange, *Mathematical and Statistical Methods for Genetic Analysis* (1997), pp. 71-72; X-chromosome
kinship and shrinking by Sinnwell, Therneau and Schaid (2014), *Human Heredity* 78(2):91-93, and its supplement
(`inst/extdata/reference/NIHMS593658-supplement-supplement_1.pdf` in this repository); an MZ pair's kinship equal
to either twin's self-kinship. Its tests are nprcgenekeepr's own and are copied as usual; its results are checked
against nprcgenekeepr at the source commit (`identical()` for data frames, largest kinship difference 0).
**One fact for the license ruling:** Claude, which will write the rewrite, has read both the kinship2 code and
nprcgenekeepr's in this session, so the rewrite is not independent of them.
**Superseded by C2** (plan section 2, S1130): the rewrite was done once, by nprcgenekeepr's clean-room process
(finished S1140), and pedkindraw copies its results (plan Phases 7, 8 and 10).

---

## 4. Interface catalogue

**Conventions for every function.** A pedigree is a data frame with `id`, `sire`, `dam` (character; an unknown
parent is `NA`), and optionally `sex` (`M`, `F`, `H`, `U`), condition columns (`affected`, or `affected_<name>`, up to
four drawn), `status` (`DECEASED` draws the slash), and any other column (kept, shown in hover text where named,
e.g. `name`). A twins table has `id1`, `id2`, `code` (`"MZ twin"`, `"DZ twin"`, `"UZ twin"`). An animal may have one
known parent. Errors are `stop()` calls whose message names the function or the argument; nothing returns a
problem table except `checkPedigree()`.

**Names and arguments of copied functions stay exactly as in nprcgenekeepr** (`kinship(id, fatherId, motherId)`
beside `findGeneration(id, sire, dam)` included; `fatherId` and `motherId` were `father.id` and `mother.id` until
nprcgenekeepr's clean-room ruling C13). Reason: the plan's checks compare each copied function with
nprcgenekeepr's (Phases 6-10), and the drift tool compares bodies (plan section 5); renaming now would make every
function a divergence from the first day. Making the names consistent is a review step before the first CRAN
release (section 6), the last point at which it costs users nothing.
**The review, pedkindraw S34 (Phase 17b; plan R87-R93):** a parent argument is `sire` or `dam` in every export,
`kinship()` included (R87); the pedigree argument is `ped` in every export, with `trimmedPed` beside it in
`addBackSecondParents()` (R88); every export that takes a pedigree takes it first (R89). The rows below give these
names, each marked with the phase that makes it (17c1-17c3, test-first); the old ones each row also names are
nprcgenekeepr's. Each change is a `DIVERGENCE.md` row (plan section 5). All three are made: 17c1 (pedkindraw S35,
`kinship()`), 17c2 (pedkindraw S36, the four R88 names) and 17c3 (pedkindraw S37, the R89 order).

### 4.1 Copied exports (20)

| Interface | Input | Output | Error | Phase |
|---|---|---|---|---|
| `findGeneration(id, sire, dam, alignMates = FALSE)` | vectors; `alignMates` `TRUE` or `FALSE` | integer generation per id, founders 0; NA plus a warning naming the ids it cannot place (cycle, parent without a row); with `alignMates = TRUE`, animals moved to later generations so that, where it can be done, an offspring's sire and dam are in the same generation (R123-R124) | `alignMates` not `TRUE` or `FALSE` | 6; `alignMates` G8 |
| `findPedigreeNumber(id, sire, dam)` | vectors | integer family per id, from 1; NA for an id not reachable from a founder | none | 6 |
| `getParents(ped, ids)` (was `pedSourceDf`, R88) | pedigree, ids | character parent ids | none | 6; name 17c2 |
| `getOffspring(ped, ids)` (was `pedSourceDf`, R88) | pedigree, ids | character offspring ids, no duplicates | none | 6; name 17c2 |
| `getFounders(ped)` | pedigree | founder ids, in pedigree order, same type as `ped$id` | none | 6 |
| `isFounder(ped)` | pedigree | logical per row, never NA | none | 6 |
| `hasBothParents(ped, id)` (was `(id, ped)`, R89) | pedigree, one id | `TRUE`/`FALSE`; `logical(0)` when the id is absent | none | 6; order 17c3 |
| `getIdsWithOneParent(ped)` (was `uPed`, R88) | pedigree | character ids with exactly one known parent | none | 6; name 17c2 |
| `addParents(ped)` | pedigree | pedigree with a row added for each parent that has none; `recordStatus` `"original"`/`"added"` | none | 6 |
| `addBackSecondParents(trimmedPed, ped)` (was `uPed`, R88) | trimmed pedigree, full pedigree | trimmed pedigree with second parents added back; a `data.table` once a row is added, else a data frame (as today) | none | 6 |
| `correctParentSex(id, sire, dam, sex, recordStatus, reportErrors = FALSE)` | vectors | corrected sex codes; or, with `reportErrors = TRUE`, a list `sireAndDam`, `femaleSires`, `maleDams` | stops when an id is both sire and dam | 6 |
| `trimPedigree(ped, probands, removeUninformative = FALSE, addBackParents = FALSE)` (was `(probands, ped, ...)`, R89) | pedigree, ids | probands and their ancestors | none | 6; order 17c3 |
| `getProbandPedigree(ped, probands)` (was `(probands, ped)`, R89) | pedigree, ids | probands and their ancestors | none | 6; order 17c3 |
| `getDescendantPedigree(ped, probands)` (was `(probands, ped)`, R89) | pedigree, ids | probands and their descendants | none | 6; order 17c3 |
| `removeUnknownAnimals(ped)` | pedigree | pedigree without rows whose `recordStatus` is `"added"` | none | 6 |
| `removeUninformativeFounders(ped)` | pedigree | reduced pedigree | stops naming missing columns | 6 |
| `checkTwinRelations(ped, twinRelations)` | pedigree, twins table | the twins table, ids as character | stops on missing columns, a pair naming one id twice, an id not in `ped`, a bad code, an MZ or DZ pair without the same sire and dam, an MZ pair of different sex | 7 |
| `makePedigreeDiagramData(ped, twinRelations = NULL, maxNameChars = 15, conditionColors = c("#CC79A7", "#E69F00", "#56B4E9", "#009E73"), conditionThresholds = NULL)` | pedigree, optional twins; `maxNameChars`, the most characters of the `name` column written under an id (a line break counts; `Inf` writes names whole; R108-R110, G3); `conditionColors`, the colours of the affected conditions, each a name R knows or a code, as the layout's (this function fills an affected animal with the first; R111-R113, G4); `conditionThresholds`, `NULL` or the cut-off of a measured trait in `affected`, as the layout's (R131-R132, G12) | list `nodes`, `edges` for visNetwork (an unknown `affected` status filled grey, G2; with a cut-off, `title` gives the rule and the number, G12) | stops when `ped` is not a data frame or lacks columns, when `affected` holds a number other than 0 and 1 and has no cut-off (R102-R103; 1 and 0 read as `TRUE` and `FALSE`; the message names `conditionThresholds`, G12), when `maxNameChars` is not one whole number of 1 or more, or `Inf` (G3), or when `conditionColors` is not 1 to 4 colours R knows, or holds a number, a transparent colour, white, the unknown grey or a colour twice (G4), or when `conditionThresholds` is as the layout refuses it (G12) | 8; G1; G2; G3; G4; G12 |
| `makePedigreeMatingLayout(ped, edgeStyle = c("rectilinear", "direct"), twinRelations = NULL, kinshipMatrix = NULL, hints = NULL, maxNameChars = 15, conditionColors = c("#CC79A7", "#E69F00", "#56B4E9", "#009E73"), conditionThresholds = NULL, symbolSize = 1, textSize = 1, columnSpacing = 1, rowSpacing = 1, lineWidth = 1, matings = NULL)` | pedigree, options; a `sire` or `dam` with no row of its own is not drawn, its mating with a drawn animal drawn at that animal and an animal whose other parent is unknown drawn with no line up, as a founder (`addParents()` adds the rows; R163, S89); `maxNameChars` as for `makePedigreeDiagramData()`, on an animal's node and its repeat nodes (G3); `conditionColors`, 1 to 4 colours in the order the conditions are drawn, each a name R knows or a code, written as its `"#RRGGBB"` code: the one-condition fills and the `conditions` table's `color`, which `drawPedigreeDiagram()` paints the sections and the legend from (R111-R113, G4); `conditionThresholds`, `NULL` or a character vector named by condition columns, each a comparison (`>`, `>=`, `<`, `<=`) and a number, such as `c(affected_glucose = ">= 126")`: an animal whose number passes is affected, one with no number unknown; a column without one is read as before (R131-R132, G12); a `genotyped` column, `TRUE`, `FALSE`, `NA`, 1, 0 or text `as.logical()` reads, marks the genotyped animals (R133-R134, G13), and a `carrier` column, the same values, the carriers (R135, G13); `proband` and `consultand` columns, the same values, the proband and the consultand (R136, G13), and an `evaluated` column, the same values, the animals with a documented evaluation (R137, G13); a `fertility` column, Pedixplorer's words and values ("fertile", also `TRUE` and 1; "infertile", also "steril", `FALSE` and 0; "infertile_choice_na", no offspring by choice or for an unknown reason, also "infertile_choice" and "infertile_na"; any case; `NA` not recorded), marks the infertile animals and those with no offspring by choice, an animal with offspring as recorded (R138, G13); a `miscarriage` column, Pedixplorer's words and values ("SAB", a spontaneous abortion, also "spontaneous" and "spontaneous abortion"; "TOP", a termination of pregnancy, also "termination", "terminated" and "termination of pregnancy"; "ECT", an ectopic pregnancy, also "ectopic" and "ectopic pregnancy"; `FALSE`, 0 and "no", none; without spaces and in any case; `NA` not recorded), marks the miscarriages (R139, G13); `symbolSize`, one positive number, a multiple of the 25-unit symbol, as kinship2's and Pedixplorer's `symbolsize`: each animal's node and repeat node is of size 25 times it, rounded to a whole unit and at least 1, and the rectilinear detours are worked out from it (R140, G14); `textSize`, one positive number, a multiple of vis.js's 14-pixel ids and names, as kinship2's and Pedixplorer's `cex`: every node's `font.size` is 14 times it, rounded to a whole pixel and at least 1, when that is not 14 (no column otherwise), the marks' words, the twins' labels and the symbols keeping their sizes and the places and lines the same at every text size (R140, G14); `columnSpacing` and `rowSpacing`, each one positive number, multiples of the 120 units between neighbouring animals in a row and the 150 between generations: the columns are 120 times `columnSpacing` apart and the rows 150 times `rowSpacing`, each rounded to a whole unit and at least 1, every place today's times the spacing and the rectilinear detours worked out at it (R140, G14); `lineWidth`, one positive number, not rounded, a multiple of the widths drawn before: every line between animals that many units wide and the related parents' mating line 4 times it, the dashes and gaps times it, each outline that many pixels and a genotyped one that plus 3, a `lineWidth` column on every node, and `drawPedigreeDiagram()` strokes each mark's lines that many times as wide; the legend keeps its widths (R140, G14); `hints`: `NULL` or `list(order = , mate = )`, either or both. `order`, a numeric vector named by id, orders siblings, separate families and founder couples (a couple by its female's number; unnamed animals keep their rows; the founder-reordering step skipped where founders are named; R60-R63, Phase 15a). `mate`, a data frame of `left`, `right` (a sire and dam with offspring together) and `anchor` (`"left"`, `"right"`, `"either"`), draws `left` left of `right` at their mating and hangs the offspring under the anchor, the other partner a repeat node when it has parents; an animal's families follow its mates' sides, same-side mates in the order of the rows (as kinship2 draws its `spouse` hint; Phase 15b); `matings`: `NULL` or a data frame of `sire` and `dam` (text or factor, other columns ignored), one row per mating drawn whether or not the two have offspring together, as kinship2's relation code 4 and Pedixplorer's "Spouse" rows declare them: the two on one row, joined at a mating point with no line down whose hover reads "0 offspring", neither left out as isolated; an animal with other matings drawn at each; a pair with offspring together changes nothing and gives no message (Mark's S66 pick, G15b), a pair named twice (either column) is drawn once, any sexes are drawn as given, a row naming an animal not in `ped` is left out with a message; a mate hint may place such a mating (R141, Mark's S65 picks, G15a) | list `nodes` (positions, symbols, hover text, `deceased`, condition sections; an unknown status grey, or `"?"` in its sections, G2; with a `genotyped` column, `borderWidth`, 4 for a genotyped animal and its repeat nodes and 1 for every other node, and the hover line "Genotyped: Yes", "No" or "Unknown", G13; with a `carrier` column, `carrier`, TRUE for a carrier and its repeat nodes and FALSE for every other node, and the hover line "Carrier: Yes", "No" or "Unknown" after the genotyped one, G13; with a `proband` or `consultand` column, `proband` or `consultand`, TRUE for such an animal and its repeat nodes and FALSE for every other node, and the hover lines "Proband:" and "Consultand:" "Yes", "No" or "Unknown" after the carrier one, G13; with an `evaluated` column, `evaluated`, TRUE for an evaluated animal and its repeat nodes and FALSE for every other node, and the hover line "Evaluated: Yes", "No" or "Unknown" after the consultand one, G13; with a `fertility` column, `fertility`, "infertile" or "infertile_choice_na" for such an animal and its repeat nodes and "" for every other node, and the hover line "Fertility:" "Fertile", "Infertile", "No offspring by choice or for an unknown reason" or "Unknown" after the evaluated one, G13; with a `miscarriage` column, `miscarriage`, "SAB", "TOP" or "ECT" for such an animal and its repeat nodes and "" for every other node, and the hover line "Miscarriage:" "Spontaneous abortion (SAB)", "Termination of pregnancy (TOP)", "Ectopic pregnancy (ECT)", "No" or "Unknown" after the fertility one, G13), `edges`, `conditions` (its `color` the `conditionColors` drawn, G4; a cut-off's rule in its `label`, `>=` and `<=` as the signs, which the legend and the tooltip show, the tooltip with the animal's number, G12) and, last, `hints`, the hints it used in the form `hints` takes, so that passing them back gives the same layout: `order` numbers each drawn animal with a parent by its row (a founder only where an order hint named it), `mate` the given rows, then the layout's own row for each other mating of an animal with one or two matings that the given rows do not place (G10, R127-R128) | stops on a non-data-frame `ped`, missing columns, an id on more than one row, naming each once (R163, S89), a bad `kinshipMatrix`, and `hints` other than `NULL` or a list of `order` and `mate`: an `order` not numeric, a number without a name, a name given twice or not in `ped`, `NA`; a `mate` not a data frame or lacking a column, `NA`, the same id as `left` and `right`, an id not in `ped`, a pair with no offspring together that `matings` does not declare (G15a) or named twice, another `anchor`, an anchor on the earlier-generation partner; a `matings` other than `NULL` or a data frame with `sire` and `dam`, `NA` in it, and the same id as sire and dam, checked before the hints (G15a); a drawn condition column holding a number other than 0 and 1 and with no cut-off, before any animal is left out (R102-R104; the message names `conditionThresholds`, G12); a `conditionThresholds` not `NULL` or a named character vector, with a cut-off it cannot read, a name that is not a condition column, or a column with a cut-off that does not hold numbers (G12); a `genotyped`, `carrier`, `proband`, `consultand` or `evaluated` column holding anything else, or a `fertility` or `miscarriage` column holding anything but its values, naming the column and up to five values, an animal marked both proband and consultand, and a miscarriage that is a sire or dam or has a fertility mark, naming up to five, before any animal is left out (G13); a real id starting with a reserved prefix (`__union_`, `__dup_`, `__drop_`, `__bar_`, `__proj_`, `__jog_`, and `__mark_`, `__eval_`, `__fert_` and `__misc_` since G13, `__size_` and `__text_` since G14); a `symbolSize`, `textSize`, `columnSpacing`, `rowSpacing` or `lineWidth` that is not one positive number (G14); a `maxNameChars` that is not one whole number of 1 or more, or `Inf` (G3); `conditionColors` as for `makePedigreeDiagramData()`, and fewer colours than conditions drawn (G4); warns when same-row line-symbol collisions cannot all be resolved | 8; `hints` 15a, `mate` 15b; condition numbers G1; unknown status grey G2; `maxNameChars` G3; `conditionColors` G4; `hints` returned G10; `conditionThresholds` G12; `genotyped`, `carrier`, `proband`, `consultand`, `evaluated`, `fertility` and `miscarriage` columns G13; `symbolSize`, `textSize`, `columnSpacing`, `rowSpacing` and `lineWidth` G14; `matings` G15a; a parent with no row and a repeated id S89 (R163) |
| `drawPedigreeDiagram(layout, edgeStyle = c("rectilinear", "direct"), onClick = NULL)` | a layout from the function above | a `visNetwork` widget, 500 px tall plus 45 px per condition past the first and 45 px for the grey "Affected status unknown" legend row when an animal's status is unknown (G2); the sections and the legend painted in the layout's `conditions` colours (G4); 45 px for the "Genotyped" legend row, a square with the 4 px outline, when an animal is genotyped (G13); a black dot at the centre of each carrier's symbol, on top of its fill, sections and slash, and 45 px for the "Carrier" legend row, a circle with the dot, when an animal is a carrier (G13); a black arrow pointing at each proband's and consultand's symbol from the lower left, "P" beside a proband's, invisible points so vis.js's view takes each arrow in, and 45 px for each of the "Proband" and "Consultand" legend rows, the arrow, when an animal is one (G13); a black star (three strokes) to the right of the upper-right corner of each evaluated animal's symbol, invisible points so vis.js's view takes each star in, and 45 px for the "Evaluated" legend row, the star, when an animal is evaluated (G13); a black line down from each infertile animal's symbol with two bars, one bar for an animal with no offspring by choice or for an unknown reason, its id moved 14 units down below them, invisible points so vis.js's view takes each moved id in, and 45 px for each of the "Infertile" and "No offspring" legend rows, the mark, when an animal is one (G13); each miscarriage drawn as a triangle 0.6 its symbol's size with no deceased slash, a termination's and an ectopic pregnancy's with a black line across it and an ectopic pregnancy's with "ECT" under it, its id moved 12 units down into its row, two invisible points so vis.js's fit is as for a full-size symbol, and 45 px for each of the "Miscarriage", "Termination" and "Ectopic" legend rows, its triangle, when an animal is one (G13); each animal at the size the layout gives it, an infertile animal's and a miscarriage's id moved in proportion to it, and with symbols smaller than full size two invisible points per animal and repeat appearance so vis.js's fit is as for full-size symbols (G14); with text larger than 14 px three invisible points at the outermost labels' ends, and an infertile animal's and a miscarriage's points 4 + 1.5 times the text size below the symbol (G14) | stops on a layout of the wrong shape or a bad `onClick` | 9; G2; G4; G13; G14 |
| `savePedigreeDiagram(diagram, file, width = NULL, height = NULL, dpi = 300)` | `diagram`, the widget `drawPedigreeDiagram()` returns; `file`, one file name whose ending, in any case, is `.svg`, `.pdf` or `.png` (any other ending names the three), its folder existing; `width` and `height`, `NULL` (the widget's own size: its height, and its width when that is a number of pixels, else 10 in wide; S97, R169) or one positive number of inches, the widget drawn at that many times 96 pixels; `dpi`, one positive finite number of pixels per inch of the page, 300 by default, used for a `.png` only and checked for every kind of file (R142-R143, G16a; R144, G16b) | `file`, invisibly, and an SVG, PDF or PNG file written from the widget's own drawing in a headless Chrome (chromote): every mark, colour and legend row as drawn, the legend's pictures vector, each id a text (vis.js's label limit lowered to 0 on a copy, the widget unchanged), the page `width` by `height` inches with the drawing scaled to fit; the `.pdf` one page of that size (within 1 pt on typed pages), vector with each id a word, each dashed line written as short strokes (the 375 animals on 14 x 7 in: 1,025,352 bytes, 545 id words, 375 distinct), the `.png` the page times `dpi` pixels (7 x 5 in: 2100 x 1500 at 300); measured against the live widget, over the pixels not white in either, for the SVG and the PNG at 96 dpi: the four animals 0 of the drawing's pixels and 0.03% of the legend's (and, for the SVG, the 12 typed shapes the same), an 18-animal pedigree with all seven marks 0.26% and 0.07%, differing by more than 100 in a colour channel | stops on a `diagram` that is not a `visNetwork` widget, a `file` that is not one character string, an ending that is not `.svg`, `.pdf` or `.png` (naming the three), a `width` or `height` that is not `NULL` or one positive finite number, a `dpi` that is not one positive finite number, a folder that does not exist, `chromote` not installed, Chrome not found (`CHROMOTE_CHROME`), and a drawing not finished within 60 seconds (`options(pedkindraw.saveTimeout = )`, a page that never returns from its JavaScript, or while it is printed or photographed, included); needs Chrome; a `.pdf` or `.png` also needs `jsonlite` (Suggests; `chromote` needs it too) | G16a; `.pdf`, `.png` and `dpi` G16b |

`addIdRecords()` (called only by `addBackSecondParents()`) is copied but **not exported**: it is plumbing, and an
export can be added later without breaking anyone, while removing one cannot (Claude's proposal; nprcgenekeepr
exports it). Ruled by Mark at the review (pedkindraw S34, R90).

### 4.2 Rewritten exports (R11, C2): copied from nprcgenekeepr's clean-room rewrite

| Interface | Input | Output | Error | Phase |
|---|---|---|---|---|
| `kinship(id, sire, dam, pdepth, sparse = FALSE, twinRelations = NULL, chrtype = "autosome", sex = NULL)` (were `fatherId`, `motherId`, R87) | vectors; `pdepth` from `findGeneration()` (the 4th argument, where kinship2's `kinship()` takes `sex`); optional twins; `chrtype = "x"` needs `sex` | square kinship matrix named by `id`; a `Matrix` sparse matrix when `sparse = TRUE` | stops on duplicate ids, a bad `sex` vector, an MZ id not in `id`; on a known parent whose `pdepth` is not below its offspring's (R92) | 7; names and check 17c1 (S35) |
| `shrinkPedigree(ped, genotyped, affected = NULL, maxBits = 16L)` | pedigree, logical per row | list `ped`, `idTrimmed`, `idList` (`unavail`, `noninform`, `affected`), `bitSize`, `genotyped`, `pedSizeOriginal`, `pedSizeIntermed`, `pedSizeFinal` | stops on missing columns, wrong lengths, NA in `genotyped`, a number other than 0 and 1 in `affected`, the argument or the column (R104) | 10; G1 |

Unchanged behaviour is the contract: an animal with one known parent is legal (X chromosome included), and
`shrinkPedigree()` breaks ties the same way every time.
The clean-room functions pedkindraw copies (C2) differ from nprcgenekeepr 3.0.0's, and the copies carry the
differences (`nprcgenekeepr:docs/planning/cleanroom-rewrite-plan.md` section 2): the parent argument names (C13,
`fatherId` and `motherId`; pedkindraw's review renames them `sire` and `dam`, R87);
a plain error for each kind of malformed input to `kinship()` (C11) and to `shrinkPedigree()` (C15), beyond the
errors listed; `shrinkPedigree()`'s ties go to the first id in byte order, whatever the locale (C16).

### 4.3 New exports, parity with kinship2 (R3)

| Interface | Input | Output | Error | Phase |
|---|---|---|---|---|
| `bitSize(ped)` | pedigree | list `bitSize` (`2 * non-founders - founders`), `nFounder`, `nNonFounder`, as kinship2's (plan R41) | `shrinkPedigree()`'s pedigree checks, naming missing columns first; the `affected` column is not read (R105) | 11; G1 |
| `findUnavailable(ped, genotyped)` | pedigree, logical per row | character ids `shrinkPedigree()`'s first trim removes, in removal order: not genotyped with no genotyped descendant, plus unavailable founder couples and stray marry-ins (plan R40) | as `shrinkPedigree()`; the `affected` column is not read (R105) | 11; G1 |
| `findAvailNonInform(ped, genotyped, affected = NULL)` | as above | character ids its second trim removes, the first run inside: genotyped but uninformative (non-parents, not affected, both parents genotyped), with the cascade (plan R40) | as `shrinkPedigree()` | 11; G1 |
| `findAvailAffected(ped, genotyped, affected, affstatus)` | as above, `affstatus` `NA`, `FALSE` or `TRUE` | list `ped`, `idTrimmed`, `isTrimmed`, `bitSize` (kinship2's names, always all four) for the one removal among genotyped non-parents of that status that leaves the smallest bit size, ties to the first id in byte order; `isTrimmed` `FALSE`, `ped` unchanged, when none can go (plan R41) | as `shrinkPedigree()`, and an `affstatus` other than `NA`, `FALSE`, `TRUE` | 11; G1 |
| `familyCheck(famid, id, sire, dam, newfam)` | family ids to check, pedigree vectors (unknown parents `NA`), optional family-tree numbers (0 for an animal related to no one), as kinship2's `makefamid()` gives | data frame, a row per family id in sorted order (byte order for character, C16): `famid`, `n`, `unrelated`, `split`, `join` (kinship2's columns; `join` counts another family once per family tree the two share, as kinship2 returns); when any `join` is above 0, an attribute `join`: an integer matrix, joined family ids by tree number (plan R43, R44) | stops on vectors of unequal length, an `NA` family id, an `NA` or duplicate id, a `newfam` of the wrong length or with an `NA`; not on an animal that is its own ancestor (plan R44) | 12 |
| `ibdMatrix(id1, id2, x, idmap, diagonal)` | pairs of ids and their IBD values from outside software (SOLAR's form), or one three-column table as `id1`; optional `idmap` (2 columns: the ids as in `id1` and `id2`, the names for the result) and `diagonal` (one number for the missing diagonal entries) | a `dsCMatrix` (kinship2's class, the upper triangle stored), one row and column per id given: numbers by value, character ids in byte order (C16), or with `idmap` the internal ids' order and `idmap`'s names; 0 values not stored; empty input a 0 x 0 matrix (plan R46) | stops, naming the ids, on an id with no diagonal value when `diagonal` is not given; on vectors of unequal length; one pair given two different values; an `NA` id; a value `NA`, not finite or not a number; a table without 3 columns, or with `id2` or `x` also given; an `idmap` not of 2 columns, with an `NA`, listing an id twice, giving two ids one name or lacking an id used; a `diagonal` not one finite number (plan R47) | 12 |

The helpers take ids in a data frame, not kinship2 objects, and are written under R11 (section 3). Their exact
return shapes, and the errors of every new function in sections 4.3-4.5, are Claude's proposals, settled in each
phase's RED tests. Phase 11's were ruled before its RED (plan R40-R42, pedkindraw S14): the four give
`shrinkPedigree()`'s answer for their step, calling its copied internals. `familyCheck()`'s were ruled before its
RED (plan R43-R45, pedkindraw S15), and `ibdMatrix()`'s before its RED (plan R46-R48, pedkindraw S16).
`checkPedigree()`'s were ruled before its RED (plan R49-R51, pedkindraw S17; section 4.4), and `findUnrelated()`'s
before its RED (plan R52-R54, pedkindraw S18; section 4.4). `asPedFrame()`'s kinship2 methods were ruled before
their RED (plan R55-R57, pedkindraw S19; section 4.5), and its Pedixplorer method before its RED (plan R58-R59,
pedkindraw S20).

### 4.4 New exports, short checker and unrelated-set finder (R9)

| Interface | Input | Output | Error | Phase |
|---|---|---|---|---|
| `checkPedigree(ped)` | pedigree | data frame `check`, `id`, `detail` (character), one row per problem id, zero rows when clean; never repairs (R50) | stops only when `ped` is not a data frame or lacks `id`, `sire`, `dam`, naming the missing columns | 13 |
| `findUnrelated(ped, genotyped)` | pedigree, logical per row | character ids in byte order (C16): genotyped, kinship 0 between every two, no genotyped animal can be added, and no chosen animal can be traded for two; the same answer every time, whatever the row order; `character(0)` when none is genotyped (R53) | stops when `genotyped` is not logical, not one per row or has an `NA`; when `ped` is not a data frame or lacks `id`, `sire`, `dam`; and, naming the animals, when `checkPedigree()` reports `missingIds`, `duplicateIds`, `ownParent`, `cycle`, `rowlessParents` or `missingParentCodes` (R53) | 13 |
| `recodePedigree(ped, missingParentCodes = c("0", "NA", ""))` | pedigree; the values that mean an unknown parent, compared with `sire` and `dam` as text (`""` an empty or spaces-only value; `character(0)` none) | `ped` with each `sire` and `dam` value named in `missingParentCodes` set to `NA` unless it is the id of a row (each column's type kept), and its `sex`, when it has one, written `"M"`, `"F"`, `"H"` or `"U"` where spelled another way: `male`, `female`, `hermaphrodite`, `unknown` and their first letters in any case, spaces around ignored, and 1, 2, 3, 4 as `M`, `F`, `U`, `U`; a blank `NA`; any other value as written, for `checkPedigree()` to report; text, or a factor with its levels rewritten when it is one; nothing else changed (R114-R116) | stops when `ped` is not a data frame or lacks `id`, `sire`, `dam`, naming the missing columns, and when `missingParentCodes` is not a character vector without `NA` | G5 |
| `countOffspring(ped, ids = ped$id)` | pedigree; the animals to count, by default every row's id (an id need not have a row) | integer vector named by `ids` as text, in their order: each id's offspring, the animals naming it as sire or dam, each once (the length of `getOffspring(ped, id)`); 0 for an id with none, `NA` among them; an animal recorded as both sire and dam counted for both kinds; factor and number columns read as text (R117-R118) | stops when `ped` is not a data frame or lacks `id`, `sire`, `dam`, naming the missing columns, and when `ids` is not a vector | G6 |
| `getMatings(ped, matings = NULL)` | pedigree; `matings`, `NULL` or the declared matings `makePedigreeMatingLayout()` takes, a data frame of `sire` and `dam` (text or factor, other columns ignored) (G15b) | data frame `sire`, `dam` (character), `offspring` (integer): one row per sire and dam with at least one offspring recorded with both, in the order of its first offspring, `offspring` the number of animals with that sire and dam, each once; then each declared pair with no offspring together, in the order of `matings`, as written, `offspring` 0 (G15b); the matings the drawing's layout draws, in its order (R119; with `matings`, 112 of 112 typed and random cases, G15b); an offspring with one known parent makes none; a row of `matings` naming a pair with offspring together, in either column, adds nothing and gives no message (shared with the layout, so a result can be passed back), a pair named twice (either column) is listed once, the sexes are not checked, and a row naming an animal without a row of its own is left out with a message naming `getMatings()` (R141, Mark's S66 picks, G15b); zero rows, the three columns kept, when no animal has both parents known and no mating is declared (R117, R119) | stops when `ped` is not a data frame or lacks `id`, `sire`, `dam`, naming the missing columns; then, naming `getMatings()`, on a `matings` other than `NULL` or a data frame with `sire` and `dam`, `NA` in it, and the same id as sire and dam (G15b) | G6; `matings` G15b |
| `removeAnimals(ped, ids)` | pedigree; the animals to remove, compared with `id`, `sire` and `dam` as text (an id need not have a row; one found nowhere is ignored; `NA` among them removes the rows whose id is `NA`) | `ped` without the rows whose id is listed, and with each listed `sire` or `dam` set to `NA`, so no animal is left with a parent that has no row; an offspring of a removed animal keeps its other parent (kinship2's `pedigree.trim()` stops there, Pedixplorer's `subset(del_parents = "one")` clears it too); the other rows, in their order and with their row names, columns and column types unchanged (R120-R122) | stops when `ped` is not a data frame or lacks `id`, `sire`, `dam`, naming the missing columns, and when `ids` is not a vector | G7 |
| `getNearRelativePedigree(ped, probands, maxDist)` | pedigree; the probands, compared with `id` as text (an id with no row is ignored); `maxDist`, one finite number, 1 or more | `ped` with only the rows kept: each animal whose distance, `log2(1 / k)` for its largest kinship `k` with a proband, is at most `maxDist` (1 a proband, 2 a parent, offspring or full sibling, 3 a grandparent, half sibling, uncle or aunt, 4 a first cousin; from kinship, not steps), and each parent of those whose own offspring and its mates' offspring, counted once, number two or more; every other parent `NA` in its offspring's row (as `removeAnimals()`); the rows in their order with their row names, columns and column types; 0 rows when no proband has a row. The same animals as Pedixplorer's `useful_inds(max_dist = )` with the probands as its informative animals, 1,980 of 1,980 runs measured (R129-R130) | stops when `ped` is not a data frame or lacks `id`, `sire`, `dam`, naming the missing columns; when `probands` is not a vector; when `maxDist` is not one finite number of 1 or more; and, naming the animals, when `checkPedigree()` reports `missingIds`, `duplicateIds`, `ownParent`, `cycle`, `rowlessParents` or `missingParentCodes` | G11 |

`checkPedigree()`'s checks come from the comparison's measured case list (doc section 4): `duplicateIds`,
`ownParent`, `cycle`, `rowlessParents` (a parent id with no row), `missingParentCodes` (`"0"`, `""` or similar
used for an unknown parent), `maleDams`, `femaleSires`, `unknownSexParents`, `sireAndDam` (one id used as both).
Ruled before RED (plan R49-R51, pedkindraw S17): two checks were added, `missingIds` (an id `NA`, empty or spaces
only) first and `sexCodes` (a sex not `NA`, `M`, `F`, `H` or `U`) last, making eleven in that order; the codes are
`"0"`, `"NA"` and empty or spaces-only values with no row of their own; each check's exact rule, the row order (byte
order within a check, C16) and `detail` are R50's; without a `sex` column the four sex checks give no rows.
Legal here and not reported: one known parent, unknown sex of a non-parent, `H` (as a parent too), numeric ids. It reports and
stops there: kinship2 refuses, Pedixplorer silently changes a parent's sex, BGmisc offers repair; repair here
stays the user's step with `addParents()` and `correctParentSex()`. The copied computation functions do **not**
call it (their raw errors on a bad pedigree stay as copied, finding 9); calling it from them is later new work.

`findUnrelated()` must give sets as large as kinship2's and Pedixplorer's on the doc's three pedigrees (section
5.4: 4, 2 and 44), and finish 10,000 animals, where kinship2 took 6.5 s (section 7). Ruled before RED (plan
R52-R54, pedkindraw S18): two animals are related when they share an ancestor or one descends from the other,
found through their founder ancestors (equal to `kinship()` above 0 in every pair measured), not from a kinship
matrix; the pick takes the animal related to the fewest still in play, ties in byte order, then a swap pass trades
one chosen animal for two where it can (R53); sex is not read. Measured on a prototype: 4, 2 and 44, the largest
possible, and 0.7 s at 10,000 animals with 30% genotyped.

### 4.5 New exports, converters (R7)

| Interface | Input | Output | Error | Phase |
|---|---|---|---|---|
| `asPedFrame(x, ...)`, S3 generic, methods for kinship2's `pedigree` and `pedigreeList` (pedkindraw S19) and Pedixplorer's `Pedigree` (pedkindraw S20) | an object of one of those classes | list `ped` (data frame in the conventions above: for kinship2, R56's columns, for Pedixplorer, R58's; one row per animal in the object's order), `twinRelations` (data frame `id1`, `id2`, `code`, or `NULL` when the object has no twin pair), `hints` (the object's layout hints in `makePedigreeMatingLayout()`'s form, a list of `order`, numbers named by id, and `mate`, a data frame of `left`, `right`, `anchor`, each only when the object holds it, or `NULL`; mate rows the layout would refuse fixed, one message naming each change; R62, R73, R74, R76; a mate row naming a pair `matings` declares kept, R141, G15c) and `matings` (data frame `sire`, `dam` of the pairs kinship2's relation code 4, number or text, or Pedixplorer's `"Spouse"` rows declare mated, for `makePedigreeMatingLayout(matings = )` and `getMatings(matings = )`: every row as the object holds it, in its order, a pair with offspring together or named twice included; the male as sire when one of the two is male and the other not, else the female as dam when one is female and the other not, else the object's order, sorted by id for Pedixplorer; `NULL` when there is none; R141, Mark's S67 picks, G15c) | stops for any other class, naming it (a `Pedigree` that is not an S4 object included); for kinship2, when the object lacks a field it needs, naming the fields, and when a `pedigreeList`'s ids repeat across families, naming them (R56), and when its hints cannot be read as ids (not a list; an order not numbers or not one per animal; a `spouse` table not three columns of whole numbers, places 1 to the number of animals and an anchor 1, 2 or 0), saying what is wrong (R75); for Pedixplorer, when a column name would appear twice, naming it (R58); Pedixplorer's method stops when Pedixplorer is not installed, kinship2's does not need kinship2 (R55) | 14; `hints` 15c; `matings` G15c |

What each method reads is the comparison doc's section 11.2 table; its two test cases are required (an unknown
parent's index 0 must not shift later parents; Pedixplorer's all-`NA` `affection` column is not a condition).
kinship2 and Pedixplorer stay in `Suggests` (R7). kinship2's `pedigreeList` (several families) is accepted when no
id repeats across families and refused otherwise, naming the ids; ids are never renamed silently (Claude's
proposal). Ruled before RED (plan R55-R57, pedkindraw S19): Phase 14 takes two sessions, kinship2's methods first
and Pedixplorer's with its install next (R55: 47 more packages in renv, Bioconductor 3.23; without it `R CMD check`
stops at the dependencies). kinship2's object is a plain list read without kinship2. R56 gives the columns:
`id`, `sire`, `dam` (each parent by its own index, numbers written in full), `sex` (M, F, U; terminated is U),
`famid` for a `pedigreeList` (accepted when no id repeats), `affected` or `affected_<column name or number>` (0, 1,
`NA` as kinship2 holds them), `status` (1 `DECEASED`, 0 `ALIVE`); twins from relation codes 1-3, spouses left out.
Measured on a prototype: a data frame through `kinship2::pedigree()` and back identical in 372 of 372 cases (9
fixtures in 8 variants, 300 seeded random pedigrees), all 372 differing with the index-0 defect planted;
kinship2's `sample.ped` and `minnbreast` (28,081 animals, 0.022 s) converted whole as family lists.
Pedixplorer's method was ruled before its RED (plan R58-R59, pedkindraw S20), after Pedixplorer 1.8.0's install
(Bioconductor 3.23, `c43b36a`). R58 gives the columns: `id`, `sire`, `dam` as the object holds them (with families
`<famid>_<id>`, never refused), `sex` (M, F, U), `famid` when any animal has one, a condition column for each
condition of `fill(x)` with a known value (`affected` for Pedixplorer's default `affection`, `affected_<name>`
otherwise; 0, 1, `NA`), `status` (`DECEASED`, `ALIVE`, `NA`; none when all unknown), each of Pedixplorer's fields
that holds more than its filled-in value, then the object's extra columns less Pedixplorer's own; twins from
`rel(x)`, spouses left out. Measured on a prototype: 108 fixture cases and 300 seeded random pedigrees through
`Pedixplorer::Pedigree()` and back identical, all 136 built without a condition differing with the all-`NA`
defect planted; 100,000 animals converted in 0.005 s.
The third element, `hints` (plan Phase 15c, R62 and R73), was ruled before its RED (plan R74-R76, pedkindraw
S24). kinship2's `x$hints` (`order`, one number per animal in the object's order; `spouse`, rows of two places and
an anchor 1, 2, 0) and Pedixplorer's `horder()` and `spouse()` become `order` (named by id; an `NA` leaves that
animal unnumbered) and `mate` (ids, `"left"`, `"right"`, `"either"`). Mate rows `makePedigreeMatingLayout()`
would refuse are fixed, one message naming each change (R74): a pair with no offspring together left out, a pair
named before left out (the first row kept, as kinship2 keeps it), an anchor on the partner of the earlier
generation set to `"either"`. kinship2 hints that cannot be read as ids stop (R75); a `pedigreeList`'s hints are
read as a `pedigree`'s (R76). Measured on a prototype: kinship2's `autohint()` returned on 143 of 212 pedigrees
and 40 of those held rows the layout refuses; Pedixplorer's `auto_hint()` on 119, 50 of them; with the fixes all
262 converted and the 231 of 600 animals or fewer drew, every hinted mating on its hinted side (1,060 and 898).

### 4.6 Not in this contract

Layout hints (R3) are Phase 15. Its design (pedkindraw S21, `docs/planning/layout-hints-design.md`, plan R60-R63)
adds no export: `makePedigreeMatingLayout()` gains `hints = NULL` (a list of `order`, a numeric vector named by id,
and `spouse`, a data frame of `left`, `right`, `anchor`; R61, the element renamed `mate` in 15b by Mark's pick), and
`asPedFrame()` a third element, `hints` (R62). Their rows in sections 4.1 and 4.5 change when sessions 15a-15c build
them (R63): 4.1's `order` in 15a (pedkindraw S22), its `mate` in 15b (pedkindraw S23), 4.5 in 15c (pedkindraw S24). Nothing else from nprcgenekeepr is
exported.

### 4.7 New export, a ready-made app (G17; R148-R152)

| Interface | Input | Output | Error | Phase |
|---|---|---|---|---|
| `runPedigreeApp(ped = NULL, port = NULL, launch.browser = interactive())` (pedkindraw S74) | `ped`, `NULL` or a data frame with the columns `id`, `sire`, `dam` and `sex` and at least one row, its other columns kept, opened in the app as if read from a file; `port`, `NULL` (a free port chosen by shiny) or one whole number from 1 to 65535; `launch.browser`, `TRUE` or `FALSE` | what `shiny::runApp()` returns when the app is closed, invisibly; the call waits until then. The app (G17a): a CSV or text file read as text (empty cells `NA`), its values separated by commas, tabs or semicolons, the one that splits the first line into the most columns (S97, R169), the sample pedigree (`inst/extdata/obfuscated_rhesus_mhc_ped.csv`, 375 animals) or `ped`; the id, sire, dam and sex columns recognised by name (R149: ignoring case, spaces, dots and underscores, id from id, ego, egoid or indid; sire from sire, sireid, father, fatherid or dadid; dam from dam, damid, mother, motherid or momid; sex from sex or gender) and chosen by the user; the sex codes m, f, h, u in any case, male, female, hermaphrodite, unknown, 1 and 2 read as M, F, H and U and said; `gen` added by `findGeneration()`; everyone drawn by `makePedigreeMatingLayout()` and `drawPedigreeDiagram()`, their warnings and messages shown on the page; `checkPedigree()`'s problems on a Checks tab and the animals on an Animals tab. The page says when a file cannot be read, has fewer than four columns or no animals, a column is not chosen or chosen twice, or the pedigree cannot be drawn. G17b (pedkindraw S75, R150): the animals drawn are chosen: everyone, one family (`findPedigreeNumber()`; the families of two or more animals, largest first), focal animals with their ancestors and descendants (`trimPedigree()`, `getDescendantPedigree()`; each other parent of theirs added, its parents `NA`), or focal animals' near relatives (`getNearRelativePedigree()`, 3 by default); focal animals typed or clicked (a repeat node is its animal, a mating dot or routing point nothing; the click replaces them); over 1,000 animals chosen, the app asks before drawing ("Draw anyway"); a sire or dam with no row added by `addParents()` and named; the Animals tab shows the animals chosen, the Checks tab the file as read. G17c (pedkindraw S76, R151): what is drawn: up to four conditions chosen from the file's columns (guessed from names beginning "affected" in any case; renamed `affected...` so the layout draws and labels them "Affected (its name)"), a column of numbers drawn once it has a cut-off (`conditionThresholds`, a comparison and a number); the marks found by name ignoring case, spaces, dots and underscores (genotyped or avail, carrier, proband, consultand, evaluated, fertility, miscarriage, status or deceased, name) and listed; a condition or yes-or-no mark read with the common words (TRUE, T, yes, Y, 1; FALSE, F, no, N, 0; any case; a column of numbers as numbers), deceased from DECEASED, deceased, dead, died, D and the yes-words, living from alive, A, shipped, sold, sale, S, unknown, U, the no-words and an empty cell (S97, R169: nprcgenekeepr's status words without its numbers), a column with any other value left out and named; lines rectilinear or direct (`edgeStyle` to both functions); a twins file (`id1`, `id2`, `code` found ignoring case; codes as Pedixplorer reads them, 1-3 for MZ, DZ, UZ) checked by `checkTwinRelations()` against the whole pedigree, its problem shown and the pedigree drawn without twins, only the pairs both of whose animals are drawn passed as `twinRelations`; the sample opens with its twins file (`inst/extdata/obfuscated_rhesus_mhc_twin_relations.csv`, 3 pairs). G17d (pedkindraw S77, R152): what is saved: above the drawing, once one is shown, the buttons SVG, PDF and PNG, each `savePedigreeDiagram()` of the widget shown at that function's own page (10 inches wide, the drawing's height, a PNG at 300 dpi), in a file named `pedigree.svg`, `pedigree.pdf` or `pedigree.png`; without the chromote package, or when `chromote::find_chrome()` names no file or command on the path, no picture download is defined, so the buttons are greyed, and a sentence names what is missing (chromote and `install.packages("chromote")`, or Google Chrome or Chromium and `CHROMOTE_CHROME`), looked for once when the app is made; on the Animals tab, once animals are chosen (a view waiting for "Draw anyway" too), "Save these animals as a CSV file": the rows that tab shows, every column of the file (the four renamed `id`, `sire`, `dam` and `sex`, sex read; `recordStatus` when a parent was added), `utils::write.csv(row.names = FALSE, na = "")`, named `pedigree.csv`, which the app opens again to the same drawing | stops when shiny is not installed (naming it and `install.packages("shiny")`), `ped` is not a data frame, lacks one of the four columns (naming each) or has no rows, `port` is not `NULL` or one whole number from 1 to 65535, `launch.browser` is not `TRUE` or `FALSE` | G17a, G17b, G17c, G17d |

Its page and server are internal (R148: one exported function, so they can change). G17c-G17d add what the plan's
section 7 names (`docs/planning/pedigree-app-plan.md`): what is drawn, saving.

---

## 5. Dependencies

| Component | Depends on | Depended on by | Note |
|---|---|---|---|
| Pedigree basics (Phase 6) | `data.table` (only `addIdRecords()`, Phase 6b) | everything | `data.table` adds 1 package; kept so the copied functions return what nprcgenekeepr's do (a later replacement is a recorded divergence) |
| Kinship and twins (Phase 7) | `Matrix`, `methods` (`kinship()`), `stats` (`checkTwinRelations()`) | layout, `findUnrelated()` | Matrix is in `Imports` and no import names it, so it loads when first needed (plan R186, pedkindraw S124) |
| Layout engine (Phase 8) | `quadprog`, `Matrix`, `utils` | renderer | `quadprog::solve.QP.compact()` and `utils::head()`, both arrived pedkindraw S9; Matrix through `kinship()` |
| Renderer (Phase 9) | `visNetwork` | users | `chromote` in Suggests for browser tests |
| Converters (Phase 14) | kinship2, Pedixplorer (Suggests) | users | |
| App (G17) | `shiny` (Suggests), the renderer | users | `callr` in Suggests for the tests that start the app in a second process |

**Imports:** `data.table`, `Matrix`, `quadprog`, `visNetwork`, `stats`, `utils`, `grDevices`: 32 packages to install, measured
this session. Each is added by the phase that first needs it; `stats` and `utils` only once a copied function uses
them, and none of Phase 6's does (pedkindraw S2-S3; an unused import is a check NOTE). Phase 7 (pedkindraw S8) added
`Matrix`, `stats` (`checkTwinRelations()` calls `stats::setNames()`) and `methods`, which this list did not name
(`kinship()` calls `methods::new()`; base R, nothing to install). Phase 8 (pedkindraw S9) added `quadprog` (already
installed as kinship2's dependency) and `utils` (`utils::head()` in the layout). Phase G4 (pedkindraw S45, R112) added
`grDevices` (`.checkConditionColors()` calls `grDevices::col2rgb()` and `grDevices::rgb()`; base R, nothing to
install). **Suggests:** kinship2 (also the fidelity tests;
arrived in Phase 7, plan R28), Pedixplorer, `testthat`, `mockery` (the copied tests' stand-ins, Phase 6), `withr`
(the copied C11 test's `with_seed()`, Phase 7, R28), `chromote`, and what the vignettes need: `knitr` and `rmarkdown`,
with `VignetteBuilder: knitr` (Phase 16b, pedkindraw S27; both were in renv's lock already), and `shiny` and `callr` (G17a,
pedkindraw S74, R148: the app, and its browser tests' second process; both were in renv's lock already, as Pedixplorer's
dependencies; shiny adds 11 packages to the 32, plan section 3.1 of `docs/planning/pedigree-app-plan.md`), and `pkgload`
(G17a: that second process loads pedkindraw from source with `pkgload::load_all()` when the tests run from source;
`R CMD check --as-cran` warns on a `pkgload::` call in `tests/` not declared; in renv's lock already, and installed
wherever testthat is, which imports it), and `ps` (pedkindraw S91: `savePedigreeDiagram()`'s `.closeChrome()` lists the
browser's child processes and ends those its close leaves running; in renv's lock already, and installed wherever
chromote is, through processx). No circular
dependencies: each phase's slice uses only earlier slices.

---

## 6. Versioning

`0.x` until the first CRAN release. Before it, exports and arguments may change; the last session before Phase 17
reviews the names (section 4's argument mismatch, `addIdRecords()`) and records any change as a divergence. After
it, an export or argument is removed only after one release with a `.Deprecated()` warning.

**pedkindraw S32 (plan R84):** the review is Phase 17b of pedkindraw's `docs/planning/cran-submission-plan.md`,
inside Phase 17, before the release (17c makes any change, test-first). That plan's section 2.4 lists the argument
names, the argument order, `addIdRecords()` and the export names shared with nprcgenekeepr, kinship2 and
Pedixplorer, with the call sites of each.

**pedkindraw S34 (Phase 17b, plan R87-R93):** the review's rulings. Changed (17c1-17c3, test-first, each a
`DIVERGENCE.md` row): `kinship()`'s parents are `sire` and `dam` (R87); `getParents(ped, ids)`, `getOffspring(ped,
ids)`, `getIdsWithOneParent(ped)`, `addBackSecondParents(trimmedPed, ped)` (R88); `getProbandPedigree(ped,
probands)`, `getDescendantPedigree(ped, probands)`, `trimPedigree(ped, probands, ...)`, `hasBothParents(ped, id)`
(R89); `kinship()` stops on a `pdepth` that puts a known parent at or after its offspring (R92). Kept:
`addIdRecords()` internal (R90); every export name, the 22 shared with nprcgenekeepr, the 6 with kinship2 and the 1
with Pedixplorer included, with a note in `kinship()`'s help and the README on the kinship2 and Pedixplorer names
(R91). After the first CRAN release, the deprecation rule above governs any further change.

**pedkindraw S96 (Phase 17m, plan R168, D8):** the first CRAN release is 1.0.0, which ends the 0.x; the
deprecation rule above governs from it. After acceptance the development version is 1.0.0.9000 (cran plan Phase
17q).

---

## 7. Performance budget (this Mac: Apple M2 Max, 96 GiB, R 4.6.2; comparison doc sections 7 and 9)

| Operation | Measured, nprcgenekeepr's code | Next size failed on | Target for pedkindraw | pedkindraw, measured (pedkindraw's `vignette("speed")`) |
|---|---|---|---|---|
| Kinship, autosomal, dense | 30,000 animals 29.2 s, process peak 12.96 GiB | memory at 100,000 | the same or better (the rewrite included) | 30,000 animals 28.1 s, process peak 10.43 GiB; memory at 100,000 (kinship2 in the same record: 29.3 s, 15.67 GiB) |
| Kinship, X chromosome | 30,000 animals 23.6 s | memory at 100,000 | the same or better | 30,000 animals 23.5 s, process peak 11.34 GiB; memory at 100,000 (kinship2: 24 s, 17.27 GiB) |
| Generation depth | 100,000 animals 0.101 s | -- | the same | 100,000 animals 0.108 s |
| Family numbers | 100,000 animals 12.9 s (close to the square of the size) | -- | the same at copy; a faster version is new work under the drift rule | 100,000 animals 12.4 s (kinship2 0.609 s, Pedixplorer 0.644 s) |
| Shrink to 16 bits | 1,000 animals 21.0 s; the copied rewrite (nprcgenekeepr S1141, `d280dc8e8`, 2026-11-09): 1,000 animals 3.69 s, 3,000 in 92.0 s | past 120 s at 3,000 (the rewrite: 10,000 not run) | the same or better (rewrite) | 1,000 animals 3.53 s, 3,000 89.5 s; time at 10,000 (kinship2 time at 3,000, Pedixplorer at 1,000) |
| Unrelated set | none (kinship2 10,000 in 6.5 s) | -- | 10,000 animals | 10,000 animals 0.606 s, 100,000 33.9 s (kinship2 10,000 in 6.68 s, time at 30,000) |
| Drawing, layout plus browser | 1,000 animals 16.3 s (15.5 s in R) | past 120 s at 2,000 | the same; **pedkindraw, measured (S75, `docs/planning/pedigree-app-plan.md` section 12.1, this Mac, November 2026; R152):** `findGeneration()`, `makePedigreeMatingLayout()` and `drawPedigreeDiagram()` in R on pedigrees taken from nprcgenekeepr's `examplePedigree`: 501 animals 2.0 s, 1,001 9.1 s, 1,500 23.5 s, 2,000 50.5 s; Chrome adds under a second; two other pedigrees of about 1,000 (the ancestors of the last three generations only) 16.7 s and 19.1 s. The app asks before drawing more than 1,000 (R150) | 1,000 animals 16 s (15.5 s in R, 0.45 s in Chrome), time at 2,000; direct lines 2,000 in 106 s, time at 3,000; readable up to 1,000 zoomed in (R158) |

**The last column** (pedkindraw S86, Phase 17i2, R160): pedkindraw's own installed code on the study's synthetic colonies (the same files, byte for byte), from pedkindraw's two records: the computations of 2026-11-23 (pedkindraw `7f13d98`) and the drawings of 2026-11-24 (`70d5021`), on this Mac. Each figure is the median of 3 measured runs as pedkindraw's `vignette("speed")` gives it, kinship2's and Pedixplorer's from the same record where they are named; "time" is past 120 s, "memory" past 32 GB. The second column is the study's record of nprcgenekeepr's code, made at another time, so the two columns are not compared (pedkindraw's `docs/planning/pedkindraw-timing-plan.md`, dragon 5).

---

## 8. Failure modes

| Where | What happens | Contract |
|---|---|---|
| A bad pedigree into a computation function | raw R errors or NA generations with a warning (finding 9) | unchanged at copy; `checkPedigree()` names the problem first |
| Dense kinship of many animals | 8 n^2 bytes; past about 30,000 animals on 32 GB, R runs out of memory | documented in `kinship()`'s help; no silent switch to another method |
| Drawing past about 1,000 animals | nprcgenekeepr's code before G1-G16: past 120 s at 2,000; pedkindraw's, measured in S75: 9.1 s at 1,001 and 50.5 s at 2,000 in R (section 7); Mark judged nprcgenekeepr's drawing readable up to 1,000 zoomed in, the largest size drawn (finding 28); on the study's synthetic colonies (pedkindraw S84, 17h4): 16 s at 1,000 and past 120 s at 2,000, 106 s at 2,000 with direct lines, and Mark judged pedkindraw's own drawing readable up to 1,000 zoomed in (R158) | `drawPedigreeDiagram()` has no cap (nprcgenekeepr's app caps at 750); its help states the measured limit, in its section "How large a drawing can be", and names pedkindraw's `vignette("speed")` (pedkindraw S86, 17i2, R159-R160); `runPedigreeApp()` asks before drawing more than 1,000 (R150) |
| kinship2 or Pedixplorer missing | a converter cannot read the object | `asPedFrame()` stops naming the package to install |
| The two copies drift | a fix lands in one repository only | plan section 5: mirror it or record it in `DIVERGENCE.md` |
| The rewrite (R11) differs from nprcgenekeepr | a result that is no longer identical | the phase is not DONE until results are identical; a deliberate difference needs Mark's ruling and a `DIVERGENCE.md` row |

---

## 9. What this changes in the plan

| Phase | Before | After this contract (and C2) |
|---|---|---|
| 5 | `DESCRIPTION`, `LICENSE` | Starts with Mark's ruling on the License line (R11 leaves it open; the empty package needs one). Ruled S1149: MIT (plan R14). |
| 7 | copy `kinship.R`, `mzTwinGroups.R`, `checkTwinRelations.R`, readers if kept | copy `checkTwinRelations.R` and nprcgenekeepr's clean-room `kinship.R` and `mzTwinGroups.R` (C2); no readers (R13). |
| 8 | copy the layout engine | copy it, with nprcgenekeepr's clean-room `.solveJointQP()` and mate-pair step (C2; section 10 item 2) |
| 10 | copy `shrinkPedigree.R` | copy nprcgenekeepr's clean-room `shrinkPedigree.R` (C2) |
| 11 | export the shrink helpers and `bitSize` | export the rewrite's helpers (section 4.3) |
| 12 | port `familycheck`, `ibdMatrix` | write `familyCheck()` and `ibdMatrix()` from their documented behaviour (R11) |
| 13, 14 | sized at Phase 1, specified here | section 4.4, 4.5 |
| 17 | the linux-arm64 read item if the readers came | not needed (R13) |

---

## 10. Open items

1. **License** (R11): ruled S1149, plan R14: MIT, as nprcgenekeepr (`License: MIT + file LICENSE`, copyright holder
   R. Mark Sharp). The rewrite existed (S1140, plan C2), so neither fallback was needed.
2. **R11's reach into the layout engine**: `.solveJointQP()` terms 1-2 and `comparePedigreeStructure()`'s mate-pair
   step are re-expressed from kinship2 (section 3). Closed by C2 (S1130): both were rewritten by nprcgenekeepr's
   clean-room process (its batches D and A, integrated S1139 and S1134), and Phase 8 copies them (the plan says so
   under its rulings table).
3. **nprcgenekeepr's own license**: it ships the same code (section 3) under MIT. Separate work, recorded as its
   own `BACKLOG.md` item (Mark's ruling, S1128); nothing here changes it.
4. **Argument names** (section 6): reviewed before the first CRAN release. Ruled pedkindraw S34 (plan R87-R93);
   the changes are Phases 17c1-17c3, made in pedkindraw S35-S37.
5. **`findPedigreeNumber()`'s speed** (section 7): new work after the copy.
6. **`data.table`** (section 5): kept; replacing it is a recorded divergence if ever wanted.
