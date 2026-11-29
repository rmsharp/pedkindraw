# Session Notes

**Purpose:** Continuity between sessions. Each session reads this first and writes to it before closing out.

**This file is transient — it is overwritten every session** (*"what's next, what traps?"*).
The cumulative, append-only record of *what was done, ever* lives in `CHANGELOG.md`; the commit SHA is the shared key.
At close-out, distill the durable outcome into a `CHANGELOG.md` entry — do not copy this handoff into it.

---

## ACTIVE TASK
**Task:** Phase 17, the CRAN submission (`docs/planning/cran-submission-plan.md`). 17a-17o DONE (S33-S102); G1-G17
DONE (S42-S77); the hand test DONE (S103, R175) and its fixes H1-H4 (S104-S107, R176-R179).
**S108: 17n again DONE (R180):** every item of 17n's list on a `git archive` of `de7d3e5` (the package files as at
`6dfe0c6`). **The new tarball:** `pedkindraw_1.0.0.tar.gz` at the repository root (git-ignored), 1,731,455 B,
SHA-256 `6ffc8b9bf776a91a3e7044181c0443de299a8d683d2a13e26619c34b2fd464c9`. The old `abb78758…` was moved to the
scratchpad (it will not be submitted). The tree is frozen again (R172).
**Next: 17o again** (plan `:1143`; H1-H4's "Then" `:1328`): runbook sections 1-7 with the new tarball, then the
runs, then `cran-comments.md`'s results lines refilled; then 17p (Mark's).
**Status:** no work in progress. The tree is clean but `pedkindraw.Rproj` (Mark's). S108 changed documents only and
pushed them with the skip marker; the package's CI is `6dfe0c6`'s (R-CMD-check run 46218390539 5/5 `Status: OK`).
**The orient picker:** "(Recommended)" on 17o again. Name the rest of the backlog in the question (41 items, `grep -n
'^- \[ \]' methodology/BACKLOG.md`, each line re-found after S108's close-out 1, the last edit to the file): outside
the shipped files READY `:11`, `:168`, `:177`, `:187`, `:202`, `:274`, `:283`, `:292`, `:299`, `:308`, `:318`,
`:324`, `:338`, `:343`, `:394`, `:413`; changing shipped files (only by Mark's pick; the tree is frozen, R172) `:29`,
`:39`, `:45`, `:55`, `:64`, `:97`, `:208`, `:378`; after acceptance `:355`, `:364`; NEEDS DECISION `:73`, `:81`,
`:90`, `:103`, `:239`, `:261`, `:384`, `:404`; "Waiting on Mark" `:131`, `:138`, `:145`, `:157`. Not offered: `:114`
(an nprcgenekeepr session, R101), `:20` and `:125` (BLOCKED on acceptance). Re-run the grep at Orient.
**Say in the orient report that `:404` (`HANDOFFS.md`'s growth) is now forcing itself:** with S108's receipt the file
is 257,923 B, 4,221 B under the 262,144 B where a default read returns nothing (S108's receipt 1,164 B): room for
S109's receipt if it is short, and perhaps two more. Offer `:404` as the second option.
**Session boundary:** 17o again's first session (the runbook edited and the runs started), then close out.
**Priority:** HIGH (the release waits on 17o).

### What You Must Do
1. Orient; drift tool (expect **91 functions, 23 differ, 0 without a row**); nprcgenekeepr's log on the copied files,
   `files=($(grep -l 'Copied from nprcgenekeepr' R/*.R tests/testthat/*.R | xargs -n1 basename | sed 's#^#*/#'));
   git -C ../nprcgenekeepr log --oneline baef1e12c..HEAD -- "${files[@]}"`: the same 4 commits (`4283e3502`,
   `a85311021`, `392dd347e`, `471589138`), nprcgenekeepr at `3e06730c5` (S108's Orient and end).
2. **The tarball:** `shasum -a 256 pedkindraw_1.0.0.tar.gz` at the root must read `6ffc8b9b…2fd464c9`. If it is gone,
   the scratchpad copy is `/private/tmp/claude-501/-Users-rmsharp-Development-pedkindraw/1acd4b86-31fe-4cc0-995c-560b4a51c14f/scratchpad/n17/check/pedkindraw_1.0.0.tar.gz`
   (a reboot clears it); a rebuild gives a new SHA-256, and the runbook's record then names that one.
3. **17o again**, `docs/planning/cran-submission-runbook.md`: section 1 (`:30`) compares with `2456253`, which now
   prints H1-H4's changes, so change its commit to `6dfe0c6` (the package files 17n checked) and recount its "276
   tracked files" (H1-H4 added test files); section 2 (`:43`, the SHA-256 at `:49`, the size `:45`) and the record
   (`:146`-`:148`) to the new tarball; the intro's "They will run again" (`:16`). The runs (sections 3-5: win-builder
   x3, the macOS builder tried once more, R-hub) start only on Mark's pick in that session (D9, R173): his S101 pick
   does not carry over. win-builder's R-devel queue has held an upload 3 h 47 min (dragon 34), so reading the
   results and refilling `cran-comments.md` (`:19`) may be a second session.
4. Then 17p, Mark's upload (runbook section 8, `:136`). A second hand test of what changed is offered if Mark wants
   one (plan `:1328`).
5. **CI on every push:** five jobs, without renv. Known flakes `:208`, `:239`, `:261` (rerun a failed job once).
   Read each job's `Status:` line, not only the run's conclusion.

### Gotchas
- **The tree is frozen (R172).** Any shipped-file change reopens 17n (about 2.5 hours with the A/B) and needs a new
  tarball; it needs Mark's pick first. The runbook and `cran-comments.md` are not in the tarball (`.Rbuildignore`).
- **The speed page is the dated record (R180):** its PNG save at 300 reads 2.46 s; tonight the record's own code
  read 2.57-2.67 s and HEAD +6% on it, +1.2% of that from H2. Not a change to make; say so if a reviewer asks.
- **A transient GitHub 503** for `README.md`'s link to `DIVERGENCE.md` showed once in an incoming check (dragon 53):
  re-read the URL with `tools:::check_url_db(tools:::url_db_from_package_sources(<dir>))` before rerunning a check.
- **The scratch R home** (dragon 45) sees `~/Library/R/arm64/4.6/library` (openxlsx, visNetwork) unless
  `R_LIBS_USER` is set too; S108 set it to renv's library.
- **Load (dragon 51):** S108's suite ran at load 54-95 from outside work (Dropbox, another project's Python) and
  passed in 1,008 s. Read `uptime` first; if a picture test fails under load, rerun the file once, then the suite.
- **testthat's progress reporter stops after 10 failures**: count failures with `reporter = "silent"` and
  `as.data.frame()`.
- **`htmltools` is not in `DESCRIPTION`:** build a test page with `htmlwidgets::saveWidget()` (dragon 52).
- **R's event loop (dragon 50):** the paused-Chrome test (`test_savePedigreeDiagram.R:670`) runs the loop mid-suite.
- **The 11-second-start PNG test** found a process left after its save in 3 of 17 runs (backlog `:274`): rerun once.
- **websocketpp's "[warning] got non-close frame while closing"** prints in logs (backlog `:283`); not a failure.
- **A scratch copy of the tree (`git archive HEAD | tar -x -C <dir>`) runs only with renv's library and no
  `.Rprofile`:** `env -u RENV_PROJECT R_LIBS=<lib> R_LIBS_USER=<lib> Rscript --no-init-file ...`; a test run there
  leaves an empty `tests/testthat/_snaps` (remove it before building from the copy).
- **The fidelity tool's sixth set-aside (S104):** `putBackNprcgenekeeprTie()` (`tools/compareResultsWithNprcgenekeepr.R:620`)
  needs `sweepMinSepBackstop()`'s `order()` call text (`R/makePedigreeDiagramData.R:1337`) unchanged.
- **RStudio cannot open a file in Claude's scratchpad:** a script Mark runs goes under his home folder (dragon 48).
- **While Mark tests or asks, answer each question; no close-out picker until he says he has finished** (memory).
- **The rulings table's R172 and R173 rows have 2 of its 4 cells** (`docs/planning/standalone-pedigree-package-plan.md`
  `:357`-`:358`), left as found; R174-R180 (`:359`-`:365`) have all 4.
- **Seen, not acted on (S104):** in ED5PDV's drawing the dashed "same animal" line from 5LDNWE runs through D1WP48's
  label. Not a backlog item; say so to Mark if a drawing session meets it.
- **Say why before running a check the plan does not list** (S100).
- **Carried:** `"${VAR:?}"` in `rm -rf`; zsh does not split an unquoted variable (use an array); local runs use
  renv's lock (Bioconductor 3.23), CI does not; run the full suite alone; backslashes in `Rscript -e` go in a file;
  the 5-file cap splits commits; `CLAUDE.md` is over its budget (learnings go to the cran plan's dragons, now 53);
  keep the receipt short (`:404`); the ratchet's run takes 12-20 min.
- **Words:** describe each result by what it measured, never call one "real" (memory, S84).

### Key files
- The CRAN plan `docs/planning/cran-submission-plan.md`: status `:39`; 17n `:1053` (DONE again `:1104`); 17o `:1143`;
  "Phases H1-H4" `:1205` (Then `:1328`); 17p `:1335`; session map `:1394`; dragons 52 `:1697`, 53 `:1708`.
- `docs/planning/cran-submission-runbook.md`: intro `:16`; section 1 `:30`; 2 `:43`; 3 `:57`; 4 `:77`; 5 `:89`;
  6 `:104`; 7 `:124`; 8 `:136`; the record `:144`. `cran-comments.md`: results `:19`.
- `docs/planning/standalone-pedigree-package-plan.md`: Next `:118`; R180 `:365`. `methodology/ROADMAP.md:120`.
- `docs/planning/pedkindraw-timing-plan.md`: the amendments' S108 list (17n's bullet, after S100's).
- `methodology/BACKLOG.md:208` (the Chrome start hang; S108's warm-up `:229`).

### How You Will Be Evaluated
The user rates every session's handoff. Your handoff will be scored on:
1. Was the ACTIVE TASK block sufficient to orient the next session?
2. Were key files listed with line numbers?
3. Were gotchas and traps flagged?
4. Was the "what's next" actionable and specific?

---

## Session History

*Session history accumulates below this line. Newest session at the top.*
### What Session 109 Did
**Deliverable:** 17o again (plan `:1143`; H1-H4's "Then" `:1328`): the runbook pointed at S108's tarball
(`6ffc8b9b…`), then the outside runs on Mark's pick (D9) (IN PROGRESS).
**Started:** 2026-11-29 03:26 CST · **Model:** Claude Opus 5.5 · **Mark's pick:** "17o again (Recommended)" (orient
picker).
**Status:** Session claimed. Work beginning.
**Ledger:** `CHANGELOG: pending` -- the claim commit's `CHANGELOG.md` entry says (in progress); Phase 3F records the
rest. Until close-out, this line is the crash breadcrumb for the next session's reconcile.

### What Session 108 Did
**Deliverable:** 17n again (plan `:1053`; H1-H4's "Then"), the full local gate on a new tarball. DONE (R180).
**Started:** 2026-11-29 01:11 CST · **Model:** Claude Opus 5.5 · **Mark's picks (each the recommended option):**
"17n again" (orient); "Record it; 17n done" (the speed page).
**Commits:** claim `de7d3e5`; close-out 1 `8135cc0` (plans, R180, dragon 53, timing plan, roadmap, backlog `:208`);
close-out 2 (these notes, the receipt, the ledger); pushed after, documents only, with the skip marker.
**Measured** (on a `git archive` of `de7d3e5` in the scratchpad; load 5-144 from outside work): the tarball
1,731,455 B, `6ffc8b9b…`; `--as-cran` `Status: 1 NOTE` (R16's), 110 s; CRAN-mode `[ FAIL 0 | WARN 0 | SKIP 27 |
PASS 2719 ]` 34.9 s; depends-only (a scratch R home of the 29 standard packages, `RHOME`) CRAN mode 1 NOTE, `SKIP 59`,
`PASS 1365`; `NOT_CRAN=true` `SKIP 234`, `PASS 11831` twice, the first NOTE also a GitHub 503 (gone at once: R's URL
check 0 problems in 3 runs), the second R16's only; suite 113 files, 1,247 tests, 17,447 expectations, 0 failed, WARN
0, 1,008 s; lint 0; roxygen unchanged; coverage 9 of 3,805 never run (S100's 9); drift 91 / 23 / 0; fidelity 600 of
600, 24 by H1's rule; Bioconductor 3.24 (MD5s the index's) 30 files, 378 tests, 0 failed, build and check 1 NOTE;
the speed page: parsed code (H4 help only), A/B against the record (pages -1.3% to +3.1%; PNG at 300 +6.1%), and a
second round with `2456253` as a third build (+1.2% from it to HEAD); 1 of 140 timed runs printed no TIMING line
(63 s, output not kept).

#### Session 107 Handoff Evaluation (by Session 108)
**Score: 9/10.** ROI high: Orient, the orient picker and the gate's whole list ran from its notes.
- **What helped:** What You Must Do 1 (91 / 23 / 0, the 4 commits, `3e06730c5`), exact; the 41 backlog lines, each
  exact; 3's 17n list with what H1, H2 and H4 would change (the put-back's 24 and 600 of 600, H4's help-only change,
  `later`, H1's new statements: 3,802 to 3,805), each as predicted; the scratch-copy recipe; "read `uptime`"; the
  `HANDOFFS.md` numbers, which set the orient report's warning.
- **What was missing:** where the scratch R home's recipe is written (17l's DONE paragraph, found by grep); that it
  sees the personal library unless `R_LIBS_USER` is set; that S100's A/B base was the record's code `7f13d98`, not
  `2456253` (the timing plan's amendments); that 17n puts the tarball at the root (runbook section 2).
- **What was wrong:** nothing found.
- **ROI:** high.

**Self-assessment: 8/10.**
+ Orient in full, the claim before any work; every item of 17n's list measured; the A/B's +6% cell isolated by a third
  build before the picker, so the picker stated measured shares; the 503 traced with R's own URL check and the check
  rerun to R16's NOTE; the scratch copy proved equal to the archive before the 3.24 build.
- **Slips:** the A/B script kept only the TIMING line, so the one failed warm-up's reason is lost (dragon 53); a
  backlog sentence first carried uncounted numbers ("103 runs, 27 saves"; 139 and 83, recounted before the commit);
  the coverage sentence first credited H1 alone with the moved lines (H2's too); a printout with a mis-passed
  environment variable; the 3.24 test run's empty `_snaps` folder (removed before the build).
- **Corrections by Mark:** none; both picks first try.

### What Session 107 Did
**Deliverable:** H4 (R175 finding 4; plan "Phases H1-H4"), saying how to move around a drawing, under strict TDD.
DONE (R179).
**Started:** 2026-11-28 19:47 CST · **Model:** Claude Opus 5.5 · **Mark's picks:** "H4: how to move a drawing" (orient);
the places "The two vignettes", "The README (it ships)", "drawPedigreeDiagram()'s help" (not "The app's Diagram
tab"); "Above the drawing" (unused, no app line); "Everything measured"; "No buttons; words only"; "Yes, proceed to
RED", "Yes, proceed to GREEN", "Yes, proceed to REFACTOR" (each the recommended option where one was marked).
**Commits:** claim `e96d700`; RED `85e2ab2`; GREEN 1 `cd32c3e` (vignettes, help); GREEN 2 `9f42d3a` (README);
REFACTOR `6dfe0c6`; push 1 (`6eee495..6dfe0c6`; R-CMD-check run 46218390539 5/5 `Status: OK`, macOS at attempt 3 by
Mark's pick, Ubuntu release at 2: backlog `:257` and `:208`); close-out 1 `b12a301` (plans, R179, dragon 52, roadmap, backlog);
close-out 2 (these notes, the receipt, the ledger), pushed after.
**Measured:** the extension was not connected, so chromote's DevTools events on the README's drawing, reading the vis
network: the wheel zooms at the pointer (0.84 to 0.92), a sideways-only wheel nothing, Ctrl (a pinch) zooms; on a
long page the wheel scrolls until the drawing reaches the pointer, then zooms it (scroll held at 1,620, zoom 0.84 to
0.61), and scrolls the page with the pointer beside it; a drag from blank space moves the view, from an animal that
symbol alone; a click highlights and fills "Select by id" (the help said "A click does nothing"); double-click
nothing; a reload restores the view; navigation buttons cover the drawing's corners. Drafts on a scratch copy
before the RED picker: docs tests 26 of 26 failing, with GREEN's words 26 of 26 passing; the guard 23 of 23 in 3 of
3 runs, 8 failing with zoom and drags off. RED, GREEN and REFACTOR as predicted; each document byte for byte the
measured draft; suites 1,247 tests, 17,447 expectations, 0 failed, WARN 0 (GREEN 1,025 s, REFACTOR 925 s, each
test's count equal); lint 0; roxygen unchanged; drift 91 / 23 / 0.

#### Session 106 Handoff Evaluation (by Session 107)
**Score: 9/10.** ROI high: Orient, the orient picker and H4's framing picker ran from its notes.
- **What helped:** What You Must Do 1 (91 / 23 / 0, the 4 commits, `3e06730c5`), exact; the 42 backlog lines, every
  one exact (re-found after close-out 1, and close-out 2b said it touched only the ledger); 2's H4 list (the places
  with their lines, `R/pedigreeApp.R:859`, `vignettes/drawing.Rmd:20`, `vignettes/pedkindraw.Rmd:185`,
  `README.Rmd:26`/`:138` making `README.md:18`/`:125`, each exact; "check each statement in Chrome before writing
  it"; ask before the README), which set the framing picker; the README render gotcha; "read `uptime`"; the
  scratch-copy recipe, used for every draft run.
- **What was missing:** that `htmltools` is not in `DESCRIPTION` (a draft test used it; found before RED); that new
  test files go in `slowTestFiles.txt`; that `?drawPedigreeDiagram` said "A click does nothing" (found by reading);
  the command that installs the package for the README render (found).
- **What was wrong:** nothing found.
- **ROI:** high.

**Self-assessment: 8/10.**
+ Orient in full, the claim before any work; every statement measured in Chrome before the framing picker, which
  found the long-page trap and the help's wrong sentence; the tests and the words drafted and run on a scratch copy
  before the RED picker, its counts exact at RED; the guard shown to fail with the moves off; GREEN byte for byte;
  REFACTOR's 1,247 tests' counts equal to GREEN's.
- **Slips:** a doubled path and a reload that dropped the page helpers in the first measurement runs; the first full
  suite started with an unset output variable (stopped and restarted); a backslash in `Rscript -e` (a carried
  gotcha); draft slips caught before RED: a tolerance too tight, `htmltools::`, a file name out of the list's order,
  and a header claiming a trackpad measurement that was DevTools wheel events.
- **Corrections by Mark:** none; every pick first try.

### What Session 106 Did
**Deliverable:** H3 (R175; plan "Phases H1-H4"), the speed page's two computation tables headed by what each holds,
with a paragraph saying why they are split, under strict TDD. DONE (R178).
**Started:** 2026-11-28 15:12 CST · **Model:** Claude Opus 5.5 · **Mark's picks (each the recommended option):**
"H3: speed page headings" (orient); "Say what they hold" (the words); "Yes, proceed to RED", "Yes, proceed to
GREEN", "Yes, proceed to REFACTOR".
**Commits:** claim `b19e40f`; RED `228cddd`; GREEN `8edf549`; REFACTOR `4550332` (`.speedInOrder()`); push 1
(`6d0c826..4550332`); close-out 1 `b0a18bf` (plans, R178, dragon 51, roadmap, backlog); close-out 2 (these notes,
the receipt, the ledger), pushed after.
**Measured:** the first table is exactly the 10 computations nprcgenekeepr's comparison timed on 2026-11-02 (its
section 7.1, the same names), 6 in all three packages; the second 15, 9 in all three, so the split was history.
Both wordings run on scratch copies before the picker: the checker 8 tables, 1,218 cells, 0 problems; the page's
85 doc-test expectations pass; the paragraph's claim counted on the records (`speedTables()`). "function" became
"computation" before the picker (the drawing functions have counterparts too). The checker refuses a digit in the
prose that no table holds, so the paragraph gives no count. RED predicted and got 8 of 10 failing in the headings
test; the guard test passes from the start and fails 1 of 7 with the first table's two-package rows deleted. GREEN:
the page byte for byte the picker's (`cmp`), rendered to HTML with the three headings; suite 17,398, 0 failed, WARN
0 on its second run (the first, at load 54-66 from outside work, failed the picture comparison once, backlog `:244`;
the file alone then 1 failure, then 0). REFACTOR: each test's count equal to GREEN's, and on RED's page the same 8
failures.

#### Session 105 Handoff Evaluation (by Session 106)
**Score: 8/10.** ROI high: Orient, the orient picker and H3's approach ran from its notes.
- **What helped:** What You Must Do 1 (91 / 23 / 0, the 4 commits, `3e06730c5`), exact; 2's H3 lines ("a picker on
  the words first", "`tools/checkSpeedTables.R` must pass unchanged", say in the pre-RED picker what RED tests, a
  test of the page's text), which set the session's shape; key files `vignettes/speed.Rmd:71` and `:137`, exact; the
  scratch-copy recipe (renv's library, `--no-init-file`), used for every draft run; "rerun once and say so" for a
  flaky Chrome test, applied to the picture comparison; the NEWS rule.
- **What was missing:** that the checker refuses a digit in the prose no table holds (`speedProseNumbers()`), the
  main limit on the new sentence's words (found by reading `tools/timing/speedTables.R`); where the page's words are
  tested (`test_speedVignetteDocs.R`, found by grep); that `README.md` is made from `README.Rmd` (for H4, found now).
- **What was wrong:** the orient picker's backlog lines from `:275` on were each 2 short: close-out 2b added 2 lines
  to the item at `:268` after the notes were written (found by re-running the grep at Orient).
- **ROI:** high.

**Self-assessment: 8/10.**
+ Orient in full, the claim before any work; the split's cause read in the study itself before the picker; both
  wordings measured on scratch copies, the claim counted on the records and kept as a guard test whose failure was
  shown; RED's count predicted exactly; GREEN's text proved identical to the picked text; the flake traced to a
  recorded backlog item and the outside load, rerun, and recorded, not passed over.
- **Slips:** an `Rscript -e` with backslashes (a carried gotcha); a sed patch of the drafts that left a long line
  (rewritten); the first full GREEN run started without reading the load; close-out 1's first draft said "the
  rerun passed" (the file's first rerun failed once) and put load 6-9 on the wrong run, both corrected before its
  commit; the guard test passes at RED (said in the RED picker).
- **Corrections by Mark:** none; every pick first try.
