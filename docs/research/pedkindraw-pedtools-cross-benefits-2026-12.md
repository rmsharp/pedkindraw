# What pedkindraw and pedtools could take from each other (2026-12)

**Date:** 2026-12-05 · **Session:** pedkindraw S115 · **Asked by:** Mark, after S115's Orient: "opine as to how each
package pedkindraw and pedtools could benefit from each others tool sets and methodologies." Mark chose the outline
below, and that pedtools' and ribd's test coverage be measured rather than counted.
**Type:** a dated opinion. It rests on the comparison of 2026-12-04 and 2026-12-05
(`docs/research/pedkindraw-pedtools-comparison-2026-12.md`, "the comparison" below), on a reading of the source of
pedtools 2.12.0 and ribd 1.7.2, and on one measurement taken for it (section 2). It decides nothing: each idea is for
Mark to take, drop or put on the backlog. Nothing here has been sent to pedtools' author.

**Versions:** as in the comparison: pedkindraw 1.0.0 (the tarball submitted to CRAN; `R/` unchanged since), pedtools
2.12.0 and ribd 1.7.2. Their source tarballs came from CRAN on 2026-12-05 (317,348 and 353,991 bytes, the sizes the
comparison records) and were unpacked in a scratch folder.

---

## 1. The opinion in brief

- **The two packages complement each other more than they compete,** so the largest gain for both is a bridge
  between them, not copied code. They aim at different work and agree wherever they overlap: 48 of 48 comparisons
  (the comparison, sections 1 and 6). If pedkindraw's `asPedFrame()` read pedtools' `ped` objects (idea K3), a
  pedtools user could draw interactively, check, shrink and pick unrelated animals with pedkindraw. A pedkindraw user
  could go the other way, through `pedtools::as.ped()` with placeholder parents, to ribd's coefficients and the
  pedsuite's marker tools.
- **pedkindraw's best borrowings are two speed techniques.** The first is pedtools' way of storing each animal's sire
  and dam as row numbers once, then walking the pedigree on those numbers. In the comparison's run pedtools found
  family trees 4.1 times as fast at 100,000 animals (K1, backlog `:378`). The second is ribd's kinship, computed a
  whole generation at a time. It was the faster in every measurement taken on the same day: at 10,000 animals
  2.05-2.46 s, against pedkindraw's 3.43-4.55 s (the comparison, 5.4). At 30,000 animals it held 2.3 times
  pedkindraw's heap (K2). Both change code copied from nprcgenekeepr, so both wait for CRAN's answer and fall under
  the drift rule.
- **pedtools' and ribd's best borrowings:** accept colony records that have one known parent, by adding a placeholder
  parent on conversion (P1); a kinship that holds less memory (P2); MZ twins in kinship (P3); and pedkindraw's testing
  practice of CI on every push and many seeded random pedigrees checked against slow independent versions (PM1, PM2).
- **On methods, each has something the other lacks.** pedtools and ribd have tiny ready-made pedigrees that make each
  textbook value a one-line test, several algorithms for one coefficient checked against each other, and a book, a
  website and a hosted app. pedkindraw writes its tests first. They run 99.82% of its lines, against 57.55% of
  pedtools' lines and 57.68% of ribd's (measured, section 2). Most of pedtools' and ribd's untested lines are in
  plotting and drawing code; their computing code is close to fully tested.
- **The licences decide which way code can flow.** pedkindraw is MIT; pedtools and ribd are GPL-3. pedkindraw can
  take ideas and published methods but not GPL code, or it becomes GPL. pedtools can take pedkindraw's code with its
  copyright notice (section 5).

## 2. How this was formed

| Source | What it gave | How |
|---|---|---|
| The comparison | features, install and memory, speed, agreement | measured in S112 and S114 |
| pedtools 2.12.0 and ribd 1.7.2 source from CRAN | how each stores and walks a pedigree, how ribd computes kinship, their tests, `NEWS.md`, `inst/CITATION` | read |
| pedtools' and ribd's GitHub repositories | their workflow files and pedtools' workflow runs | `gh api`, 2026-12-05 |
| pedkindraw's tree at `c7bbdb1` | its code, tests and tools | read |
| One measurement for this document | how much of pedtools' and ribd's code their own tests run | below |

**The coverage measurement:** `covr::package_coverage(type = "tests")` (covr 3.6.5) on each unpacked source, with
`NOT_CRAN=true`, run from a separate scratch folder. The libraries were the comparison's (pedtools' and ribd's
dependencies from CRAN), with covr and testthat from pedkindraw's renv library. It ran on 2026-12-05 at 22:00 CST,
load average 4-6, and took 0.3 and 0.2 minutes. A second run of each package's tests through testthat counted:

