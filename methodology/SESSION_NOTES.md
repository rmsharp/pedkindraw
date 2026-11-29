# Session Notes

**Purpose:** Continuity between sessions. Each session reads this first and writes to it before closing out.

**This file is transient — it is overwritten every session** (*"what's next, what traps?"*).
The cumulative, append-only record of *what was done, ever* lives in `CHANGELOG.md`; the commit SHA is the shared key.
At close-out, distill the durable outcome into a `CHANGELOG.md` entry — do not copy this handoff into it.

---

## ACTIVE TASK
**Task:** Phase 17, the CRAN submission (`docs/planning/cran-submission-plan.md`). 17a-17o DONE (S33-S102); G1-G17
DONE (S42-S77); the hand test DONE (S103, R175), its fixes H1-H4 (S104-S107, R176-R179); 17n again DONE (S108, R180).
**S109: 17o again's first session DONE (R181):** the runbook (`docs/planning/cran-submission-runbook.md`) and
`cran-comments.md` name the second tarball, `pedkindraw_1.0.0.tar.gz` at the root (git-ignored), 1,731,455 B, SHA-256
`6ffc8b9bf776a91a3e7044181c0443de299a8d683d2a13e26619c34b2fd464c9`; `cran-comments.md`'s 7 lines for the outside runs
read "to be run before submission" again. **The runs, started 2026-11-29 by Mark's pick (D9):** win-builder R-devel,
R-release and R-oldrelease by FTP (reply 226 each, 09:32:59-09:33:06 UTC; results go by email to Mark; R-devel's had
left its queue by 09:37 UTC, so it started); R-hub run 46247998072 (09:33:31 UTC, on GitHub's `3ef7930`, whose package
files are `6dfe0c6`'s; done by 09:44:42 UTC, `Status: OK` on all 3 jobs, S109's reading in What You Must Do 3); the
macOS builder 502 at 09:33:19 UTC, its fourth refusal.
**Next: 17o again's second session, "fold in the 17o results"** (runbook section 7, `:127`): Mark pastes win-builder's
three emails; R-hub read with `gh`; the macOS builder once more; the 7 lines filled; then 17p (Mark's upload).
**Status:** no work in progress. The tree is clean but `pedkindraw.Rproj` (Mark's). S109 changed documents only and
pushed them with the skip marker; the package's CI is `6dfe0c6`'s (R-CMD-check run 46218390539 5/5 `Status: OK`).
**The orient picker:** "(Recommended)" on "Fold in the 17o results", under its condition: Mark has win-builder's three
emails (S109's D9 option said so). If they have not come, say which part can run without them (R-hub's line, the macOS
builder) and offer `:404` second. Name the rest of the backlog in the question: 41 items, unchanged by S109, at the same
lines S108 listed (`grep -n '^- \[ \]' methodology/BACKLOG.md`, re-run at S109's close-out): outside the shipped files
READY `:11`, `:168`, `:177`, `:187`, `:202`, `:274`, `:283`, `:292`, `:299`, `:308`, `:318`, `:324`, `:338`, `:343`,
`:394`, `:413`; changing shipped files (only by Mark's pick; the tree is frozen, R172) `:29`, `:39`, `:45`, `:55`,
`:64`, `:97`, `:208`, `:378`; after acceptance `:355`, `:364`; NEEDS DECISION `:73`, `:81`, `:90`, `:103`, `:239`,
`:261`, `:384`, `:404`; "Waiting on Mark" `:131`, `:138`, `:145`, `:157`. Not offered: `:114` (an nprcgenekeepr session,
R101), `:20` and `:125` (BLOCKED on acceptance).
**Say in the orient report that `:404` (`HANDOFFS.md`'s growth) is forcing itself:** with S109's receipt the file is
259,227 B, 2,917 B under the 262,144 B where a default read returns nothing: room for S110's receipt
only if it is short (S109's 1,303 B). `CHANGELOG.md` is 222,577 B, over its 196,608 B trim budget (the trimmer's
`--check` fires; 39.6 KB under 262,144 B): the same decision, not yet a backlog item; say so with `:404`.
**Session boundary:** the fold-in is one session (S102's took one); then 17p is Mark's.
**Priority:** HIGH (the release waits on the results).

### What You Must Do
1. Orient; drift tool (expect **91 functions, 23 differ, 0 without a row**); nprcgenekeepr's log on the copied files,
   `files=($(grep -l 'Copied from nprcgenekeepr' R/*.R tests/testthat/*.R | xargs -n1 basename | sed 's#^#*/#'));
   git -C ../nprcgenekeepr log --oneline baef1e12c..HEAD -- "${files[@]}"`: the same 4 commits (`4283e3502`,
   `a85311021`, `392dd347e`, `471589138`), nprcgenekeepr at `3e06730c5` (S109's Orient). Runbook section 1 (`:31`):
   both diffs print nothing; the tarball's SHA-256 `6ffc8b9b…2fd464c9`.
2. **win-builder** (runbook sections 3 `:60`, 6 `:107`): read each email's folder, `00check.log` and
   `tests/testthat.Rout` (S102's way). Each folder goes about 72 hours after its check, so by about 2026-12-02 09:30
   UTC. Expected (runbook section 6): `Status: 1 NOTE`, the Maintainer line and "New submission" alone; "Check time
   in seconds" 540 or less (the first tarball's 207; this one runs a 22nd file, so somewhat more is likely, a guess);
   the CRAN-mode tests `FAIL 0 | WARN 0` (locally `SKIP 27 | PASS 2719`). An upload gives no receipt: never upload
   again because an email is late; `curl -sS ftp://win-builder.r-project.org/R-devel/` lists what has not started.
3. **R-hub run 46247998072, finished; S109 read it (re-read it before filling the line, as S102 did):** `gh run view
   46247998072 --log | grep -E ' version +R |  os +|Status: |\[ FAIL'` (the macOS job prints its R and system only
   as `* using R ...` and `* running under: ...`). linux: Ubuntu 26.04.1, R-devel 2026-11-28 r91005, `[ FAIL 0 | WARN
   0 | SKIP 27 | PASS 2719 ]`; windows: Server 2022 x64 (build 26100), r90926 ucrt, `SKIP 28 | PASS 2718`; macos:
   Sequoia 15.7.9, Intel (x86_64-apple-darwin20), r91005, `SKIP 27 | PASS 2719`; `Status: OK` on each; the jobs 4,
   5 and 11 min (macOS 45 min on the first tarball).
4. **The macOS builder** (runbook section 4, `:80`): try once more; if it answers 502 again, a picker on dropping its
   line (as R174 did); if it takes the upload, keep the reply's link and read its results there.
5. **`cran-comments.md`:** fill the 7 lines (`:31`, `:43`, `:59`-`:62`, `:64`) so `grep -c 'to be run before
   submission' cran-comments.md` prints 0. S102's filled lines are the template: `git show 3ef7930:cran-comments.md`,
   its `:30`-`:32`, `:43`-`:44`, `:60`-`:66`. Lines at most 78 characters, the file's width. Then the results go into
   the runbook's record (`:147`; the second tarball's bullet `:198`) and a "session two" paragraph in the plan's 17o
   entry (after `:1204`); the drift tool and nprcgenekeepr's log again (the DONE list, plan `:1149`).
6. Then 17p, Mark's upload (runbook section 8, `:139`). **HARD STOP:** no session uploads.
7. **CI on every push:** documents only with the skip marker run nothing. A push of a shipped file runs five jobs;
   known flakes `:208`, `:239`, `:261` (rerun a failed job once); read each job's `Status:` line.

### Gotchas
- **The tree is frozen (R172).** Any shipped-file change reopens 17n (about 2.5 hours with the A/B) and needs a new
  tarball and these runs again; it needs Mark's pick first. The runbook and `cran-comments.md` are not in the tarball
  (`.Rbuildignore` `:25`, `:31`).
- **A CRAN check runs 22 test files now, not 21:** H1's `test_layoutTieOrder.R` is not in `slowTestFiles.txt` and
  skips nothing (dragon 54). Locally the CRAN-mode tests took 34.9 s against the first tarball's 27.9 s. If
  win-builder's check time nears 540 s, that file is the one new to a CRAN check (not timed alone).
- **A number in `cran-comments.md` is a claim no check reads** (dragon 54): recount from the tree if anything shipped
  changes; count by file name (a path pattern through `/testthat/` matched every file).
- **The macOS builder:** its form page answers 200 while its upload address answers 502; read the upload's status.
- **R-hub checks GitHub's `master`**, not the tarball: runbook section 1's second diff is what it checks. A push of
  documents while it runs does not change the run (it checked out `3ef7930`).
- **`gh workflow list` shows R-hub's workflow as "R-hub"**, its `name:`; `gh workflow run rhub.yaml` takes the file.
- **The speed page is the dated record (R180):** not a change to make; say so if a reviewer asks.
- **A transient GitHub 503** for `README.md`'s link to `DIVERGENCE.md` showed once (dragon 53): re-read it with
  `tools:::check_url_db(tools:::url_db_from_package_sources(<dir>))` before rerunning a check. Runbook section 6's
  bullets (`:116`-`:125`) say what to do with a misspelled-words NOTE, a URL, R-devel over 540 s, or R-hub's install.
- **Load (dragon 51):** at load about 137 from other projects' Python and vitest (5.7 at S109's Orient), the ratchet's
  suite gate hit its 1,200 s limit (unmeasured); its command by hand took 1,126 s at load 41-129, WARN 0. Read
  `uptime` first; if a picture test fails under load, rerun the file once, then the suite.
- **The scratch R home** (dragon 45) sees `~/Library/R/arm64/4.6/library` unless `R_LIBS_USER` is set too.
- **testthat's progress reporter stops after 10 failures**: count failures with `reporter = "silent"`.
- **`htmltools` is not in `DESCRIPTION`:** build a test page with `htmlwidgets::saveWidget()` (dragon 52).
- **R's event loop (dragon 50):** the paused-Chrome test (`test_savePedigreeDiagram.R:670`) runs the loop mid-suite.
- **The 11-second-start PNG test** found a process left after its save in 3 of 17 runs (backlog `:274`): rerun once.
- **websocketpp's "[warning] got non-close frame while closing"** prints in logs (backlog `:283`); not a failure.
- **A scratch copy of the tree (`git archive HEAD | tar -x -C <dir>`) runs only with renv's library and no
  `.Rprofile`:** `env -u RENV_PROJECT R_LIBS=<lib> R_LIBS_USER=<lib> Rscript --no-init-file ...`.
- **RStudio cannot open a file in Claude's scratchpad:** a script Mark runs goes under his home folder (dragon 48).
- **While Mark tests or asks, answer each question; no close-out picker until he says he has finished** (memory).
- **The rulings table's R172 and R173 rows have 2 of its 4 cells** (`docs/planning/standalone-pedigree-package-plan.md`
  `:357`-`:358`), left as found; R174-R181 (`:359`-`:366`) have all 4.
- **Seen, not acted on (S104):** in ED5PDV's drawing the dashed "same animal" line from 5LDNWE runs through D1WP48's
  label. Not a backlog item; say so to Mark if a drawing session meets it.
- **Say why before running a check the plan does not list** (S100).
- **Carried:** `"${VAR:?}"` in `rm -rf`; zsh does not split an unquoted variable (use an array); local runs use
  renv's lock (Bioconductor 3.23), CI does not; run the full suite alone; backslashes in `Rscript -e` go in a file;
  the 5-file cap splits commits; `CLAUDE.md` is over its budget (learnings go to the cran plan's dragons, now 54);
  keep the receipt short (`:404`); the ratchet's run takes 12-20 min.
- **Words:** describe each result by what it measured, never call one "real" (memory, S84).

### Key files
- The CRAN plan `docs/planning/cran-submission-plan.md`: status `:39`; 17n DONE again `:1104`; 17o `:1143` (its DONE
  list `:1149`; again, session one `:1204`); "Phases H1-H4" `:1225` (Then `:1348`); 17p `:1355`; session map `:1390`;
  dragons 53 `:1728`, 54 `:1735`.
- `docs/planning/cran-submission-runbook.md`: intro `:12`; sections 1 `:31`, 2 `:45` (SHA-256 `:51`), 3 `:60`, 4
  `:80`, 5 `:92`, 6 `:107`, 7 `:127`, 8 `:139`; the record `:147` (the second tarball `:198`, nprcgenekeepr `:207`).
- `cran-comments.md`: the 7 marked lines `:31`, `:43`, `:59`-`:62`, `:64`.
- `docs/planning/standalone-pedigree-package-plan.md`: Next `:118`; R181 `:366`. `methodology/ROADMAP.md:120`.
- `methodology/BACKLOG.md:404` (`HANDOFFS.md`'s growth).

### How You Will Be Evaluated
The user rates every session's handoff. Your handoff will be scored on:
1. Was the ACTIVE TASK block sufficient to orient the next session?
2. Were key files listed with line numbers?
3. Were gotchas and traps flagged?
4. Was the "what's next" actionable and specific?

---

## Session History

*Session history accumulates below this line. Newest session at the top.*
### What Session 110 Did
**Deliverable:** 17o again's second session, "fold in the 17o results" (runbook section 7 `:127`; Mark's orient
pick, the recommended option): win-builder's three results, R-hub's line, the macOS builder once more, the 7 lines.
(IN PROGRESS)
**Started:** 2026-11-29 09:33 CST · **Model:** Claude Opus 5.5
**Status:** Session claimed. Work beginning.
**Ledger:** `CHANGELOG: pending` -- the claim commit's `CHANGELOG.md` entry says (in progress); Phase 3F records the rest.

### What Session 109 Did
**Deliverable:** 17o again's first session (plan `:1143`; H1-H4's "Then" `:1348`): the runbook and
`cran-comments.md` to the second tarball, then the outside runs started. DONE (R181).
**Started:** 2026-11-29 03:26 CST · **Model:** Claude Opus 5.5 · **Mark's picks (each the recommended option):**
"17o again" (orient); D9 "Start them now".
**Commits:** claim `5e4a3b3`; work `4cb2031` (runbook, `cran-comments.md`); close-out 1 `0051729` (plans, R181,
dragon 54, roadmap); close-out 2 (these notes, the receipt, the ledger, the gate results); pushed after, documents
only, with the skip marker.
**Measured:** the tarball against HEAD (`5e4a3b3`) by machine: the 281 tracked files under runbook section 1's 11 paths
all in it, 280 byte-identical, `DESCRIPTION` equal in 18 fields (the build adds 4), the build's same 10 files; both
section 1 diffs empty at HEAD and on GitHub, the control diff from `2456253` 38 files, every commit S104-S107's; S108's
own `00check.log` (its scratchpad, same SHA-256): R 4.6.2, aarch64-apple-darwin23, `Status: 1 NOTE`, `SKIP 27 | PASS
2719`; test files 113 (109 at `2456253`), slow list 91 (88), so a CRAN check runs 22, H1's `test_layoutTieOrder.R` the
new one (no skip); exports 38; CI run 46218390539's job logs: R-devel 2026-11-27 r91004, the other versions as
`cran-comments.md` had them, 5 jobs `Status: OK`. **Started:** win-builder x3 (226 each, 1,731,455 B, 09:32:59-09:33:06
UTC; R-devel's queue empty before, ours alone after, gone by 09:37); the macOS builder 502 (09:33:19; its form page
200); R-hub run 46247998072 (09:33:31 UTC, `3ef7930`). Gates: quality_ratchet 6/7 pass, 0 fail, 1 unmeasured at
`0051729` (results `66b45cf8f601`): `test-suite-warnings-zero` hit its 1,200 s limit at load about 137; by hand its
command read 113 files, 1,247 tests, 17,447 expectations, 0 failed, WARN 0 (1,126 s, load 41-129). R-hub finished at
09:44:42 UTC, `Status: OK` on its 3 jobs (What You Must Do 3).

#### Session 108 Handoff Evaluation (by Session 109)
**Score: 9/10.** ROI high: Orient, the orient picker and the runbook's edits ran from its notes.
- **What helped:** What You Must Do 1-2 (91 / 23 / 0, the 4 commits, `3e06730c5`, the SHA-256), exact; 3's runbook
  citations (`:16`, `:30`, `:43`, `:45`, `:49`, `:146`-`:148`) and "recount its 276 tracked files", each exact; the
  41 backlog lines, each exact; `:404`'s numbers (257,923 B), which set the orient report's warning; D9's "his S101
  pick does not carry over", which set the second picker; the scratchpad path, where its `00check.log` still was.
- **What was missing:** that `cran-comments.md`'s non-run lines were stale too: "21 of the package's 109 test files"
  (now 22 of 113, H1's file not in the slow list), the local check's counts, CI's R-devel build; and that the old
  results still filled its 7 lines (found by reading the file; dragon 54).
- **What was wrong:** nothing found.
- **ROI:** high.

**Self-assessment: 8/10.**
+ Orient in full, the claim before any work; every number the edited lines state measured from its primary source
  (the tarball against HEAD by machine, S108's own check log, CI's job logs, the tree), not copied from the plan; the
  21-to-22 change found and its cause named; the macOS builder's state read before the run picker, so the picker
  stated it; section 1 re-run right before the uploads; each reply and time kept.
- **Slips:** a first count of test files by path pattern (138, through `/testthat/`), caught before use; a grep for
  "rhub" in `gh workflow list` missed "R-hub"; a draft citation one line off (`:1148` for `:1149`), caught by grep.
- **Corrections by Mark:** none; both picks first try.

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
