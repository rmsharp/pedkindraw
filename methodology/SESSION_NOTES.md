# Session Notes

**Purpose:** Continuity between sessions. Each session reads this first and writes to it before closing out.

**This file is transient — it is overwritten every session** (*"what's next, what traps?"*).
The cumulative, append-only record of *what was done, ever* lives in `CHANGELOG.md`; the commit SHA is the shared key.
At close-out, distill the durable outcome into a `CHANGELOG.md` entry — do not copy this handoff into it.

---

## ACTIVE TASK
**Task:** S123 added the ONPRC family test. DONE; CI green. No next task picked.
**Status:** tree clean but `pedkindraw.Rproj` (Mark's); `master` pushed. 1.0.1 still not uploaded.

### What You Must Do
1. Orient; drift tool (expect **91 functions, 23 differ, 0 without a row**); nprcgenekeepr was `52d2f4463`, clean: its
   S1202 planned its switch to pedkindraw (`docs/planning/pedkindraw-switch-plan.md` there). CI was last run on
   `3a32e08`: all 5 jobs and pkgdown passed.
2. **Orient picker.** No task is pre-picked, so no option has a claim to "(Recommended)" from Mark. Offered to Mark
   in S123 and not taken: the DOI allowance in `CLAUDE.md`'s "Full package check" row; S115's pedtools ideas; the
   backlog's N3 item, which does not yet point to nprcgenekeepr's switch plan.
3. Dated: CRAN's check page from about 2026-12-28; upload 1.0.1 from 2027-01-07.

### Gotchas
- **`master` is 1.0.1, CRAN is 1.0.0.** A package change now ships in 1.0.1 and needs a NEWS line under it. The new
  test changes nothing a user sees, so it has none.
- **`cran-comments.md:39` says 113 test files and PASS 2719**; there are 114 files now. Refill from the upload's check.
- **`cran-comments.md:42` has a TO RUN paragraph** for GitHub Actions, win-builder and R-hub; the upload needs them.
- **`gh` lost its connection once** during a `gh run watch`, which then exited 1 with the run still going. Read the
  run's status before calling CI red.
- **A stale `.quality-gates-results.json` sits at the root** (4 gates, November); the live one is in `methodology/`.
- **The dashboard script is one version behind** (2.23.0, canonical 2.23.1); synced file, not edited here.

### Key files
- `tests/testthat/test_kinshipOnprcFamily.R:1` (the new test and its credit).
- `methodology/BACKLOG.md:166` (upload 1.0.1).
- `R/kinship.R:127` (`kinship()`).

### How You Will Be Evaluated
The user rates every session's handoff. Your handoff will be scored on:
1. Was the ACTIVE TASK block sufficient to orient the next session?
2. Were key files listed with line numbers?
3. Were gotchas and traps flagged?
4. Was the "what's next" actionable and specific?

---

## Session History

*Session history accumulates below this line. Newest session at the top.*
### What Session 124 Did
**Deliverable:** stop pedkindraw loading Matrix when it loads (nprcgenekeepr's backlog item; drop the class import) (IN PROGRESS)
**Started:** 2026-12-30 10:24 EST · **Model:** Claude Sonnet 5.6 · **Mark's pick:** "Stop loading Matrix".
**Status:** Session claimed. Work beginning.
**Ledger:** `CHANGELOG: pending`.

### What Session 123 Did
**Deliverable:** a test that checks ONPRC's family. DONE; CI green.
**Started:** 2026-12-25 21:29 CST · **Model:** Claude Sonnet 5.6 · **Mark's picks:** "Add the ONPRC family test";
PRE-RED→RED "Yes, write the test". No GREEN or REFACTOR: no package code, nothing to tidy.
**Commits:** claim `dc57520`; test `a1587ae`; verification `3a32e08` (pushed); close-out.
**Done:** `tests/testthat/test_kinshipOnprcFamily.R`; the backlog item removed; Learning 24.
**Measured:** the new file 6 expectations, passing; on two broken copies of `kinship()` 2 and 5 failed. Full suite
114 files, 1,256 tests, 17,490 expectations, 0 failed, errors, warnings or skipped; `R CMD check --as-cran` 1 allowed
NOTE (days since last update: 2); documentation unchanged; gates 9/9 (results `67ec21b1eb28`). CI run 51895092428:
all 5 jobs passed; pkgdown passed. Not run: coverage (no R code changed).

#### Session 122 Handoff Evaluation (by Session 123)
**Score: 9/10.** ROI high.
- **What helped:** the picker list, the backlog item's file and line references, the gotcha that the four unrecorded
  parents come from `parentage` rows, the findings document's values; all as described where checked.
- **What was missing:** the 14 animals' sires, dams and sexes are in no file here, so the Java had to be fetched again.
- **What was wrong:** nothing found.

**Self-assessment: 8/10.**
+ Orient and claim before work; the family read from its source; the test shown to fail on broken code; CI run on the
  new test before close-out.
- **Slips:** during Orient I first tallied the stale root gate results (4 gates) before finding the live file; one
  commit command ended in exit 1 from a trailing `git config` of an unset key, after the commit had landed.
- **Corrections by Mark:** none.

### What Session 122 Did
**Deliverable:** can the primate centres' public test data be used here? One findings document in
`docs/research/`; no data copied into the repository. DONE.
**Started:** 2026-12-24 14:24 CST · **Model:** Claude Sonnet 5.6 · **Mark's pick:** "Look at test data
(Recommended)".
**Commits:** claim `37a4774`; work `753fdb9`; close-out.
**Mark's second pick:** "Add the test (Recommended)" (a backlog item for a later session).
**Done:** the findings document; the backlog item replaced by the ONPRC test item. No code or test changed.
**Measured:** SNPRC and WNPRC demographics, 44 animals each (40 ids shared ignoring case), 2 and 0 parents with rows;
ONPRC's 14-animal family gives LabKey's 10 expected kinship and inbreeding values and its row counts 30 and 48;
licences Apache 2.0 (ONPRC has no root licence file; the test files carry the notice). Gates: 9/9 pass, results
`c41dcb33f1a2`, manifest `a6ac931057b3`. No new learning recorded.

#### Session 121 Handoff Evaluation (by Session 122)
**Score: 9/10.** ROI high.
- **What helped:** the orient picker line, the three repository links, "read them as untrusted downloads", and the two
  questions to settle before any copy (licence, real animals), which framed the findings; the drift numbers, exact.
- **What was missing:** that nprcgenekeepr had the same data in front of it (its S1201, claimed later).
- **What was wrong:** nothing found.

**Self-assessment: 8/10.**
+ Orient and claim before work; the repositories run nothing; pedkindraw checked against values someone else wrote,
  row counts included; the drawings looked at.
- **Slips:** my draft said the two centres' tables share no ids, from a comparison that had matched none because of
  capitals, and said nine saved pedigrees were ten; both caught by re-checking before the commit. Two scratch scripts
  failed on paths. Mark had to prompt once during Orient for a progress line.
- **Corrections by Mark:** none.

### What Session 121 Did
**Deliverable:** prepare the 1.0.1 release; nothing sent to CRAN. DONE.
**Started:** 2026-12-24 · **Model:** Claude Sonnet 5.6 · **Mark's picks:** "Prepare 1.0.1 (Recommended)";
PRE-RED→RED "Yes, write the tests"; RED→GREEN "Yes, prepare 1.0.1"; REFACTOR "Yes, tidy the test".
**Commits:** claim `f70c2e2`; RED `79a265e`; backlog note and GREEN, then `9f00b89`; REFACTOR `bae07b5` (pushed);
close-out.
**Done:** version 1.0.1, NEWS's heading, `cran-comments.md` as an update; three tests, one repointed at 1.0.0's NEWS
section; no package code changed.
**Measured:** `R CMD check --as-cran` 1 NOTE (days since last update: 1), its tests `FAIL 0 | WARN 0 | SKIP 29 |
PASS 2719`; full suite 113 files, 1,254 tests, 17,484 expectations, 0 failed, errors, skipped or warnings; lint 0;
spelling 0; documentation unchanged; drift 91 / 23 / 0; fidelity 600 of 600, kinship difference 0; CRAN lists no
reverse dependency. Saving PDF and PNG, 1.0.0 against 1.0.1 (rhesus375 and 300 animals, 1 warm-up and 5 runs each):
medians within 2.1%, inside the runs' spread. Not run: the depends-only check, coverage (no R code changed),
win-builder, R-hub.
CI run 51654091072: all 5 jobs passed; pkgdown passed. Gates 9/9 (results `ae3a3a5c1c83`). No new learning recorded.

#### Session 120 Handoff Evaluation (by Session 121)
**Score: 9/10.** ROI high.
- **What helped:** the orient picker list, the backlog item with CRAN's reopening date and fix commit, the drift
  numbers, all exact.
- **What was missing:** nothing that cost time beyond measuring which test a version bump breaks.
- **What was wrong:** nothing found.

**Self-assessment: 8/10.**
+ Orient and claim before work; the bump tried in a scratch copy before RED; tests seen to fail; save times measured.
- **Slips:** my first scratch run failed on renv's bootstrap and was rerun with `--vanilla`; Mark had to prompt once
  during Orient for a progress line.
- **Corrections by Mark:** none.

### What Session 120 Did
**Deliverable:** fix the blank PDF `savePedigreeDiagram()` can write with no error. DONE; CI green.
**Started:** 2026-12-23 · **Model:** Claude Sonnet 5.6 · **Mark's picks:** "Fix blank pictures (Recommended)";
PRE-RED→RED "Yes, write the tests"; RED→GREEN "Yes, make the fix"; REFACTOR "Yes, tidy the tests (Recommended)".
**Commits:** claim `bcbde8a`; RED `e1d054d`; GREEN `5b357f3`; REFACTOR `7ce5285` (pushed); close-out.
**Done:** `.renderPicture()` waits for the load event before its two frames; two tests with a late-picture server;
`NEWS.md`.
**Measured:** data delivered late: a 1,132-byte PDF at 2% (CI's blank was 1,093), partial pictures at 10-99.9%. RED:
6 expectations failed on the old code, and the file passed with the fix in a scratch copy. Full suite: run 1, 1,251
tests, 1 error (Chrome's port not open after 60 s); run 2, 17,476 expectations, 0 failed, 0 errors, 0 warnings, 0
skipped. Lint 0; documentation unchanged; `R CMD check --as-cran` 1 allowed NOTE (no DOI line now). CI run
51520317521: attempt 1, oldrel-1 `FAIL 1` at `:788`; attempt 2, all 5 passed; pkgdown passed.

#### Session 119 Handoff Evaluation (by Session 120)
**Score: 9/10.** ROI high.
- **What helped:** the blank-PDF backlog line, the two key-file lines in `R/savePedigreeDiagram.R`, Learning 22 and
  the drift numbers, all exact.
- **What was missing:** that the backlog item named also held three sessions' notes on a different fault (the SVG
  comparison), which closing it had to separate.
- **What was wrong:** nothing found.

**Self-assessment: 9/10.**
+ Orient and claim before work; the fault reproduced before any test, and found wider than filed (partial pictures);
  each test seen to fail and shown satisfiable; a rerun behind each "intermittent" reading.
- **Slips:** my first draft of the test server held unused checksum code, removed before any run. After REFACTOR
  only the one test file was rerun locally; CI and the close-out gate run stood in for the rest.
- **Corrections by Mark:** none.

### What Session 119 Did
**Deliverable:** fix the test that failed on CI under chromote 0.6.0. DONE; CI green.
**Started:** 2026-12-23 · **Model:** Claude Sonnet 5.6 · **Mark's picks:** "Fix the failing test (Recommended)";
RED→GREEN "Yes, change the test (Recommended)".
**Commits:** claim `707d971`; fix `63f924d` (pushed); close-out.
**Done:** `test_savePedigreeDiagram.R`'s error pattern takes 0.5.1's and 0.6.0's forms. No package code changed; no
REFACTOR (nothing to tidy).
**Measured:** failure reproduced under 0.6.0 (37 tests, 1 error); both error objects captured; fixed file passes
under both, and fails under both when a scratch copy swallows Chrome's error; full suite under each version 1,249
tests, 17,469 expectations, 0 failed, 0 warnings, 0 skipped; lint 0. CI run 51499186192: attempt 1, 4 jobs passed,
Windows `FAIL 1` at `:558` (the known blank PDF); attempt 2, all 5 passed. pkgdown passed.

#### Session 118 Handoff Evaluation (by Session 119)
**Score: 9/10.** ROI high.
- **What helped:** What You Must Do 2 (both error forms, the scratch library, the line numbers), used as written; the
  drift numbers, exact.
- **What was missing:** that the Windows job has a known intermittent blank-PDF failure (`BACKLOG.md:239`), which
  "push and check all 5 jobs" met.
- **What was wrong:** nothing found (the DOI 404 it reports has since changed).

**Self-assessment: 9/10.**
+ Orient and claim before work; the failure seen first; the other changes in 0.6.0 checked (timeout wording, which
  `R/savePedigreeDiagram.R:344` reads); the new test shown able to fail; both versions run in full; the Windows
  failure read and matched to its backlog item before the rerun.
- **Slips:** my first run of the four file tests outran the shell's time limit and went to the background. The full
  `R CMD check --as-cran` was not run locally; CI's check stood in.
- **Corrections by Mark:** none.

### What Session 118 Did
**Deliverable:** rerun the two failed GitHub runs on `fe6d455` and check the jobs and the website. DONE; the check
run failed again, for a new reason.
**Started:** 2026-12-23 · **Model:** Claude Sonnet 5.6 · **Mark's pick:** "Rerun them (Recommended)".
**Commits:** claim `7e4b20e`; close-out.
**Measured:** pkgdown 51459366233 attempt 2 success; the home page shows `install.packages`. R-CMD-check
51459366173 attempt 2: dependencies installed in all 5 jobs (the mirror is back); all 5 failed in the check step;
`FAIL 1` on the Windows and ubuntu-devel logs read (PASS 17,133 and 17,134), `test_savePedigreeDiagram.R:737`.
chromote 0.5.1 in the 29 November run, 0.6.0 now. No test or package file changed.

#### Session 117 Handoff Evaluation (by Session 118)
**Score: 9/10.** ROI high.
- **What helped:** the two `gh run rerun` commands, used as written; backlog `:364`; the drift numbers, exact; the
  honest "whether CI's installer follows it is not yet seen".
- **What was missing:** that CI takes the newest packages, so a rerun weeks after the last green run could meet a
  newer dependency.
- **What was wrong:** nothing found.

**Self-assessment: 8/10.**
+ Orient and claim before work; the failure traced to a release and its date, the old and new versions read from both
  runs' logs; CRAN's exposure and the website checked; the fix left for its own session.
- **Slips:** my first watcher's `--jq` was malformed, so it exited 1 and the results had to be read again. I did not
  open every one of the 5 logs' test summaries. The failure was not reproduced locally.
- **Corrections by Mark:** none (Mark said once that he had not heard from me in a while, during Orient).

### What Session 117 Did
**Deliverable:** the lapsed NOTE exception replaced (`CLAUDE.md`'s "Full package check" row). DONE.
**Started:** 2026-12-23 · **Model:** Claude Sonnet 5.6 · **Mark's picks:** "Update the note rule (Recommended)";
"Allow it for a while (Recommended)" (the DOI 404).
**Commits:** claim `9988a33`; work `6bce86d`; close-out.
**Measured:** `R CMD check --as-cran` at `9988a33`: `Status: 1 NOTE`: Maintainer, large version component, 0 days
since last update, the DOI 404. Gates 9/9 (results `83c378a15621`). No test or package file changed.

#### Session 116 Handoff Evaluation (by Session 117)
**Score: 8/10.** ROI high.
- **What helped:** the ACTIVE TASK block's order, the drift numbers, the mirror's curl command; its "Measured" line
  named the DOI 404.
- **What was missing:** that DOI line in the backlog item and in What You Must Do, so the rule's scope was stated short.
- **What was wrong:** Key files put the check-page item at `methodology/BACKLOG.md:364`; that line was "Rerun CI"
  (the check page was at `:372`).

**Self-assessment: 8/10.**
+ Orient, claim before work; the full check run before writing the rule, which found the fourth line; R184 recorded.
- **Slips:** my first picker named three of the NOTE's four lines, from the backlog item and not from a run or S116's
  Measured line, so Mark was asked twice. Orient did not rerun the tests or the check.
- **Corrections by Mark:** none.

### What Session 116 Did
**Deliverable:** Phase 17q, the release after CRAN's acceptance. DONE but for the later reading of CRAN's check page;
the website has not rebuilt (outside outage).
**Started:** 2026-12-23 15:29 CST · **Model:** Claude Sonnet 5.6 · **Mark's picks:** "CRAN accepted it" (with
Konstanze Lauseker's email, "on its way to CRAN"); badges "All seven"; "Backlog both" (Codecov, REUSE); each TDD gate
yes, REFACTOR "Yes, tidy up".
**Commits:** claim `29b9b8d`; RED `ffda53d`; GREEN `c52a1f7`, backlog `602734c`; REFACTOR `fe6d455` (pushed);
close-out 1 `7455910`; close-out 2.
**Done:** CRAN's tarball compared with `de7d3e5` (only build files and `DESCRIPTION`'s layout and added fields); tag
`v1.0.0` pushed and the release published; `1.0.0.9000`; README; `inst/WORDLIST` "lifecycle"; CRAN's check page at
21:54 CET: 2 flavors, both OK.
**Measured:** full suite 1,249 tests, 0 failed, 0 warnings, 0 skipped; `R CMD check --as-cran` 0/0/1 (large version
component, 0 days since last update, DOI 404); gates 9/9 at `7455910` (results `c327fbbfa949`). CI on `fe6d455`: 4
jobs and pkgdown failed at dependency setup, devel still running.

#### Session 115 Handoff Evaluation (by Session 116)
**Score: 9/10.** ROI high.
- **What helped:** What You Must Do 1's numbers and commands, exact; the orient picker's order (CRAN first); 17q's
  list in What You Must Do 4, with the tarball's source commit, used as written.
- **What was missing:** CRAN's winter closure; that a heading-only NEWS block breaks a second test.
- **What was wrong:** nothing found.

**Self-assessment: 8/10.**
+ Orient in full, the claim before work; CRAN's tarball compared before tagging; the second failing test measured in a
  scratch copy before RED; CI's failure traced to the mirror's certificate, not assumed.
- **Slips:** my first README edit assumed a blank line the `.Rmd` lacks (the script stopped, nothing changed); the
  badge label's "lifecycle" was caught only by the gate run; the website is left unbuilt and CI red.
- **Corrections by Mark:** none.

### What Session 115 Did
**Deliverable:** Mark's request, an opinion on how pedkindraw and pedtools (with ribd) could each benefit from the
other's tools and methods: `docs/research/pedkindraw-pedtools-cross-benefits-2026-12.md`. DONE.
**Started:** 2026-12-05 19:35 CST, closed 2026-12-15 14:50 · **Model:** Claude Opus 5.5 · **Mark's words:** "save 1
for later; this session, opine as to how each package pedkindraw and pedtools could benefit from each others tool
sets and methodologies" (Mark stopped the orient picker; "1" was backlog `:386`, now `:389`). **Mark's picks:** "Full:
ideas in tables (Recommended)"; "Measure it (Recommended)". The close-out backlog picker was not answered ("I need to
shut down this computer").
**Commits:** claim `c7bbdb1`; work `048da52` (its message reworded by `--amend` before any push: "his" for Mark
became "Mark's"); close-out 1 `7558efd` (dragon 60, backlog pointers `:378`/`:389`, roadmap `:120`); close-out 2
(these notes, the receipt, the ledger); pushed after, with the skip marker.
**Measured:** covr 3.6.5 on the CRAN sources (2026-12-05 22:00, load 4-6): pedtools 57.55% of lines (3,214 of 5,585;
57.60% by expression), ribd 57.68% (1,878 of 3,256; 58.98%); the computing files near complete (pedtools
`ped_connected.R` 38 of 38, `ped.R` 115 of 121; ribd `kinship.R` 112 of 115), the gaps in plotting. testthat:
pedtools 183 tests, 682 expectations, 0 failed, 2 skipped by the tests; ribd 43, 185, 0 failed, 0 skipped. Read:
pedtools' parents as row numbers (`R/ped.R:125`), its components by TRUE/FALSE vectors (`R/ped_connected.R:36`);
ribd's kinship a generation at a time (`R/kinship.R:126`) and per family tree (`:69`); `validatePed()` gathers all
problems (`R/ped.R:295`); pedtools' only workflow R-hub by hand, 4 runs in its history (`gh api`). Every cited line
re-found by grep. Orient: drift 91 / 23 / 0; nprcgenekeepr `4c73e3bf2`, the same 5 commits, tree clean; runbook
section 1's diffs empty; the tarball's SHA-256 `6ffc8b9b…`; dashboard 93/100. Gates at close-out: see the receipt.

#### Session 114 Handoff Evaluation (by Session 115)
**Score: 9/10.** ROI high for Orient; the deliverable was Mark's new request, which no handoff could foresee.
- **What helped:** What You Must Do 1 (91 / 23 / 0, the 5 commits, `4c73e3bf2`, the SHA-256, the 11 paths), exact;
  the 42 backlog lines, exact; the orient picker's instructions, which gave Mark the options answered with "save 1
  for later"; the comparison's key lines (`:9`, `:241`, `:382`), exact; the two scratch library paths, which ran the
  coverage; "the Mac is shared" (the 3 R processes were VS Code's).
- **What was missing:** that S112 kept only binary builds of pedtools and ribd (no readable source), so reading
  their code meant fetching the CRAN source.
- **What was wrong:** nothing found.
- **ROI:** high.

**Self-assessment: 7/10.**
+ Orient in full, the claim before any work; a framing picker before writing (Mark took both recommendations); every
  statement about pedtools and ribd read from their source at the compared versions, and the coverage measured, not
  counted; every cited line re-found by grep; licences checked, which set what can be borrowed.
- **Slips:** my outline said pedtools stops at the first problem; its source says otherwise (caught before writing);
  a builder count of 25 that was 26 (caught before the commit); a one-reading kinship ratio in the first draft's
  summary, against dragon 59 (caught before the commit); "his" for pedtools' author in the document and for Mark in a
  commit message (both reworded before the push). The close-out backlog picker came too late: Mark had to leave, so
  it is open, and the full gate run was not done.
- **Corrections by Mark:** none.

### What Session 114 Did
**Deliverable:** backlog `:11`, the pedtools comparison's speed section: the full `ptRunTiming.R` run, then section 5
of `docs/research/pedkindraw-pedtools-comparison-2026-12.md` (5.1 seconds, 5.2 drawing, 5.3 peak memory, 5.4
pedkindraw's kinship time between measurements), its header, and section 1's and section 7's speed bullets. DONE.
**Started:** 2026-12-05 16:25 CST · **Model:** Claude Opus 5.5 · **Mark's pick:** "Run the speed timing
(Recommended)" (orient; CRAN has not answered).
**Commits:** claim `4e76a30`; work `6e3c15c` (the document and its two `-speed-` CSV files); close-out (dragon 59,
backlog `:11` out and `:386` in, `:378` given pedtools' figure, roadmap `:120`, these notes, the receipt, the
ledger); pushed after, with the skip marker.
**Measured:** the run 16:26:41-17:30:40, 597 runs (441 measured, 156 warm-ups), 588 `ok`; the 9 failures each at its
ladder's largest size (5 kinships "memory" at 100,000, 4 drawing steps "time" at synthetic_2000's 1,964-animal
tree); every run started at 54.3-86.7% idle (median 70.7), load 3.0-25.4, 57-73% of memory free, none after the full
10-minute wait; no pedtools run loaded pedkindraw nor the reverse. Kinship at 30,000: pedkindraw 46.9 s, ribd 21.8 s
(heap 9,926 against 23,092 MiB); family trees at 100,000: 15.2 against 3.66 s; layout of 979 animals 18.5 against
14.6 s; PNG 23.1 against 15.9 s. The vignette's record (`tools/timing/results/timing.csv`): `pkd_kin` 2.745 s at
10,000 and 28.094 at 30,000, heap 1,131.8 and 9,926.2 MiB, the same as the study's; `git diff --stat 7f13d98 6dfe0c6
-- R/` lists 17 files, neither `kinship.R` nor `findGeneration.R`; 3 runs each just after (17:31-17:34): pedkindraw
3.426, 3.515, 3.588 s, ribd 2.165, 2.203, 2.459 s. Largest family trees 343, 290, 979, 1,964 (both packages agree).
The two CSV files `cmp`-identical to the run's. Orient: drift 91 / 23 / 0; nprcgenekeepr `4c73e3bf2`, the same 5
commits on copied files; runbook section 1's diffs empty; the tarball's SHA-256 `6ffc8b9b…`. Gates: quality_ratchet: 9/9 pass · 0 fail · 0 unmeasured · results 09e7fafd3f17 · manifest a6ac931057b3 at `6e3c15c`, after the
timing had finished (17:37-17:51).

#### Session 113 Handoff Evaluation (by Session 114)
**Score: 9/10.** ROI high: Orient, the orient picker and the whole run went from its notes.
- **What helped:** What You Must Do 1 (91 / 23 / 0, the 5 commits, the SHA-256, the 11 paths), exact; the orient
  picker's instructions (CRAN first, else `:11` under its condition), which Mark picked; 5's commands (`ps`, `top`),
  the two library paths (both still there) and the run command, each worked as written; "run the gate run only
  after the timing has finished", followed; the key files' lines in the comparison (`:9`, `:65`, `:233`, `:235`,
  `:266`), exact; the 42 backlog lines, exact; the "1-1.5 hours" guess (the run took 64 minutes).
- **What was missing:** that the speed vignette's record (`tools/timing/results/timing.csv`) holds pedkindraw's
  figures for the same cells by the same method, the check that found the kinship time moving (dragon 59); that the
  runner prints each run's idle share, so the half-idle condition is checked by the run itself.
- **What was wrong:** nothing found. nprcgenekeepr had moved to `4c73e3bf2` (a docs commit), a snapshot, not an
  error.
- **ROI:** high.

**Self-assessment: 8/10.**
+ Orient in full, the claim before any work; the run's quiet and isolation read from its own rows; the study's
  kinship ratio checked against the project's last record and a re-run before the document stated it, and the
  document gives all three readings by what each measured; every table generated from `cells.csv` by script, not
  typed; each claim in the bullets re-checked against the runs before the commit; the gate run after the timing.
- **Slips:** a draft said every other cell's runs were within 20%, from a list filtered to cells of 1 s or more
  (ribd's 3,000-animal kinship was not; corrected before the commit); `format(signif())` printed 25.0 as `25` and 1.20
  as `1.2` (caught by eye); a reflow joined the header's `**Type:**` line (caught in the diff); I told Mark 4.56 s
  in-session where the document, rounding the same 4.555, says 4.55.
- **Corrections by Mark:** none.

### What Session 113 Did
**Deliverable:** backlog `:411` decided and applied (R183): how `methodology/HANDOFFS.md` and
`methodology/CHANGELOG.md` stop outgrowing a readable size. DONE.
**Started:** 2026-12-05 14:18 CST · **Model:** Claude Opus 5.5 · **Mark's picks**, each the recommended option: "No
answer: decide :411 (Recommended)" (orient; CRAN has not answered); "Archive; receipts as now"; "Archive it too"; "Add
two size gates". He also asked mid-session when the pedtools timing can be done (answered: the next session; the
trial it waited for has ended).
**Commits:** claim `bb1836a`; work `1c6c37f` (the `HANDOFFS.md` archive, reworded once by `--amend` before any push),
`f88a436` (the `CHANGELOG.md` archive), `afdb57b` (the two gates), `3a2fe1d` (R183); close-out (dragon 58, backlog,
these notes, the receipt, the ledger); pushed after, with the skip marker.
**Measured:** in scratch clones first: receipts 5-7 KB at S48-S52, 1,028 B on average at S108-S112 (1,397 B at
S100-S112); `CHANGELOG.md` 2,998 B a session at S108-S112 (3,529 B at S100-S112); a pointer-only receipt 561 B; a
`--force` archive in a commit of its own while S113's receipt was the claim stub, the stub finalized in a later
commit, `.verify.sh` green after each; `--cut` a whole day; both gates failing on the files before the archives and
passing after. In the repository: `HANDOFFS.md` 262,038 B to 85,875 B (29 receipts S48-S76 archived, 37 kept
S77-S113); `CHANGELOG.md` 234,818 B to 91,333 B (107 entries 2026-11-19 to 2026-11-24 archived, 76 kept); all 6
`.verify.sh` exit 0; the ratchet's `--precommit` "2 gate(s) added", exit 0. Orient: drift 91 / 23 / 0; nprcgenekeepr
`2c957ebb7`, the same 5 commits; runbook section 1's diffs empty; the tarball's SHA-256 `6ffc8b9b…`; nprcgenekeepr's
trial running at 12:24, ended by 14:30 (last rows 12:33). Gates: quality_ratchet 9/9 pass, 0 fail, 0 unmeasured at `3a2fe1d` with the close-out edits in the tree (results `deaebba200da`, manifest `a6ac931057b3`; the size gates read 86,720 B and 91,944 B), load 4-11.

#### Session 112 Handoff Evaluation (by Session 113)
**Score: 9/10.** ROI high: Orient, the orient picker and the whole `:411` decision ran from its notes.
- **What helped:** What You Must Do 1 (91 / 23 / 0, the 5 commits, `2c957ebb7`, the SHA-256, the 11 paths), exact;
  the orient picker's instructions (CRAN first, else `:411`), which Mark picked; 5's arithmetic (261,900 B, 244 B,
  S112's stub 145 B, receipts 758 and 942 B) and "measure what each choice leaves before the picker, in a scratch
  copy (Learning 17)", which set the session's method; the 43 backlog lines, each exact; the trial's PID and log
  folder, which let S113 see it end.
- **What was missing:** that `methodology_trim.py` warns against trimming while the newest receipt is a stub, which
  sets the order of the archive and the close-out (found by reading the framework; dragon 58); and that the tool
  writes its own `CHANGELOG.md` entry.
- **What was wrong:** nothing found. "nprcgenekeepr's trial ... no time limit" read as a long wait; it was a one-case
  check that ended within 10 minutes of S113's Orient (a snapshot, not an error).
- **ROI:** high.

**Self-assessment: 8/10.**
+ Orient in full, the claim before any work; every option measured in a scratch clone before the picker (Learning 17),
  so the picker stated sizes, rates and the proof's result, and Mark took each recommendation first try; the tool's
  advice on order tested rather than assumed; every proof run after each commit; the gate's `why` says its threshold
  is the tool's budget, not a measured value.
- **Slips:** the first archive commit's message carried a garbled clause, reworded by `--amend` before any push; a
  CHANGELOG source tag first written `[BL-411]` (a line number), retagged `[BL-handoffs-growth]` before the claim
  commit; Orient reported the trial as the speed runs' blocker, and it ended 9 minutes later (re-checked when Mark
  asked).
- **Corrections by Mark:** none.