- pedtools: 183 tests and 682 expectations; 0 failed, 0 errors, no warnings; 2 skipped by the tests themselves
  ("TODO: Mendelian check for X sibships" and "Identity examples - takes long time").
- ribd: 43 tests and 185 expectations; 0 failed, 0 skipped.

pedkindraw's figure comes from Phase 17n's record (S100, `docs/planning/cran-submission-plan.md:1076`):
`covr::package_coverage(type = "tests")` with `NOT_CRAN=true`, giving 9 of 3,802 statements never run (99.76% by
statement, 99.82% by line), with 1,232 tests and 17,353 expectations. That run measured the first tarball's package
files (`2456253`). The submitted tarball changed 38 files after it (H1-H4) and was not measured again. All three
packages' figures are for this Mac.

Each claim below is one of three kinds: **measured** (a number from a run, in the comparison or above), **read** (from
source, help or a record), or **a guess** (an effort, or an effect nobody has run). Each row says which, where it is
not plain.

| Term | Meaning here |
|---|---|
| tool | a function or capability a user calls |
| method | how a package is built and checked: its tests, CI, documentation and releases |
| idea | one suggestion, one row below. K1-K6 and KM1-KM5 are for pedkindraw (tools, methods); P1-P6 and PM1-PM5 for pedtools and ribd |
| evidence | where the idea's facts come from: a section of the comparison, a source file and line (pedtools' and ribd's at their CRAN versions, pedkindraw's at `c7bbdb1`), or section 2's measurement |
| package file | a file in pedkindraw's tarball. The tree is frozen until CRAN answers (R172), so an idea that changes one waits |
| nprcgenekeepr shares it | "yes": the pedkindraw function is a copy of nprcgenekeepr's (its header says so), so a change to it is made in nprcgenekeepr too or recorded in `DIVERGENCE.md` (the plan's section 5, the drift rule), and nprcgenekeepr's users gain the same. "no": pedkindraw's own code |
| effort | S, M or L, as `methodology/BACKLOG.md` uses them. Every effort here is a guess |
| family tree | as in the comparison: the animals joined to one another through parent-offspring links |
| row number | an animal's position in the pedigree table, an integer, used in place of its id text |
| line coverage | the share of a package's code lines that its own tests run at least once (covr). Statement coverage counts R expressions instead |
| placeholder parent | a made-up founder put in for an animal's unknown sire or dam, so that the animal has both parents. It is unrelated to every other animal, so the other animals' kinship is unchanged (the comparison, section 3.6) |

## 3. What pedkindraw could take from pedtools and ribd

### 3.1 Tools

