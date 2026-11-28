# Session Notes

**Purpose:** Continuity between sessions. Each session reads this first and writes to it before closing out.

**This file is transient — it is overwritten every session** (*"what's next, what traps?"*).
The cumulative, append-only record of *what was done, ever* lives in `CHANGELOG.md`; the commit SHA is the shared key.
At close-out, distill the durable outcome into a `CHANGELOG.md` entry — do not copy this handoff into it.

---

## ACTIVE TASK
**Task:** Phase 17, the CRAN submission (`docs/planning/cran-submission-plan.md`). 17a-17o DONE (S33-S102); the gap
phases G1-G17 DONE (S42-S77); the hand test DONE (S103, R175), its four findings to fix before the upload, H1-H4
(plan `:1167`; backlog `:9`). H1 DONE (S104, R176). **S105: H2 DONE (R177):** closing a browser starts no timer that
prints "Unhandled promise error ... Browser.close" when R's event loop runs (`.closeChrome()`, and the tests' 20
closes of their shared browsers through it); RStudio's 17,354 is S101's R-hub workflow file, counted by a CI guard.
**Next: one of H3, H4** (Mark picks; suggested order H3, H4, plan `:1247`): H3 the speed page's table headings
(plan `:1235`, backlog `:16`); H4 saying how to move around a drawing (`:1240`, `:22`). After both: 17n's gate and
17o's runs again on a new tarball, then 17p. **`abb78758…` will not be submitted.**
**Status:** no work in progress. The tree is clean but `pedkindraw.Rproj` (Mark's). H2's code pushed through
`1f9b0da` (push 1, CI run 46178314395: every test passed on all 5 jobs, but the 3 Ubuntu checks read 1 NOTE,
the paused test's Chrome lock folder) and the test's fix `fffadd7` (push 2, CI run 46184940902: all 5 jobs `Status: OK`, macOS at its rerun after the click-test flake `:268`); the
close-out pushed after it with the skip marker.
**The orient picker:** "(Recommended)" on H3 (the suggested order; Mark picked fixing all four); H4 the other
option. Name the rest of the backlog in the question (43 items, `grep -n '^- \[ \]' methodology/BACKLOG.md`):
outside the shipped files READY `:31`, `:188`, `:197`, `:207`, `:222`, `:275` (new: the 11-second-start test's
leftover process), `:284` (new: a close that waits for Chrome's answer), `:293`, `:300`, `:309` (new: tell
nprcgenekeepr of its helper's close), `:319`, `:325`, `:339`, `:344`, `:395`, `:414`; changing shipped files (only by
Mark's pick, R175 named four) `:49`, `:59`, `:65`, `:75`, `:84` (new: saving a drawing with no animals), `:117`,
`:228`, `:379`; after acceptance `:356`, `:365`; NEEDS DECISION `:93`, `:101`, `:110`, `:123`, `:250`, `:268`,
`:385`, `:405`; "Waiting on Mark" `:151`, `:158`, `:165`, `:177`. Not offered: `:134` (an nprcgenekeepr session,
R101), `:40` and `:145` (BLOCKED on acceptance).
**Session boundary:** one H item per session, under strict TDD's gates, then close out.
**Priority:** HIGH (the release waits on H3 and H4).

### What You Must Do
1. Orient; drift tool (expect **91 functions, 23 differ, 0 without a row**); nprcgenekeepr's log on the copied files,
   `files=($(grep -l 'Copied from nprcgenekeepr' R/*.R tests/testthat/*.R | xargs -n1 basename | sed 's#^#*/#'));
   git -C ../nprcgenekeepr log --oneline baef1e12c..HEAD -- "${files[@]}"`: the same 4 commits (`4283e3502`,
   `a85311021`, `392dd347e`, `471589138`), nprcgenekeepr at `3e06730c5` (S105's Orient and each of its phase gates).
2. **H3, H4:** a picker on the words first (framing before filling). H3: `tools/checkSpeedTables.R` must pass
   unchanged (the numbers do not change). H4: the README ships; ask before changing it (Mark's S101 hold was on its
   badges and install section). Neither is code a test reaches today, so say in the pre-RED picker what RED tests
   (a test of the page's text, as `test_savePedigreeDiagramDocs.R` reads the README) or why none.
3. Every H session: the TDD gates by picker; suite WARN 0, lint 0, roxygen unchanged; a changed copied function gets
   a `DIVERGENCE.md` row (R98, "at the switch"); NEWS: no line for a fix to behaviour no release had (R171's
   reasoning). The fidelity tool (about 5.5 min) only when a change reaches a function its cases call (S105's did
   not: the tool calls no `savePedigreeDiagram()`, `.closeChrome()` or chromote).
4. After H4: 17n again (plan `:1053`'s list; a new tarball and SHA-256; H1 changed code inside timed calls, so the
   speed page's changed cells are timed A/B as S100 did; S105 added `later` to Suggests, so the check's
   dependency lines change), then 17o again (runbook sections 1-7, the new SHA-256; `cran-comments.md`'s results
   lines), then 17p.
5. **CI on every push:** five jobs, without renv. Known flakes `:228`, `:250`, `:268` (rerun a failed job once);
   S105's paused-Chrome test (`tests/testthat/test_savePedigreeDiagram.R:670`) ran on all 5 jobs in pushes 1 and 2
   (PASS 5 more than S104's run on each; Windows suspends every thread). Read each job's `Status:` line, not only
   the run's conclusion: push 1's run was "success" with 3 NOTEs.

### Gotchas
- **The tree is open again only for H1-H4 (R175).** R172's freeze returns at 17n again; any other shipped-file item
  needs Mark's pick first.
- **Don't rebuild the tarball before 17n again;** then the new SHA-256 replaces `abb78758…` in runbook section 2
  (`:43`) and `cran-comments.md`'s results lines are refilled from 17o's new runs.
- **R's event loop (S105, dragon 50):** chromote's timers and promises' messages print only when `later`'s loop
  runs: RStudio's idle console does, an `Rscript` test run does not. To see what RStudio sees, run the loop after
  the code (`while (Sys.time() < end) later::run_now(0.5)`) past the timeout, a time stamp every 10 s (the method:
  dragon 50; S105's scripts were in its scratchpad, not kept). The paused-Chrome test runs the loop mid-suite, so it
  also runs every callback left before it in the run: a new unhandled promise in any earlier test, in its file or an
  earlier file, would fail it, naming that promise's message.
- **`tests/testthat/test_chromeTeardowns.R` requires at least 20 teardown closes** (`:39`): merging the 17 test
  files' copies of the shared-browser setup into one helper would drop below it, a test change (its own RED).
- **The 11-second-start PNG test** (`test_savePedigreeDiagram.R`, "the picture's browser") found a process left
  after its save in 3 of 17 runs of the file (backlog `:275`): if it fails, rerun the file once and say so.
- **A test that ends Chrome by force leaves its lock folder** (`org.chromium.Chromium.*` on Linux, a detritus NOTE in
  `R CMD check`; dragon 50): the paused-Chrome test removes its own through its profile's `SingletonSocket` link
  (`fffadd7`). On macOS, branded Chrome leaves `com.google.Chrome.*` folders even after graceful closes (27 after
  one run of `test_savePedigreeDiagram.R`), which R's check does not flag there; count only the test's own.
- **websocketpp's "[warning] got non-close frame while closing"** prints in terminals and check logs (63 in one
  suite); it is chromote's close, outside R, recorded by Mark's pick (backlog `:284`); not a failure.
- **A scratch copy of the tree (`git archive HEAD | tar -x -C <dir>`) runs only with renv's library and no
  `.Rprofile`:** `env -u RENV_PROJECT R_LIBS=<lib> R_LIBS_USER=<lib> Rscript --no-init-file ...`, `<lib>` from
  `Rscript -e 'cat(renv::paths$library())'`. `devtools` is not in renv's library: RStudio's Test Package uses
  Mark's own; from a shell use `testthat::test_local()` with `NOT_CRAN=true`.
- **The fidelity tool's sixth set-aside (S104):** `putBackNprcgenekeeprTie()` (`tools/compareResultsWithNprcgenekeepr.R:620`)
  needs `sweepMinSepBackstop()`'s `order()` call text (`R/makePedigreeDiagramData.R:1337`) unchanged; expect
  "results pedkindraw's tie rule changes: 24".
- **RStudio cannot open a file in Claude's scratchpad** (`/private/tmp/claude-501/...`): a script Mark runs goes
  under his home folder (dragon 48).
- **While Mark tests or asks, answer each question; no close-out picker until he says he has finished** (memory,
  S103). **Offer fixing first plainly** (memory, S103).
- **The rulings table's R172 and R173 rows have 2 of its 4 cells** (`docs/planning/standalone-pedigree-package-plan.md`
  `:357`-`:358`), left as found; R174-R177 (`:359`-`:362`) have all 4.
- **Seen, not acted on (S104):** in ED5PDV's drawing the dashed "same animal" line from 5LDNWE runs through
  D1WP48's label and across D1WP48's line down to YPHFHF (the crossing counter leaves dashed lines out). Not a
  backlog item; say so to Mark if a drawing item comes up.
- **Say why before running a check the plan does not list** (S100).
- **Carried:** `"${VAR:?}"` in `rm -rf`; zsh does not split an unquoted variable (use an array); local runs use
  renv's lock (Bioconductor 3.23), CI does not; a Chrome test can error under load, so run the full suite alone
  (now about 11 min); backslashes in `Rscript -e` go in a file; the 5-file cap splits commits; `CLAUDE.md` is over
  its budget (learnings go to the cran plan's dragons, now 50); `methodology/HANDOFFS.md` about 253 KB, under the
  262,144 B where a default read returns nothing (backlog `:405`): keep the receipt short; the ratchet's run takes
  about 12 min.
- **Words:** describe each result by what it measured, never call one "real" (memory, S84).

### Key files
- The CRAN plan `docs/planning/cran-submission-plan.md`: status `:39`; 17n `:1053`; "Phases H1-H4" `:1167` (H1
  `:1174`, H2 `:1202` with its DONE paragraph `:1208`, H3 `:1235`, H4 `:1240`, order `:1247`, then `:1250`); 17p
  `:1257`; session map `:1292`; dragons 48 `:1572`, 50 `:1594`.
- `docs/planning/cran-submission-runbook.md`: section 2 `:43`; the record `:144`, the hand test `:168`.
- `docs/planning/standalone-pedigree-package-plan.md`: Next `:118`; R177 `:362`. `methodology/ROADMAP.md:120`.
  `methodology/BACKLOG.md:9` (H3 `:16`, H4 `:22`).
- H2's code: `R/savePedigreeDiagram.R:410` (`.closeChrome()`), `:417` (`default_timeout <- Inf`), its callers `:188`,
  `:314`; `tests/testthat/test_savePedigreeDiagram.R:631` (S91's close test), `:670` (the paused-Chrome test);
  `tests/testthat/helper-savePedigreeDiagram.R:286` (`.chromeProcesses()`), `:293` (`.expectChromeGone()`);
  `tests/testthat/test_chromeTeardowns.R:33`; `DESCRIPTION` (`later` in Suggests).
- H3: `vignettes/speed.Rmd:71` and `:137` (the headings); `tools/checkSpeedTables.R`. H4: `R/pedigreeApp.R:860`
  (the Diagram tab); `vignettes/drawing.Rmd:20`; `README.md:125`; `vignettes/pedkindraw.Rmd:185`.

### How You Will Be Evaluated
The user rates every session's handoff. Your handoff will be scored on:
1. Was the ACTIVE TASK block sufficient to orient the next session?
2. Were key files listed with line numbers?
3. Were gotchas and traps flagged?
4. Was the "what's next" actionable and specific?

---

## Session History

*Session history accumulates below this line. Newest session at the top.*
### What Session 106 Did
**Deliverable:** H3 (R175; plan "Phases H1-H4"): the speed page's two tables (`vignettes/speed.Rmd`) get headings
and a sentence that say what each holds, the words by picker, under strict TDD; `tools/checkSpeedTables.R` passes
unchanged (IN PROGRESS).
**Started:** 2026-11-28 15:12 CST · **Model:** Claude Opus 5.5 · **Mark's pick:** "H3: speed page headings
(Recommended)" (orient picker).
**Status:** Session claimed. Work beginning.
**Ledger:** `CHANGELOG: pending` -- the claim commit's `CHANGELOG.md` entry says (in progress); Phase 3F records the
rest. Until close-out, this line is the crash breadcrumb for the next session's reconcile.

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

### What Session 104 Did
**Deliverable:** H1 (R175; plan "Phases H1-H4"), the ED5PDV drawing's 2 avoidable crossings and the order hint a
tie overrode, fixed under strict TDD. DONE (R176).
**Started:** 2026-11-28 00:01 CST · **Model:** Claude Opus 5.5 · **Mark's picks (each the recommended option):**
"H1: drawing crossings" (orient); "Order before the shift", "Turn the tie back", all four RED tests (pre-RED);
"Yes, proceed to RED", "Yes, proceed to GREEN", "Yes, proceed to REFACTOR".
**Commits:** claim `6c63a84`; RED `7cc5eaf`; GREEN 1 `6157bec` (the rule); GREEN 2 `ac2020d` (the fidelity tool's
second run, `DIVERGENCE.md`); REFACTOR `aa62798` (`sweepMinSepBackstop(tieX)`); close-out 1 `34b8a70` (plans,
R176, dragon 49, roadmap, backlog); close-out 2 (these notes, the receipt, the ledger), pushed after.
**Measured:** the cause, traced in a scratch copy with print lines: the tree pass orders ED5PDV's founder couples
RKBTHH 0, 5A6DFT 1, MY1AEU 2; the S666 centring step moves RKBTHH and 5A6DFT to 0.5 (and YPHFHF/WFGRY3,
H16XSK/81MJXH to 1.5 below); the second sweep put each pair in id order. Two candidate rules on 12 cases (6 row
orders, 6 hint orders): the order before the shift, 0 crossings in all 12 and every hint followed; the tree pass's
listing order, 1 crossing left in 5. With the rule picked: suite 2 of 17,354 expectations moved (the 375 sample's
1,412/142 to 1,410/140); 24 of 600 fidelity results moved, each of the 21 layouts in them with fewer crossings; a
7-animal pedigree with the same tie (1 crossing at HEAD, 0). RED failed exactly as predicted (14 + 2). Gates at the
end: suite 17,376, 0 failed, WARN 0 (11.1 min); lint 0; roxygen unchanged; drift 91 / 23 / 0; the fidelity tool exit
0 (24 changed by the rule; 600 of 600 with nprcgenekeepr's rule put back); its put-back controlled on both sides;
REFACTOR's 600 results identical to GREEN's; PNG of ED5PDV's drawing before and after read.

#### Session 103 Handoff Evaluation (by Session 104)
**Score: 9/10.** ROI high: Orient, the orient picker and H1's whole pre-RED measurement ran from its notes.
- **What helped:** What You Must Do 1 (91 / 23 / 0, the 4 commits, `3e06730c5`), exact; 2's H1 list (run the
  crossing counter after `pkgload::load_all()`; measure the tie rule in a scratch copy: which test files fail, how
  many fidelity cases move, C1 with and without the hint), which was the pre-RED picker's content; the gotchas that
  H1 changes a copied function, that the fidelity tool compares layouts by `identical()` so a set-aside is needed,
  and that no test counts crossings; every code line cited (`:1318`, `:1322`, `:1400`) exact; the 40 backlog items,
  each at its line.
- **What was missing:** that "the tree pass's order" can mean two things (the order the tree pass listed the
  animals in, or their left-to-right order before the shift), which give different results (S104 measured both);
  that a `git archive` copy's `.Rprofile` starts renv on an empty library (`--no-init-file` and renv's library
  needed); that no earlier set-aside handled moved positions (every earlier layout change left the fidelity cases
  unmoved), so the set-aside had to be designed.
- **What was wrong:** nothing found. (`R/layoutHints.R:258`, cited with the help's sentence, is an internal note
  on `.layoutHintPlaces()`, not the user help; the help's sentence is at `R/makePedigreeDiagramData.R:1974`, as
  cited.)
- **ROI:** high.

**Self-assessment: 8/10.**
+ Orient in full, the claim before any work; the cause traced to the line with the positions printed; two candidate
  rules measured on 12 cases, the suite, the 600 fidelity results and the 375 sample before the picker, its options
  stating counts; every expected test value computed with the prototype, and RED's 9 of 12 predicted from HEAD's 4
  hints not followed and 5 crossings; the put-back controlled both ways; REFACTOR proved by 600 of 600 identical;
  the drawing read as a picture.
- **Slips caught before commit:** a scratch run without renv's library; the 7-animal script without `gen`; the
  crossing comparison assuming one layout per case; a reflowed help line of 90 characters (twice) and a brace lint
  in the tool, each found by lint, the tool rerun after its fix; a draft handoff line with a guessed time.
- **Corrections by Mark:** none; every pick first try.

### What Session 103 Did
**Deliverable:** Hand testing before the CRAN upload (Mark's request, ahead of 17p). DONE (R175): Mark ran the
installed tarball in RStudio, every part of the script; four findings, which he chose to fix before the upload (H1-H4).
**Started:** 2026-11-27 14:37 CST · **Model:** Claude Opus 5.5 · **Mark's words:** "prior to the upload I want to do
some manaual testing with your help." **Mark's picks:** all four areas; "A separate test folder", "You type, I read",
"The runbook's record" (each the recommended option); "Fix all four first" (not the recommended "Upload as is"); the
parts he ran: 0, A and B, C, D, E.
**Commits:** claim `58a9cc9`; close-out 1 `7fd8ac0` (runbook, CRAN plan, R175, roadmap, backlog); close-out 2 (the
script and the crossing counter in `docs/planning/`, these notes, the receipt, the ledger), pushed after.
**Measured:** RStudio's Test Package `[ FAIL 0 | WARN 0 | SKIP 0 | PASS 17354 ]`, with chromote's Browser.close
timeout printed twice. Each "should show" line came from Claude's run of the same calls on the same tarball,
installed the same way in a scratch library (18:54-18:56 CST). The app was run headless (`callr::r_bg()` with
`chromote`) for E3: the 72-collision warning is on the line under "375 animals drawn". Mark reported no value
different from its line, and his six saved files (20:33) have the measured sizes to the byte. Finding 3 was traced to
`sweepMinSepBackstop()`'s tie-break by id (`R/makePedigreeDiagramData.R:1322`). The crossing counter gives 2
crossings as drawn and 0 for 3 of the 6 row orders, both on the tarball and on the tree at `7fd8ac0`. Finding 2: the
speed page's numbers are right, but its headings mislead. Finding 4: the drawing sets no `visInteraction()`, so
visNetwork's defaults apply. Questions answered: the test output; why `bitSize()` is in the speed page's second
table; `twins` after `checkTwinRelations()`; C1's crossed line; where E3's warning shows; how to choose the animals
to draw; how to move around a drawing.

#### Session 102 Handoff Evaluation (by Session 103)
**Score: 9/10.** ROI high: Orient and every frozen-tree fact the hand test relied on came from its notes.
- **What helped:** the tarball's SHA-256 and "never rebuild it"; the freeze (a shipped-path change reopens 17n, about
  1.5 h, and needs a new tarball), which set what each finding would cost and shaped Mark's upload picker; What You
  Must Do 1 (91 / 23 / 0, the 4 commits, `3e06730c5`), exact; the orient picker's 36 items, each at its line; the
  runbook's record as the place for results, which Mark then picked for the hand test.
- **What was missing:** nothing a hand test needed could have been foreseen. The notes planned only for "submitted"
  or "not submitted", so the hand test was framed from scratch (four pickers' worth).
- **What was wrong:** nothing found.
- **ROI:** high.

**Self-assessment: 7/10.**
+ Every "should show" line measured on the same tarball before Mark ran it, labelled (measured) or (vignette).
  Finding 3 traced to the line and a working hint found the same evening. E3 measured headless when Mark could not
  find the warning. Each finding stated what it means for users, and whether nprcgenekeepr shares it.
- **Posted close-out pickers twice while Mark was still testing.** He answered the second with "Stop asking questions
  until you answer my questions." Saved as memory (answer-before-asking).
- **Script slips Mark met:** the header time (14:55 for 18:54); B2's comment read as "twins empty"; E3 said "likely"
  before it was measured; the first script sat in the scratchpad, which RStudio cannot open. Each was corrected
  while he ran it.
- **Recommended "Upload as is"; Mark chose to fix all four.** The cost was stated plainly; saved as memory
  (fix-before-release).
