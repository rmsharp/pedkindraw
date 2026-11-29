# Session Notes

**Purpose:** Continuity between sessions. Each session reads this first and writes to it before closing out.

**This file is transient — it is overwritten every session** (*"what's next, what traps?"*).
The cumulative, append-only record of *what was done, ever* lives in `CHANGELOG.md`; the commit SHA is the shared key.
At close-out, distill the durable outcome into a `CHANGELOG.md` entry — do not copy this handoff into it.

---

## ACTIVE TASK
**Task:** Phase 17, the CRAN submission (`docs/planning/cran-submission-plan.md`). 17a-17o DONE (S33-S102); the gap
phases G1-G17 DONE (S42-S77); the hand test DONE (S103, R175), its four fixes H1-H4 DONE (S104-S107, R176-R179).
**S107: H4 DONE (R179):** the two vignettes (`vignettes/drawing.Rmd:20`, `vignettes/pedkindraw.Rmd:185`), the README
(`README.Rmd:138`, `README.md:124`) and `?drawPedigreeDiagram` (`R/drawPedigreeDiagram.R:166`) say how to move around
a drawing, each statement measured in Chrome and held there by `tests/testthat/test_drawPedigreeDiagramMoves.R`.
**Next: 17n again** (plan `:1053`; H1-H4's "Then" `:1290`): the full local gate on a new tarball; then 17o again;
then 17p. **`abb78758…` will not be submitted.**
**Status:** no work in progress. The tree is clean but `pedkindraw.Rproj` (Mark's). H4's code pushed
(`6eee495..6dfe0c6`; CI: R-CMD-check run 46218390539: all 5 jobs `Status: OK`, each `FAIL 0 | WARN 0`, macOS at attempt 3 (the app's click test, backlog `:257`, failed attempts 1 and 2), Ubuntu release at attempt 2 (a Chrome start hang, `:208`), the other three at attempt 1; pkgdown 46218390470 success); the close-out pushed after it with the skip marker.
**The orient picker:** "(Recommended)" on 17n again (R175: after the four fixes, 17n and 17o again, then 17p). Name
the rest of the backlog in the question (41 items, `grep -n '^- \[ \]' methodology/BACKLOG.md`, each line re-found
after S107's close-out 2, the last edit to the file): outside the shipped files READY `:11`, `:168`, `:177`, `:187`,
`:202`, `:270`, `:279`, `:288`, `:295`, `:304`, `:314`, `:320`, `:334`, `:339`, `:390`, `:409`; changing shipped files
(only by Mark's pick; the tree freezes at 17n, R172) `:29`, `:39`, `:45`, `:55`, `:64`, `:97`, `:208`, `:374`; after
acceptance `:351`, `:360`; NEEDS DECISION `:73`, `:81`, `:90`, `:103`, `:235`, `:257`, `:380`, `:400`; "Waiting on
Mark" `:131`, `:138`, `:145`, `:157`. Not offered: `:114` (an nprcgenekeepr session, R101), `:20` and `:125`
(BLOCKED on acceptance). Re-run the grep at Orient. **Say in the orient report that `:400` (`HANDOFFS.md`'s growth)
is near forcing itself:** the file is 256,759 B with S107's receipt, 5,385 B (3 or 4 receipts) under the
262,144 B where a default read returns nothing.
**Session boundary:** 17n again, then close out.
**Priority:** HIGH (the release waits on 17n and 17o).

### What You Must Do
1. Orient; drift tool (expect **91 functions, 23 differ, 0 without a row**); nprcgenekeepr's log on the copied files,
   `files=($(grep -l 'Copied from nprcgenekeepr' R/*.R tests/testthat/*.R | xargs -n1 basename | sed 's#^#*/#'));
   git -C ../nprcgenekeepr log --oneline baef1e12c..HEAD -- "${files[@]}"`: the same 4 commits (`4283e3502`,
   `a85311021`, `392dd347e`, `471589138`), nprcgenekeepr at `3e06730c5` (S107's Orient and each of its gates).
2. **macOS's app click test** (backlog `:257`) failed attempts 1 and 2 of H4's push and passed at the third
   (Mark's pick): the first CI run with S107's Chrome guard, which runs just before it in the same shared
   browser; here the click test passed in all 3 of S107's full suites, each with the guard before it. If 17n's
   push meets it again, say so to Mark before rerunning more than once.
3. **17n again**, every item of plan `:1053`'s list, on a `git archive` of HEAD in the scratchpad: a new tarball and
   SHA-256; `R CMD check --as-cran` `Status: 1 NOTE` (R16's); the CRAN-mode test time; the depends-only check
   (dragon 45); the suite tallied by hand; lint 0; roxygen unchanged; coverage (17n's 9 of 3,802 never run; H1 added
   statements); the drift tool and the fidelity tool (H1 changed a function its cases call: expect R176's put-back,
   24 results changed by the rule and 600 of 600 with nprcgenekeepr's rule put back); Bioconductor 3.24 (S99's
   recipe); `uptime` recorded. The speed page: `git diff 2456253 -- R DESCRIPTION NAMESPACE` lists H1's code
   (`sweepMinSepBackstop()`, inside timed calls: time the changed cells A/B as S100 did), H2's (`.closeChrome()`;
   `later` in Suggests, so the check's dependency lines change) and H4's `R/drawPedigreeDiagram.R`, whose change is
   help text only (compare the parsed code); H3 changed the page's words, not its numbers. Then the tree freezes
   (R172).
4. After 17n: 17o again (runbook sections 1-7 with the new SHA-256, section 2 `:43`; `cran-comments.md`'s results
   lines refilled), then 17p (Mark's).
5. **CI on every push:** five jobs, without renv. Known flakes `:208`, `:235`, `:257` (rerun a failed job once).
   Read each job's `Status:` line, not only the run's conclusion.

### Gotchas
- **The tree freezes again at 17n (R172).** H1-H4 are done; any other shipped-file change needs Mark's pick first.
- **S107's Chrome guard** (`tests/testthat/test_drawPedigreeDiagramMoves.R`) sends DevTools mouse and wheel events
  with pauses of 0.3-0.5 s: 3 of 3 runs of the file and both full suites passed here, at loads up to 77. If a CI job
  fails it, rerun the job once, then read which expectation, before changing anything.
- **`README.md` is made from `README.Rmd`:** install the current package first (S107: from the root,
  `env -u RENV_PROJECT R_LIBS=<lib> R_LIBS_USER=<lib> R CMD INSTALL --no-test-load --library=<lib> .`, `<lib>` from
  `Rscript -e 'cat(renv::paths$library())'`), then `rmarkdown::render("README.Rmd")`. `test_releaseTextDocs.R:54`,
  `test_runPedigreeAppDocs.R:24` and `test_drawPedigreeDiagramMovesDocs.R` read both files.
- **Don't reuse the old tarball:** 17n's new SHA-256 replaces `abb78758…` in runbook section 2 (`:43`), and
  `cran-comments.md`'s results lines are refilled from 17o's new runs.
- **Load (dragon 51):** S107's two full suites ran at load averages of 14-77 from outside work (Spotlight's
  `mds_stores`, other projects' Python and vitest), 1,025 s and 925 s, and both passed. Read `uptime` first; if a
  picture test fails under load, rerun the file once, then the suite, and say so.
- **testthat's progress reporter stops after 10 failures** (S107): count a RED file's failures with
  `reporter = "silent"` and `as.data.frame()`.
- **`htmltools` is not in `DESCRIPTION`:** a test calling `htmltools::` gives the check's unstated-dependency
  warning; build a test page with `htmlwidgets::saveWidget()` (dragon 52).
- **The Claude in Chrome extension was not connected in S107;** chromote's DevTools events and the vis network
  (`document.querySelector('[id^=graph]').chart`) served for every check (dragon 52).
- **R's event loop (S105, dragon 50):** chromote's timers print only when `later`'s loop runs; the paused-Chrome test
  (`test_savePedigreeDiagram.R:670`) runs the loop mid-suite, so a new unhandled promise in an earlier test fails it.
- **`tests/testthat/test_chromeTeardowns.R` requires at least 20 teardown closes** (`:39`); 21 with S107's file.
- **The 11-second-start PNG test** found a process left after its save in 3 of 17 runs (backlog `:270`): rerun once.
- **websocketpp's "[warning] got non-close frame while closing"** prints in terminals and logs (backlog `:279`); not a
  failure.
- **A scratch copy of the tree (`git archive HEAD | tar -x -C <dir>`) runs only with renv's library and no
  `.Rprofile`:** `env -u RENV_PROJECT R_LIBS=<lib> R_LIBS_USER=<lib> Rscript --no-init-file ...`; `devtools` is not
  in renv's library.
- **The fidelity tool's sixth set-aside (S104):** `putBackNprcgenekeeprTie()` (`tools/compareResultsWithNprcgenekeepr.R:620`)
  needs `sweepMinSepBackstop()`'s `order()` call text (`R/makePedigreeDiagramData.R:1337`) unchanged.
- **RStudio cannot open a file in Claude's scratchpad:** a script Mark runs goes under his home folder (dragon 48).
- **While Mark tests or asks, answer each question; no close-out picker until he says he has finished** (memory).
- **The rulings table's R172 and R173 rows have 2 of its 4 cells** (`docs/planning/standalone-pedigree-package-plan.md`
  `:357`-`:358`), left as found; R174-R179 (`:359`-`:364`) have all 4.
- **Seen, not acted on (S104):** in ED5PDV's drawing the dashed "same animal" line from 5LDNWE runs through D1WP48's
  label. Not a backlog item; say so to Mark if a drawing session meets it.
- **Say why before running a check the plan does not list** (S100).
- **Carried:** `"${VAR:?}"` in `rm -rf`; zsh does not split an unquoted variable (use an array); local runs use
  renv's lock (Bioconductor 3.23), CI does not; run the full suite alone (11-17 min); backslashes in `Rscript -e` go
  in a file (S107 slipped on it too); the 5-file cap splits commits; `CLAUDE.md` is over its budget (learnings go to
  the cran plan's dragons, now 52); `methodology/HANDOFFS.md` about 257 KB: keep the receipt short; the ratchet's
  run takes 12-20 min.
- **Words:** describe each result by what it measured, never call one "real" (memory, S84).

### Key files
- The CRAN plan `docs/planning/cran-submission-plan.md`: status `:39`; 17n `:1053`; 17o `:1105`; "Phases H1-H4"
  `:1167` (H4 `:1259`, DONE `:1266`, Then `:1290`); 17p `:1297`; session map `:1332`; dragons 51 `:1647`, 52 `:1659`.
- `docs/planning/cran-submission-runbook.md`: section 2 `:43`; section 8 `:136`.
- `docs/planning/standalone-pedigree-package-plan.md`: Next `:118`; R179 `:364`. `methodology/ROADMAP.md:120`.
- H4's work: `vignettes/drawing.Rmd:20`; `vignettes/pedkindraw.Rmd:185`; `README.Rmd:138` (`README.md:124`);
  `R/drawPedigreeDiagram.R:166`; `tests/testthat/test_drawPedigreeDiagramMovesDocs.R` (the words, `.movesWords`);
  `tests/testthat/test_drawPedigreeDiagramMoves.R` (`.movesPage()` `:36`, `.movesHelpers()` `:66`, the tests `:133`,
  `:165`, `:185`); `tests/testthat/slowTestFiles.txt:38`-`:39`.

### How You Will Be Evaluated
The user rates every session's handoff. Your handoff will be scored on:
1. Was the ACTIVE TASK block sufficient to orient the next session?
2. Were key files listed with line numbers?
3. Were gotchas and traps flagged?
4. Was the "what's next" actionable and specific?

---

## Session History

*Session history accumulates below this line. Newest session at the top.*
### What Session 108 Did
**Deliverable:** 17n again (plan `:1053`; H1-H4's "Then" `:1290`): the full local gate on a new tarball from a
`git archive` of HEAD, every item of 17n's list, then the tree freezes (R172) (IN PROGRESS).
**Started:** 2026-11-29 01:11 CST · **Model:** Claude Opus 5.5 · **Mark's pick:** "17n again (Recommended)" (orient
picker).
**Status:** Session claimed. Work beginning.
**Ledger:** `CHANGELOG: pending` -- the claim commit's `CHANGELOG.md` entry says (in progress); Phase 3F records the
rest. Until close-out, this line is the crash breadcrumb for the next session's reconcile.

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

### What Session 105 Did
**Deliverable:** H2 (R175; plan "Phases H1-H4"), the Chrome "Browser.close" timeout message RStudio's Test Package
printed twice, reproduced, traced and fixed under strict TDD; and why RStudio counted 17,354 expectations. DONE (R177).
**Started:** 2026-11-28 08:58 CST · **Model:** Claude Opus 5.5 · **Mark's picks (each the recommended option):**
"H2: Chrome message" (orient); "Package and tests", "Pause Chrome first", "Record it, no fix" (pre-RED); "Yes,
proceed to RED", "Yes, proceed to GREEN", "Yes, proceed to REFACTOR"; "Fix it now, in H2" (CI's NOTE).
**Commits:** claim `bf26fa6`; RED `2c853e4`; GREEN 1 `6c04591` (`.closeChrome()`); GREEN 2a-2d `35d5b7d`, `5e05d0f`,
`c8f380b`, `cc5a6d3` (the 20 teardowns); REFACTOR `1f9b0da` (`.chromeProcesses()`, `.expectChromeGone()`); push 1
(`0e28def..1f9b0da`, CI run 46178314395: 3 Ubuntu NOTEs); close-out 1 `526393f` (plans, R177, dragon 50, roadmap,
backlog); the test's fix `fffadd7` (Mark's pick "Fix it now, in H2"), push 2 (`1f9b0da..fffadd7`, CI run
46184940902); close-out 2 (these notes, the receipt, the ledger, the fix in the plan and R177), pushed after.
**Measured:** chromote 0.5.1's `Chromote$close()` sends "Browser.close" with `wait_ = FALSE`, never handles the
promise, and closes the socket; its timer (`promise_timeout()` on the browser's child loop, `default_timeout`)
rejects it once R's global loop runs past the timeout, and promises `cat()`s the line to stderr. Reproduced in
`Rscript` by running `later::run_now()` after the code: plain closes 10 of 20 (a race; websocketpp's "non-close
frame" line when the answer arrives mid-close); one PNG save 4 of 4 (7 lines); the whole suite 79 lines at
`bf26fa6` and at S100's `fa799c5`, 1 with only `.closeChrome()` changed (a shared test browser, about 60 s after the
suite). `default_timeout <- Inf` first: 0 of 20. `later::loop_empty()` of the child loop could not tell the two apart
(FALSE both ways), so RED pauses Chrome (3 of 3 before, 0 of 3 after). The 17,354: `fa799c5` reads 17,353 again;
merged per test with HEAD's run, one test differs, `test_ciWorkflows.R`'s loop over the workflow files (S101's
`rhub.yaml`, `1d04ba0`). After GREEN: suite + 90 s 0 lines; 4 PNG saves + 75 s 0 (121,291 bytes each, as before);
suite `FAIL 0 | WARN 0 | PASS 17381`; REFACTOR's 1,239 tests' counts equal to GREEN's. Seen and recorded: the
11-second-start test's leftover process (3 of 17 runs, backlog `:275`); a save of a drawing with no animals waits
the whole limit (10.3 s at a 10 s limit, alone; backlog `:84`).

#### Session 104 Handoff Evaluation (by Session 105)
**Score: 9/10.** ROI high: Orient, the orient picker and H2's first steps ran from its notes.
- **What helped:** What You Must Do 1 (91 / 23 / 0, the 4 commits, `3e06730c5`), exact; 2's pointers
  (`.closeChrome()` `:401`, `chrome$close()` `:407`, exact; the websocket line S104 saw, which turned out to be the
  same close's other symptom; the 17,354 traced to the tests, not RStudio, which sent the trace to the test side);
  the scratch-copy gotcha (renv's library, `--no-init-file`), used for the `fa799c5` and package-only suite runs;
  the 40 backlog items, each at its line; "say why before an unlisted check" (used for `renv::status()`).
- **What was missing:** that `devtools` is not in renv's library, so 2's `Rscript -e 'devtools::test()'` cannot run
  in the project (S105 used `test_local()`); nothing about R's event loop, which was the key (not knowable before
  reproducing).
- **What was wrong:** only that command (above).
- **ROI:** high.

**Self-assessment: 7/10.**
+ Orient in full, the claim before any work; the cause read in chromote's own code before any fix; reproduced
  outside RStudio; the user-facing case (saves) measured, which the plan had not foreseen; a deterministic RED found
  after the first design (`loop_empty()`) was disproved by measurement; every picker stated counts; the fix checked
  by the same measurements as the cause (79 to 0, 7 to 0); the 17,354 traced by rerunning S100's commit.
- **Slips:** the first save case used a pedigree with no relations (it found the empty-drawing wait, recorded after
  a run alone); the picker's "0 of 41" (40; corrected before the records); GREEN 1's commit message calls the slow
  test's failures "all before or independent of this change" (2 before, 1 after; the records say so); the
  11-second-start test's leftover process not named in 3 instrumented runs.
- **The paused test's detritus NOTE reached CI** (push 1, 3 Ubuntu jobs): a forced end of Chrome leaves its lock
  folder, which the copied helper's own comment (S638) describes; RED's design did not ask what the forced end
  leaves. Found by reading each job's `Status:` line; fixed in-session by Mark's pick (`fffadd7`).
- **Corrections by Mark:** none; every pick first try.