| | Idea | Evidence | What it would mean for pedkindraw's users | Effort | Package file | nprcgenekeepr shares it |
|---|---|---|---|---|---|---|
| K1 | **Sire and dam as row numbers when walking the pedigree.** Match each sire and dam to its row once, then walk integer and TRUE/FALSE vectors instead of id text | Read: `findPedigreeNumber()` re-matches the growing set's id text with `%in%` on every pass (`R/findPedigreeNumber.R:44`-`:50`). pedtools matches parents to rows once when it builds a `ped` (`R/ped.R:125`-`:129`), then spreads a TRUE/FALSE vector through them (`R/ped_connected.R:36`-`:44`). Measured: 15.2 s against 3.66 s at 100,000 animals, the same family trees (the comparison, 5.1 and 6). pedkindraw's `kinship()` already matches parents to rows (`R/kinship.R:168`) | Family trees of a large colony in a few seconds. `findGeneration(alignMates = TRUE)`'s speed (backlog `:397`) is a candidate for the same technique (a guess; not measured) | M (backlog `:378`) | yes | yes |
| K2 | **Kinship a generation at a time,** in blocks of rows small enough to keep pedkindraw's memory | Read: ribd fills every animal of one generation in one vectorised step (`R/kinship.R:126`-`:132`); pedkindraw fills one animal at a time (`R/kinship.R:202`-`:203`). Measured: ribd 2.05 against 4.55 s at 10,000 animals and 21.8 against 46.9 s at 30,000 in the comparison's run, but 23,092 against 9,926 MiB of heap at 30,000 (the comparison, 5.1 and 5.3). pedkindraw's kinship time moves between measurements (2.75-4.55 s at 10,000 on the same code; the comparison, 5.4), so the gap is not one fixed ratio. Why ribd is faster was not measured; fewer R-level steps is a reading of the code | Large kinships faster. Whether blocks keep both the speed and the memory is a guess until tried. Backlog `:386` (why pedkindraw's time moves between measurements) comes first | M | yes | yes |
| K3 | **Read pedtools' `ped` and `pedList` in `asPedFrame()`,** and document the way back | Read: `asPedFrame()` reads kinship2's `pedigree` and `pedigreeList` and Pedixplorer's `Pedigree` (R7: never required, so in Suggests). `as.data.frame()` of a `ped` gives `id`, `fid`, `mid` and `sex`, and the way back needs a placeholder parent for each animal with one known parent (the comparison, 3.6) | pedtools users get pedkindraw's interactive drawing, checker, shrinking and unrelated sets. pedkindraw users reach ribd's coefficients (kappa, identity, two-locus) and the pedsuite's marker tools without pedkindraw computing them | S-M | yes (new code; pedtools in Suggests) | no |
| K4 | **Kinship one family tree at a time, so the sparse kinship never holds the dense one** | Read: ribd computes each family tree's block separately (`R/kinship.R:69`-`:72`). pedkindraw builds its sparse matrix from the full dense one (`R/kinship.R:252`-`:269`), so sparse never lowers the peak; in the comparison it was the largest kinship (5.3) | Less memory where a pedigree has many family trees: rhesus375 has 5, with 19% of its cells nonzero. Little gain in the synthetic colonies, where one tree holds most animals (2,952 of 3,000; the comparison, 6) | M | yes | yes |
| K5 | **Helpers that return ids for common ancestors and siblings** | Read: pedtools has `commonAncestors()`, `commonDescendants()`, `siblings()` and `descentPaths()` (the comparison, 3.2). pedkindraw's ancestor and descendant functions return pedigree rows, and it has nothing for common ancestors or siblings | Answers such as "which ancestors do these two animals share" without writing the code | S each | yes (new exports, new rows in the API contract) | no |
| K6 | **Founders allowed to be inbred** | Read: ribd takes each founder's inbreeding (`founderInbreeding()`; `R/kinship.R:101`); pedkindraw gives every founder a self-kinship of 0.5 (`R/kinship.R:199`) | A colony founded from inbred stock could say so. Whether colony users need it is Mark's decision (NEEDS DECISION) | S-M | yes | yes |

### 3.2 Methods

| | Idea | Evidence | What it would mean | Effort | Package file |
|---|---|---|---|---|---|
| KM1 | **Tiny ready-made pedigrees for tests,** with textbook values | Read: every one of pedtools' 26 test files uses at least one of its builders (`nuclearPed()`, `halfSibPed()`, `cousinPed()`, `halfCousinPed()`, `linearPed()`, `avuncularPed()`, `fullSibMating()`, `singleton()`, `randomPed()`). ribd's tests state textbook values on them, such as the identity coefficients of a full-sib mating (`tests/testthat/test-identity.R:19`, `c(2, 1, 4, 1, 4, 1, 7, 10, 2)/32`). pedkindraw's kinship tests read fixtures and a few hand-typed shapes (`tests/testthat/test_kinship.R:18`-`:22`: 0.25 and 0.125) | A test-only helper set (half sibs, first cousins, offspring of full sibs, a half-sib mating) makes each textbook kinship and inbreeding value a one-line test, readable by anyone who knows the genetics | S | yes (tests ship in the tarball) |
| KM2 | **Two algorithms for one answer, checked against each other** | Read: ribd's identity tests run every method it has (K, WL, LS, GC) and require the same answer (`tests/testthat/test-identity.R:2`-`:10`). pedkindraw checks its kinship against kinship2 and nprcgenekeepr, but has one algorithm of its own | If K2 brings a generation-at-a-time kinship, keep the one-animal-at-a-time fill as the test's reference, as ribd does | S, with K2 | yes |
| KM3 | **Few dependencies: write the small piece yourself** | Read: pedtools dropped igraph by writing its own loop-breaker (`NEWS.md:124`). Measured: pedtools with ribd installs at 26.0 MiB against pedkindraw's 82.0 MiB, most of pedkindraw's being its drawing stack (the comparison, 4.1) | For pedkindraw the drawing stack is the point of the package. The lesson is only to weigh each new Import against writing the piece | none now | no |
| KM4 | **A book, a website and a hosted app** | Read: pedtools cites a book (Vigeland 2021, *Pedigree analysis in R*, Academic Press; `inst/CITATION`) and pedsuite.org (`DESCRIPTION`), and QuickPed runs online at magnusdv.shinyapps.io/quickped (`DESCRIPTION`). pedkindraw has three vignettes, a pkgdown configuration, and `runPedigreeApp()`, which runs on the user's own machine | A hosted `runPedigreeApp()` would let a colony manager without R draw a pedigree. It means publishing a service, and users would upload animal records to it: Mark's decision (NEEDS DECISION) | M | no |
| KM5 | **Small, frequent releases** | Read: pedtools' `NEWS.md` lists 28 versions, 0.9.0 to 2.12.0, and ribd's 12; their dates were not read | After 1.0.0, a lighter gate for small releases than 17n's full gate (about 2.5 hours) would make fixes reach users sooner (a guess at the gain) | M | no |

