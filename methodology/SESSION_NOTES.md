# Session Notes

**Purpose:** Continuity between sessions. Each session reads this first and writes to it before closing out.

**This file is transient — it is overwritten every session** (*"what's next, what traps?"*).
The cumulative, append-only record of *what was done, ever* lives in `CHANGELOG.md`; the commit SHA is the shared key.
At close-out, distill the durable outcome into a `CHANGELOG.md` entry — do not copy this handoff into it.

---

## ACTIVE TASK
**Task:** Phase 17, the CRAN submission (`docs/planning/cran-submission-plan.md`). 17a-17o DONE (S33-S102); G1-G17
DONE (S42-S77); the hand test DONE (S103, R175), its fixes H1-H4 (S104-S107, R176-R179); 17n again DONE (S108, R180);
**17o again DONE (S109-S110, R181-R182).** The second tarball, `pedkindraw_1.0.0.tar.gz` at the root (git-ignored),
1,731,455 B, SHA-256 `6ffc8b9bf776a91a3e7044181c0443de299a8d683d2a13e26619c34b2fd464c9`, checked outside the Mac:
win-builder R-devel (r90926), R-release (4.6.2) and R-oldrelease (4.5.3) `Status: 1 NOTE` each, the Maintainer line
and "New submission" alone, the CRAN-mode tests `[ FAIL 0 | WARN 0 | SKIP 28 | PASS 2718 ]`, check time 205, 201 and
229 s; R-hub run 46247998072 `Status: OK` on Linux, Windows and Intel macOS; the macOS builder 502 a fifth time, its
line dropped again (Mark, R182). `cran-comments.md`'s 7 lines are filled (`grep -c 'to be run before submission'
cran-comments.md` prints 0).
**Next: 17p, Mark's upload** (runbook section 8, `:141`; plan `:1375`): Mark uploads the tarball above at
<https://cran.r-project.org/submit.html> with `cran-comments.md` pasted whole, then confirms by the link CRAN emails
the maintainer. **HARD STOP: no session uploads.** The plan's 17p: "A session records it in the ledger. If the
incoming pretest fails, the work returns to the phase that owns the failure."
**Status:** no work in progress. The tree is clean but `pedkindraw.Rproj` (Mark's). S110 changed documents only and
pushed them with the skip marker; the package's CI is `6dfe0c6`'s (R-CMD-check run 46218390539 5/5 `Status: OK`).
**The orient picker:** Mark picked no next task at S110's close-out. In the orient report, ask (in the picker's
question) whether he has uploaded and what CRAN has sent. Put "(Recommended)" by that answer: a CRAN reply that names
a problem first (read it; a fix is its own strict-TDD session and reopens 17n, R172); otherwise `:404`, because the
file it is about can hold about two more short receipts, S111's included (Gotchas). If Mark has uploaded, recording
it (a `CHANGELOG.md` entry for his action, the plan's 17p paragraph, the roadmap) is small; offer it as its own
option. Name the rest of
the backlog in the question: 41 items, unchanged by S110 (`grep -n '^- \[ \]' methodology/BACKLOG.md`, re-run at
S110's close-out): outside the shipped files READY `:11`, `:168`, `:177`, `:187`, `:202`, `:274`, `:283`, `:292`,
`:299`, `:308`, `:318`, `:324`, `:338`, `:343`, `:394`, `:413`; changing shipped files (only by Mark's pick; the tree
is frozen, R172) `:29`, `:39`, `:45`, `:55`, `:64`, `:97`, `:208`, `:378`; after acceptance `:355`, `:364`; NEEDS
DECISION `:73`, `:81`, `:90`, `:103`, `:239`, `:261`, `:384`, `:404`; "Waiting on Mark" `:131`, `:138`, `:145`, `:157`.
Not offered: `:114` (an nprcgenekeepr session, R101), `:20` and `:125` (BLOCKED on acceptance).
**Session boundary:** each is one session; 17q (plan `:1381`) waits for CRAN's acceptance.
**Priority:** HIGH (`:404` blocks every later receipt).

### What You Must Do
1. Orient; drift tool (expect **91 functions, 23 differ, 0 without a row**); nprcgenekeepr's log on the copied files,
   `files=($(grep -l 'Copied from nprcgenekeepr' R/*.R tests/testthat/*.R | xargs -n1 basename | sed 's#^#*/#'));
   git -C ../nprcgenekeepr log --oneline baef1e12c..HEAD -- "${files[@]}"`: the same 4 commits (`4283e3502`,
   `a85311021`, `392dd347e`, `471589138`), nprcgenekeepr at `3e06730c5` (S110, 15:56 UTC). Runbook section 1 (`:33`):
   both diffs print nothing (write the 11 paths out: zsh does not split a variable); the tarball's SHA-256
   `6ffc8b9b…2fd464c9`.
2. **Ask Mark** whether he has uploaded (17p) and what CRAN has sent. Do not guess CRAN's steps or their wording;
   read what he pastes. A reply that names a problem: stop and read it (runbook section 6's bullets `:118`-`:127`
   say what to do with a misspelled word or a URL); any fix to a shipped file reopens 17n (R172).
3. **If he has uploaded:** record his action: a `CHANGELOG.md` entry (`[BL-Phase 17]`, the date and time he gives, the
   tarball's SHA-256), a "DONE" line in the plan's 17p (`:1375`), the roadmap (`methodology/ROADMAP.md:120`), the
   plan's Next line (`docs/planning/standalone-pedigree-package-plan.md:118`).
4. **`:404`** (`methodology/BACKLOG.md:404`, DECISION NEEDED): `HANDOFFS.md` is 260,199 B after S110's receipt,
   1,945 B under the 262,144 B at which a default read returns nothing. The backlog's choices: shorter receipts
   (each field a pointer), a `--force` archive by Mark's ruling (the trimmer refuses by its SRF rule), or both.
   `CHANGELOG.md` (about 226,000 B) is over its 196,608 B budget too (`python3 methodology/methodology_trim.py --file
   methodology/CHANGELOG.md --check` fires; SRF 1.2668): the same decision, not yet a backlog item. Measure what each
   choice leaves before the picker (Learning 17).
5. **17q after acceptance** (plan `:1381`): the tag, the GitHub release, `.9000`, the README's CRAN install and badges
   (backlog `:364`), CRAN's check page a few days later.
6. **CI on every push:** documents only with the skip marker run nothing. A push of a shipped file runs five jobs;
   known flakes `:208`, `:239`, `:261` (rerun a failed job once); read each job's `Status:` line.

### Gotchas
- **No session uploads; do not run the outside checks again** for this tarball: the runbook's record (`:211`) holds
  what S110 read. win-builder removes its folders about 2026-12-02 09:30 UTC.
- **The tree is frozen (R172).** Any shipped-file change reopens 17n (about 2.5 hours with the A/B), needs a new
  tarball and 17o's runs again, and needs Mark's pick first. `cran-comments.md` and `docs/` are not in the tarball
  (`.Rbuildignore` `:25`, `:31`).
- **`HANDOFFS.md` has room for about two short receipts** (What You Must Do 4): 1,945 B, and S110's receipt is about
  970 B with its fences. S111's fits if as short; then about 1 KB is left, so `:404` is decided by S111, or S112 at the
  latest, before its claim.
- **Windows skips one more test** than the Mac: `test_savePedigreeDiagram.R:532` ("On Windows"), so win-builder and
  R-hub's windows read `SKIP 28 | PASS 2718` against `SKIP 27 | PASS 2719`, as S102's 27 against 26. Not a fault.
- **The macOS builder's line is dropped** (R174, R182): it refused all 5 uploads since S101 (502; its form page 200).
- **win-builder's tests output** is at `<folder>/examples_and_tests/tests/testthat.Rout`; its folder pages are German
  ("Zum übergeordneten Verzeichnis"). Each download went to its own scratch folder.
- **A number in `cran-comments.md` is a claim no check reads** (dragon 54): recount from the tree if anything shipped
  changes.
- **A transient GitHub 503** for `README.md`'s link to `DIVERGENCE.md` showed once (dragon 53); if CRAN's pretest names
  a URL, check it with `tools:::check_url_db(tools:::url_db_from_package_sources(<dir>))` before acting (dragon 10).
- **R-hub checks GitHub's `master`**, not the tarball; `gh workflow list` shows its workflow as "R-hub".
- **Load (dragon 51):** S110's ratchet read 7/7, 0 unmeasured, at load 16-79 (about 20 min); S109's suite gate hit
  its 1,200 s limit at load about 137, so run its command by hand if that recurs. Read `uptime` first.
- **While Mark tests or asks, answer each question; no close-out picker until he says he has finished** (memory).
- **The rulings table's R172 and R173 rows have 2 of its 4 cells** (`docs/planning/standalone-pedigree-package-plan.md`
  `:357`-`:358`), left as found; R174-R182 (`:359`-`:367`) have all 4. Table cells avoid `|`, even in code.
- **Say why before running a check the plan does not list** (S100).
- **Carried:** `"${VAR:?}"` in `rm -rf`; zsh does not split an unquoted variable (use an array); a scratch copy of the
  tree runs only with renv's library and no `.Rprofile`; RStudio cannot open a file in Claude's scratchpad; local runs
  use renv's lock (Bioconductor 3.23), CI does not; `CLAUDE.md` is over its budget (learnings go to the cran plan's
  dragons, now 54); the ratchet's run takes 12-20 min.
- **Words:** describe each result by what it measured, never call one "real" (memory, S84).

### Key files
- `cran-comments.md` (71 lines): what Mark pastes into CRAN's comment box; its run lines `:30`-`:32`, `:44`-`:45`,
  `:61`-`:67`.
- `docs/planning/cran-submission-runbook.md`: intro `:7`; section 1 `:33`; 6 `:109`; 8 `:141`; the record `:149` (the
  second tarball `:200`, S110's results `:211`, nprcgenekeepr at the fold-in `:225`).
- The CRAN plan `docs/planning/cran-submission-plan.md`: status `:39`; 17o `:1143` (again, session two `:1224`); 17p
  `:1375`; 17q `:1381`; session map `:1435`; dragon 54 `:1755`.
- `docs/planning/standalone-pedigree-package-plan.md`: Next `:118`; R182 `:367`. `methodology/ROADMAP.md:120`.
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
### What Session 111 Did
**Deliverable:** 17p recorded: Mark's upload of the tarball to CRAN (ledger, the CRAN plan's 17p, the roadmap, the
plan's Next line). (IN PROGRESS)
**Started:** 2026-11-29 15:17 CST · **Model:** Claude Opus 5.5 · **Mark's pick:** "Record my upload" (orient).
**Status:** Session claimed. Work beginning.
**Ledger:** `CHANGELOG: pending` -- the claim commit's `CHANGELOG.md` entry says (in progress); Phase 3F records the
rest.

### What Session 110 Did
**Deliverable:** 17o again's second session, "fold in the 17o results" (runbook section 7; plan 17o `:1224`). DONE, so
17o again DONE (R182).
**Started:** 2026-11-29 09:33 CST · **Model:** Claude Opus 5.5 · **Mark's picks (each the recommended option):**
"Fold in the results" (orient); "Drop its line" (the macOS builder). Mark pasted win-builder's three emails.
**Commits:** claim `36d6e8a`; work `2db6981` (`cran-comments.md`, the runbook); close-out 1 `63ae963` (plans, R182,
roadmap); close-out 2 (these notes, the receipt, the ledger; the gate results file is git-ignored); pushed after,
documents only, with the skip marker.
**Measured:** each win-builder folder's files (each downloaded to its own scratch folder): R-devel `hSPf1JvI50XX`,
R-release `N5OxPHeFqmTf`, R-oldrelease `0XQC0DoE71ig`, Windows Server 2022 x64 (build 20348): `Status: 1 NOTE`, the
Maintainer line and "New submission" alone, 45 other checks OK, the logs equal but for timings, the R line and R
4.5.3's missing `current time`; tests `[ FAIL 0 | WARN 0 | SKIP 28 | PASS 2718 ]` each (27 "On CRAN", 1 "On Windows",
`test_savePedigreeDiagram.R:532`), elapsed 78.15 / 78.78 / 92.84 s against CPU 78.21 / 78.79 / 92.82; check time (the
emails) 205 / 201 / 229 s. R-hub run 46247998072 re-read from its log: as S109 read it, no NOTE, WARNING or ERROR line.
The macOS builder 502 at 15:35:45 UTC (form 200, `/v1/` 502). Runbook section 1's diffs empty (a control diff of
`docs` lists 4 files); drift 91 / 23 / 0 and nprcgenekeepr unchanged at Orient and 15:56 UTC. Gates:
quality_ratchet 7/7 pass, 0 fail, 0 unmeasured at `63ae963` (results `dd3bb45ce615`), load 16-79.

#### Session 109 Handoff Evaluation (by Session 110)
**Score: 9/10.** ROI high: Orient, both pickers and the whole fold-in ran from its notes.
- **What helped:** What You Must Do 1 (91 / 23 / 0, the 4 commits, `3e06730c5`, the SHA-256), exact; 2's expected
  values and the 72-hour window; 3's R-hub command and readings, each matched on re-reading; 4's "a picker on
  dropping its line", which set the second picker; 5's `cran-comments.md` lines (`:31`, `:43`, `:59`-`:64`) and S102's
  template (`git show 3ef7930:cran-comments.md`, its lines), which made the fill a copy of reviewed wording; the 41
  backlog lines, each exact; `:404`'s 259,227 B.
- **What was missing:** that the runbook's intro and section 6's table also state the runs' progress (found by
  reading); where the tests' output sits in a win-builder folder (`examples_and_tests/tests/`, found by listing).
- **What was wrong:** `CHANGELOG.md`'s 222,577 B was its size before close-out 2b's entry (223,362 B at Orient).
- **ROI:** high.

**Self-assessment: 8/10.**
+ Orient in full, the claim before any work; every number the filled lines state read from its primary source (each
  folder's `00check.log` and `testthat.Rout`, R-hub's job log), the three logs compared by `diff`, not by eye; the
  macOS builder's state read before the upload and its picker; the record and plan written from the files, each
  citation re-found by `grep` after the last edit.
- **Slips:** a draft plan sentence claimed the 22nd test file "did not lengthen" the check (two runs, 205 against
  207 s, do not show that), reworded to the measured times before the commit; R182's row first escaped `|` inside a
  table cell where earlier rows avoid it; Orient's first diff used `$=P` with a fallback, re-run with the paths
  written out and a control diff.
- **Corrections by Mark:** none; both picks first try.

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
