# pedkindraw and pedtools compared: features, memory footprint, speed (2026-12)

**Date:** 2026-12-04, section 5 2026-12-05 · **Session:** pedkindraw S112, section 5 S114 · **Asked by:** Mark, after
S112's Orient: "Compare pedkindraw to R package pedtools. Look at features, memory footprint, and speed." Mark chose the
outline below, that the timed runs wait until nprcgenekeepr's own timing trial (another session, on this Mac) has
finished, and that drawing is timed (the layout and a PNG file).
**Type:** a dated research record. It says what was measured and decides nothing.

**Versions:** pedkindraw 1.0.0, installed from the tarball submitted to CRAN (`pedkindraw_1.0.0.tar.gz`, SHA-256
`6ffc8b9b…2fd464c9`) into a scratch library with `R CMD INSTALL`, so byte-compiled as CRAN installs it; its
dependencies from this project's renv library. pedtools 2.12.0 (published on CRAN 2026-11-05) and ribd 1.7.2
(2026-08-03), with their dependencies, installed from CRAN (`https://cloud.r-project.org`, macOS binaries) into a
scratch library of their own, outside renv and the project's lock. R 4.6.2.

**Why ribd:** pedtools has no kinship function. Its companion package ribd (same author, Magnus Dehli Vigeland; both
in the "pedsuite" family of packages) computes kinship, inbreeding and other relatedness coefficients from pedtools'
`ped` objects. Wherever a row below needs kinship, the pedtools column means ribd, and says so.

**Surface:** this Mac only (Apple M2 Max, 12 cores, 96 GiB, macOS 27.2). The answers in section 6 do not depend on
the machine. The install sizes in section 4 depend on the platform's builds (macOS arm64). The memory and seconds of
section 4.2 were read at a load average of about 25-37 (see section 2.3). The seconds of section 5 were read with
54-87% of the CPU idle as each run started, other work going on beside them; they depend on this machine and its
state at the time (section 5.4).

**How to rerun:** the scripts are in `tools/pedtoolsComparison/` (not in the package's tarball). Each takes `PKD_LIB`
(a library holding pedkindraw installed from the tarball) and `PT_LIB` (a library holding pedtools and ribd from CRAN):

| Script | What it does | Section |
|---|---|---|
| `ptCases.R` | the 24 timed cases: 11 computations and 2 drawing steps, each in both packages, and pedkindraw's sparse kinship | 5, 6 |
| `ptAgreement.R` | runs both calls of each pair on one pedigree and compares the answers | 6 |
| `ptFootprint.R`, `ptLoadOne.R` | install size, dependencies, memory after loading, objects' sizes | 4 |
| `ptTimeOne.R`, `ptRunTiming.R` | one timed run in a fresh process; the runner (warm-up and 3 runs per size) | 5 |

They are research scripts, like `tools/gapCases.R`: they have no tests of their own. Section 6 is what checks that
each pair of timed calls answers the same question. The outputs behind sections 4, 5 and 6 are beside this
document: `pedkindraw-pedtools-comparison-2026-12-footprint.txt`, the two `-speed-` files (section 5) and
`pedkindraw-pedtools-comparison-2026-12-agreement.txt` (the two libraries' paths written as `$PKD_LIB` and
`$PT_LIB`).

---

## 1. The answer in brief

- **They aim at different work.** pedtools is "a comprehensive collection of tools for creating, manipulating and
  visualising pedigrees and genetic marker data" and "the hub of the 'pedsuite'" (its DESCRIPTION), built for
  forensic and medical genetics: marker data, ready-made pedigree shapes, loops, and (through ribd) a wide range of
  relatedness coefficients. pedkindraw is built for animal-colony records: kinship over thousands of animals, trimming
  and shrinking a pedigree, a checker, and an interactive drawing.
- **Where both compute the same thing, they give the same answer.** 48 of 48 comparisons on four pedigrees (375 to
  3,000 animals) agree: kinship, X-chromosome kinship and inbreeding to a largest difference of 0, and generation
  depth, family trees, founders, ancestors, descendants and offspring id for id (section 6). The one difference is
  by design: removing a parent keeps the other parent's link in pedkindraw and makes the offspring founders in
  pedtools.
- **pedkindraw takes colony records as they come; pedtools does not.** `pedtools::ped()` stops on an animal with one
  known parent ("Individual b has exactly 1 parent; this is not allowed") and on a parent with no row of its own;
  pedkindraw accepts both (section 3.1).
- **Install against load.** pedkindraw installs heavier: 82.0 MiB with its 32 hard dependencies, against 26.0 MiB
  for pedtools and ribd with their 13; most of pedkindraw's is its drawing stack (visNetwork, htmlwidgets,
  rmarkdown, bslib, sass). Loading it is lighter: +102.7 MiB of resident memory and 5 namespaces, against +157.5 MiB
  and 16 namespaces for ribd (which loads pedtools). pedkindraw's picture files also need chromote and a Chrome
  (Suggests); pedtools draws on any R graphics device (sections 3.5, 4).