## 4. What pedtools and ribd could take from pedkindraw

### 4.1 Tools

| | Idea | Evidence | What it would mean for pedtools' users |
|---|---|---|---|
| P1 | **Colony records as they come:** an option in `as.ped()` that adds a placeholder parent for an animal with one known parent, as `addMissingFounders` adds a row for a parent named without one | Read: `validatePed()` refuses an animal with one known parent ("has exactly 1 parent; this is not allowed", `R/ped.R:300`); tried in the comparison (3.1). pedkindraw takes such animals everywhere (the comparison, 3.1) | Animal-colony files, and other records with an unknown sire or dam, load without mending by hand. The `ped` rule itself stays as it is |
| P2 | **A kinship that holds less memory** | Measured: 23,092 MiB of heap against pedkindraw's 9,926 at 30,000 animals (the comparison, 5.3). Read: for a `pedList`, ribd builds the whole matrix and then each family tree's own (`R/kinship.R:66`-`:72`). pedkindraw fills one matrix in place, one animal at a time | Larger pedigrees fit in a machine's memory: for example, filling the whole matrix in place when one family tree holds most animals, or a low-memory option. The memory saved is a guess until tried |
| P3 | **MZ twins in kinship** | Read: pedkindraw's `kinship(twinRelations =)` sets an MZ pair's kinship to their self-kinship; `ribd::kinship()` has no twin argument (the comparison, 3.3) | Twins' kinship right without a workaround |
| P4 | **A checker that returns a table** | Read: `validatePed()` gathers every problem it finds (6 kinds) and stops with all of them in one error (`R/ped.R:273`, `:295`-`:300`). pedkindraw's `checkPedigree()` returns a table of 11 kinds and leaves the data usable (the comparison, 3.1) | A messy file's problems listed as data to mend, not only refused |
| P5 | **Shrinking to a bit size, and a largest set of unrelated animals** | Read: pedtools' `unrelated(x, id)` gives the members unrelated to one animal (the comparison, 3.4); pedkindraw has `shrinkPedigree()` and `findUnrelated()` | Help choosing whom to genotype (a guess at its use in forensic and medical work) |
| P6 | **An interactive drawing, through pedkindraw rather than inside pedtools** | Measured: pedtools draws on any R device with nothing more to install, and pedkindraw's drawing stack is most of its 82.0 MiB (the comparison, 3.5 and 4.1) | With K3, a pedtools user who wants zoom, hover highlighting and a legend calls pedkindraw. pedtools stays light |

### 4.2 Methods

| | Idea | Evidence | What it would mean for pedtools' users |
|---|---|---|---|
| PM1 | **CI on every push** | Read: pedtools' repository has one workflow, R-hub's, started by hand (`workflow_dispatch`), and 4 runs in its history (2026-06-19 and 2026-11-05; `gh api`, 2026-12-05). ribd's repository has the same one workflow (its runs not counted). pedkindraw checks every push on five platforms (`.github/workflows/R-CMD-check.yaml:29`-`:33`: macOS, Windows, and Linux with R-devel, release and oldrel-1) | A fault found on the day it is made, not at release time. A developer may run checks locally that leave no trace on GitHub (section 7) |
| PM2 | **Many seeded random pedigrees against slow independent checks** | Read: ribd's kinship test compares with kinship2 on one random pedigree of 10 (`tests/testthat/test-kinship.R:1`-`:5`). pedkindraw's `checkPedigree()` test runs 300 seeded random pedigrees against a slow checker written from each check's definition (`tests/testthat/test_checkPedigree.R:270`-`:275`, `tests/testthat/helper-checkPedigree.R:139`). `findUnrelated()`'s tests do the same against a slow check written from its definition, and against kinship2 (`tests/testthat/helper-findUnrelated.R`). pedtools has `randomPed()`, so such cases are cheap there | Wrong answers found on shapes nobody typed in |
| PM3 | **Time limits on calls into other packages** | Read: pedkindraw guards calls that can hang with `setTimeLimit()` (6 test helpers). On 40 random inputs with a missing diagonal, kinship2's `ibdMatrix()` hung in 7 (`CLAUDE.md` Learning 19). ribd's tests call kinship2 without a limit | Minor: a test run that fails instead of hanging |
| PM4 | **A timing harness** | Read: `tools/timing/timingHarness.R` times each call in a fresh process, waits for a quiet machine, records the idle share, load and free memory beside each run, and stops a call past a time or memory limit; the comparison ran on it. pedtools' `NEWS.md` describes speed work in at least 6 entries (`:26`, `:30`, `:32`, `:112`, `:124`, `:312`), none with a figure | Speed claims that can be run again, and slowdowns noticed |
| PM5 | **Tests first, with coverage as a gate** | Measured (section 2): pedtools' tests run 57.55% of its lines (3,214 of 5,585) and ribd's 57.68% (1,878 of 3,256), against pedkindraw's 99.82% (S100). The computing code is close to fully tested: pedtools' family-tree file 38 of 38 lines, `ped.R` 115 of 121; ribd's `kinship.R` 112 of 115. The untested lines are mostly in plotting: pedtools' `plot_methods.R` (218 lines not run), `ped_plot.R` (201) and `plot_dag.R` (88 of 88); ribd's `ibdTriangle.R` (263 of 263), `multiPersonIBD.R` (111 of 111) and `ibdDraw.R` (95 of 95) | The drawing code, where their tests are thinnest, is the code users look at most (an opinion). pedkindraw's own drawing tests show what tests of a drawing can check: symbols, legend rows and saved files |

