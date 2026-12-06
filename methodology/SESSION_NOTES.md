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
December if Austria's 8 December holiday does not count). At S114 (2026-12-05 16:25) CRAN had not answered.
**Next: CRAN's answer (it comes to Mark).** Acceptance: 17q (plan `:1395`). A team member's request for a change:
read it; a change to a shipped file is its own strict-TDD session and reopens 17n (R172), then a new tarball and
17o's runs again before Mark resubmits. A second pretest email alone is not an answer.
**Done in S114:** backlog `:11`, the pedtools comparison's speed section: the full timing run (2026-12-05
16:26-17:30, 597 runs) and section 5 of `docs/research/pedkindraw-pedtools-comparison-2026-12.md` with section 1's
and section 7's speed bullets (`6e3c15c`). Found: pedkindraw's dense kinship time moves between measurements (10,000
animals: 2.75 s in the speed vignette, 4.55 s in the study, 3.43-3.59 s just after; same code, same heap); a new
backlog item, `:386`.
**Status:** no work in progress. The tree is clean but `pedkindraw.Rproj` (Mark's). S114 changed `docs/` and
`methodology/` only (none in the tarball; the frozen tree, R172, untouched); pushed with the skip marker; the
package's CI is `6dfe0c6`'s (R-CMD-check run 46218390539 5/5).
**The orient picker:** ask (in the picker's question) whether CRAN has answered, and ask Mark to paste what it sent
(memory: ask for the email, not its facts). Put "(Recommended)" by: a CRAN reply that names a problem or asks for a
change first; acceptance, 17q, only if CRAN has accepted. Otherwise Mark has picked no next task: S114 suggests
`:386` (what moves `kinship()`'s time; it decides whether the speed vignette's kinship figures, a shipped file, need
a word after CRAN answers), under dragon 56's condition (no other timing run, the Mac at least half idle). Name the
rest of the backlog in the question: 42 items (`grep -n '^- \[ \]' methodology/BACKLOG.md`, re-run at S114's
close-out: `:11` removed, `:386` added; each line number before the new `:386` 8 less than S113's, each after it
5 more): outside the shipped files READY `:11`, `:168`, `:177`, `:187`, `:202`, `:274`, `:283`, `:292`, `:299`,
`:308`, `:318`, `:324`, `:338`, `:343`, `:386`, `:407`, `:417`; changing shipped files (only by Mark's pick; the tree
is frozen, R172) `:29`, `:39`, `:45`, `:55`, `:64`, `:97`, `:208`, `:378`, `:425`; after acceptance `:355`, `:364`;
NEEDS DECISION `:73`, `:81`, `:90`, `:103`, `:239`, `:261`, `:397`; "Waiting on Mark" `:131`, `:138`, `:145`,
`:157`. Not offered: `:114` (an nprcgenekeepr session, R101), `:20` and `:125` (BLOCKED on acceptance).
**Session boundary:** each is one session; 17q waits for CRAN's acceptance.
**Priority:** HIGH for CRAN's answer when it comes; otherwise MEDIUM.

### What You Must Do
1. Orient; drift tool (expect **91 functions, 23 differ, 0 without a row**); nprcgenekeepr's log on the copied files,
   `files=($(grep -l 'Copied from nprcgenekeepr' R/*.R tests/testthat/*.R | xargs -n1 basename | sed 's#^#*/#'));
   git -C ../nprcgenekeepr log --oneline baef1e12c..HEAD -- "${files[@]}"`: the same 5 commits at S114's Orient
   (`b32b5c44f`, `4283e3502`, `a85311021`, `392dd347e`, `471589138`), nprcgenekeepr at `4c73e3bf2` (a docs commit
   after S113's `2c957ebb7`), its tree clean. Runbook section 1 (`:33`): both diffs print nothing (write the 11 paths
   out: zsh does not split a variable); the tarball's SHA-256 `6ffc8b9b…2fd464c9`. Keep that tarball: it is the
   submitted one.
2. **Ask Mark** whether CRAN has answered; ask him to paste it. Read only what he pastes; do not guess CRAN's rules.
3. **A request for a change:** stop and read it. A fix to a shipped file reopens 17n (R172: about 2.5 hours with the
   A/B), needs a new tarball, 17o's runs again and `cran-comments.md` again, and starts with a picker on scope (strict
   TDD). Runbook section 6's bullets (`docs/planning/cran-submission-runbook.md:118`-`:127`) cover a misspelled word or
   a URL.
4. **Acceptance:** 17q (plan `:1395`): the tag at the submitted commit (the tarball was built from a `git archive` of
   `de7d3e5`, whose package files are `6dfe0c6`'s: runbook `:200`), the GitHub release from NEWS, `.9000`
   (test-first: `test_package.R`), the README's CRAN install and badges (backlog `:364`), the roadmap, a push.
5. **`:386`, if Mark picks it:** a measurement, no package file. `ps -Ao pid,etime,command | grep exec/R` and `top -l 2
   -n 0 -s 2 | grep 'CPU usage'` first (dragon 56). One run is `PKD_LIB=<lib> PT_LIB=<lib> Rscript
   tools/pedtoolsComparison/ptTimeOne.R pkd_kin synthetic_10000` from the root (its `TIMING` line: seconds, heap);
   `pt_kin` the same for ribd. S112's libraries were still at `/private/tmp/claude-501/s/102324631181/scratchpad/
   pedtools/pkdlib` and `.../ptlib` at 17:31 on 2026-12-05; if gone, rebuild as the comparison's Versions paragraph
   (`:9`) says. The study's per-run rows are `docs/research/pedkindraw-pedtools-comparison-2026-12-speed-runs.csv`;
   the vignette's are `tools/timing/results/timingRuns.csv` (case `pkd_kin`). Picker on the method before running.
6. **CI on every push:** documents only with the skip marker run nothing. A push of a shipped file runs five jobs;
   known flakes `:208`, `:239`, `:261` (rerun a failed job once); read each job's `Status:` line.

### Gotchas
- **pedkindraw's kinship time moves** (dragon 59, `docs/planning/cran-submission-plan.md:1807`; the comparison's
  section 5.4 `:382`): quote no kinship ratio from one reading; compare a new timing's cells with the last record.
- **The ledgers (R183):** two gates, `handoffs-under-archive-budget` and `changelog-under-archive-budget`, fail above
  196,608 B. When one fails: `python3 methodology/methodology_trim.py --file <ledger> --cut <a whole day> --write`
  in a commit of its own, staging the ledger, `CHANGELOG.md` (the tool writes its own entry) and both new files in
  `methodology/archive/`; then run every `.verify.sh` (dragon 58, `:1796`). Receipts stay about 1 KB.
- **The Mac is shared** (dragon 56, `:1783`): list R processes before timing anything. On 2026-12-05 macOS's
  `audioanalyticsd` had held about one core for 4 days and `mediaanalysisd` up to 1.2 (Mark's to restart); idle read
  41-87% across S114 (54-87% as the study's runs started).
- **Read a function's help before timing it in another package** (dragon 57, `:1790`).
- **No session uploads or resubmits.** The tree is frozen (R172) until CRAN answers; `docs/`, `tools/`,
  `cran-comments.md` are not in the tarball (`.Rbuildignore`).
- **`tests/testthat/test_isAddedRecord.R:12`** says nprcgenekeepr's copy has no mockery guard; since its `b32b5c44f`
  it has (backlog `:425`; a shipped file, so after CRAN answers). Backlog `:417` may close: nprcgenekeepr's S1195 said
  pedkindraw's copies carry the fix (Mark's call).
- **CRAN's emails show no hash** of the upload (dragon 55, `:1776`).
- **Windows skips one more test** than the Mac (`test_savePedigreeDiagram.R:532`). Not a fault.
- **Load (dragon 51):** read `uptime` first; the gate run takes 12-20 min; never beside a timing run (FM #29).
- **While Mark tests or asks, answer each question; no close-out picker until he says he has finished** (memory).
- **Carried:** `"${VAR:?}"` in `rm -rf`; zsh does not split an unquoted variable; a scratch copy of the tree runs only
  with renv's library and no `.Rprofile`; `du -sk` reads renv's linked packages as 0 (use `-L`); RStudio cannot open
  a file in Claude's scratchpad; `CLAUDE.md` is over its budget (learnings go to the cran plan's dragons, now 59);
  `formatC(x, digits = 3, format = "fg", flag = "#")` keeps a trailing zero `format(signif())` drops.
- **Words:** describe each result by what it measured, never call one "real" (memory, S84).

### Key files
- `docs/research/pedkindraw-pedtools-comparison-2026-12.md`: Versions `:9`; section 1's speed bullet `:67`; 5 `:241`
  (5.1 `:287`, 5.2 `:329`, 5.3 `:348`, 5.4 `:382`); 6 `:402`; 7's speed bullet `:448`; its outputs beside it
  (`-speed-cells.csv`, `-speed-runs.csv`, `-agreement.txt`, `-footprint.txt`).
- `tools/pedtoolsComparison/`: `ptRunTiming.R` (options in its header), `ptTimeOne.R`, `ptCases.R` (the 24 cases);
  `tools/timing/timingHarness.R` (`waitForQuiet()` `:164`, `reportTimedCall()` `:202`, `summarizeRuns()` `:225`,
  `runLimited()` `:291`); `tools/timing/measure.R` (the heap figure).
- The CRAN plan `docs/planning/cran-submission-plan.md`: status `:6`; 17q `:1395`; dragons 55 `:1776`, 56 `:1783`,
  57 `:1790`, 58 `:1796`, 59 `:1807`. `docs/planning/cran-submission-runbook.md`: section 1 `:33`; 6 `:109`; the record
  `:149`.
- `methodology/BACKLOG.md:386` (kinship time), `:378` (`findPedigreeNumber()`'s speed, with pedtools' figure);
  `methodology/ROADMAP.md:120`; `vignettes/speed.Rmd:114`-`:121` (the vignette's kinship rows, shipped).

### How You Will Be Evaluated
The user rates every session's handoff. Your handoff will be scored on:
1. Was the ACTIVE TASK block sufficient to orient the next session?
2. Were key files listed with line numbers?
3. Were gotchas and traps flagged?
4. Was the "what's next" actionable and specific?

---

## Session History

*Session history accumulates below this line. Newest session at the top.*
### What Session 115 Did
**Deliverable:** an opinion document: how pedkindraw and pedtools (with ribd) could each benefit from the other's
tool set and methods, from the S112/S114 comparison (`docs/research/pedkindraw-pedtools-comparison-2026-12.md`)
(IN PROGRESS)
**Started:** 2026-12-05 19:35 CST · **Model:** Claude Opus 5.5 · **Mark's request:** "save 1 for later; this
session, opine as to how each package pedkindraw and pedtools could benefit from each others tool sets and
methodologies." (He stopped the orient picker; "1" is its first option, backlog `:386`, kept for later.)
**Status:** Session claimed. Work beginning.
**Ledger:** `CHANGELOG: pending` -- the claim commit's `CHANGELOG.md` entry says (in progress); Phase 3F records the
rest. Until close-out, this line is the crash breadcrumb for the next session's reconcile.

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