- **A pedigree in memory is about the same size in both** (pedtools' within 19% of pedkindraw's from 1,000 to
  100,000 animals); a kinship matrix is a dense 8 N^2 bytes in both. pedkindraw's sparse kinship is smaller only when
  many pairs are unrelated: in these colonies, at 10,000 animals, 70% of the matrix's cells are nonzero and the sparse
  matrix (807 MiB) is larger than the dense one (763 MiB) (section 4.3).
- **Speed: about the same up to 3,000 animals; above that ribd's kinship is faster and pedkindraw's holds less
  memory** (section 5, one run on this Mac). Every computation both packages have took at most a third of a second at
  3,000 animals. At 30,000, ribd's dense kinship took 21.8 s against pedkindraw's 46.9 s, holding 23,092 MiB of heap
  against 9,926; neither fits 100,000 animals in 32 GB. pedkindraw's kinship time also moved more between
  measurements (2.75-4.55 s at 10,000 animals, against ribd's 2.05-2.46). pedtools finds family trees 4.1 times as
  fast at 100,000 animals (3.66 against 15.2 s) and draws faster: a PNG of 979 animals in 15.9 s against 23.1;
  neither laid out 1,964 animals within 120 s. Every other shared computation took at most 0.148 s at 100,000.

## 2. What was compared, and how

### 2.1 The pedigrees

The speed vignette's pedigrees (`tools/timing/data`, made by `tools/timing/generateColonyPedigree.R` and checked by
md5 against nprcgenekeepr's study): synthetic colonies of 300, 1,000, 2,000, 3,000, 10,000, 30,000 and 100,000
animals, and `rhesus375`, the 375-animal obfuscated rhesus pedigree that ships with pedkindraw
(`inst/extdata/obfuscated_rhesus_mhc_ped.csv`). None of them has an animal with one known parent or a parent with
no row, so every one goes into pedtools unchanged (sex `M` as 1, `F` as 2). Each is several family trees: 5 in
rhesus375, 11 at 300 animals, 22 at 1,000, 49 at 3,000, 197 at 10,000, 670 at 30,000 and 1,981 at 100,000, so
`pedtools::ped()` returns each as a `pedList`, one `ped` per family tree, and every pedtools call below is given
that `pedList`, as a user who calls `ped()` gets it.

### 2.2 Terms

| Term | Meaning here |
|---|---|
| family tree | the animals joined to one another through parent-offspring links (a connected component). pedkindraw numbers them with `findPedigreeNumber()`; pedtools splits a pedigree into them |
| generation depth | pedkindraw's `findGeneration()`: 0 for an animal with neither parent known, and each animal's number greater than its parents' (its help page). pedtools' `generations(x, "depth")`: "the length of the longest chain up to a founder", 1 for a founder. The two differ by exactly 1 on every animal compared (section 6) |
| probands | five animals with a known sire, sampled with seed 7, as the speed vignette's cases sample them (`ptProbands()`) |
| hard dependency | a package named under Depends, Imports or LinkingTo, followed down to the end, base packages (those every R has, such as `stats`) left out. Matrix and lattice are counted, though they also ship with R as recommended packages |
| installed size | `du -sk -L` of the package's installed folder, in KiB (1,024 bytes) |
| resident memory | the memory the operating system holds for an R process (`ps -o rss`), in MiB |
| object size | `utils::object.size()`: R's estimate of the memory an object holds, in MiB |

### 2.3 How each figure was taken

- **Answers (section 6):** one R process loads pedkindraw from its scratch library and pedtools and ribd from
  theirs, runs both calls of each pair and compares the results (`ptAgreement.R`).
- **Install (section 4.1):** the dependency tree from CRAN's package index of 2026-12-04 (pedkindraw's from its own
  `DESCRIPTION`), each package's folder found in the libraries above and measured with `du -L` (renv's library holds
  links into renv's cache, which `du` without `-L` counts as 0). pedkindraw's dependencies are the versions in renv's
  lock (CRAN as of 2026-10-31); pedtools' are CRAN's current ones.
- **Load (section 4.2):** a fresh Rscript, with no renv and only the package's library, reads its resident memory and
  its loaded namespaces, calls `loadNamespace()`, and reads them again; five processes per package, the median kept.
  Taken at 16:30-16:31 CST, load average 37.6 falling to 25.
- **Objects (section 4.3):** in one process, the pedigree as each package holds it, and pedkindraw's sparse kinship
  matrix up to 10,000 animals (at 30,000 its computation peaks near 21 GB of resident memory: the speed vignette's
  `tools/timing/results/timing.csv`).

## 3. Features

Each row says what each package does, read from its help pages and, where marked, tried on a typed input. "—" means
the package has no function for it.

### 3.1 Input and checks

