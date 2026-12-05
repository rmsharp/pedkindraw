# Session Notes

**Purpose:** Continuity between sessions. Each session reads this first and writes to it before closing out.

**This file is transient — it is overwritten every session** (*"what's next, what traps?"*).
The cumulative, append-only record of *what was done, ever* lives in `CHANGELOG.md`; the commit SHA is the shared key.
At close-out, distill the durable outcome into a `CHANGELOG.md` entry — do not copy this handoff into it.

---

## ACTIVE TASK
**Task:** Phase 17, the CRAN submission (`docs/planning/cran-submission-plan.md`). 17a-17p DONE (S33-S111; G1-G17,
H1-H4 and 17n-17o again within them). **17p (S111): Mark uploaded `pedkindraw_1.0.0.tar.gz` (the root tarball,
git-ignored, 1,731,455 B, SHA-256 `6ffc8b9bf776a91a3e7044181c0443de299a8d683d2a13e26619c34b2fd464c9`) with
`cran-comments.md` on 2026-11-29**; CRAN's pretest 1 NOTE on each of 2 machines, the new-submission one. CRAN's email:
a team member "will typically respond to you within the next 10 working days" (S111's estimate: 11 December, or 14
December if Austria's 8 December holiday does not count).
**Next: CRAN's answer (it comes to Mark).** Acceptance: 17q (plan `:1395`). A team member's request for a change:
read it; a change to a shipped file is its own strict-TDD session and reopens 17n (R172), then a new tarball and
17o's runs again before Mark resubmits. A second pretest email alone is not an answer.
**Beside it (S112, ad hoc, Mark's request):** `docs/research/pedkindraw-pedtools-comparison-2026-12.md`, pedkindraw
1.0.0 against pedtools 2.12.0 and ribd 1.7.2. Features, memory footprint and agreement are written; **section 5,
speed, is not run.** By Mark's pick the timed runs wait until nprcgenekeepr's timing trial has finished (another
Claude session's `tools/pedigreeComparison/runVersionTiming.R`, PID 40225, started 13:18 CST on 2026-12-04, log
folder `/private/tmp/claude-501/s/074331499988/scratchpad/trial/`). At 16:48 it had run 3 h 30 min and written no
run: it waits, with no time limit, for 80% of the CPU idle. The speed runs are backlog `:11`, a session of their own.
**Status:** no work in progress. The tree is clean but `pedkindraw.Rproj` (Mark's). S112 changed `docs/`,
`methodology/` and `tools/` only (none in the tarball; the frozen tree, R172, untouched) and pushed them with the skip
marker; the package's CI is `6dfe0c6`'s (R-CMD-check run 46218390539 5/5).
**The orient picker:** ask (in the picker's question) whether CRAN has answered, and ask Mark to paste what it sent
(memory: ask for the email, not its facts). Put "(Recommended)" by: a CRAN reply that names a problem or asks for a
change first; acceptance, 17q, only if CRAN has accepted; otherwise `:411` (S111's `:404`, 7 lines lower now):
`HANDOFFS.md` has room for S113's claim stub but not for a receipt as long as S111's (Gotchas), so S113 closes out
cleanly only if `:411` is decided first. Offer `:11`, the speed runs (Mark's pick, "a session of its own"), with its
condition stated: nprcgenekeepr's trial finished (`ps -p 40225`; files in its `out/` folder) and `top` at least half
idle. Name the rest of the backlog in the question: 43 items (`grep -n '^- \[ \]' methodology/BACKLOG.md`, re-run at
S112's close-out: S111's 41, each 7 lines lower, and 2 new): outside the shipped files READY `:11` (new), `:18`,
`:175`, `:184`, `:194`, `:209`, `:281`, `:290`, `:299`, `:306`, `:315`, `:325`, `:331`, `:345`, `:350`, `:401`,
`:420`; changing shipped files (only by Mark's pick; the tree is frozen, R172) `:36`, `:46`, `:52`, `:62`, `:71`,
`:104`, `:215`, `:385`, `:428` (new); after acceptance `:362`, `:371`; NEEDS DECISION `:80`, `:88`, `:97`, `:110`,
`:246`, `:268`, `:391`, `:411`; "Waiting on Mark" `:138`, `:145`, `:152`, `:164`. Not offered: `:121` (an
nprcgenekeepr session, R101), `:27` and `:132` (BLOCKED on acceptance).
**Session boundary:** each is one session; 17q waits for CRAN's acceptance; the speed runs wait for a quiet Mac.
**Priority:** HIGH (`:411`: S113's receipt does not fit without it).

### What You Must Do
1. Orient; drift tool (expect **91 functions, 23 differ, 0 without a row**); nprcgenekeepr's log on the copied files,
   `files=($(grep -l 'Copied from nprcgenekeepr' R/*.R tests/testthat/*.R | xargs -n1 basename | sed 's#^#*/#'));
   git -C ../nprcgenekeepr log --oneline baef1e12c..HEAD -- "${files[@]}"`: 5 commits at S112's Orient (`4283e3502`,
   `a85311021`, `392dd347e`, `471589138`, and `b32b5c44f`, nprcgenekeepr's S1194 mockery guard, backlog `:428`),
   nprcgenekeepr at `2c957ebb7`. Runbook section 1 (`:33`): both diffs print nothing (write the 11 paths out: zsh
   does not split a variable); the tarball's SHA-256 `6ffc8b9b…2fd464c9`. Keep that tarball: it is the submitted one.
2. **Ask Mark** whether CRAN has answered; ask him to paste it. Read only what he pastes; do not guess CRAN's rules.
3. **A request for a change:** stop and read it. A fix to a shipped file reopens 17n (R172: about 2.5 hours with the
   A/B), needs a new tarball, 17o's runs again and `cran-comments.md` again, and starts with a picker on scope (strict
   TDD). Runbook section 6's bullets (`docs/planning/cran-submission-runbook.md:118`-`:127`) cover a misspelled word or
   a URL.
4. **Acceptance:** 17q (plan `:1395`): the tag at the submitted commit (the tarball was built from a `git archive` of
   `de7d3e5`, whose package files are `6dfe0c6`'s: runbook `:200`), the GitHub release from NEWS, `.9000`
   (test-first: `test_package.R`), the README's CRAN install and badges (backlog `:371`), the roadmap, a push.
5. **`:411`** (`methodology/BACKLOG.md:411`, DECISION NEEDED; `HANDOFFS.md`'s growth): the file is **261,900 B**
   after S112's receipt, 244 B under the 262,144 B at which a default read returns nothing. S113's claim stub (S112's
   was 145 B) fits; its receipt, which replaces the stub, must then be under 244 B with its fences, and one as long
   as S112's (758 B) or S111's (942 B) does not fit. The choices: shorter receipts
   (each field a pointer), a `--force` archive by Mark's ruling (the trimmer refuses by its SRF rule), or both.
   `CHANGELOG.md` is over its 196,608 B budget too (`python3 methodology/methodology_trim.py --file
   methodology/CHANGELOG.md --check`): the same decision. Measure what each choice leaves before the picker
   (Learning 17), in a scratch copy.
6. **`:11`, the speed runs** (when nprcgenekeepr's trial has finished and the Mac is quiet): the two libraries, if
   S112's scratchpad was cleared, as the document's Versions paragraph (`:9`) says: pedkindraw from the root tarball
   into a library of its own (`R CMD INSTALL -l <lib> pedkindraw_1.0.0.tar.gz`, renv's library supplying its
   dependencies), pedtools and ribd from CRAN into another, outside renv (`env -u RENV_PROJECT`, from a folder outside
   the repository: from the root renv overrides `R_LIBS`). S112's are
   `/private/tmp/claude-501/s/102324631181/scratchpad/pedtools/pkdlib` and `.../ptlib` while they last. Then, from the
   root, `PKD_LIB=<lib> PT_LIB=<lib> Rscript tools/pedtoolsComparison/ptRunTiming.R --out=<folder>` (run in the
   background; about 1-1.5 hours is a guess, never run in full) and fill section 5 (`:233`) and section 1's speed
   bullet (`:65`) from `cells.csv`, peak memory included; the header names the session.
7. **CI on every push:** documents only with the skip marker run nothing. A push of a shipped file runs five jobs;
   known flakes `:215`, `:246`, `:268` (rerun a failed job once); read each job's `Status:` line.

### Gotchas
- **`HANDOFFS.md` room** (What You Must Do 5): 244 B. Write the claim stub no longer than S112's; do `:411` before
  the receipt, or keep the receipt under 244 B with its fences.
- **The Mac is shared** (dragon 56, `docs/planning/cran-submission-plan.md:1783`): list R processes before timing
  anything (`ps -Ao pid,etime,command | grep exec/R`); never run timed work beside nprcgenekeepr's trial (FM #29).
- **Read a function's help before timing it in another package** (dragon 57, `:1790`): pedtools'
  `generations(x, "indiv")` runs the plot layout; `ped(isConnected = TRUE)` is a promise.
- **No session uploads or resubmits.** The tree is frozen (R172) until CRAN answers; `docs/`, `tools/`,
  `cran-comments.md` are not in the tarball (`.Rbuildignore`).
- **`tests/testthat/test_isAddedRecord.R:12`** says nprcgenekeepr's copy has no mockery guard; since its `b32b5c44f`
  it has (backlog `:428`; a shipped file, so after CRAN answers). Backlog `:420` may close: nprcgenekeepr's S1195 said
  pedkindraw's copies carry the fix (Mark's call).
- **CRAN's emails show no hash** of the upload (dragon 55, `:1776`).
- **Windows skips one more test** than the Mac (`test_savePedigreeDiagram.R:532`). Not a fault.
- **Load (dragon 51):** read `uptime` first; the ratchet's run takes 12-20 min.
- **While Mark tests or asks, answer each question; no close-out picker until he says he has finished** (memory).
- **Carried:** `"${VAR:?}"` in `rm -rf`; zsh does not split an unquoted variable; a scratch copy of the tree runs only
  with renv's library and no `.Rprofile`; `du -sk` reads renv's linked packages as 0 (use `-L`); RStudio cannot open
  a file in Claude's scratchpad; `CLAUDE.md` is over its budget (learnings go to the cran plan's dragons, now 57).
- **Words:** describe each result by what it measured, never call one "real" (memory, S84).

### Key files
- `docs/research/pedkindraw-pedtools-comparison-2026-12.md`: Versions `:9`; How to rerun `:24`; section 1's speed
  bullet `:65`; 5 `:233` (Not run yet `:235`, Ready `:266`); 6 `:272`; its outputs beside it (`-agreement.txt`,
  `-footprint.txt`).
- `tools/pedtoolsComparison/`: `ptRunTiming.R` (options in its header), `ptTimeOne.R`, `ptCases.R` (the 24 cases),
  `ptAgreement.R`, `ptFootprint.R`, `ptLoadOne.R`.
- The CRAN plan `docs/planning/cran-submission-plan.md`: status `:39`; 17q `:1395`; dragons 55 `:1776`, 56 `:1783`,
  57 `:1790`. `docs/planning/cran-submission-runbook.md`: section 1 `:33`; 6 `:109`; the record `:149`.
- `methodology/BACKLOG.md`: `:11` (speed runs), `:411` (`HANDOFFS.md`'s growth), `:420`, `:428`;
  `methodology/HANDOFFS.md`. The main plan's Next `docs/planning/standalone-pedigree-package-plan.md:118`;
  `methodology/ROADMAP.md:120`.

### How You Will Be Evaluated
The user rates every session's handoff. Your handoff will be scored on:
1. Was the ACTIVE TASK block sufficient to orient the next session?
2. Were key files listed with line numbers?
3. Were gotchas and traps flagged?
4. Was the "what's next" actionable and specific?

---

## Session History

*Session history accumulates below this line. Newest session at the top.*
### What Session 113 Did
**Deliverable:** backlog `:411` decided and applied: how `methodology/HANDOFFS.md` (261,900 B, 244 B under the
262,144 B a default read refuses) and `methodology/CHANGELOG.md` (232,999 B, over its 196,608 B budget) stop
outgrowing a readable size. (IN PROGRESS)
**Started:** 2026-12-05 14:18 CST · **Model:** Claude Opus 5.5 · **Mark's pick:** "No answer: decide :411
(Recommended)" (orient; CRAN has not answered).
**Status:** Session claimed. Work beginning.
**Ledger:** `CHANGELOG: pending` -- the claim commit's `CHANGELOG.md` entry says (in progress); Phase 3F records the
rest.

### What Session 112 Did
**Deliverable:** `docs/research/pedkindraw-pedtools-comparison-2026-12.md` (audit workstream): pedkindraw 1.0.0
against pedtools 2.12.0 and ribd 1.7.2, in Mark's 7 sections. DONE but section 5, speed, which by Mark's pick waits
for nprcgenekeepr's timing trial to finish: backlog `:11`, a session of its own.
**Started:** 2026-12-04 15:56 CST · **Model:** Claude Opus 5.5 · **Mark's request:** "Compare pedkindraw to R package
pedtools. Look at features, memory footprint, and speed." (he stopped the orient picker to ask it). **His picks**,
each the recommended option: "This outline" (7 sections, every table term defined); "After the trial ends"; "Layout
and a PNG" (drawing timed on the largest family tree).
**Commits:** claim `dd2e6d7`; work `8db7970` (`ptCases.R`, `ptTimeOne.R`, `ptRunTiming.R`), `2f36f50`
(`ptAgreement.R`, `ptFootprint.R`, `ptLoadOne.R`), `2b93005` (the document), `cff3cb9` (its two outputs beside it, 3
lines reflowed); close-out 1 `5f3697c` (section 5's 10-minute wait, dragons 56-57, backlog `:11`/`:420`/`:428`,
the roadmap); close-out 2 (these notes, the receipt, the ledger); pushed after, with the skip marker.
**Measured:** same answers in 48 of 48 comparisons on rhesus375 and the synthetic 300, 1,000 and 3,000 (kinship,
sparse and X kinship largest difference 0; inbreeding 0; depth pedtools' minus 1; family trees, founders, ancestors,
descendants, offspring and animals left after removal the same ids); removal's parent links differ by design
(pedkindraw keeps the other parent: 5, 0, 11, 23 animals). Install: pedkindraw 83,940 KiB with 32 hard dependencies,
pedtools + ribd 26,596 KiB with 13. Load, median of 5 fresh processes: +102.7 MiB and 5 namespaces against +157.5 MiB
and 16 (ribd); a second set after the style fixes +100.4, +156.5, +158.9. Objects: pedtools' `pedList` within 19% of
the data frame from 1,000 animals up; sparse kinship larger than dense at 10,000 (807 against 763 MiB, 70% nonzero).
Every function the document names exported by its package (pedkindraw 35, pedtools 60, ribd 8). Scripts lintr 0;
after the style fixes the agreement output and the install and object tables identical. The runner's smoke pass 24 of
24 ok on rhesus375 (its seconds not used). Orient: drift 91 / 23 / 0; nprcgenekeepr `2c957ebb7`, one new commit on a
copied file (`b32b5c44f`); runbook section 1's diffs empty; the tarball's SHA-256 `6ffc8b9b…`. Gates: quality_ratchet 7/7 pass, 0 fail, 0 unmeasured at `2b93005` (results `dd3bb45ce615`), at load 9-78.

#### Session 111 Handoff Evaluation (by Session 112)
**Score: 9/10.** ROI high for Orient; the deliverable was Mark's new request, which no handoff could foresee.
- **What helped:** What You Must Do 1 (91 / 23 / 0, the SHA-256, runbook section 1's two diffs), exact; the orient
  picker's instructions, which Mark stopped to ask his own question; the `HANDOFFS.md` arithmetic (261,142 B, one
  receipt under 1,000 B), exact, which set this receipt's length; "Carried" (renv's library; learnings to the
  dragons since `CLAUDE.md` is over its budget).
- **What was missing:** that another session's timing study could be holding the Mac (not knowable at S111's close;
  dragon 56).
- **What was wrong:** "the same 4 commits" read 5 at S112's Orient: nprcgenekeepr's `b32b5c44f` came after S111's
  close-out (a snapshot, Learning 15), not an error of reading.
- **ROI:** high.

**Self-assessment: 7/10.**
+ Orient in full, the claim before any work; a framing picker before building (memory); every pair of timed calls
  proved to answer the same question by machine (48 of 48) before any timing; footprint read in fresh processes with
  no renv and no profile; every function name checked against the exports; the scripts linted to 0 and rerun with
  identical output; Mark's timing pick kept (no timed run beside the trial); each cited line re-found by `grep`.
- **Slips:** a probe timed pedtools' `generations(x, "indiv")` on `ped(isConnected = TRUE)` objects before reading
  the help and hit the 600 s tool limit (dragon 57); `du -sk` read renv's linked packages as 0 and Rscript from the
  root ignored `R_LIBS`, each found by its odd output and redone; the document's commit had 3 overlong lines and
  lacked its saved outputs (a correcting commit, `cff3cb9`); section 5 not delivered (by Mark's pick, so the
  deliverable is partial).
- **Corrections by Mark:** none.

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
