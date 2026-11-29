# Session Notes

**Purpose:** Continuity between sessions. Each session reads this first and writes to it before closing out.

**This file is transient — it is overwritten every session** (*"what's next, what traps?"*).
The cumulative, append-only record of *what was done, ever* lives in `CHANGELOG.md`; the commit SHA is the shared key.
At close-out, distill the durable outcome into a `CHANGELOG.md` entry — do not copy this handoff into it.

---

## ACTIVE TASK
**Task:** Phase 17, the CRAN submission (`docs/planning/cran-submission-plan.md`). 17a-17o DONE (S33-S102); the gap
phases G1-G17 DONE (S42-S77); the hand test DONE (S103, R175), its four findings to fix before the upload, H1-H4
(plan `:1167`; backlog `:9`). H1 DONE (S104, R176); H2 DONE (S105, R177). **S106: H3 DONE (R178):** the speed page's
computation tables are headed "The main computations" and "Every other computation kinship2 or Pedixplorer also
has", and a paragraph above them (`vignettes/speed.Rmd:71`) says what each of the three tables holds and that the
first two are not split by which packages have a computation.
**Next: H4, the last** (plan `:1259`, backlog `:16`): saying how to move around a drawing. After it: 17n's gate and
17o's runs again on a new tarball, then 17p. **`abb78758…` will not be submitted.**
**Status:** no work in progress. The tree is clean but `pedkindraw.Rproj` (Mark's). H3's code pushed
(`6d0c826..4550332`; CI: speed-tables run 46204919123 success, pkgdown 46204919090 success, R-CMD-check
46204919060 success, all 5 jobs `Status: OK` at the first attempt, each `FAIL 0 | WARN 0`); the close-out pushed after it with the skip marker.
**The orient picker:** "(Recommended)" on H4 (Mark picked fixing all four). Name the rest of the backlog in the
question (42 items, `grep -n '^- \[ \]' methodology/BACKLOG.md`, each line re-found after S106's last edit):
outside the shipped files READY `:25`, `:182`, `:191`, `:201`, `:216`, `:275`, `:284`, `:293`, `:300`, `:309`,
`:319`, `:325`, `:339`, `:344`, `:395`, `:414`; changing shipped files (only by Mark's pick, R175 named four) `:43`,
`:53`, `:59`, `:69`, `:78`, `:111`, `:222`, `:379`; after acceptance `:356`, `:365`; NEEDS DECISION `:87`, `:95`,
`:104`, `:117`, `:244`, `:266`, `:385`, `:405`; "Waiting on Mark" `:145`, `:152`, `:159`, `:171`. Not offered: `:128`
(an nprcgenekeepr session, R101), `:34` and `:139` (BLOCKED on acceptance). Re-run the grep at Orient: a close-out
commit after these notes moves them (S106 found S105's off by 2).
**Session boundary:** H4 under strict TDD's gates, then close out.
**Priority:** HIGH (the release waits on H4).

### What You Must Do
1. Orient; drift tool (expect **91 functions, 23 differ, 0 without a row**); nprcgenekeepr's log on the copied files,
   `files=($(grep -l 'Copied from nprcgenekeepr' R/*.R tests/testthat/*.R | xargs -n1 basename | sed 's#^#*/#'));
   git -C ../nprcgenekeepr log --oneline baef1e12c..HEAD -- "${files[@]}"`: the same 4 commits (`4283e3502`,
   `a85311021`, `392dd347e`, `471589138`), nprcgenekeepr at `3e06730c5` (S106's Orient and each of its phase gates).
2. **H4:** a picker on the places and the words first (framing before filling), each choice measured first
   (Learning 17): a line in the app under the drawing (`R/pedigreeApp.R:859`-`:866`, the Diagram tab and its text
   outputs); the vignettes' sentences (`vignettes/drawing.Rmd:20`, "drag to move the picture";
   `vignettes/pedkindraw.Rmd:185`); the README's (`README.Rmd:138` and `:26`, which make `README.md:125` and `:18`); visNetwork's navigation buttons
   (pedkindraw sets no `visInteraction()`). Check each statement in Chrome before writing it (S103's finding 4: a
   two-finger swipe zooms, a drag on blank space moves the picture, a drag that starts on an animal moves that symbol
   alone, a click puts the animal in the app's focal box). The README ships: ask before changing it (Mark's S101 hold
   was on its badges and install section). RED: a test of the words, as `test_speedVignetteDocs.R:94` and
   `test_savePedigreeDiagramDocs.R:28` read the pages; an app line also needs an app test.
3. Every H session: the TDD gates by picker; suite WARN 0, lint 0, roxygen unchanged; a changed copied function gets
   a `DIVERGENCE.md` row (R98, "at the switch"); NEWS: no line for a fix to behaviour no release had (R171's
   reasoning). The fidelity tool (about 5.5 min) only when a change reaches a function its cases call. Read `uptime`
   before each full suite (dragon 51).
4. After H4: 17n again (plan `:1053`'s list; a new tarball and SHA-256; H1 changed code inside timed calls, so the
   speed page's changed cells are timed A/B as S100 did; S105 added `later` to Suggests, so the check's
   dependency lines change; H3 changed `vignettes/speed.Rmd`'s words, not its numbers), then 17o again (runbook
   sections 1-7, the new SHA-256; `cran-comments.md`'s results lines), then 17p.
5. **CI on every push:** five jobs, without renv. Known flakes `:222`, `:244`, `:266` (rerun a failed job once). Read
   each job's `Status:` line, not only the run's conclusion (S105's push 1 was "success" with 3 NOTEs).

### Gotchas
- **The tree is open again only for H4 now (R175).** R172's freeze returns at 17n again; any other shipped-file item
  needs Mark's pick first.
- **`README.md` is made from `README.Rmd`** (its first line): edit `README.Rmd`, install the current package, then
  `rmarkdown::render("README.Rmd")`. `test_releaseTextDocs.R:54` and `test_runPedigreeAppDocs.R:24` read both files.
- **Don't rebuild the tarball before 17n again;** then the new SHA-256 replaces `abb78758…` in runbook section 2
  (`:43`) and `cran-comments.md`'s results lines are refilled from 17o's new runs.
- **Load and the picture comparison (S106, dragon 51):** GREEN's first full run, at a load average of 54-66 from
  outside work (Photos' `mediaanalysisd`, another project's Python), took 1,343 s and failed
  `test_savePedigreeDiagram.R:217` (the feature legend 53.4% differing; backlog `:244`); the next run passed. Read
  `uptime` first; if a picture test fails under load, rerun the file once, then the suite, and say so.
- **R's event loop (S105, dragon 50):** chromote's timers print only when `later`'s loop runs (RStudio's idle console,
  not `Rscript`); the paused-Chrome test (`test_savePedigreeDiagram.R:670`) runs the loop mid-suite, so a new
  unhandled promise in any earlier test fails it, naming that promise's message.
- **`tests/testthat/test_chromeTeardowns.R` requires at least 20 teardown closes** (`:39`): merging the 17 test
  files' copies of the shared-browser setup into one helper would drop below it, a test change (its own RED).
- **The 11-second-start PNG test** found a process left after its save in 3 of 17 runs of the file (backlog `:275`):
  if it fails, rerun the file once and say so.
- **websocketpp's "[warning] got non-close frame while closing"** prints in terminals and check logs; chromote's close,
  outside R, recorded by Mark's pick (backlog `:284`); not a failure.
- **A scratch copy of the tree (`git archive HEAD | tar -x -C <dir>`) runs only with renv's library and no
  `.Rprofile`:** `env -u RENV_PROJECT R_LIBS=<lib> R_LIBS_USER=<lib> Rscript --no-init-file ...`, `<lib>` from
  `Rscript -e 'cat(renv::paths$library())'`. `devtools` is not in renv's library; from a shell use
  `testthat::test_local()` with `NOT_CRAN=true`.
- **The fidelity tool's sixth set-aside (S104):** `putBackNprcgenekeeprTie()` (`tools/compareResultsWithNprcgenekeepr.R:620`)
  needs `sweepMinSepBackstop()`'s `order()` call text (`R/makePedigreeDiagramData.R:1337`) unchanged.
- **RStudio cannot open a file in Claude's scratchpad** (`/private/tmp/claude-501/...`): a script Mark runs goes
  under his home folder (dragon 48).
- **While Mark tests or asks, answer each question; no close-out picker until he says he has finished** (memory,
  S103). **Offer fixing first plainly** (memory, S103).
- **The rulings table's R172 and R173 rows have 2 of its 4 cells** (`docs/planning/standalone-pedigree-package-plan.md`
  `:357`-`:358`), left as found; R174-R178 (`:359`-`:363`) have all 4.
- **Seen, not acted on (S104), a drawing matter H4 may meet:** in ED5PDV's drawing the dashed "same animal" line from
  5LDNWE runs through D1WP48's label and across D1WP48's line down to YPHFHF. Not a backlog item; say so to Mark.
- **Say why before running a check the plan does not list** (S100).
- **Carried:** `"${VAR:?}"` in `rm -rf`; zsh does not split an unquoted variable (use an array); local runs use
  renv's lock (Bioconductor 3.23), CI does not; run the full suite alone (about 11 min); backslashes in
  `Rscript -e` go in a file (S106 slipped on it once); the 5-file cap splits commits; `CLAUDE.md` is over its budget
  (learnings go to the cran plan's dragons, now 51); `methodology/HANDOFFS.md` about 255 KB, under the 262,144 B
  where a default read returns nothing (backlog `:405`): keep the receipt short; the ratchet's run takes about 12 min.
- **Words:** describe each result by what it measured, never call one "real" (memory, S84).

### Key files
- The CRAN plan `docs/planning/cran-submission-plan.md`: status `:39`; 17n `:1053`; "Phases H1-H4" `:1167` (H1
  `:1174`, H2 `:1202` (DONE `:1208`), H3 `:1235` (DONE `:1240`), H4 `:1259`, order `:1266`, then `:1269`); 17p
  `:1276`; session map `:1311`; dragons 48 `:1591`, 50 `:1613`, 51 `:1626`.
- `docs/planning/cran-submission-runbook.md`: section 2 `:43`; section 8 `:136`.
- `docs/planning/standalone-pedigree-package-plan.md`: Next `:118`; R178 `:363`. `methodology/ROADMAP.md:120`.
  `methodology/BACKLOG.md:9` (H4 `:16`).
- H3's work: `vignettes/speed.Rmd:71` (the paragraph), `:79`, `:145`, `:228` (the three headings);
  `tests/testthat/test_speedVignetteDocs.R:34` (`.speedInOrder()`), `:53` (the outline test), `:94` (the headings
  test), `:120` (the guard on the paragraph's claim); `tools/checkSpeedTables.R`, `tools/timing/speedTables.R:137`
  (`speedMethodNumbers()`, the numbers the prose may give besides the tables').
- H4: `R/pedigreeApp.R:859` (the Diagram tab); `vignettes/drawing.Rmd:20`; `vignettes/pedkindraw.Rmd:185`;
  `README.Rmd:26`, `:138` (`README.md:18`, `:125`).

### How You Will Be Evaluated
The user rates every session's handoff. Your handoff will be scored on:
1. Was the ACTIVE TASK block sufficient to orient the next session?
2. Were key files listed with line numbers?
3. Were gotchas and traps flagged?
4. Was the "what's next" actionable and specific?

---

## Session History

*Session history accumulates below this line. Newest session at the top.*
### What Session 107 Did
**Deliverable:** H4 (R175 finding 4; plan "Phases H1-H4"): say how to move around a drawing (a two-finger swipe
zooms, a drag on blank space moves the picture, a drag on an animal moves that symbol, a click fills the app's focal
box), the places and words by picker, each statement checked in Chrome first, under strict TDD (IN PROGRESS).
**Started:** 2026-11-28 19:47 CST · **Model:** Claude Opus 5.5 · **Mark's pick:** "H4: how to move a drawing
(Recommended)" (orient picker).
**Status:** Session claimed. Work beginning.
**Ledger:** `CHANGELOG: pending` -- the claim commit's `CHANGELOG.md` entry says (in progress); Phase 3F records the
rest. Until close-out, this line is the crash breadcrumb for the next session's reconcile.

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