| | pedkindraw 1.0.0 | pedtools 2.12.0 |
|---|---|---|
| The pedigree | a data frame: `id`, `sire`, `dam` (`NA` unknown), `sex` (`M`, `F`, `H`, `U`); other columns kept and read by name (`affected...`, `genotyped`, `status`, ...) | a `ped` object built by `ped()`, `as.ped()` or `readPed()`; sex 1 male, 2 female, 0 unknown |
| One known parent | accepted everywhere; not reported by `checkPedigree()` ("legal here") | refused: `ped()` stops, "Individual b has exactly 1 parent; this is not allowed" (tried) |
| A parent with no row | accepted; `checkPedigree()` reports it, `addParents()` adds a row | `ped()` stops ("`fid` entry does not appear in `id` vector"); `as.ped(..., addMissingFounders = TRUE)` and `readPed()` can add a founder for it (tried) |
| Several family trees | one data frame; `findPedigreeNumber()` numbers them | split into a `pedList`, one `ped` each |
| Hermaphrodite | sex `H` | — (sex 0, unknown) |
| Selfing (one parent as sire and dam) | reported as a problem (`checkPedigree()`'s `sireAndDam`) | allowed, with sex 0 (`hasSelfing()`, `selfingPed()`) |
| A cycle (an animal its own ancestor) | reported by `checkPedigree()` (`cycle`); `findGeneration()` gives `NA` and warns | refused by `ped()`, naming the animals (tried) |
| A checker | `checkPedigree()`: 11 checks in one table (missing and repeated ids, own parent, cycle, rowless parents, unknown-parent codes, male dams, female sires, parents of unknown sex, one id as sire and dam, sex codes); `familyCheck()`, `checkTwinRelations()`; `correctParentSex()`, `recodePedigree()` mend what they can | `validatePed()`, run by `ped()`: a malformed pedigree stops `ped()` with a message naming the animals (tried: one parent, a cycle); `mendelianCheck()` for genotypes |

### 3.2 Relatives and structure

| | pedkindraw | pedtools |
|---|---|---|
| Parents, offspring | `getParents()`, `getOffspring()`, `countOffspring()`, `getMatings()` | `parents()`, `father()`, `mother()`, `children()`, `nChildren()`, `spouses()`, `siblings()`, `grandparents()`, `piblings()`, `niblings()`, `subnucs()` |
| Ancestors, descendants | `trimPedigree()` and `getProbandPedigree()` (probands and their ancestors), `getDescendantPedigree()`, `getNearRelativePedigree()`; each returns the pedigree's rows | `ancestors()`, `descendants()`, `commonAncestors()`, `commonDescendants()`, `descentPaths()`; each returns ids |
| Founders | `getFounders()`, `isFounder()` | `founders()`, `nonfounders()`, `leaves()` |
| Family trees | `findPedigreeNumber()` | `connectedComponents()`, `getComponent()` |
| Generations | `findGeneration()`, with `alignMates = TRUE` to put mates in one generation | `generations()`: the count, each animal's depth, or the numbering of its plot |
| Loops | — (kinship needs no loop breaking) | `inbreedingLoops()`, `breakLoops()`, `tieLoops()`, `findLoopBreakers()` |
| Twins | `twinRelations` (MZ, DZ, unknown) for kinship and the drawing | the plot's `twins` argument, passed to kinship2's layout; `ribd::kinship()` has no twin argument |

### 3.3 Kinship and relatedness

| | pedkindraw | pedtools (ribd) |
|---|---|---|
| Kinship matrix | `kinship()`: dense, or sparse (`sparse = TRUE`, a Matrix `dgCMatrix`) | `ribd::kinship()`: dense; takes a `pedList` |
| X-chromosome kinship | `kinship(..., chrtype = "x")` | `ribd::kinship(..., Xchrom = TRUE)` |
| MZ twins in kinship | `kinship(..., twinRelations =)` sets an MZ pair's kinship to their self-kinship | — (`ribd::kinship()` has no twin argument) |
| Inbreeding coefficients | from the kinship diagonal (2 x diagonal - 1); no function of its own | `ribd::inbreeding()`, autosomal and X; inbred founders allowed (`founderInbreeding()`) |
| Other coefficients | `ibdMatrix()`: an IBD matrix built from pairs of ids and their values, as kinship2's | ribd: kappa (IBD) and identity coefficients, X-linked ones, generalised, multi-person and two-locus coefficients, degree of relationship (`kin2deg()`), IBD triangle plots |

### 3.4 Trimming, shrinking, unrelated sets

| | pedkindraw | pedtools |
|---|---|---|
| Remove animals | `removeAnimals()` (keeps the other parent's link), `removeUnknownAnimals()`, `removeUninformativeFounders()`, `addBackSecondParents()` | `removeIndividuals()` (with their descendants, ancestors, or exactly; "exactly" makes the offspring of a removed parent founders), `subset()`, `branch()` |
| Trim uninformative animals | `trimPedigree(removeUninformative = TRUE)`, `findUnavailable()`, `findAvailNonInform()` | `trim()`: leaves named uninformative removed until none are left |
| Shrink to a bit size | `shrinkPedigree()`, `bitSize()`, `findAvailAffected()` (kinship2's `pedigree.shrink()` family) | — |
| Unrelated animals | `findUnrelated()`: a large set of genotyped animals no two of them related | `unrelated(x, id)`: the members unrelated to one animal |

### 3.5 Drawing and interactivity

| | pedkindraw | pedtools |
|---|---|---|
| Layout | its own mating layout (`makePedigreeMatingLayout()`), with hints, symbol and text sizes, spacing | kinship2's `align.pedigree()` (pedtools imports kinship2 for it), with hints and spouse order |
| On screen | an interactive visNetwork widget: zoom, a hover highlight reaching a set number of steps from the animal under the pointer, a click callback, a legend | a static base-graphics plot; `plotPedList()` puts several side by side |
| Marks | up to 4 affected conditions as sections of each symbol, unknown status in gray, genotyped (thick outline), carrier dot, proband and consultand arrows, evaluated `*`, fertility marks, miscarriage, deceased, twins | affected fill, hatching, carrier dot, deceased, star, proband arrow, miscarriage, twins, colours, fills and line types per animal, genotypes written under each symbol, free text around or inside it, founders' inbreeding |
| To a file | `savePedigreeDiagram()`: SVG, PDF or PNG, drawn by a headless Chrome (needs chromote, a Suggests, and Chrome) | any R graphics device (`pdf()`, `png()`, `svg()`), nothing more to install |
| An app | `runPedigreeApp()`: a Shiny app that draws a pedigree from a file, no code (needs shiny, a Suggests) | none in pedtools; the separate online app QuickPed is built on it (its DESCRIPTION) |

### 3.6 What only one of them has

| Area | pedkindraw | pedtools (and ribd) |
|---|---|---|
| Genotypes and markers | a `genotyped` TRUE/FALSE column, read by the shrinking, unrelated-set and drawing functions | marker objects with alleles, allele frequencies, mutation models (pedmut), chromosome positions, X markers, SNP sets; `readPed()` and `writePed()` with markers; frequency databases; Mendelian checks |
| Ready-made pedigrees | — | `nuclearPed()`, `halfSibPed()`, `cousinPed()`, `linearPed()`, `avuncularPed()`, `doubleCousins()`, `fullSibMating()` and more; `randomPed()` |
| Building by hand | `addParents()` adds rows for named parents | `addChildren()`, `addSon()`, `addDaughter()`, `addParents()`, `addSibling()`, `mergePed()`, `relabel()`, `swapSex()` |
| Converters | `asPedFrame()` from kinship2's `pedigree` and `pedigreeList` and Pedixplorer's `Pedigree`; `recodePedigree()` from other codes | `as.ped()` from a data frame, `as_kinship2_pedigree()` to kinship2, `as.data.frame()`, `as.matrix()` |

Between the two: `as.data.frame()` of a `ped` gives `id`, `fid`, `mid` (`"0"` unknown) and `sex` (1, 2, 0), which
become a pedkindraw data frame with `NA` for `"0"` and `M`, `F`, `U` for the sexes. The other way, an animal with one
known parent first needs a placeholder for the other (as `completeParentage()` in `tools/timing/comparisonFormats.R`
gives one, an unrelated founder, which leaves the kinship of the original animals unchanged).

## 4. Memory footprint

### 4.1 Install

| | Own installed size | Hard dependencies | Their installed size | Total |
|---|---|---|---|---|
| pedkindraw | 4,712 KiB | 32 (2 ship with R) | 79,228 KiB | 83,940 KiB (82.0 MiB) |
| pedtools | 1,128 KiB | 11 (2 ship with R) | 23,828 KiB | 24,956 KiB (24.4 MiB) |
| pedtools + ribd | 1,908 KiB | 13 (2 ship with R) | 24,688 KiB | 26,596 KiB (26.0 MiB) |

Matrix (13.7 MiB) and lattice (2.0 MiB), which ship with R, are in both trees: 16,044 KiB. Without them pedkindraw's
dependencies come to 63,184 KiB and pedtools and ribd's to 8,644 KiB. pedkindraw's largest (MiB): bslib 13.5,
visNetwork 10.8, rmarkdown 7.1, data.table 5.7, sass 4.7, jsonlite 2.5, fontawesome 2.1, htmlwidgets 2.1, cli 2.0,
rlang 2.0, knitr 1.9, jquerylib 1.6; the drawing stack (visNetwork and htmlwidgets, which imports knitr and
rmarkdown, which bring bslib, sass, jquerylib and fontawesome) is most of it. pedtools and ribd's (MiB): lpSolve 2.8
(through pedmut), knitr 1.9 (through kinship2), xfun 0.9, kinship2 0.9, glue 0.4, slam 0.4, yaml 0.4. Saving a
pedkindraw picture also needs chromote (a Suggests, not counted) and a Chrome.

The source tarballs: pedkindraw 1,731,455 bytes; pedtools 317,348; ribd 353,991 (CRAN, read 2026-12-04).

### 4.2 Load

| Package loaded | R alone | After loading | Added | Seconds | Namespaces it loads |
|---|---|---|---|---|---|
| pedkindraw | 64.5 MiB | 167.6 MiB | +102.7 MiB | 0.454 | 5: data.table, grid, lattice, Matrix, pedkindraw |
| pedtools | 65.2 MiB | 222.5 MiB | +158.0 MiB | 0.501 | 15: cli, evaluate, grid, kinship2, knitr, lattice, lpSolve, Matrix, otel, pedmut, pedtools, quadprog, rlang, tools, xfun |
| ribd (loads pedtools) | 65.5 MiB | 223.2 MiB | +157.5 MiB | 0.518 | 16: pedtools' 15 and ribd |

Medians of 5 fresh processes each; the five runs of each package lie within 3.1 MiB and 0.03 s. A second set of
five each, at 16:42 after the scripts' style fixes, gave +100.4, +156.5 and +158.9 MiB and 0.434, 0.493 and 0.506 s.
visNetwork, htmlwidgets and chromote are not loaded with pedkindraw, so they are not in its row; its drawing
functions load them when called.

### 4.3 A pedigree and a kinship matrix in memory

| Pedigree | Animals | Family trees | pedkindraw's data frame (MiB) | pedtools' `pedList` (MiB) | Dense kinship (MiB) | pedkindraw's sparse kinship (MiB) | Pairs related (nonzero cells) |
|---|---|---|---|---|---|---|---|
| rhesus375 | 375 | 5 | 0.051 | 0.036 | 1.07 | 0.35 | 19% |
| synthetic_300 | 300 | 11 | 0.030 | 0.041 | 0.69 | 0.79 | 73% |
| synthetic_1000 | 1,000 | 22 | 0.094 | 0.110 | 7.6 | 10.1 | 87% |
| synthetic_3000 | 3,000 | 49 | 0.279 | 0.300 | 68.7 | 88.8 | 86% |
| synthetic_10000 | 10,000 | 197 | 0.929 | 1.055 | 762.9 | 807.0 | 70% |
| synthetic_30000 | 30,000 | 670 | 2.786 | 3.300 | 6,866 | not computed | |
| synthetic_100000 | 100,000 | 1,981 | 9.295 | 10.579 | 76,294 (74.5 GiB) | not computed | |

pedkindraw's data frame is the four columns both packages read (`id`, `sire`, `dam`, `sex`, as text). "Dense kinship"
is 8 N^2 bytes, the size of the matrix `pedkindraw::kinship()` and `ribd::kinship()` both return (section 6 shows
them equal), without its row and column names. "Pairs related" is the share of the sparse matrix's cells that are
nonzero, its diagonal included: a sparse matrix stores about 12 bytes per nonzero cell (the value and its row
number) against the dense matrix's 8 per cell, so it is smaller only below about two thirds; in these synthetic
colonies most pairs are related, and of the five computed only rhesus375's matrix is smaller sparse. The peak
memory of each computation is section 5's.

## 5. Speed

**Run:** 2026-12-05, 16:26-17:30 CST, by pedkindraw S114, after nprcgenekeepr's timing trial had ended (Mark's
choice, above): `ptRunTiming.R` with its defaults (3 measured runs, each started at 50% of the CPU idle or more). 597
runs, 441 of them measured and 156 warm-ups, each a fresh process. Every run started with at least half the CPU idle
(54.3-86.7%, median 70.7%; load average 3.0-25.4; 57-73% of memory free), and none waited out the full 10 minutes.
Other work went on beside the runs: as they began, the busiest processes were macOS's own `audioanalyticsd` (about
one core, as it had been for 4 days), WindowServer and a virtual machine. No pedtools run loaded pedkindraw and no
pedkindraw run loaded pedtools (each run's loaded packages). The output is beside this document:
`pedkindraw-pedtools-comparison-2026-12-speed-cells.csv` (each case and size, the medians) and
`pedkindraw-pedtools-comparison-2026-12-speed-runs.csv` (every run, with the idle share, load and free memory it
started at).
S112's smoke pass (`--pedigrees=rhesus375 --runs=1 --idle=0`, 2026-12-04 16:32-16:36) had run all 24 cases `ok`
first; its seconds are not used.

**What ran** (`ptRunTiming.R`): each of the 24 cases of `ptCases.R` on each pedigree, smallest first; for each,
one warm-up run, which is also the capacity test (120 s counted from the call's start, 32 GB of resident memory),
then three measured runs, the median kept; every run a fresh Rscript (`ptTimeOne.R`) under `runLimited()` of
`tools/timing/timingHarness.R`, started when at least half the CPU is idle (or after 10 minutes' wait), the idle
share, load and free memory kept beside it. A case stops at its first failing size. The computations ran on
rhesus375 and the ladder 300 to 100,000; the drawing steps on the largest family tree of rhesus375 (343 animals),
synthetic_300 (290), synthetic_1000 (979) and synthetic_2000 (1,964).

| Computation | pedkindraw | pedtools (ribd) |
|---|---|---|
| Build a pedigree object | — (takes a data frame) | `ped()` |
| Kinship, autosomal | `findGeneration()` then `kinship()` | `ribd::kinship()` |
| Kinship, autosomal, sparse | `kinship(sparse = TRUE)` | — |
| Kinship, X chromosome | `kinship(chrtype = "x")` | `ribd::kinship(Xchrom = TRUE)` |
| Generation depth | `findGeneration()` | `generations(x, "depth")` |
| Family trees | `findPedigreeNumber()` | `connectedComponents()` |
| Founders | `getFounders()` | `founders()` |
| Probands and their ancestors | `trimPedigree()` | `ancestors(inclusive = TRUE)` |
| Probands and their descendants | `getDescendantPedigree()` | `descendants(inclusive = TRUE)` |
| Offspring of the probands | `getOffspring()` | `children()` of each |
| Remove the probands | `removeAnimals()` | `removeIndividuals(remove = "exact")` |
| Layout of the largest family tree | `makePedigreeMatingLayout()` | `.pedAlignment()` (what `plot()` lays out with) |
| Largest family tree to a PNG file | `findGeneration()`, the layout, `drawPedigreeDiagram()`, `savePedigreeDiagram()` (headless Chrome; the widget's 10 inches at 300 per inch) | `png()` of 3,000 by 2,000 pixels at 300 per inch, `plot()` |

**Terms.** "Seconds" is the elapsed time of the one timed call, the median of the 3 measured runs, to three
significant figures; "<0.001" is under a millisecond (the clock counts milliseconds). A failed size says how it
failed: "memory", R refused to grow its heap past 32 GB (29.8 GiB, the `R_MAX_VSIZE` each run was given: "vector
memory limit of 29.8 Gb reached"); "time", the call passed 120 seconds. Every failure was at its ladder's largest
size. pedtools' times start from the `pedList` built before the clock started (building it is the first row);
pedkindraw's start from the data frame, and its kinship includes `findGeneration()`.

### 5.1 Computations

Seconds, by the number of animals (rhesus375 has 375):

| Computation | Package | rhesus375 | 300 | 1,000 | 3,000 | 10,000 | 30,000 | 100,000 |
|---|---|---:|---:|---:|---:|---:|---:|---:|
| Build a pedigree object | pedtools | 0.002 | 0.001 | 0.002 | 0.008 | 0.060 | 0.489 | 4.78 |
| Kinship, autosomal | pedkindraw | 0.003 | 0.003 | 0.021 | 0.266 | 4.55 | 46.9 | memory |
| Kinship, autosomal | pedtools (ribd) | 0.002 | 0.002 | 0.018 | 0.327 | 2.05 | 21.8 | memory |
| Kinship, autosomal, sparse | pedkindraw | 0.009 | 0.008 | 0.119 | 0.850 | 6.92 | 60.3 | memory |
| Kinship, X chromosome | pedkindraw | 0.003 | 0.002 | 0.015 | 0.203 | 2.56 | 25.0 | memory |
| Kinship, X chromosome | pedtools (ribd) | 0.003 | 0.002 | 0.016 | 0.318 | 1.75 | 18.5 | memory |
| Generation depth | pedkindraw | 0.001 | <0.001 | 0.001 | 0.003 | 0.010 | 0.033 | 0.119 |
| Generation depth | pedtools | <0.001 | 0.001 | 0.001 | 0.002 | 0.006 | 0.019 | 0.062 |
| Family trees | pedkindraw | 0.004 | 0.002 | 0.005 | 0.020 | 0.171 | 1.54 | 15.2 |
| Family trees | pedtools | <0.001 | 0.001 | <0.001 | 0.004 | 0.039 | 0.358 | 3.66 |
| Founders | pedkindraw | <0.001 | <0.001 | <0.001 | <0.001 | <0.001 | <0.001 | <0.001 |
| Founders | pedtools | <0.001 | <0.001 | <0.001 | 0.001 | 0.001 | 0.002 | 0.006 |
| Probands and their ancestors | pedkindraw | 0.001 | 0.001 | 0.001 | 0.002 | 0.002 | 0.009 | 0.029 |
| Probands and their ancestors | pedtools | <0.001 | 0.001 | <0.001 | <0.001 | 0.001 | 0.003 | 0.008 |
| Probands and their descendants | pedkindraw | <0.001 | <0.001 | 0.001 | <0.001 | 0.001 | 0.003 | 0.005 |
| Probands and their descendants | pedtools | <0.001 | <0.001 | 0.001 | 0.001 | 0.001 | 0.004 | 0.010 |
| Offspring of the probands | pedkindraw | <0.001 | <0.001 | <0.001 | 0.001 | <0.001 | 0.001 | 0.004 |
| Offspring of the probands | pedtools | 0.001 | 0.002 | 0.002 | 0.002 | 0.004 | 0.011 | 0.033 |
| Remove the probands | pedkindraw | <0.001 | 0.001 | 0.001 | <0.001 | 0.001 | 0.003 | 0.014 |
| Remove the probands | pedtools | 0.002 | 0.002 | 0.004 | 0.013 | 0.012 | 0.099 | 0.148 |

- Up to 3,000 animals every computation both packages have took at most a third of a second in each; kinship at
  3,000 took pedkindraw 0.266 s and ribd 0.327 s.
- Dense kinship at 10,000 and 30,000 animals: ribd's was about 2.2 times as fast in this run (2.05 against 4.55 s;
  21.8 against 46.9 s), and held 2.2-2.3 times the heap (section 5.3). X-chromosome kinship likewise: 18.5
  against 25.0 s at 30,000. Neither package's kinship fits 100,000 animals: the matrix alone is 80 GB. pedkindraw's
  kinship times moved between measurements more than ribd's (section 5.4).
- pedkindraw's sparse kinship was the slowest kinship (60.3 s at 30,000), and in these colonies, where most pairs are
  related, it was also the largest (sections 4.3 and 5.3).
- Family trees: pedtools' `connectedComponents()` was 4.1 times as fast at 100,000 animals (3.66 against 15.2 s;
  backlog `:386`, `findPedigreeNumber()`'s speed).
- Generation depth, founders, ancestors, descendants, offspring and removal took at most 0.148 s at 100,000 animals
  in both packages.
- Building pedtools' `pedList` took 4.78 s at 100,000 animals, once, before any of pedtools' calls above;
  pedkindraw has no object to build.

### 5.2 Drawing

Seconds, by pedigree; in brackets, the animals in its largest family tree, the one laid out and drawn.

| Drawing step | Package | rhesus375 (343) | 300 (290) | 1,000 (979) | 2,000 (1,964) |
|---|---|---:|---:|---:|---:|
| Layout of the largest family tree | pedkindraw | 2.08 | 1.20 | 18.5 | time |
| Layout of the largest family tree | pedtools | 1.39 | 0.397 | 14.6 | time |
| Largest family tree to a PNG file | pedkindraw | 7.88 | 4.23 | 23.1 | time |
| Largest family tree to a PNG file | pedtools | 1.57 | 0.738 | 15.9 | time |

- pedtools laid out each family tree faster: 0.397 against 1.20 s at 290 animals, 14.6 against 18.5 s at 979.
  Neither laid out 1,964 animals within 120 s.
- A PNG file took pedtools about 0.2-1.3 s more than its layout, and pedkindraw about 3.0-5.8 s more than its own
  (the widget and headless Chrome; each figure a median less another), so at 979 animals 15.9 against 23.1 s.
- pedkindraw's PNG step varied most between its 3 runs: 4.88-8.23 s on rhesus375 (the median 7.88). Of the 37
  cells whose median is 0.1 s or more, every other but one had its 3 runs within 20% of one another; the one is
  ribd's kinship of 3,000 animals (0.320-0.455 s).

### 5.3 Peak memory

Two figures, in MiB, each the median of the 3 measured runs: "heap", the most memory R held during the call above
what it held before it, sampled at R's garbage collections (`measure()`, `tools/timing/measure.R`), so a lower
bound; and "process", the timed R process's largest resident memory as macOS's `/usr/bin/time -l` reports it, which
includes R itself, the loaded packages and the input (234-343 MiB before the call). They are measured differently,
so the heap can pass the process figure, as for the sparse kinship at 30,000. Every other computation stayed under
63 MiB of heap and 344 MiB of process at every size, in both packages.

Heap / process, MiB, by the number of animals:

| Computation | Package | 3,000 | 10,000 | 30,000 |
|---|---|---:|---:|---:|
| Kinship, autosomal | pedkindraw | 104 / 340 | 1,132 / 1,805 | 9,926 / 11,498 |
| Kinship, autosomal | pedtools (ribd) | 227 / 591 | 2,528 / 4,489 | 23,092 / 26,403 |
| Kinship, autosomal, sparse | pedkindraw | 366 / 653 | 3,454 / 4,578 | 24,491 / 23,935 |
| Kinship, X chromosome | pedkindraw | 104 / 339 | 1,132 / 1,453 | 9,926 / 12,139 |
| Kinship, X chromosome | pedtools (ribd) | 213 / 558 | 2,290 / 3,641 | 20,552 / 26,601 |

At 30,000 animals ribd's kinship held 2.3 times pedkindraw's heap (23,092 against 9,926 MiB) and its process peaked
at 26,403 MiB against 11,498. No size between 30,000 and 100,000 was run, so where each stops fitting in 32 GB was
not measured.

Heap / process, MiB, for the drawing steps, by pedigree (the largest family tree's animals in brackets):

| Drawing step | Package | rhesus375 (343) | 300 (290) | 1,000 (979) |
|---|---|---:|---:|---:|
| Layout of the largest family tree | pedkindraw | 91 / 379 | 91 / 393 | 284 / 793 |
| Layout of the largest family tree | pedtools | 89 / 309 | 88 / 283 | 205 / 474 |
| Largest family tree to a PNG file | pedkindraw | 128 / 449 | 128 / 424 | 281 / 918 |
| Largest family tree to a PNG file | pedtools | 92 / 368 | 88 / 337 | 214 / 524 |

pedkindraw's PNG step starts headless Chrome as a process of its own; neither figure was checked to include it.

### 5.4 pedkindraw's kinship time between measurements

pedkindraw's own speed vignette, recorded on this Mac on 2026-11-23 by the same method, gives its dense kinship 2.75
s at 10,000 animals and 28.1 s at 30,000, against 4.55 and 46.9 s here. `kinship()` and `findGeneration()` are the
same code in the vignette's commit (`7f13d98`) and the tarball's, and the heap peak is the same in both records
(9,926 MiB at 30,000), so each did the same work. Three runs of each package's kinship of 10,000 animals, taken one
after the other just after the study ended (between 17:31 and 17:34; 70% idle just before, 64% just after),
gave:

| Kinship, autosomal, 10,000 animals (seconds) | pedkindraw | pedtools (ribd) |
|---|---:|---:|
| This study (16:29-16:34, 67-86% idle as each run started; median of 3) | 4.55 | 2.05 |
| Just after it (17:31-17:34; 3 runs each, alternating) | 3.43-3.59 | 2.17-2.46 |
| pedkindraw's speed vignette (2026-11-23; median of 3; ribd not timed) | 2.75 | — |

So the table's figures for pedkindraw's dense kinship of 10,000 animals on this Mac run from 2.75 to 4.55 s, and
ribd's from 2.05 to 2.46 s; the idle share each run started at does not explain the spread (the study's pedkindraw
runs started at 79-86% idle, the quicker ones just after it at 64-70%). ribd's was the faster in each measurement
taken on the same day. Why pedkindraw's time moves more was not measured.

## 6. Same answers?

`ptAgreement.R` on rhesus375 and the synthetic 300, 1,000 and 3,000-animal pedigrees, both packages loaded in one
process:

| Comparison | rhesus375 | 300 | 1,000 | 3,000 |
|---|---|---|---|---|
| Kinship, autosomal: largest difference | 0 | 0 | 0 | 0 |
| Kinship, sparse (pedkindraw) against ribd's: largest difference | 0 | 0 | 0 | 0 |
| Kinship, X chromosome: largest difference | 0 | 0 | 0 | 0 |
| Inbreeding: ribd's against 2 x pedkindraw's diagonal - 1 | 0 (29 inbred) | 0 (97) | 0 (632) | 0 (1,821) |
| Generation depth: pedtools' - 1 equals pedkindraw's | all 375 | all 300 | all 1,000 | all 3,000 |
| Family trees: the same partition | 5 | 11 | 22 | 49 |
| Largest family tree: the same animals | 343 | 290 | 979 | 2,952 |
| Founders: the same ids | 124 | 24 | 43 | 104 |
| Probands and their ancestors | 74 | 21 | 31 | 67 |
| Probands and their descendants | 17 | 5 | 16 | 28 |
| Offspring of the probands | 5 | 0 | 11 | 23 |
| Remove the probands: the same animals left | 370 | 295 | 995 | 2,995 |

Every one of the 48 comparisons agrees, and the X-kinship matrices have no `NA` cell in either (every animal here is
`M` or `F`). What removal leaves differs only in its parent links:

| Remove the probands: links kept | rhesus375 | 300 | 1,000 | 3,000 |
|---|---|---|---|---|
| pedkindraw: sire links, dam links | 244, 243 | 271, 271 | 952, 941 | 2,891, 2,868 |
| pedtools: sire links, dam links | 241, 241 | 271, 271 | 941, 941 | 2,868, 2,868 |
| offspring of a removed proband, with one parent left in pedkindraw | 5 | 0 | 11 | 23 |

A proband's offspring keep their other parent in pedkindraw; pedtools, which cannot hold one parent, makes them
founders, so their kinship with that other parent's relatives is lost there.

## 7. What it means for a pedkindraw user

- **Colony records** (animals with one known parent, sires or dams with no row, many family trees in one table)
  go into pedkindraw as they are. pedtools needs them mended first: a placeholder parent for each animal with one
  (`completeParentage()` is one way), a row for each parent named without one (`as.ped(..., addMissingFounders =
  TRUE)`).
- **Kinship, X kinship and inbreeding are the same numbers in both** on every pedigree compared, so either package
  can check the other. ribd adds coefficients pedkindraw does not compute (kappa, identity, two-locus); pedkindraw
  adds MZ-twin kinship and a sparse result, which saves memory only when most pairs are unrelated (section 4.3).
- **Markers and genotypes, ready-made pedigree shapes, loops, selfing:** pedtools and the pedsuite; pedkindraw has
  none of these and records only whether an animal is genotyped.
- **Drawing:** pedkindraw draws an interactive diagram with a legend and saves SVG, PDF or PNG through Chrome;
  pedtools draws static base-graphics plots with genotypes and free text on them, to any R device, with nothing more
  to install. pedtools also lays out and draws a family tree faster (section 5.2).
- **Speed:** up to 10,000 animals each shared computation took at most 4.55 s in either package (pedkindraw's
  kinship); at 30,000 ribd's kinship took about half pedkindraw's time and over twice its memory. Among the other
  computations, `findPedigreeNumber()` is the one more than a second slower than its pedtools counterpart (15.2
  against 3.66 s at 100,000 animals; section 5.1).
- **Installing:** pedtools and ribd bring 26 MiB; pedkindraw 82 MiB, most of it its drawing stack, plus chromote and
  Chrome for picture files. Loading pedkindraw takes less memory and fewer packages than loading pedtools.