## 5. What not to borrow

- **pedkindraw: no `ped`-style class that checks the data when it is built.** Data frames, taken as colony records
  come, are R7's choice. nprcgenekeepr, which may one day use pedkindraw, passes data frames, and a class would change
  every function's input. K3 gives users the route to a `ped` without it.
- **pedkindraw: no GPL-3 code from pedtools or ribd.** pedkindraw is MIT (R14). Copying GPL code would make the
  combined package GPL. The techniques in K1, K2 and K4 are long-standing methods: parents as row numbers, and
  kinship over a pedigree ordered parents first. They should be written fresh from a description, not from ribd's
  lines. (Not legal advice; Mark's decision.) The other way, pedtools may take pedkindraw's MIT code, keeping its
  notice.
- **pedtools: no visNetwork as an import (P6).** Its light install, 24.4 MiB with 11 dependencies (the comparison,
  4.1), is a reason people choose it.
- **pedtools: no loosening of the one-parent rule inside `ped`.** Its marker and likelihood functions are built on
  `ped` objects that have both parents or none. I did not read how much of that code depends on the rule, so the safe
  change is at conversion (P1).
- **Neither: changing removal to match the other.** pedkindraw keeps the other parent's link and pedtools makes the
  offspring founders (the comparison, 6). Each follows from that package's rule about one parent.

## 6. What I would do first

Every pedkindraw idea below changes a package file, so none starts before CRAN answers (R172). In order:

1. **K1** (backlog `:378`). The gap is measured, the technique is known, and the code is copied, so it is ported to
   nprcgenekeepr or gets a `DIVERGENCE.md` row.
2. **Backlog `:386`, then K2 with KM2.** Find out why pedkindraw's kinship time moves before changing the code. Then
   build a scratch version that fills a generation in blocks, time it against the current one with
   `tools/timing/`, and keep the current fill as the test's reference.
3. **K3**, a new backlog item: the largest gain for users of either package for its effort. pedtools goes in
   Suggests, and the tests compare kinship after a round trip with ribd's, as the comparison's section 6 did.
4. **KM1**, alongside any of the above.

Not now: K4, K5, KM3 and KM5 stay as ideas; K6 and KM4 need Mark's decision first.

For pedtools and ribd, if Mark wishes, P1, P2, P3 and PM1 are the ones I would put to their author, as issues on
`magnusdv/pedtools` and `magnusdv/ribd`. They are the author's to weigh, and nothing has been sent.

## 7. What was not checked

- No idea was prototyped or timed. The causes given for ribd's speed and memory (K2, P2) come from reading the code.
- Every effort is a guess.
- pedtools' other pedsuite packages (forrel, pedprobr, segregatr and others) and its book were not read. They may
  already answer some of section 4.
- pedtools' and ribd's GitHub repositories were read for their workflows only. A developer may run checks locally
  that leave no trace there.
- Coverage: pedtools and ribd were measured on 2026-12-05, by line (above) and by expression (pedtools 57.60%,
  ribd 58.98%). pedkindraw's figure comes from S100's record, by statement and by line, on the first tarball's package
  files.
- No user was asked whether colony users need founder inbreeding (K6), or whether pedtools' users need shrinking and
  unrelated sets (P5).
