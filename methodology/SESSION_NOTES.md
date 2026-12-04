# Session Notes

**Purpose:** Continuity between sessions. Each session reads this first and writes to it before closing out.

**This file is transient — it is overwritten every session** (*"what's next, what traps?"*).
The cumulative, append-only record of *what was done, ever* lives in `CHANGELOG.md`; the commit SHA is the shared key.
At close-out, distill the durable outcome into a `CHANGELOG.md` entry — do not copy this handoff into it.

---

## ACTIVE TASK
**Task:** Phase 17, the CRAN submission (`docs/planning/cran-submission-plan.md`). 17a-17o DONE (S33-S102); G1-G17
DONE (S42-S77); the hand test and its fixes H1-H4 DONE (S103-S107, R175-R179); 17n and 17o again DONE (S108-S110,
R180-R182); **17p DONE (S111): Mark uploaded `pedkindraw_1.0.0.tar.gz` (the root tarball, git-ignored, 1,731,455 B,
SHA-256 `6ffc8b9bf776a91a3e7044181c0443de299a8d683d2a13e26619c34b2fd464c9`) with `cran-comments.md` and confirmed it
on 2026-11-29.** CRAN's incoming pretest (folder `pedkindraw_1.0.0_20261129_192524`, 18:25:24 UTC): R-devel on
Windows (r90926) and Debian (r91005), `Status: 1 NOTE` each, the Maintainer line and "New submission" alone, check
time 208 s. CRAN's email: "pending a manual inspection of this new CRAN submission. A CRAN team member will typically
respond to you within the next 10 working days" (an estimate: the 10th weekday from 30 November is 11 December, or
14 December if Austria's 8 December holiday does not count).
**Next: CRAN's answer (it comes to Mark).** Acceptance: 17q (plan `:1395`). A team member's request for a change:
read it; a change to a shipped file is its own strict-TDD session and reopens 17n (R172), then a new tarball and
17o's runs again before Mark resubmits. The email also says "you may receive a second copy of this message when a
team member triggers a new check": a second pretest email alone is not an answer.
**Status:** no work in progress. The tree is clean but `pedkindraw.Rproj` (Mark's). S111 changed documents only and
pushed them with the skip marker; the package's CI is `6dfe0c6`'s (R-CMD-check run 46218390539 5/5 `Status: OK`).
**The orient picker:** ask (in the picker's question) whether CRAN has answered, and ask Mark to paste what it sent
(memory: ask for the email, not its facts). Put "(Recommended)" by: a CRAN reply that names a problem or asks for a
change first; acceptance, 17q, only if CRAN has accepted; otherwise `:404`, which is now urgent (Gotchas: room for
one more receipt). Name the rest of the backlog in the question: 41 items, unchanged by S111 (`grep -n '^- \[ \]'
methodology/BACKLOG.md`, re-run at S111's close-out): outside the shipped files READY `:11`, `:168`, `:177`, `:187`,
`:202`, `:274`, `:283`, `:292`, `:299`, `:308`, `:318`, `:324`, `:338`, `:343`, `:394`, `:413`; changing shipped
files (only by Mark's pick; the tree is frozen, R172) `:29`, `:39`, `:45`, `:55`, `:64`, `:97`, `:208`, `:378`;
after acceptance `:355`, `:364`; NEEDS DECISION `:73`, `:81`, `:90`, `:103`, `:239`, `:261`, `:384`, `:404`;
"Waiting on Mark" `:131`, `:138`, `:145`, `:157`. Not offered: `:114` (an nprcgenekeepr session, R101), `:20` and
`:125` (BLOCKED on acceptance).
**Session boundary:** each is one session; 17q waits for CRAN's acceptance.
**Priority:** HIGH (`:404`: after S112's receipt there is no room for S113's).

### What You Must Do
1. Orient; drift tool (expect **91 functions, 23 differ, 0 without a row**); nprcgenekeepr's log on the copied files,
   `files=($(grep -l 'Copied from nprcgenekeepr' R/*.R tests/testthat/*.R | xargs -n1 basename | sed 's#^#*/#'));
   git -C ../nprcgenekeepr log --oneline baef1e12c..HEAD -- "${files[@]}"`: the same 4 commits (`4283e3502`,
   `a85311021`, `392dd347e`, `471589138`), nprcgenekeepr at `3e06730c5` (S111's Orient). Runbook section 1 (`:33`):
   both diffs print nothing (write the 11 paths out: zsh does not split a variable); the tarball's SHA-256
   `6ffc8b9b…2fd464c9`. Keep that tarball: it is the submitted one.
2. **Ask Mark** whether CRAN has answered; ask him to paste it. Read only what he pastes; do not guess CRAN's
   resubmission rules or wording.
3. **A request for a change:** stop and read it. A fix to a shipped file reopens 17n (R172: about 2.5 hours with the
   A/B), needs a new tarball, 17o's runs again and `cran-comments.md` again, and starts with a picker on scope (strict
   TDD). Runbook section 6's bullets (`docs/planning/cran-submission-runbook.md:118`-`:127`) cover a misspelled word or
   a URL.
4. **Acceptance:** 17q (plan `:1395`): tag the release at the submitted commit (the tarball was built from a `git
   archive` of `de7d3e5`, whose package files are `6dfe0c6`'s: runbook `:200`), the GitHub release from NEWS,
   `.9000` (test-first: `test_package.R`), the README's CRAN install and badges (backlog `:364`), the roadmap, a push;
   CRAN's check page a few days later.
5. **`:404`** (`methodology/BACKLOG.md:404`, DECISION NEEDED): `HANDOFFS.md` is 261,142 B after S111's receipt,
   1,002 B under the 262,144 B at which a default read returns nothing. S111's receipt is 942 B with its fences, so
   S112's fits only if as short, and S113's does not: decide `:404` in S112, or in S113 before its claim. The choices:
   shorter receipts (each field a pointer), a `--force` archive by Mark's ruling (the trimmer refuses by its SRF
   rule), or both. `CHANGELOG.md` (about 229,000 B) is over its 196,608 B budget too
   (`python3 methodology/methodology_trim.py --file methodology/CHANGELOG.md --check`): the same decision, not yet a
   backlog item. Measure what each choice leaves before the picker (Learning 17), in a scratch copy.
6. **CI on every push:** documents only with the skip marker run nothing. A push of a shipped file runs five jobs;
   known flakes `:208`, `:239`, `:261` (rerun a failed job once); read each job's `Status:` line.

### Gotchas
- **No session uploads or resubmits.** CRAN's pretest folder (its two `00check.log` files and the Windows tests'
  output; no tarball) is removed "after roughly 7 days" (about 6 December); S111's reading is in 17p's paragraph
  (`:1380`). win-builder's 17o folders go about 2 December.
- **The tree is frozen (R172)** until CRAN answers. Any shipped-file change reopens 17n and needs Mark's pick first.
  `cran-comments.md` and `docs/` are not in the tarball (`.Rbuildignore` `:25`, `:31`).
- **`HANDOFFS.md` has room for one more receipt** (What You Must Do 5): 1,002 B. If S112 does not do `:404` (CRAN's
  reply comes first), its receipt must stay under 1,000 B with its fences (S111's 942 B), and `:404` comes next.
- **CRAN's emails show no hash** of the upload (dragon 55, `:1776`): compare the `DESCRIPTION` they repeat with the
  tarball's (`Packaged:`), and the comment with `cran-comments.md`, whitespace collapsed. The pretest folder's name is
  on the server's clock, UTC+1.
- **Windows skips one more test** than the Mac (`test_savePedigreeDiagram.R:532`): `SKIP 28 | PASS 2718` against
  `SKIP 27 | PASS 2719`. Not a fault.
- **The macOS builder's line is dropped** (R174, R182).
- **A number in `cran-comments.md` is a claim no check reads** (dragon 54): recount from the tree if anything shipped
  changes.
- **Load (dragon 51):** read `uptime` first; the ratchet's run takes 12-20 min, and its suite gate can hit its 1,200 s
  limit at high load (S109), then run its command by hand.
- **While Mark tests or asks, answer each question; no close-out picker until he says he has finished** (memory).
- **The rulings table's R172 and R173 rows have 2 of its 4 cells** (`docs/planning/standalone-pedigree-package-plan.md`
  `:357`-`:358`), left as found. Table cells avoid `|`, even in code.
- **Say why before running a check the plan does not list** (S100).
- **Carried:** `"${VAR:?}"` in `rm -rf`; zsh does not split an unquoted variable (use an array); a scratch copy of the
  tree runs only with renv's library and no `.Rprofile`; RStudio cannot open a file in Claude's scratchpad; local runs
  use renv's lock (Bioconductor 3.23), CI does not; `CLAUDE.md` is over its budget (learnings go to the cran plan's
  dragons, now 55); downloads from outside go to their own scratch folder.
- **Words:** describe each result by what it measured, never call one "real" (memory, S84).

### Key files
- The CRAN plan `docs/planning/cran-submission-plan.md`: status `:39`; 17p `:1375` (S111's DONE `:1380`); 17q `:1395`;
  session map `:1424` (17p's row `:1449`); dragons 54 `:1769`, 55 `:1776`.
- `docs/planning/cran-submission-runbook.md`: section 1 `:33`; 6 `:109`; 8 `:141`; the record `:149` (the second
  tarball `:200`).
- `cran-comments.md` (71 lines): what CRAN received as the comment.
- `docs/planning/standalone-pedigree-package-plan.md`: Next `:118`. `methodology/ROADMAP.md:120`.
- `methodology/BACKLOG.md:404` (`HANDOFFS.md`'s growth); `methodology/HANDOFFS.md`.

### How You Will Be Evaluated
The user rates every session's handoff. Your handoff will be scored on:
1. Was the ACTIVE TASK block sufficient to orient the next session?
2. Were key files listed with line numbers?
3. Were gotchas and traps flagged?
4. Was the "what's next" actionable and specific?

---

## Session History

*Session history accumulates below this line. Newest session at the top.*
### What Session 112 Did
**Deliverable:** a dated comparison of pedkindraw and pedtools: features, memory footprint, speed
(`docs/research/pedkindraw-pedtools-comparison-2026-12.md`, audit workstream). (IN PROGRESS)
**Started:** 2026-12-04 15:56 CST · **Model:** Claude Opus 5.5 · **Mark's request:** "Compare pedkindraw to R package
pedtools. Look at features, memory footprint, and speed." (he stopped the orient picker to ask it).
**Status:** Session claimed. Work beginning.
**Ledger:** `CHANGELOG: pending` -- the claim commit's `CHANGELOG.md` entry says (in progress); Phase 3F records the
rest.

### What Session 111 Did
**Deliverable:** 17p recorded (plan `:1375`): Mark's upload of the second tarball to CRAN. DONE.
**Started:** 2026-11-29 15:17 CST · **Model:** Claude Opus 5.5 · **Mark's pick:** "Record my upload" (orient). He
rejected S111's four-question picker on the facts (time, file, confirmation, reply) and pasted CRAN's two emails.
**Commits:** claim `948a332`; work `1f9451b` (the CRAN plan's status, 17p's DONE paragraph and session map; the main
plan's Next line; the roadmap); close-out (dragon 55, these notes, the receipt, the ledger); pushed after, documents
only, with the skip marker.
**Measured:** the form email's `DESCRIPTION` against the root tarball's (`tar -xOzf`, `diff -b`): equal, `Packaged:
2026-11-29 07:12:36 UTC` included; the submitter's comment against `cran-comments.md` with whitespace collapsed:
equal (3,094 B each). CRAN's pretest folder (downloaded to its own scratch folder): no tarball; Windows R-devel
(r90926, build 20348) and Debian R-devel (r91005, forky/sid) `00check.log` `Status: 1 NOTE`, the incoming check's
Maintainer line and "New submission" alone, every other check OK; Windows `testthat.Rout` `[ FAIL 0 | WARN 0 | SKIP
28 | PASS 2718 ]`; the folder's clock UTC+1 (listing 19:33, HTTP `Last-Modified` 18:33:56 GMT), so the folder
`..._192524` is 18:25:24 UTC. Orient: drift 91 / 23 / 0; nprcgenekeepr `3e06730c5`, the same 4 commits; runbook
section 1's diffs empty at HEAD and `origin/master`; the tarball's SHA-256 `6ffc8b9b…`. Gates: quality_ratchet 7/7
pass, 0 fail, 0 unmeasured at `1f9451b` (results `dd3bb45ce615`), at load 8-41.

#### Session 110 Handoff Evaluation (by Session 111)
**Score: 9/10.** ROI high: Orient, the orient picker and the record ran from its notes.
- **What helped:** What You Must Do 1 (91 / 23 / 0, the 4 commits, `3e06730c5`, the SHA-256, the runbook's two
  diffs), exact; the orient picker's instructions (ask about the upload, recording it as its own option), which Mark
  picked; 3's places to record (17p `:1375`, roadmap `:120`, the plan's Next `:118`) and the key files' status `:39`
  and session map, each exact; "read what he pastes; do not guess CRAN's steps"; the 41 backlog lines, each exact;
  `HANDOFFS.md`'s 260,199 B, exact.
- **What was missing:** that CRAN's emails show no SHA-256, so the entry's hash needs another tie to the file (the
  emailed `DESCRIPTION`'s `Packaged:` stamp, dragon 55); and that the pretest folder's time stamp is on UTC+1.
- **What was wrong:** nothing found. ("the date and time he gives" led to a picker of questions the emails answered;
  the picker was S111's choice, not the handoff's.)
- **ROI:** high.

**Self-assessment: 8/10.**
+ Orient in full, the claim before any work; every fact the record states read from Mark's paste or the pretest's
  files, not assumed; the upload tied to the checked build by machine (the `DESCRIPTION` diff, the comment compared);
  the folder's time zone measured, not guessed; each cited line re-found by `grep` after the last edit.
- **Slips:** a four-question picker for facts the emails held (Mark rejected it and pasted them; memory "ask for the
  email, not its facts"); the handoff's first draft carried guessed byte counts for `HANDOFFS.md`, replaced by
  measured ones before the commit.
- **Corrections by Mark:** one (the rejected picker).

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
