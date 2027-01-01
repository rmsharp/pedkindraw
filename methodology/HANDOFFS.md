# Handoff Receipts — durable close-out proof

The cumulative, append-only record of **each session's close-out handoff**, distilled into a
machine-checkable block. It is the durable answer to *"was close-out actually performed, and what
did the session hand its successor?"* — the part of close-out that otherwise lives only in the
transient `SESSION_NOTES.md` (overwritten every session) or the spoken report (which leaves no file
at all).

One `handoff` block per **session** (not per commit), newest on top. The canonical-only
`bin/check-handoff` (copy it into your `bin/` if you want the structural check) asserts each block is
present and structurally complete; the next session's Phase 0 reconcile greps this file for a missing
or still-`pending` receipt and backfills it — that reconcile, not the checker, is the dependable
backstop, so the discipline needs no tooling. Together — a write-step at close-out **and** a
reconcile-on-read backstop — this makes a skipped handoff *detectable* rather than silent.

> **A green `bin/check-handoff` is not a good handoff.** The check verifies presence and structure,
> never semantic quality. Faithfulness is still scored 1–10 by the next session (Phase 3A). A
> well-formed but hollow receipt passes the check and is caught only by that human judgement.

## How to write a receipt

**At Phase 1B (claim the session)** — write the stub block below with `status: pending`, filling what
you can, and commit it with your session-claim commit. This committed `pending` block is the crash
breadcrumb: if the session ends before close-out, the next session's Phase 0 reconcile sees it.

**At Phase 3D (close-out)** — overwrite that block in place to `status: complete` and fill every
field. The block must satisfy all six Minimum Handoff Requirements (`SESSION_RUNNER.md` §3D).

**Naming the acting model (optional).** No new key — `REQUIRED_KEYS` is unchanged, and the fenced
block below stays exactly as documented. When a one-line summary is useful, especially for a
single-tier session where it saves a reader a cross-reference into `CHANGELOG.md`'s per-action
**Model:** bullet (see that file's format section), name the model in this receipt's free-text
prose area — the Format section below documents that area as *"the durable proxy for the Phase 3G
spoken report."* This formalizes what a capability-tiered session already does organically when it
states which tier built which layer and which tier reviewed it; this fork's own first receipt
(root `HANDOFFS.md`, session S1) is the worked precedent. `CHANGELOG.md`'s **Model:** bullet
remains the structured, per-action record; this is a convenience pointer for the session-level
view, not a second schema — and it is fine for both to name the same model on a single-tier
session, since they answer different questions ("what happened, action by action" vs. "which model
ran this session"). A canonical-only `bin/model-report` (copy it into your `bin/` if you want it,
same as `bin/check-handoff`) reads this free-text convention back alongside `CHANGELOG.md`'s
**Model:** bullets and git's `Co-Authored-By` trailers, keeping all three visually separate.

## Format — a fenced `handoff` block

````
```handoff
session: S<N>
date: YYYY-MM-DD
status: <pending | complete>
self_score: <1-10>
predecessor_score: <1-10>
active_task: <current state>
what_was_done: <what you did, including a commit sha — or the literal `pending`>
next_steps: <specific and actionable; never "pick next from backlog">
key_files: <each entry carries a path:line token, e.g. SessionManager.java:245>
gotchas: <traps the next session should watch for>
runtime_smoke: <a run result, or "n/a — docs-only", or "impossible: <reason>"; where .quality-gates.json declares gates, the `quality_ratchet: N/M pass · …` summary line of this session's --run>
changelog_ref: <PR #N, a short-sha, or CHANGELOG.md "<its ### heading>" — never a bare line number, which decays once the ledger is trimmed>
commit: <short-sha — or the literal `pending`>
```
<free-text prose: the durable proxy for the Phase 3G spoken report, plus the +/- self-score breakdown>

Write clean `key: value` lines — no inline `#` comments (a `#` is a literal value character,
as in `changelog_ref: PR #52`). The keys are the six Phase 3D Minimum Handoff Requirements (the sixth
*is* `self_score`) plus `predecessor_score` (the Phase 3A evaluation) and a little metadata. `status`
is `pending` at the Phase 1B claim and `complete` at
close-out; a third value, `reconciled`, is written *only* by a later session's Phase 0 reconcile
when it reconstructs a receipt a crashed session never completed — you never write it yourself.
````

`self_score` and `predecessor_score` are distinct keys so one can never stand in for the other; omit
`predecessor_score` on Session 1 (there is no predecessor to score). `commit: pending` and
`what_was_done: pending` are legal at write time (the receipt ships in the very commit whose sha it
would name); no future session is assigned to fill either in later, so `pending` is a legitimate
resting value for both, not a promise a later session owes.

**A receipt's identity is `session` + `date`, not `session` alone.** `S<N>` is a per-sequence
counter, and one ledger may legitimately merge more than one sequence — a fork and its upstream each
running their own, so two distinct sessions share an `S<N>` by construction. Keep `S<N>` unique
within a sequence if you can (never renumber an already-written receipt to do it — a visible gap
that closes on merge is the lesser defect), but do not treat a repeated id across sequences as
corruption. `bin/check-handoff --all` keys on the pair for this reason.

**Concurrent sequences in one repository** get a tag. Each repository's `main` uses bare `S<N>`; a session
claimed on any other branch of the same repository writes `S<N>-<seq>` (`S24-ratchet`, the branch's short name
or the agent's), so two sessions live at once never share a name. Each line's newest pending receipt is that line's live claim, even when another line's receipts sit above it; a pending receipt superseded within its own line is a session that never closed out. When their branches merge, `HANDOFFS.md`
conflicts — it is deliberately left out of the `.gitattributes` union driver, which would fuse two prepended
receipts into one block — and the merge is resolved keep-both, ours on top, from the three index stages:

```sh
git show :1:HANDOFFS.md > base; git show :2:HANDOFFS.md > ours; git show :3:HANDOFFS.md > theirs
git merge-file -p --union --diff3 ours base theirs > HANDOFFS.md   # --diff3 keeps each receipt whole
```

Then check every receipt before committing the merge (the canonical `bin/check-handoff --all` refuses a key
repeated in one block). **A merge is one action with one receipt:** the merging session writes one receipt
naming the merged range and its sequence tag, scores the merged sequence's last receipt in one line of its own,
and owes no `status: reconciled` receipt per merged commit. The method behind all of this:
`ITERATIVE_METHODOLOGY.md` §Parallel Actors.

## Size, and when to archive

handoffs-format: 2 — keep this marker, and bring it across with this section; `bin/status` reads it.

This file gains a receipt every session and nothing removes one, so it grows without bound. The
protocol never asks a session to read it whole: Phase 0 reconciles it against `git log` and checks
the newest receipt, and a session reads that receipt at the top — past the harness's default-read
refusal, with an offset and a limit. Archive it when the trimmer's trigger fires. The tool states the
trigger, and this file names no size of its own.

**Run this rather than estimating it:**

```sh
python3 methodology_trim.py --file HANDOFFS.md --check
```

`--check` evaluates the trigger and never writes. `--write` performs the trim, refuses unless it
can prove the split lossless, and **neither commits nor stages** — it leaves this file modified and
the new shard *untracked*, and leaves the commit to you (`git add HANDOFFS.md docs/archive/`).

An archive is a **shard**: a new frozen file, same format, same newest-on-top order.

- **Path: `docs/archive/HANDOFFS-through-<CUT-KEY>.md`.** Both halves are load-bearing — the
  directory keeps the shard from shadowing this file, and the `HANDOFFS-` prefix is what the
  trigger's own glob looks for. A shard named otherwise is silently invisible to it.
- **This file keeps one short pointer** naming each shard, the span it covers and how many receipts
  it holds — with the command that recomputes those counts, never a hand-maintained number.
- **The shard back-links here and states only facts about itself.** It must not restate a
  forward-looking rule: a shard is frozen, so a rule copied into one cannot be corrected when the
  live rule moves.
- **After a split, anything that enumerates receipts must span both** — `HANDOFFS.md
  $(git ls-files 'docs/archive/HANDOFFS-*.md')` — or it silently counts a shrunken
  population. Enumerate the shards with `git ls-files`, never as a bare glob: zsh aborts a
  command whose glob matches nothing, so before the first split the bare form counts nothing
  at all — the same reason the ledger's audit is written that way.

The reasoning this file shares with `CHANGELOG.md` — how a ledger is read, why the tool is the only
statement of its trigger, and what a split must conserve — is in the *Reading and archiving*
subsection of `FRAMEWORK_APPARATUS.md` §The Action Ledger.
That subsection makes archiving optional for `CHANGELOG.md`; this file keeps its own rule, above —
archive it when the trimmer's trigger fires. Everything needed to *act* is here.

What is specific to *this* file, and gets receipts wrong if assumed:

- **A record is a `handoff` block *plus the prose beneath it*, not the fence alone.** The self-score
  and predecessor-score paragraphs sit outside the fence and belong to the receipt above them. A
  fence-only cut severs every receipt from its own scoring.
- **Archive oldest-first by position, never by sorting on `session:`.** Two independent `S<N>`
  sequences can share one ledger — a fork and its upstream each running their own counter — and
  their numbers collide. The record's identity is **session + date**.
- **A trim leaves the newest-receipt check alone and moves what the older-receipt checks see.**
  Phase 0 reconcile is frontier-based and a structural checker applies the full schema to the newest
  receipt only, so neither is disturbed. Its other passes are not so confined — `--all` reads every
  receipt, and a rule a project adds over its older receipts reads them too. So after a trim,
  **run the checker against each shard as well**, and recompute any "all N older receipts" count from
  the files rather than carrying it forward.
- **Never trim to zero receipts.** An empty receipt ledger is indistinguishable from a broken one.
- **A shard freezes, and nothing in it is rewritten** — not even a `commit:` slot. A `pending` there
  stays `pending`: it is a legitimate resting value (above), and no later session is assigned to fill
  it in.

## Three files, three questions, one shared key

- **`SESSION_NOTES.md`** — the *transient scratchpad*: rich working notes, overwritten every session.
- **`HANDOFFS.md`** (this file) — the *durable receipt*: the distilled, machine-checkable proof that
  the handoff was written. Nothing is ever deleted; when the file is archived, the oldest receipts
  move to a frozen shard (see **Size, and when to archive** above).
- **`CHANGELOG.md`** — the *cumulative action ledger*: *"what was done here, ever?"*, append-only.

The shared key across all three is the commit sha (`changelog_ref` / `commit` here). This file
**distills** the handoff; it does not copy the scratchpad. The belongs-here test: *would the next
session need this block to continue the work without re-reading the whole repo?*

## Citing the gate run — honesty made countable

Where the project declares quality gates (`.quality-gates.json` with at least one gate), a
`status: complete` receipt cites the session's own gate run: paste the summary line
`quality_ratchet.py --run` prints (`quality_ratchet: N/M pass · F fail · U unmeasured · results
<sha12> · manifest <sha12>`) into `runtime_smoke` (or `what_was_done`). A run that reads `U unmeasured`
with `U` above 0 is not a clean one: repair the gate (its command, or `timeout_seconds` if it is only
slow) and run again, or name each unmeasured gate in the same field as `unmeasured: <gate>, <gate> — by
hand: <result>`, at least `U` names. The canonical-only
`bin/check-handoff` lints the **newest** receipt for that token and clause when a manifest with gates is present;
the next session's Phase 0 reconcile compares the cited `results` hash and counts against the current
`.quality-gates-results.json` (or re-runs `--run`) and treats a contradiction — a receipt claiming
`6/6 pass` over results that say otherwise — as the same class of finding as an unrecorded commit.
Ceiling, stated as v3.3 stated it: the lint checks the citation's **structure**, the reconcile checks
its **counts**; neither reaches the truth of anything no gate expresses. Receipts written before the
manifest existed are not re-judged.

**Archived 27 record(s), 2026-11-10 → 2026-11-15** into [`methodology/archive/HANDOFFS-through-2026-11-15.md`](archive/HANDOFFS-through-2026-11-15.md) — same format, same order, frozen.
Losslessness is proved by [`methodology/archive/HANDOFFS-through-2026-11-15.md.verify.sh`](archive/HANDOFFS-through-2026-11-15.md.verify.sh), which re-derives L1/L2/L3 from git; run it rather
than trusting this sentence. Written by `methodology_trim.py` v1.8.1.

**Archived 19 record(s), 2026-11-16 → 2026-11-18** into [`methodology/archive/HANDOFFS-through-2026-11-18.md`](archive/HANDOFFS-through-2026-11-18.md) — same format, same order, frozen.
Losslessness is proved by [`methodology/archive/HANDOFFS-through-2026-11-18.md.verify.sh`](archive/HANDOFFS-through-2026-11-18.md.verify.sh), which re-derives L1/L2/L3 from git; run it rather
than trusting this sentence. Written by `methodology_trim.py` v1.8.1.

**Archived 29 record(s), 2026-11-19 → 2026-11-22** into [`methodology/archive/HANDOFFS-through-2026-11-22.md`](archive/HANDOFFS-through-2026-11-22.md) — same format, same order, frozen.
Losslessness is proved by [`methodology/archive/HANDOFFS-through-2026-11-22.md.verify.sh`](archive/HANDOFFS-through-2026-11-22.md.verify.sh), which re-derives L1/L2/L3 from git; run it rather
than trusting this sentence. Written by `methodology_trim.py` v1.8.1.

---

<!-- Receipts go below, newest on top. Delete the seed-sentinel line above when you add the first one. -->

```handoff
session: S128
date: 2027-01-01
status: complete
self_score: 8
predecessor_score: 9
active_task: backlog items for nprcgenekeepr tidied; 1.0.1 on master, not uploaded
what_was_done: five moot items and one dropped item removed, the vacuous-test item rewritten (ef2bf97)
next_steps: get 1.0.1 ready for the 2027-01-08 upload: the steps at methodology/BACKLOG.md:107
key_files: methodology/BACKLOG.md:107; methodology/BACKLOG.md:269; docs/planning/cran-submission-runbook.md:33; NEWS.md:3
gotchas: cran-comments.md counts stale (116 files, PASS 2750, SKIP 29); the suite gate times out on a busy Mac; a push of methodology files starts no CI
runtime_smoke: n/a — docs-only; quality_ratchet: 8/9 pass · 0 fail · 1 unmeasured · results f12ee64dc4f1 · manifest a6ac931057b3; unmeasured: test-suite-warnings-zero — by hand: 1,266 tests, 0 warnings, 0 failed
changelog_ref: CHANGELOG.md "S128 close-out"
commit: ef2bf97
```
S128: a documents-only tidy. +: removals checked at their sources; -: a miscount, two silent stretches.

```handoff
session: S127
date: 2026-12-31
status: complete
self_score: 8
predecessor_score: 9
active_task: retired the nprcgenekeepr drift and fidelity tools (P1), CI green; 1.0.1 on master, not uploaded
what_was_done: both tools deleted, DIVERGENCE.md closed, README and NEWS updated, R187, plans and backlog (610afe2..2ad4d3a)
next_steps: get 1.0.1 ready for the 2027-01-08 upload: the steps in BACKLOG.md "Upload 1.0.1 to CRAN"
key_files: cran-comments.md; docs/planning/cran-submission-runbook.md; NEWS.md:3; DIVERGENCE.md; tools/renvFreeEnv.R
gotchas: cran-comments.md counts stale (116 files, PASS 2750, SKIP 29); R CMD check stopped once on a CRAN download timeout; some "Tell nprcgenekeepr" backlog items may be moot
runtime_smoke: none needed (no runtime change); CI run 53076579698 all 5 jobs passed; quality_ratchet: 9/9 pass · 0 fail · 0 unmeasured · results 9a4c8ef41e78 · manifest a6ac931057b3
changelog_ref: CHANGELOG.md "S127 close-out and push"
commit: 2ad4d3a
```

Self 8/10: references searched first and the plan's unmet condition put to Mark; an edit script stopped partway.
No new learning recorded.

```handoff
session: S126
date: 2026-12-31
status: complete
self_score: 8
predecessor_score: 9
active_task: saving a drawing with no animals now stops at once, CI green; 1.0.1 on master, not uploaded
what_was_done: savePedigreeDiagram() stops at once and the app shows the reason (GREEN 3c943df); 2 tests, NEWS, help
next_steps: get 1.0.1 ready for the 2027-01-08 upload (Mark, 2026-12-31): the steps in BACKLOG.md "Upload 1.0.1 to CRAN"
key_files: R/savePedigreeDiagram.R:121; R/pedigreeApp.R:1224; tests/testthat/test_savePedigreeDiagram.R:139
gotchas: cran-comments.md test counts are stale (116 files, PASS 2750, SKIP 29); the slow-Chrome process check is intermittent; the gates do not count test failures
runtime_smoke: app seen in headless Chrome; CI run 53061154986 all 5 jobs passed; quality_ratchet: 9/9 pass · 0 fail · 0 unmeasured · results f1d7b525c8d7 · manifest a6ac931057b3
changelog_ref: CHANGELOG.md "S126 close-out and push"
commit: 3c943df
```

Self 8/10: fault reproduced before the picker and the app checked in a browser; long silent stretches. Suite: 1
intermittent failure, its file then 3 of 3. No new learning recorded.

```handoff
session: S125
date: 2026-12-30
status: complete
self_score: 8
predecessor_score: 9
active_task: the two twins-table faults fixed, CI green; no next task picked; 1.0.1 on master, not uploaded
what_was_done: a twins table with no rows draws as none; checkTwinRelations() names rows with empty cells (GREEN d503c43); 6 tests, NEWS, help, DIVERGENCE rows
next_steps: get 1.0.1 ready for the 2027-01-08 upload (Mark, 2026-12-31): the steps in BACKLOG.md "Upload 1.0.1 to CRAN"
key_files: R/checkTwinRelations.R:66; R/makePedigreeDiagramData.R:343; tests/testthat/test_twinRelationsEmpty.R:29
gotchas: cran-comments.md test counts are stale (116 files, PASS 2743, SKIP 29); the gates count test warnings, not failures; a push can start no CI (Learning 26)
runtime_smoke: full suite 0 failed; R CMD check --as-cran Status OK; CI run 52860043518 all 5 jobs passed; quality_ratchet: 9/9 pass · 0 fail · 0 unmeasured · results 7d3550aba71a · manifest a6ac931057b3
changelog_ref: CHANGELOG.md "S125 close-out and push"
commit: d503c43
```

Self 8/10: faults measured before the picker and tests seen failing; one lint slip and a long silent Orient. No new
learning recorded.

```handoff
session: S124
date: 2026-12-30
status: complete
self_score: 8
predecessor_score: 9
active_task: pedkindraw no longer loads Matrix (R186), CI green; no next task picked; 1.0.1 on master, not uploaded
what_was_done: @importClassesFrom removed and two load tests added (RED d67b468, GREEN 4a3e29e); NEWS; R186 replaces R27
next_steps: orient picker among the twins-table fix, the empty-drawing save, retiring the drift and fidelity tools, recording the CRAN check; upload 1.0.1 from 2027-01-07
key_files: tests/testthat/test_packageLoadLight.R:13; R/kinship.R:246; methodology/BACKLOG.md:45
gotchas: the drift tool reads 86 of 91 differ since nprcgenekeepr's switch; a push can start no CI (Learning 26); cran-comments.md test counts are stale
runtime_smoke: findUnrelated, ibdMatrix and a saved sparse matrix run in fresh R; CI run 52796629293 all 5 jobs passed; quality_ratchet: 9/9 pass · 0 fail · 0 unmeasured · results 0c2129e8fba5 · manifest a6ac931057b3
changelog_ref: CHANGELOG.md "S124 close-out and push"
commit: 4a3e29e
```

```handoff
session: S123
date: 2026-12-25
status: complete
self_score: 8
predecessor_score: 9
active_task: ONPRC family test added, CI green; no next task picked; 1.0.1 prepared, not uploaded
what_was_done: tests/testthat/test_kinshipOnprcFamily.R (a1587ae), seen to fail on broken copies of kinship(); no package code
next_steps: orient picker among the DOI allowance in CLAUDE.md, the pedtools ideas question, the N3 backlog note; CRAN check page from 2026-12-28; upload 1.0.1 from 2027-01-07
key_files: tests/testthat/test_kinshipOnprcFamily.R:1; methodology/BACKLOG.md:166; R/kinship.R:127
gotchas: cran-comments.md:39 test counts predate the new file; gh can drop mid-watch; the root .quality-gates-results.json is stale
runtime_smoke: tests only; CI run 51895092428 all 5 jobs passed; quality_ratchet: 9/9 pass · 0 fail · 0 unmeasured · results 67ec21b1eb28 · manifest a6ac931057b3
changelog_ref: CHANGELOG.md "S123 close-out and push"
commit: a1587ae
```

```handoff
session: S122
date: 2026-12-24
status: complete
self_score: 8
predecessor_score: 9
active_task: primate centres' public test data assessed; no next task picked; 1.0.1 prepared, not uploaded
what_was_done: findings document (753fdb9), no data copied; backlog item replaced by the ONPRC family test (Mark's pick)
next_steps: orient picker among the ONPRC family test, the DOI allowance in CLAUDE.md, the pedtools ideas question; CRAN check page from 2026-12-28; upload 1.0.1 from 2027-01-07
key_files: docs/research/pedkindraw-primate-centre-test-data-2026-12.md:1; methodology/BACKLOG.md:177; R/checkPedigree.R:16
gotchas: scratch clones may be gone; ONPRC's four unrecorded parents come from parentage rows; nprcgenekeepr's S1201 covers the same data
runtime_smoke: docs-only; quality_ratchet: 9/9 pass · 0 fail · 0 unmeasured · results c41dcb33f1a2 · manifest a6ac931057b3
changelog_ref: CHANGELOG.md "S122 close-out and push"
commit: 753fdb9
```

```handoff
session: S121
date: 2026-12-24
status: complete
self_score: 8
predecessor_score: 9
active_task: 1.0.1 prepared on master, not uploaded; next is Mark's pick, the primate centres' public test data
what_was_done: version 1.0.1, NEWS, cran-comments as an update, three release tests (claim f70c2e2, RED 79a265e, GREEN 9f00b89, REFACTOR bae07b5)
next_steps: orient picker - the three LabKey repositories' test data (BACKLOG.md, "Can the primate centres' public test data be used here?"); 1.0.1 upload from 2027-01-07; CRAN's check page from about 2026-12-28
key_files: cran-comments.md:1, NEWS.md:1, DESCRIPTION:4, tests/testthat/test_releaseTextDocs.R:41, tests/testthat/test_releaseTextDocs.R:145, methodology/BACKLOG.md:172
gotchas: master is 1.0.1 and CRAN 1.0.0; cran-comments.md has a TO RUN paragraph; rebuild the tarball before upload; licence and real-animal ids before copying any centre's data
runtime_smoke: 1.0.1 tarball built and checked (1 NOTE); CI run 51654091072 on bae07b5, all 5 jobs passed, pkgdown passed. quality_ratchet: 9/9 pass · 0 fail · 0 unmeasured · results ae3a3a5c1c83 · manifest a6ac931057b3
changelog_ref: CHANGELOG.md "2026-12-24 · [ad hoc] S121 close-out and push"
commit: bae07b5
```

```handoff
session: S120
date: 2026-12-23
status: complete
self_score: 9
predecessor_score: 9
active_task: the blank-PDF fix is on master with CI green; next is Mark's pick, a 1.0.1 release first among them
what_was_done: savePedigreeDiagram() waits for the page to load before a .pdf or .png, with two tests and a NEWS entry (claim bcbde8a, RED e1d054d, GREEN 5b357f3, REFACTOR 7ce5285)
next_steps: orient picker - release 1.0.1 (BACKLOG.md, CRAN closed until 2027-01-07), delete the DOI allowance in CLAUDE.md, CRAN's check page from about 2026-12-28
key_files: R/savePedigreeDiagram.R:302, R/savePedigreeDiagram.R:325, tests/testthat/test_savePedigreeDiagram.R:800, tests/testthat/helper-savePedigreeDiagram.R:613, methodology/BACKLOG.md
gotchas: Chrome can fail to start in a test (backlog lists sightings, two today); the blank PDF's cause was reproduced with late data, not observed on CI's Windows job; the new tests start an R process as a web server
runtime_smoke: the two new tests save real PDF and PNG files through headless Chrome; CI run 51520317521 attempt 2 all 5 jobs passed. quality_ratchet: 9/9 pass · 0 fail · 0 unmeasured · results 56504d7a2487 · manifest a6ac931057b3
changelog_ref: CHANGELOG.md "2026-12-24 · [ad hoc] S120 close-out and push"
commit: 7ce5285
```

```handoff
session: S119
date: 2026-12-23
status: complete
self_score: 9
predecessor_score: 9
active_task: CI is green again; next is Mark's pick, the blank-PDF defect first among them
what_was_done: the Chrome-refusal test takes chromote 0.5.1's and 0.6.0's error forms (claim 707d971, fix 63f924d, close-out); no package code changed; the Windows rerun passed after one known blank-PDF failure
next_steps: orient picker - blank PDF (methodology/BACKLOG.md:239, DECISION NEEDED), delete the DOI allowance (CLAUDE.md:118, the link now resolves), CRAN's check page from about 2026-12-28 (methodology/BACKLOG.md:366)
key_files: R/savePedigreeDiagram.R:300, R/savePedigreeDiagram.R:322, tests/testthat/test_savePedigreeDiagram.R:541, methodology/BACKLOG.md:239, CLAUDE.md:118
gotchas: a red Windows job may be the blank PDF at test_savePedigreeDiagram.R:558; CI installs chromote 0.6.0 while renv.lock has 0.5.1; 0.6.0's new timeout options override the one .startChrome() raises (read, not tried)
runtime_smoke: no package code changed; full suite under chromote 0.5.1 and 0.6.0, each 1,249 tests, 0 failed, 0 warnings; CI run 51499186192 attempt 2 all 5 jobs passed. quality_ratchet: 9/9 pass · 0 fail · 0 unmeasured · results fd350410900d · manifest a6ac931057b3
changelog_ref: CHANGELOG.md "2026-12-23 · [ad hoc] S119 close-out and push"
commit: 63f924d
```

```handoff
session: S118
date: 2026-12-23
status: complete
self_score: 8
predecessor_score: 9
active_task: CI's check is red on one test under chromote 0.6.0; the website is built; CRAN's check page from about 2026-12-28
what_was_done: reran runs 51459366173 and 51459366233 (claim 7e4b20e, close-out); website passed, all 5 check jobs failed in the check step; traced to chromote 0.6.0's error wording; backlog item and Learning 22
next_steps: fix tests/testthat/test_savePedigreeDiagram.R:737 to hold under chromote 0.5.1 and 0.6.0, seeing the failure first with 0.6.0 in a scratch library (methodology/BACKLOG.md:364); then CRAN's check page (methodology/BACKLOG.md:373)
key_files: tests/testthat/test_savePedigreeDiagram.R:737, tests/testthat/helper-savePedigreeDiagram.R:31, methodology/BACKLOG.md:364, CLAUDE.md:118
gotchas: local tests pass because renv.lock has chromote 0.5.1; the two assertions after the failing one did not run on CI; CRAN skips the test
runtime_smoke: no package file changed. quality_ratchet: 9/9 pass · 0 fail · 0 unmeasured · results 895915c40fb3 · manifest a6ac931057b3
changelog_ref: CHANGELOG.md "2026-12-23 · [ad hoc] S118 -- CI and website rerun; chromote 0.6.0 breaks one test"
commit: pending
```

```handoff
session: S117
date: 2026-12-23
status: complete
self_score: 8
predecessor_score: 8
active_task: NOTE exception replaced (R184). CI and website still red; the mirror answers again, so the rerun is unblocked.
what_was_done: claim 9988a33; work 6bce86d; close-out. CLAUDE.md row, R184, backlog, Learning 17.
next_steps: gh run rerun --failed on 51459366173 and 51459366233; CRAN's check page from 2026-12-28, then drop the DOI allowance; Mark's pick.
key_files: CLAUDE.md:118; methodology/BACKLOG.md:364; methodology/BACKLOG.md:369; docs/planning/cran-submission-plan.md:1405.
gotchas: a skip-marker push runs nothing; CRAN closed to submissions until 2027-01-07; any fifth NOTE line fails.
runtime_smoke: n/a, documents only; R CMD check --as-cran 1 NOTE at 9988a33. quality_ratchet: 9/9 pass · 0 fail · 0 unmeasured · results c5a16db60e13 · manifest a6ac931057b3
changelog_ref: CHANGELOG.md "2026-12-23 · [ad hoc] S117 -- the check's NOTE exception replaced (R184)"
commit: close-out
```

```handoff
session: S116
date: 2026-12-23
status: complete
self_score: 8
predecessor_score: 9
active_task: 17q DONE but for CRAN's check page; 1.0.0 is on CRAN. CI and website red from bioconductor.posit.co's certificate.
what_was_done: claim 29b9b8d; RED ffda53d; GREEN c52a1f7, 602734c; REFACTOR fe6d455; close-out 7455910 and close-out 2. Tag and release v1.0.0. Detail: SESSION_NOTES.md.
next_steps: rerun CI and pkgdown once the mirror answers; read CRAN's check page from 2026-12-28; then Mark's pick (N3 ready).
key_files: docs/planning/cran-submission-plan.md:1405; tests/testthat/test_releaseTextDocs.R:40; methodology/BACKLOG.md:364.
gotchas: skip-marker pushes rerun nothing; CRAN closed to submissions until 2027-01-07; NOTE exception lapsed (backlog).
runtime_smoke: 1.0.0.9000 installed in a scratch library and README rendered from it. quality_ratchet: 9/9 pass · 0 fail · 0 unmeasured · results c327fbbfa949 · manifest a6ac931057b3
changelog_ref: CHANGELOG.md "2026-12-23 · [ad hoc] S116"
commit: close-out 2
```

```handoff
session: S115
date: 2026-12-15
status: complete
self_score: 7
predecessor_score: 9
active_task: Mark's request DONE: docs/research/pedkindraw-pedtools-cross-benefits-2026-12.md. CRAN's answer awaited (not asked at close). Backlog :389 kept for later.
what_was_done: claim c7bbdb1; the opinion, with pedtools' and ribd's coverage measured, 048da52; close-out 1 7558efd (dragon 60, pointers :378/:389); close-out 2. Detail: SESSION_NOTES.md.
next_steps: CRAN's reply (paste); else S115's open backlog picker (K3, KM1, a pedtools-author reminder), then Mark's pick.
key_files: cross-benefits doc :89 (3.1), :112 (4.1), :151 (6); BACKLOG.md :378, :389; cran plan :1816 (dragon 60).
gotchas: tree frozen (R172); pedtools/ribd GPL-3, pedkindraw MIT; scratch libraries likely gone after the shutdown.
runtime_smoke: no package file changed. quality_ratchet not run in full (Mark shutting down). unmeasured: lint-package-zero, test-suite-warnings-zero, examples-no-open-connections, spelling-words-zero — by hand: the 11 package paths unchanged since 6dfe0c6 (S114's 9/9). Run by hand, 5 pass: renv-lock-no-latest-repository 0, tests-no-saved-expect-condition 0, user-facing-sire-dam-words 0, handoffs-under-archive-budget 88,987 B, changelog-under-archive-budget 96,984 B
changelog_ref: CHANGELOG.md "2026-12-15 · [ad hoc] S115"
commit: close-out 2
```

```handoff
session: S114
date: 2026-12-05
status: complete
self_score: 8
predecessor_score: 9
active_task: BACKLOG :11 DONE (the pedtools comparison's section 5). CRAN's answer awaited; no next task picked (S114 suggests :386).
what_was_done: claim 4e76a30; the timing run (597 runs, 16:26-17:30) and section 5 with sections 1 and 7's speed bullets 6e3c15c; close-out. Detail: SESSION_NOTES.md.
next_steps: CRAN's reply (paste); else Mark's pick, S114 suggesting :386 (what moves kinship()'s time) under dragon 56's condition.
key_files: docs/research/pedkindraw-pedtools-comparison-2026-12.md:241 (5.4 :382); BACKLOG.md:386; cran plan :1807 (dragon 59).
gotchas: tree frozen (R172); Mac shared (dragon 56); pedkindraw's kinship time moves between measurements (dragon 59).
runtime_smoke: no package file changed. quality_ratchet: 9/9 pass · 0 fail · 0 unmeasured · results 09e7fafd3f17 · manifest a6ac931057b3
changelog_ref: CHANGELOG.md "2026-12-05 · [BL-pedtools-speed] S114"
commit: close-out
```

```handoff
session: S113
date: 2026-12-05
status: complete
self_score: 8
predecessor_score: 9
active_task: BACKLOG :411 DONE (R183). CRAN's answer awaited; the speed runs (BACKLOG :11) now READY: nprcgenekeepr's trial has ended.
what_was_done: claim bb1836a; HANDOFFS.md archived 1c6c37f (262,038 -> 85,875 B), CHANGELOG.md f88a436 (234,818 -> 91,333 B), both --force; two size gates afdb57b; R183 3a2fe1d; close-out. Detail: SESSION_NOTES.md.
next_steps: CRAN's reply (paste); else :11, the speed runs, when no other timing run and the Mac half idle; no gate run beside it.
key_files: docs/research/pedkindraw-pedtools-comparison-2026-12.md:233; BACKLOG.md:11; standalone plan :368 (R183); cran plan :1796 (dragon 58).
gotchas: tree frozen (R172); Mac shared (dragon 56); a failing size gate means archive with the trimmer (dragon 58).
runtime_smoke: no package file changed. quality_ratchet: 9/9 pass · 0 fail · 0 unmeasured · results deaebba200da · manifest a6ac931057b3
changelog_ref: CHANGELOG.md "2026-12-05 · [BL-handoffs-growth] S113"
commit: close-out
```

```handoff
session: S112
date: 2026-12-04
status: complete
self_score: 7
predecessor_score: 9
active_task: pedtools comparison DONE but speed (BACKLOG :11, after nprcgenekeepr's trial). CRAN's answer awaited.
what_was_done: claim dd2e6d7; work 8db7970 2f36f50 2b93005 cff3cb9; close-out. Detail: SESSION_NOTES.md.
next_steps: CRAN's reply; else :411 (no room for S113's receipt); then :11.
key_files: docs/research/pedkindraw-pedtools-comparison-2026-12.md:233; BACKLOG.md:11, :411.
gotchas: tree frozen (R172); Mac shared (dragon 56).
runtime_smoke: no package file changed. quality_ratchet: 7/7 pass · 0 fail · 0 unmeasured · results dd3bb45ce615 · manifest 4127d978ffc1
changelog_ref: CHANGELOG.md "2026-12-04 · [ad hoc] S112"
commit: close-out
```

```handoff
session: S111
date: 2026-11-29
status: complete
self_score: 8
predecessor_score: 9
active_task: 17p DONE: Mark uploaded the tarball (6ffc8b9b...) and confirmed it 2026-11-29; CRAN's pretest 1 NOTE x2 (new submission); waits for CRAN's team. Next: CRAN's answer, then 17q.
what_was_done: claim 948a332; work 1f9451b; close-out. Detail: SESSION_NOTES.md, CHANGELOG.md.
next_steps: ask Mark to paste CRAN's reply; a change request reopens 17n; else :404, urgent.
key_files: docs/planning/cran-submission-plan.md:1380, :1395, :1776; methodology/BACKLOG.md:404.
gotchas: no session uploads; tree frozen (R172); room for one more receipt, under 1,000 B (:404).
runtime_smoke: no package file changed. quality_ratchet: 7/7 pass · 0 fail · 0 unmeasured · results dd3bb45ce615 · manifest 4127d978ffc1
changelog_ref: CHANGELOG.md "2026-11-29 · [BL-Phase 17] S111: Phase 17p DONE"
commit: close-out (the commit holding this receipt)
```

```handoff
session: S110
date: 2026-11-29
status: complete
self_score: 8
predecessor_score: 9
active_task: 17o again DONE (R182): cran-comments.md's 7 lines filled (win-builder x3 1 NOTE, R-hub OK x3; macOS builder dropped). Next: 17p, Mark's upload.
what_was_done: claim 36d6e8a; work 2db6981; close-out 1 63ae963; close-out 2. Detail: SESSION_NOTES.md, CHANGELOG.md.
next_steps: ask Mark about 17p and CRAN's reply; else :404 (SESSION_NOTES.md What You Must Do).
key_files: cran-comments.md:30-67; docs/planning/cran-submission-runbook.md:141, :211; methodology/BACKLOG.md:404.
gotchas: no session uploads; tree frozen (R172); HANDOFFS.md under 2 KB from its read limit (:404).
runtime_smoke: no package file changed. quality_ratchet: 7/7 pass · 0 fail · 0 unmeasured · results dd3bb45ce615 · manifest 4127d978ffc1
changelog_ref: CHANGELOG.md "2026-11-29 · [BL-Phase 17] S110: Phase 17o again DONE (R182)"
commit: close-out 2 (the commit holding this receipt)
```

```handoff
session: S109
date: 2026-11-29
status: complete
self_score: 8
predecessor_score: 9
active_task: 17o again's first session DONE (R181): runbook and cran-comments.md name the second tarball (6ffc8b9b...), its 7 run lines marked; win-builder x3 and R-hub 46247998072 started (R-hub OK x3), the macOS builder 502. Next: the fold-in, then 17p.
what_was_done: claim 5e4a3b3; work 4cb2031; close-out 1 0051729; close-out 2. Detail: SESSION_NOTES.md, CHANGELOG.md.
next_steps: fold in the 17o results: Mark's 3 emails, R-hub's line, the macOS builder once more (SESSION_NOTES.md What You Must Do).
key_files: cran-comments.md:31-64; docs/planning/cran-submission-runbook.md:127, :198; docs/planning/cran-submission-plan.md:1204.
gotchas: tree frozen (R172); 22 CRAN-mode test files (dragon 54); win-builder folders go ~72 h after the check; HANDOFFS.md near its limit (:404).
runtime_smoke: no package file changed. quality_ratchet: 6/7 pass · 0 fail · 1 unmeasured · results 66b45cf8f601 · manifest 4127d978ffc1; unmeasured: test-suite-warnings-zero (1,200 s limit, load ~137) — by hand: 17,447 expectations, 0 failed, WARN 0.
changelog_ref: CHANGELOG.md "2026-11-29 · [BL-Phase 17] S109: Phase 17o again's first session DONE (R181)"
commit: close-out 2 (the commit holding this receipt)
```

```handoff
session: S108
date: 2026-11-29
status: complete
self_score: 8
predecessor_score: 9
active_task: 17n again DONE (R180): every item of its list on a new tarball (SHA-256 6ffc8b9b...2fd464c9, at the root), R16's NOTE only; the tree frozen again. Next 17o again, then 17p.
what_was_done: claim de7d3e5; close-out 1 8135cc0 (plans, R180, dragon 53); close-out 2. Detail: SESSION_NOTES.md, CHANGELOG.md.
next_steps: 17o again: runbook sections 1-2 to the new tarball, the runs on Mark's pick (SESSION_NOTES.md What You Must Do 3).
key_files: docs/planning/cran-submission-plan.md:1104, :1143; docs/planning/cran-submission-runbook.md:30, :43; methodology/BACKLOG.md:404.
gotchas: the tree is frozen (R172); HANDOFFS.md 4.2 KB from its 262,144 B limit (:404); the runs need Mark's pick in the session (D9).
runtime_smoke: no package file changed; the gate ran the package (check, suite, depends-only, 3.24). quality_ratchet: 7/7 pass · 0 fail · 0 unmeasured · results dd3bb45ce615 · manifest 4127d978ffc1
changelog_ref: CHANGELOG.md "2026-11-29 · [BL-Phase 17] S108: Phase 17n again DONE (R180)"
commit: close-out 2 (the commit holding this receipt)
```

```handoff
session: S107
date: 2026-11-28
status: complete
self_score: 8
predecessor_score: 9
active_task: H4 DONE (R179): the two vignettes, the README and ?drawPedigreeDiagram say how to move around a drawing, each statement held in Chrome by a test; so H1-H4 done. Next 17n again, then 17o again, then 17p.
what_was_done: claim e96d700; RED 85e2ab2; GREEN 1 cd32c3e; GREEN 2 9f42d3a; REFACTOR 6dfe0c6; push 1 (R-CMD-check 46218390539 5/5 Status OK, macOS at attempt 3, Ubuntu release at 2: known flakes); close-out 1 b12a301; close-out 2.
next_steps: 17n again on a new tarball (SESSION_NOTES.md What You Must Do 3), then 17o again, then 17p.
key_files: docs/planning/cran-submission-plan.md:1053, :1266, :1659; vignettes/drawing.Rmd:20; R/drawPedigreeDiagram.R:166; tests/testthat/test_drawPedigreeDiagramMoves.R:36; methodology/BACKLOG.md:257, :400.
gotchas: the tree freezes at 17n (R172); macOS's app click test failed twice on the guard's first CI run (backlog :257); README.md is rendered after installing; HANDOFFS.md about 257 KB, some 3 receipts from the 262,144 B limit (:400).
runtime_smoke: both vignettes and README rendered; the guard drives the drawing in Chrome. quality_ratchet: 7/7 pass · 0 fail · 0 unmeasured · results dd3bb45ce615 · manifest 4127d978ffc1
changelog_ref: CHANGELOG.md "2026-11-28 · [BL-H4] S107: H4 DONE (R179)"
commit: close-out 2 (the commit holding this receipt)
```

```handoff
session: S106
date: 2026-11-28
status: complete
self_score: 8
predecessor_score: 8
active_task: H3 DONE (R178): the speed page's computation tables are headed "The main computations" and "Every other computation kinship2 or Pedixplorer also has", and a paragraph says the first two are not split by which packages have a computation. Next H4, the last fix, then 17n and 17o again, then 17p.
what_was_done: claim b19e40f; RED 228cddd; GREEN 8edf549; REFACTOR 4550332 (.speedInOrder()); push 1 (R-CMD-check run 46204919060 success, all 5 jobs Status OK at the first attempt, each FAIL 0, WARN 0; speed-tables 46204919123 and pkgdown 46204919090 success); close-out 1 b0a18bf; close-out 2.
next_steps: H4 (saying how to move around a drawing): a picker on the places and words first, each statement checked in Chrome first (SESSION_NOTES.md What You Must Do 2); then 17n again, 17o again, 17p.
key_files: vignettes/speed.Rmd:71, :79, :145; tests/testthat/test_speedVignetteDocs.R:94, :120; docs/planning/cran-submission-plan.md:1240, :1259, :1626; R/pedigreeApp.R:859; README.Rmd:138; methodology/BACKLOG.md:16.
gotchas: README.md is made from README.Rmd (edit README.Rmd, then render); the speed checker refuses a digit in the prose no table holds; read uptime before a full suite (the picture comparison failed at load 54-66, backlog :244); the orient picker's backlog lines move with any later close-out commit, so re-run the grep.
runtime_smoke: vignettes/speed.Rmd rendered to HTML (rmarkdown, scratch folder): the paragraph and the three h3 headings present; tools/checkSpeedTables.R 0 problems. quality_ratchet: 7/7 pass · 0 fail · 0 unmeasured · results dd3bb45ce615 · manifest 4127d978ffc1
changelog_ref: CHANGELOG.md "2026-11-28 · [BL-H3] S106: H3 DONE (R178)"
commit: close-out 2 (the commit holding this receipt)
```

```handoff
session: S105
date: 2026-11-28
status: complete
self_score: 7
predecessor_score: 9
active_task: H2 DONE (R177): closing a browser starts no timer that prints "Unhandled promise error ... Browser.close" when R's event loop runs (.closeChrome(), and the tests' 20 shared-browser closes through it); RStudio's 17,354 is S101's R-hub workflow file. Next H3 or H4 (Mark picks), then 17n and 17o again, then 17p.
what_was_done: claim bf26fa6; RED 2c853e4; GREEN 6c04591 (.closeChrome()), 35d5b7d, 5e05d0f, c8f380b, cc5a6d3 (20 teardowns); REFACTOR 1f9b0da; push 1 (CI run 46178314395, 3 Ubuntu detritus NOTEs); close-out 1 526393f; the test's lock-folder fix fffadd7, push 2 (CI run 46184940902: all 5 Status OK, macOS at its rerun after the click-test flake); close-out 2.
next_steps: Mark picks H3 or H4 (suggested H3); a picker on the words first (SESSION_NOTES.md What You Must Do 2); after H4, 17n again then 17o again.
key_files: R/savePedigreeDiagram.R:410, :417; tests/testthat/test_savePedigreeDiagram.R:670; tests/testthat/test_chromeTeardowns.R:39; docs/planning/cran-submission-plan.md:1208, :1235, :1594; methodology/BACKLOG.md:16.
gotchas: the paused-Chrome test runs R's event loop mid-suite, so any earlier unhandled promise fails it; test_chromeTeardowns.R needs at least 20 teardown closes; a test that ends Chrome by force must remove its lock folder (Linux detritus NOTE); read each CI job's Status line; the 11-second-start test's leftover process (3 of 17 runs); websocketpp's non-close-frame line is recorded, not a failure.
runtime_smoke: 4 PNG saves through savePedigreeDiagram(), each then 75 s of R's event loop: 0 timeout lines (7 before), files 121,291 bytes as before; the suite then 90 s of the loop: 0 (79 before). quality_ratchet: 7/7 pass · 0 fail · 0 unmeasured · results dd3bb45ce615 · manifest 4127d978ffc1
changelog_ref: CHANGELOG.md "2026-11-28 · [BL-H2] S105: H2 DONE (R177)"
commit: close-out 2 (the commit holding this receipt)
```

```handoff
session: S104
date: 2026-11-28
status: complete
self_score: 8
predecessor_score: 9
active_task: H1 DONE (R176): a tie the founder couples' centring leaves keeps the order the row had before it; ED5PDV's drawing 0 crossings, every order hint of its founder dams followed. Next H2-H4 (Mark picks), then 17n and 17o again, then 17p.
what_was_done: claim 6c63a84; RED 7cc5eaf; GREEN 6157bec (the rule), ac2020d (fidelity tool's second run, DIVERGENCE row); REFACTOR aa62798 (sweepMinSepBackstop(tieX)); close-out 1 34b8a70; close-out 2.
next_steps: Mark picks one of H2-H4 (suggested H2: reproduce the Chrome message first, SESSION_NOTES.md What You Must Do 2); after H4, 17n again then 17o again.
key_files: R/makePedigreeDiagramData.R:1332, :1347, :1425; tests/testthat/test_layoutTieOrder.R:44; tools/compareResultsWithNprcgenekeepr.R:620; docs/planning/cran-submission-plan.md:1174, :1202, :1557; methodology/BACKLOG.md:16.
gotchas: H1's code passed CI run 46124789964 (5/5 OK); the fidelity tool stops if sweepMinSepBackstop()'s order() call changes text; scratch copies need renv's library and --no-init-file; H2's websocket notices seen in S104's runs.
runtime_smoke: ED5PDV's drawing saved as PNG through savePedigreeDiagram() before (7cc5eaf) and after; read: each founder couple's line straight down, no solid lines crossing. quality_ratchet: 7/7 pass · 0 fail · 0 unmeasured · results dd3bb45ce615 · manifest 4127d978ffc1 (package files of aa62798, 08:12 UTC)
changelog_ref: CHANGELOG.md "2026-11-28 · [BL-H1] S104: H1 DONE (R176)"
commit: close-out 2 (the commit holding this receipt)
```

```handoff
session: S103
date: 2026-11-27
status: complete
self_score: 7
predecessor_score: 9
active_task: The hand test DONE (R175): Mark ran the 1.0.0 tarball, installed outside the project, in RStudio, every part of docs/planning/cran-handtest-1.0.0.R; four findings; his pick "Fix all four first", so H1-H4 (each strict TDD), then 17n and 17o again on a new tarball, then 17p. abb78758...22dcfe3c will not be submitted.
what_was_done: claim 58a9cc9; close-out 1 7fd8ac0 (runbook record, CRAN plan H1-H4 and dragon 48, R175, roadmap, backlog); close-out 2 (the script and the crossing counter, notes, receipt, ledger).
next_steps: Mark picks one of H1-H4 (suggested H1, the ED5PDV drawing's crossings and the overridden order hint); measure it pre-RED (SESSION_NOTES.md What You Must Do 2-4); after all four, 17n again then 17o again.
key_files: docs/planning/cran-submission-plan.md:1167, :1174, :1204, :1529; docs/planning/cran-submission-runbook.md:168; methodology/BACKLOG.md:9; R/makePedigreeDiagramData.R:1318, :1400; docs/planning/cran-handtest-crossings.R:1.
gotchas: the tree is open for H1-H4 only; no rebuild before 17n again; H1 changes a copied function (DIVERGENCE row, fidelity set-aside); RStudio cannot open the scratchpad; answer Mark mid-test, no close-out picker until he says he has finished.
runtime_smoke: n/a, documents only (no package file changed); the crossing counter run on the tree at 7fd8ac0. quality_ratchet: 7/7 pass · 0 fail · 0 unmeasured · results dd3bb45ce615 · manifest 4127d978ffc1 (at `7fd8ac0`, 05:51 UTC)
changelog_ref: CHANGELOG.md "2026-11-27 · [BL-Phase 17] S103: the hand test DONE (R175)"
commit: close-out 2 (the commit holding this receipt)
```

```handoff
session: S102
date: 2026-11-27
status: complete
self_score: 9
predecessor_score: 9
active_task: Phase 17o DONE (R174): cran-comments.md's 7 lines filled (win-builder R-devel, R-release, R-oldrelease 1 NOTE each, the new-submission one; R-devel 207 s; R-hub Status OK x3); the macOS builder down (502 x3), its line dropped by Mark's pick. Next: 17p, Mark's submission.
what_was_done: claim f243562; work 1aca927 (cran-comments.md); close-out 1 f06b896 (CRAN plan 17o paragraph and status, runbook record, R174, roadmap); dragon 47.
next_steps: Mark submits (runbook section 8; no session uploads); a later session records 17p in the ledger and reads CRAN's replies (SESSION_NOTES.md What You Must Do 2-3).
key_files: cran-comments.md:30, :43, :60; docs/planning/cran-submission-runbook.md:134, :153; docs/planning/cran-submission-plan.md:1145, :1166, :1471; docs/planning/standalone-pedigree-package-plan.md:359.
gotchas: never rebuild the tarball (abb78758...22dcfe3c); cran-comments.md pasted whole; a shipped-path change reopens 17n; a control diff needs a commit before the last package-file change (dragon 47); R172/R173 rows lack 2 cells.
runtime_smoke: n/a, documents only (no package file changed). quality_ratchet: 7/7 pass · 0 fail · 0 unmeasured · results dd3bb45ce615 · manifest 4127d978ffc1 (at `f06b896`, 20:23 UTC)
changelog_ref: CHANGELOG.md "2026-11-27 · [BL-Phase 17] S102: Phase 17o DONE (R174)" and its action entries
commit: close-out 2 (the commit holding this receipt)
```
```handoff
session: S101
date: 2026-11-27
status: complete
self_score: 8
predecessor_score: 9
active_task: Phase 17o's first session DONE (R173): cran-comments.md (nprcgenekeepr up front; 7 marked lines), docs/planning/cran-submission-runbook.md (with the record), .github/workflows/rhub.yaml (renv off); runs started on Mark's D9 pick: win-builder x3 (FTP 226), R-hub run 46055056615 Status OK x3; the macOS builder 502, not run. Next: 17o's second session (fold in).
what_was_done: claim 47c5f86; work 1d04ba0 (pushed, skip marker); close-out 1 3de6881; backlog :299 (README badges, hold off until CRAN accepts: Mark).
next_steps: fold in the results with Mark's three win-builder emails (runbook section 7; SESSION_NOTES.md What You Must Do 2); retry the macOS builder; grep 0 on the markers; HARD STOP before 17p.
key_files: cran-comments.md:31, :42, :58, :63; docs/planning/cran-submission-plan.md:1111, :1116, :1441; docs/planning/standalone-pedigree-package-plan.md:358; .github/workflows/rhub.yaml:68; methodology/BACKLOG.md:299.
gotchas: never rebuild the tarball (pedkindraw_1.0.0.tar.gz, abb78758...22dcfe3c); cran-comments.md is pasted whole (R173); never re-upload because no email came; no README change before acceptance; a shipped-path change reopens 17n.
runtime_smoke: R-hub's new workflow ran: Status OK on linux, windows, macos, renv off in each. quality_ratchet: 7/7 pass · 0 fail · 0 unmeasured · results dd3bb45ce615 · manifest 4127d978ffc1
changelog_ref: CHANGELOG.md "2026-11-27 · [BL-Phase 17] S101: Phase 17o's first session DONE" and its action entries
commit: pending
```
```handoff
session: S100
date: 2026-11-27
status: complete
self_score: 8
predecessor_score: 9
active_task: Phase 17n DONE (R172): the full local gate met on the package files as at 2456253; Bioconductor 3.24 checked beside 3.23; the speed page's times unmoved; R/savePedigreeDiagram.R:410-411 (Windows-only) recorded by Mark's pick. The tree is frozen. Next: 17o.
what_was_done: claim fa799c5; close-out 1 93d7819 (pushed: run 46043167677 5/5 Status OK, macOS rerun once; pkgdown OK).
next_steps: Phase 17o session one (docs/planning/cran-submission-plan.md:1104): cran-comments.md and the run list, then D9 as a picker; SESSION_NOTES.md What You Must Do 2.
key_files: docs/planning/cran-submission-plan.md:1062, :1104, :1403; docs/planning/pedkindraw-timing-plan.md:687; R/savePedigreeDiagram.R:410.
gotchas: any change to R/, tests/, vignettes/ or DESCRIPTION reopens 17n; the depends-only check needs the scratch R home with RHOME set (dragon 45); say why before a check the plan does not list.
runtime_smoke: R CMD check --as-cran Status 1 NOTE (R16's); depends-only and Bioconductor 3.24 checks 1 NOTE; CI 5/5. quality_ratchet: 7/7 pass · 0 fail · 0 unmeasured · results dd3bb45ce615 · manifest 4127d978ffc1
changelog_ref: CHANGELOG.md "2026-11-27 · [BL-Phase 17] S100: Phase 17n DONE" and its push entries
commit: pending
```
```handoff
session: S99
date: 2026-11-26
status: complete
self_score: 8
predecessor_score: 9
active_task: backlog :178 DONE (R171): asPedFrame() reads a Pedixplorer object's twin and spouse rows with Pedixplorer's accessors, so it converts on Bioconductor 3.24's S4Vectors 0.52.0; a stand-in test copies 0.52.0's stop on the lock's 3.23. Moving renv.lock to 3.24 is the new backlog :178. Next: 17n.
what_was_done: claim 5347bb3; RED 80c620a; GREEN 304eb3f; REFACTOR 1f0a780; close-out 1 2456253 (pushed: run 45946860858 5/5 Status OK, macOS rerun once; devel on 3.24 passed).
next_steps: Phase 17n (docs/planning/cran-submission-plan.md:1052), with S99's 3.24 check repeated beside the local gate; the lock move (BACKLOG :178) only if Mark wants it before 17n; SESSION_NOTES.md What You Must Do 2-3.
key_files: R/asPedFrame.R:417, :477, :485; tests/testthat/test_asPedFrameS4Vectors.R:21; methodology/BACKLOG.md:178; docs/planning/cran-submission-plan.md:1052, :1353.
gotchas: local runs use renv's 3.23 (test 3.24 in a scratch library); 3.22's S4Vectors 0.48.1 cannot be built here, only CI's oldrel-1 checks it; UseMethod() finds a namespace binding before the S3 table (dragon 44).
runtime_smoke: R CMD build and check --as-cran with Bioconductor 3.24 in front: drawing.Rmd's Pedixplorer chunk built, ?asPedFrame's example ran, Status 1 NOTE (R16's); CI devel on 3.24 Status OK. quality_ratchet: 7/7 pass · 0 fail · 0 unmeasured · results dd3bb45ce615 · manifest 4127d978ffc1
changelog_ref: CHANGELOG.md "2026-11-26 · [BL-Phase 17] S99: backlog :178 DONE" and its push entries
commit: pending
```
S99 fixed the converter by reading Pedixplorer's documented accessors instead of passing its Rel to a base generic
that S4Vectors' parent-class method intercepts; measured on three Bioconductor sets before every gate, proved on the
build that failed on CI. +: candidates and wrong prototypes measured first; 550 identical outputs for the REFACTOR.
-: about 10 minutes on an R 4.5 build of 3.22 that cannot work here; zsh's unsplit variable again; a first capture
caught 0 calls.
```handoff
session: S98
date: 2026-11-26
status: complete
self_score: 8
predecessor_score: 9
active_task: backlog :178 DONE (R170): two Bioconductor releases in one install (renv's lock's 3.23 beside pak's 3.24); every CI job that installs packages keeps renv off. Found: asPedFrame() stops on Bioconductor 3.24's S4Vectors 0.52.0 (backlog :178, a CRAN blocker). Next by Mark's pick: :178 (the converter), then 17n.
what_was_done: claim 542b47a; RED b28302b; GREEN b3d54c8; close-out 1 19e8dea (pushed: run 45930893462, Ubuntu release rerun once).
next_steps: BACKLOG :178 (the converter): build the Bioconductor 3.24 scratch library by its recipe, RED tests failing there, the fix measured on 3.22, 3.23 and 3.24 before the picker; SESSION_NOTES.md What You Must Do 2.
key_files: methodology/BACKLOG.md:178; R/asPedFrame.R:383, :412; vignettes/drawing.Rmd:593; .github/workflows/R-CMD-check.yaml:45; docs/planning/cran-submission-plan.md:1052, :1343.
gotchas: local runs use renv's Bioconductor 3.23, CI current CRAN and pak's release (dragon 43); pak's map lags Bioconductor's, so CI's R 4.6 jobs meet the converter when it moves; S98's Chrome hang was at a save's first start (:207).
runtime_smoke: CI run 45930893462: R-devel installed Bioconductor 3.24 alone and S4Vectors 0.52.0 built, then stopped at drawing.Rmd's Pedixplorer chunk (the converter). quality_ratchet: 7/7 pass · 0 fail · 0 unmeasured · results dd3bb45ce615 · manifest 4127d978ffc1
changelog_ref: CHANGELOG.md "2026-11-26 · [BL-Phase 17] S98: backlog :178 DONE" and its push entries
commit: pending
```
```handoff
session: S97
date: 2026-11-26
status: complete
self_score: 8
predecessor_score: 9
active_task: backlog :186 DONE (R169): the app reads files separated by commas, tabs or semicolons; its deceased mark reads nprcgenekeepr's status words and names any other value; savePedigreeDiagram() takes the widget's pixel width; stale help, comments and figures corrected. Next by Mark's S96 pick: backlog :178, then 17n.
what_was_done: claim 1a39485; RED 019e9d4, 73290fb, 7812fd0 (RED 3); GREEN 3fb71fb, 3433daf, 4f2f571; REFACTOR 4684b76; close-out 1 b464c80 (pushed: run 45921649070, oldrel-1 rerun once).
next_steps: BACKLOG :178 (S4Vectors on Ubuntu devel): read job 140253524152's log, check for a newer S4Vectors, then the picker; SESSION_NOTES.md What You Must Do 2.
key_files: methodology/BACKLOG.md:178; .github/workflows/R-CMD-check.yaml:31; R/pedigreeApp.R:126, :498; R/savePedigreeDiagram.R:129; docs/planning/cran-submission-plan.md:1052, :1337.
gotchas: run each RED test against a wrong prototype too (dragon 42); a status column of nprcgenekeepr's 1s alone is drawn all deceased (1 is a yes-word); a hung Chrome start hit oldrel-1 for the first time (:192); HANDOFFS.md near its read limit (:302).
runtime_smoke: the real app in Chrome: a tab-separated sample (375 drawn, 3 twin pairs) and a 1/2 status column left out naming '2'; semicolon-separated died/alive, 37 of 37 deceased. quality_ratchet: 7/7 pass · 0 fail · 0 unmeasured · results dd3bb45ce615 · manifest 4127d978ffc1
changelog_ref: CHANGELOG.md "2026-11-26 · [BL-Phase 17] S97: backlog :186 DONE" and its push entries
commit: pending
```
```handoff
session: S96
date: 2026-11-26
status: complete
self_score: 7
predecessor_score: 9
active_task: Phase 17m DONE (R168): version 1.0.0; NEWS's 54 items checked against the code (12 corrected, 4 reworded, Documentation completed); the README's install text and three articles; test_releaseTextDocs.R. Next by Mark's pick: backlog :186, then :178, then 17n.
what_was_done: claim cd1369a; RED 949842c, 70ea1ec; GREEN d4e8637, e4fc598, f90ddac; RED 3 87fae59 (S2's version test); close-out 1 b0eb2e7 (pushed: run 45888606992, Ubuntu release rerun once).
next_steps: BACKLOG :186's five sub-items (1, 4 and 5 Mark's decisions, measured first; 2 drawn first); SESSION_NOTES.md What You Must Do 2.
key_files: methodology/BACKLOG.md:186; R/pedigreeApp.R:124, :752, :458; R/makePedigreeDiagramData.R:2189, :3027; R/savePedigreeDiagram.R:124; docs/planning/cran-submission-plan.md:1020, :1052.
gotchas: read a search whole before a picker states it (dragon 40); six test files hold NEWS's words; test_package.R's 1234 rule fails on 1.0.0.9000 (17q); HANDOFFS.md about 24 KB under the 262,144 B limit (:318).
runtime_smoke: quality_ratchet: 7/7 pass · 0 fail · 0 unmeasured · results dd3bb45ce615 · manifest 4127d978ffc1
changelog_ref: CHANGELOG.md "2026-11-26 · [BL-Phase 17] S96: Phase 17m DONE" and its action entries
commit: pending
```
```handoff
session: S95
date: 2026-11-25
status: complete
self_score: 8
predecessor_score: 9
active_task: Phase 17l DONE (R167): US spelling and inst/WORDLIST (spelling 0), Depends R >= 4.5.0, the DOI with .aspell/, every test calling a hidden suggested package guarded. Next by Mark's pick: Phase 17m.
what_was_done: claim 4f35b4c; RED 41e45a9; GREEN dd3a13f..6a68b99 (8 commits); gate limit 84c8587; checkout v5 51b1361; REFACTOR 39b5da9 (pushed, run 45760561429); close-out 1 310b74a; renv's stale copy removed.
next_steps: Phase 17m (cran plan :1016): D8's picker (:1076, 0.1.0 or 1.0.0), NEWS's release heading and items checked, README install section rendered twice the same; SESSION_NOTES.md What You Must Do 2.
key_files: docs/planning/cran-submission-plan.md:1016, :1076, :282, :981; DESCRIPTION:4; NEWS.md:1; README.Rmd:40, :57; R/pedkindraw-package.R:70.
gotchas: the README render needs pedkindraw installed and none is (a scratch library, not renv's); Ubuntu devel's S4Vectors (BACKLOG :178) is due before 17n; HANDOFFS.md about 24 KB under the 262,144 B hard limit (:288).
runtime_smoke: quality_ratchet: 7/7 pass · 0 fail · 0 unmeasured · results dd3bb45ce615 · manifest 4127d978ffc1
changelog_ref: CHANGELOG.md "2026-11-26 · [BL-Phase 17] S95: Phase 17l DONE" and its action entries
commit: pending
```
```handoff
session: S94
date: 2026-11-25
status: complete
self_score: 8
predecessor_score: 9
active_task: Phase 17k DONE: win-builder R-devel's second reading (23a6186's package, R165's cut) read 321 s, 219 s under 540 s. Next by Mark's pick: Phase 17l.
what_was_done: claim 5bd91b8; the reading d77c569 (cran plan 17k, section 2.1's table, dragon 36, status; standalone plan status and Next; roadmap); the email's folder ZYsFyCy5GM5z read; 17l's inputs re-measured.
next_steps: Phase 17l (cran plan :970): re-measure sections 2.2 and 2.3 first (Suggests 13, not 9; mockery in 7 files, withr in 51), then D7's picker (:1041), strict TDD where tests change; SESSION_NOTES.md What You Must Do 2.
key_files: docs/planning/cran-submission-plan.md:970, :1041, :192, :210, :949, :169; DESCRIPTION:27; methodology/.quality-gates.json:43; methodology/BACKLOG.md:159, :171, :197.
gotchas: the plan's 2.2 and 2.3 counts are S32's; CI on master red since S93 (:214, :238, Ubuntu devel); HANDOFFS.md 27.6 KB under the 262,144 B hard limit (backlog :303).
runtime_smoke: quality_ratchet: 5/6 pass · 0 fail · 1 unmeasured · results 534fea217641 · manifest f447be95addb; unmeasured: test-suite-warnings-zero (timeout 300 s) — by hand: not rerun, S94 changed no package file (R/, tests/, man/ identical to b0b9556, whose full suite read WARN 0, S93)
changelog_ref: CHANGELOG.md "2026-11-25 · [BL-Phase 17] S94: Phase 17k DONE, win-builder's second reading 321 s" and its push entry
commit: pending
```
```handoff
session: S93
date: 2026-11-25
status: complete
self_score: 5
predecessor_score: 9
active_task: backlog item "A CI job fails now and then while Chrome starts" NOT DONE: a 60 s Chrome start wait added (R166), but CI showed the failures are hangs it does not cure; the item rewritten (BACKLOG.md:214), READY for a diagnostic by Mark's pick. 17k still waits on win-builder's second email (the upload left the queue list by 23:16 UTC).
what_was_done: claim fc3dc5c; RED 9fbfb3a (two tests with an 11-s-slow stand-in Chrome); GREEN d79dbed (60 s port wait at both starts, help and NEWS); REFACTOR b0b9556 (.startChrome()); close-out 1 3093e82 (R166, dragon 37); CI runs 45721768010 and 45737321097, failed jobs rerun once each; backlog items :228 (blank PDF) and :238 (macOS app click) added.
next_steps: ask Mark for win-builder's second email; if in, finish 17k (cran plan :857, :884, :906); if not, the Chrome start diagnostic on GitHub's runners (BACKLOG.md:214; SESSION_NOTES.md What You Must Do 4), then a picker on the fix.
key_files: R/savePedigreeDiagram.R:367, :301, :312; tests/testthat/test_savePedigreeDiagram.R:671; tests/testthat/helper-savePedigreeDiagram.R:563; docs/planning/standalone-pedigree-package-plan.md:346; docs/planning/cran-submission-plan.md:1192; methodology/BACKLOG.md:214.
gotchas: all 5 CI start failures are at .renderPicture()'s start (27 of 109 starts), 4 on Ubuntu release, 0 on oldrel-1; CI on master is red (Ubuntu release :214, macOS :238); chromote's port wait is chromote.timeout, not default_timeout; HANDOFFS.md's trim trigger fires (backlog :303).
runtime_smoke: quality_ratchet: 5/6 pass · 0 fail · 1 unmeasured · results 534fea217641 · manifest f447be95addb; unmeasured: test-suite-warnings-zero (timeout 300 s) — by hand: REFACTOR's full suite (NOT_CRAN=true) 17,268 expectations, WARN 0 (10.5 min)
changelog_ref: CHANGELOG.md "2026-11-25 · [BL-chrome-start] S93: a 60 s Chrome start wait added (R166); the CI start failures are hangs, the item stays open" and its push and rerun entries
commit: pending
```
The fix Mark picked works on a slow Chrome and not on a hung one, which CI showed after REFACTOR. -: the approach picker recommended it on an unmeasured "if only slow" though the counts pointed at a hang; +: each gate measured first, CI read job by job, Mark told at once.
```handoff
session: S92
date: 2026-11-25
status: complete
self_score: 7
predecessor_score: 9
active_task: Phase 17k IN PROGRESS: the first reading read 980 s (win-builder R-devel, 9ObRnQYtbA8V; tests 788 s), so the cut was made (R165: a CRAN check runs 21 of 105 test files); the second reading (package at 23a6186) uploaded 21:36 UTC, waiting in win-builder's queue.
what_was_done: claim a657d3a; reading recorded 80c3d86; R165 9985f92 (Mark: only what each export needs, by a trace; one list copied from nprcgenekeepr); RED e2cd4a2; GREEN 23a6186 (helper copy, slowTestFiles.txt 84 names, tests/testthat.R filter); REFACTOR skipped; upload; push, CI run 45705867740 (one rerun); close-out 1 f23d00c (plans, roadmap, dragon 36, backlog :214).
next_steps: ask Mark for win-builder's second email; if in, finish 17k (cran plan :857, :884, :906): 540 s or less closes it; if not, a backlog item by Mark's pick (32 items, lines in SESSION_NOTES.md; Claude's suggestion :214).
key_files: docs/planning/cran-submission-plan.md:857, :884, :906, :1183; standalone plan :345 (R165); tests/testthat.R:4-:8; tests/testthat/slowTestFiles.txt:1; tests/testthat/test_slowTestFilesExports.R:17, :65; methodology/BACKLOG.md:214.
gotchas: a CRAN check runs only 21 test files, and a new test file runs on CRAN until listed; leaving win-builder's FTP queue is not the check's start; win-builder's speed against this Mac changed 1.9x to 3.3x between readings; a browser test can fail once while Chrome starts (rerun the job).
runtime_smoke: quality_ratchet: 5/6 pass · 0 fail · 1 unmeasured · results 534fea217641 · manifest f447be95addb; unmeasured: test-suite-warnings-zero (timeout 300 s) — by hand: GREEN's full suite (NOT_CRAN=true) 17,258 expectations, WARN 0 (10.2 min)
changelog_ref: CHANGELOG.md "2026-11-25 · [BL-Phase 17] S92: Phase 17k's first reading 980 s, the cut made (R165), the second reading uploaded" and its upload and push entries
commit: pending
```
```handoff
session: S91
date: 2026-11-25
status: complete
self_score: 7
predecessor_score: 9
active_task: the Windows CI hang DONE (R164): the Windows job ends, Status OK, twice. 17k still IN PROGRESS (S90's upload checked by win-builder between 16:13 and 16:49 UTC; the email not in at S91's Orient; folder kept ~72 h).
what_was_done: claim 61e4796, corrected f252d2d (Mark: the Windows item, as agreed); diagnostics 89e28f1 (step limit + process list + cdb stacks): the stuck-page tests' Chrome renderers outlived their browsers and R CMD check waited; RED 487657b; GREEN 3adbd4e (.closeChrome() in R/savePedigreeDiagram.R, ps in Suggests, NEWS, contract); REFACTOR e6e2e1a (the diagnostic step removed, the 35-min limit kept); close-out 1 ee9a4d9 (R164, dragons 30, 35); close-out 2.
next_steps: ask Mark whether win-builder's email has come; if so finish 17k (cran plan :857-:883); if not, a backlog item by Mark's pick (31 items, lines in SESSION_NOTES.md; Claude's suggestion :55).
key_files: R/savePedigreeDiagram.R:358-:383, :176, :305; tests/testthat/test_savePedigreeDiagram.R:591-:617; .github/workflows/R-CMD-check.yaml:104-:114; docs/planning/cran-submission-plan.md:857, :1131; standalone plan :344 (R164).
gotchas: Windows R CMD check waits for every process the tests start (a hang now fails at 35 min; the diagnostic step is at 89e28f1); macOS can fail once on Chrome's start-up (rerun); S90's tarball predates .closeChrome (no CRAN-mode test added); orient "(Recommended)" follows Mark's recorded pick.
runtime_smoke: quality_ratchet: 5/6 pass · 0 fail · 1 unmeasured · results 534fea217641 · manifest f447be95addb; unmeasured: test-suite-warnings-zero (timeout 300 s) — by hand: GREEN's full suite (NOT_CRAN=true) 17,233 expectations, WARN 0 (12.2 min)
changelog_ref: CHANGELOG.md "2026-11-25 · [BL-windows-hang] S91: the Windows CI hang found and repaired (R164)" and S91 pushes 1-3
commit: pending
```
```handoff
session: S90
date: 2026-11-25
status: complete
self_score: 6
predecessor_score: 8
active_task: Phase 17k IN PROGRESS: the tarball (package as at 89f39e7, SHA-256 323e6a8b...4505cfdf46) checked here (1 NOTE, R16's; tests 188 s) and uploaded to win-builder R-devel 14:17 UTC 2026-11-25 (Mark's pick); at 16:13 UTC still in win-builder's R-devel queue, so no reading. Mark closed S90 to wait.
what_was_done: claim ad23242; tarball built, contents proved, checked here; FTP upload (226); queue listed (15 ahead, dragon 34); close-out 1 7b38852 (cran plan 17k notes, dragon 34, standalone plan, roadmap); close-out 2 (notes, receipt, ledger). No package file changed.
next_steps: If Mark's email has come, finish 17k (read the logs, decide against 540 s; results folder lasts ~72 h). Else the Windows CI hang (BACKLOG.md:11), Mark's pick. List the queue first: curl -sS ftp://win-builder.r-project.org/R-devel/.
key_files: docs/planning/cran-submission-plan.md:857, :868, :871, :130, :1124; standalone plan :265-:266 (R85, R86); methodology/BACKLOG.md:11; .github/workflows/R-CMD-check.yaml; tests/testthat/helper-savePedigreeDiagram.R:262.
gotchas: no email means the check has not run (dragon 34); the 540 s is the email's check time, not the tests'; a rebuilt tarball has a new SHA-256; "a new session" means after close-out (memory).
runtime_smoke: quality_ratchet: 5/6 pass · 0 fail · 1 unmeasured · results 534fea217641 · manifest f447be95addb; unmeasured: test-suite-warnings-zero (timeout 300 s) — by hand: no package file changed since 89f39e7 (S89's full suite WARN 0); R CMD check --as-cran of the tarball here, tests [ FAIL 0 | WARN 0 | SKIP 94 | PASS 13836 ] (CRAN mode).
changelog_ref: CHANGELOG.md "2026-11-25 · [BL-Phase 17] S90: Phase 17k under way" and "S90 upload"
commit: pending
```
```handoff
session: S89
date: 2026-11-24
status: complete
self_score: 6
predecessor_score: 9
active_task: Phase 17. The crash item before 17k DONE in S89 (R163): makePedigreeMatingLayout() draws a pedigree with a parent id that has no row, without that parent (its offspring with no line up), where 676 of 1,181 random ones stopped; the 505 that drew unchanged in the rectilinear style; a repeated id stops, naming it. Next: 17k.
what_was_done: claim c5053b7; R163 413b075; RED 63f072f (9 tests); GREEN 1 22fa0a4 (code, help, NEWS); GREEN 2 d13fa62 (DIVERGENCE.md, contract); GREEN 3 40436a1 (test_infertileMark.R's input, Mark's pick); R163 corrected c1631d2; REFACTOR 89f39e7; close-out 1 0ca28d3 (dragon 33); close-out 2 0328615, pushed (5c5914d..0328615: oldrel-1 and macOS OK, PASS 16994 and 17005; Windows FAIL 0, PASS 17003, then the hang, cancelled; Ubuntu release OK on its rerun after Chrome's port timed out once; devel failed loading S4Vectors); close-out 2b, the push entry.
next_steps: Orient as SESSION_NOTES.md "What You Must Do" (S89's push already read); the orient picker: 17k (recommended; one win-builder reading, Mark approves the upload), the Windows item (:11), the rest grouped and named (32 items; new :119 and :130).
key_files: R/makePedigreeDiagramData.R:865, :1272, :2266, :1855; tests/testthat/test_makePedigreeMatingLayoutNoRowParent.R:93, :158; tests/testthat/test_makePedigreeMatingLayoutNoRowParentDocs.R:10; tests/testthat/test_infertileMark.R:232; docs/planning/standalone-pedigree-package-plan.md:343; docs/planning/cran-submission-plan.md:857, :1100; methodology/BACKLOG.md:119, :130
gotchas: a prototype carrying two changes cannot say which broke a test (dragon 33): run the whole suite on the exact change before a picker counts; a test that repeats rows now stops at the repeated-id check; the layout's edge-node collision warning in random layouts is muffled alone; rm -rf on shell variables is refused; backslashes in Rscript -e; the fidelity tool runs from the repository root; a browser test can fail once on a CI runner (Chrome's port), rerun the job before reading it as a defect.
runtime_smoke: quality_ratchet: 5/6 pass · 0 fail · 1 unmeasured · results 534fea217641 · manifest f447be95addb; unmeasured: test-suite-warnings-zero (timeout 300 s) — by hand: the package suite on a git archive of 40436a1 (NOT_CRAN=true) 1,191 tests, 17,230 expectations, 0 failed, WARN 0 (612 s); R CMD check --as-cran on 40436a1 Status 1 NOTE (R16's); two repaired drawings saved as PNG through Chrome and looked at.
changelog_ref: CHANGELOG.md "2026-11-24 · [BL-layout-crash] S89: makePedigreeMatingLayout() draws a parent id with no row, stops on a repeated id"
commit: pending
```
```handoff
session: S88
date: 2026-11-24
status: complete
self_score: 7
predecessor_score: 9
active_task: Phase 17. 17j2 DONE in S88 (R162), so 17j DONE: of R/makePedigreeDiagramData.R's 29 unrun statements, 24 reached by new tests (2 through a drawing, 22 by direct calls), 5 recorded unreachable; 7 of 3,772 left. Found: makePedigreeMatingLayout() stops on a pedigree with a parent id that has no row (backlog :11, before 17k). Next: that item, then 17k.
what_was_done: claim c48cde4; R162 7464409; RED 4955fa5 (4 files, 13 tests passing at once; 70 of 72 broken copies failing, the 2 others removals that change no output); GREEN cd7b162 (empty: covr 7 of 3,772, suite 17,073, R CMD check R16's NOTE); REFACTOR ee637d0 (.directStyleInputs()); close-out 1 bade5c8 (dragons 31-32); close-out 2 (the 1,135 count corrected to 1,171), pushed.
next_steps: Orient as SESSION_NOTES.md "What You Must Do"; S88's push read (Ubuntu release, oldrel-1 and macOS OK, PASS 16847 / 16858; Windows tests FAIL 0 then the hang, cancelled; devel failed loading S4Vectors); the orient picker: the crash item (recommended, backlog :11: a picker on a clear message or adding the missing parents, each measured on a rebuilt 2,000-pedigree search first; a DIVERGENCE.md row), 17k, the Windows item (:30), the rest grouped and named.
key_files: tests/testthat/test_packComponentsSeparateRows.R; tests/testthat/test_addRectilinearWaypointsDogleg.R; tests/testthat/test_addRectilinearWaypointsInputs.R; tests/testthat/test_resolveEdgeNodeCollisionsCases.R; tests/testthat/helper-addRectilinearWaypoints.R:11; R/orderRootSubtrees.R:62; R/makePedigreeDiagramData.R:1529, :1689, :1843, :2236; R/pedigreeApp.R:203; docs/planning/cran-submission-plan.md:826, :1083, :1092; docs/planning/standalone-pedigree-package-plan.md:341; methodology/BACKLOG.md:11
gotchas: a break no test catches is a statement nothing needs or an input that hides it (dragon 31); test_file() leaves tests/testthat/_problems/ after a failure; grepl("\\b") needs perl = TRUE; kinship()'s depth refusals in a random search are its designed check; state what a count's denominator includes (S88's 1,135); covr reach checks take seconds here, the whole suite 12-13 min.
runtime_smoke: quality_ratchet: 5/6 pass · 0 fail · 1 unmeasured · results 534fea217641 · manifest f447be95addb; unmeasured: test-suite-warnings-zero (timeout 300 s) — by hand: the package suite on a git archive of 4955fa5 (NOT_CRAN=true) 1,182 tests, 17,073 expectations, 0 failed, WARN 0 (10.0 min); R CMD check --as-cran on 4955fa5 Status 1 NOTE (R16's). Tests only; no R/ change.
changelog_ref: CHANGELOG.md "2026-11-24 · [BL-Phase 17] S88: 17j2, tests for the layout file's statements no test ran"
```
```handoff
session: S87
date: 2026-11-24
status: complete
self_score: 8
predecessor_score: 9
active_task: Phase 17. 17j in two (R161); 17j1 DONE in S87: of covr's 40 unrun statements, the 11 outside R/makePedigreeDiagramData.R: 9 reached by new tests in pedkindraw's own files, R/orderRootSubtrees.R:118 and :131 recorded unreachable; 31 of 3,772 left. Next: 17j2, that file's 29.
what_was_done: claim a423bcf; R161 5bb45cb; RED af4f23b (4 files, 7 new tests passing at once; 11 of 11 broken copies failing); GREEN b93f508 (empty: covr 31 of 3,772, suite 17,026, R CMD check R16's NOTE); REFACTOR d1414b9 (.saveStubRecording()); close-out 1 0564a34 (dragons 29-30); close-out 2, pushed.
next_steps: Orient as SESSION_NOTES.md "What You Must Do"; S87's push read (Ubuntu release, oldrel-1 OK; Windows tests FAIL 0 then the hang, cancelled; devel failed on S4Vectors; macOS failed once on test_pedigreeAppBrowser.R:103's 60 s wait, untouched by S87, and its rerun passed); the orient picker: 17j2 (recommended: the 29 by line at backlog :119, inputs found and each test broken three ways before the pre-RED picker; R161's precedent for hand-built inputs), the Windows item (:11), or the backlog's other items at their lines.
key_files: tests/testthat/test_positionTreeApportionChecks.R; tests/testthat/test_shrinkPedigreeLoop.R; tests/testthat/test_comparePedigreeStructureOneMate.R; tests/testthat/test_savePedigreeDiagram.R:606; tests/testthat/helper-savePedigreeDiagram.R:64; R/makePedigreeDiagramData.R:1109, :1515, :2911, :3017, :3393; docs/planning/cran-submission-plan.md:793, :1040; docs/planning/standalone-pedigree-package-plan.md:339; methodology/BACKLOG.md:119.
gotchas: a test of code already written can pass for the wrong reason (dragon 29: break each statement three ways); edition 3's expect_error(regexp) lets a non-matching error through ("errors", not "failed"); test_file(desc=) runs one test; library(covr) before as.data.frame() of a saved result; the browser tests skip on CRAN, so covr with NOT_CRAN=true; the skip marker in a pushed head's message stops CI.
runtime_smoke: quality_ratchet: 5/6 pass · 0 fail · 1 unmeasured · results 534fea217641 · manifest f447be95addb; unmeasured: test-suite-warnings-zero (timeout 300 s) — by hand: the package suite on a git archive of af4f23b (NOT_CRAN=true) 1,169 tests, 17,026 expectations, 0 failed, WARN 0 (594 s); R CMD check --as-cran on af4f23b Status 1 NOTE (R16's). Tests only; no R/ change.
changelog_ref: CHANGELOG.md "2026-11-24 · [BL-Phase 17] S87: 17j1, tests for 11 statements no test ran"
```
```handoff
session: S86
date: 2026-11-24
status: complete
self_score: 8
predecessor_score: 9
active_task: Phase 17. 17i2 DONE in S86 (R160), so 17i DONE: ?pedkindraw, the two vignettes and NEWS point to vignette("speed"); ?drawPedigreeDiagram's section "How large a drawing can be" (T5), its numbers held by a test to the page's tables; the contract's sections 7 and 8. Next: 17j.
what_was_done: claim 88ce5b5; R160 271e10f; RED f8bdbe3 (6 tests failing, 0 skipped); GREEN 4940df9, 6931e95; contract 0c537c8 (30 figures checked by cell); REFACTOR 5ad8294 (helpers to helper-docs.R); close-out 1 113572b (dragons 41-42); close-out 2, pushed.
next_steps: Orient as SESSION_NOTES.md "What You Must Do"; S86's push read (pkgdown and the site good; R-CMD-check Ubuntu, oldrel-1, macOS OK, Windows tests FAIL 0 then the hang, cancelled; Ubuntu devel failed on S4Vectors, backlog :234); the orient picker: 17j (recommended: re-measure covr, then tests in pedkindraw's own files) or the Windows item (:11) or a backlog item (30, by line).
key_files: R/drawPedigreeDiagram.R:170; tests/testthat/test_speedPointersDocs.R:22, :86; tests/testthat/helper-docs.R:33, :43; docs/planning/pedkindraw-api-contract.md:323, :335, :345; docs/planning/cran-submission-plan.md:793; docs/planning/pedkindraw-timing-plan.md:667, :831; methodology/BACKLOG.md:119.
gotchas: the help's numbers are held to the speed page's tables (dragon 41); docs-test helpers are in helper-docs.R; installed 4,736 of 5,120 KB, a drawing vignette costs about 2 MB (dragon 42); 17j's statements are in copied files, tests go in pedkindraw's own; the skip marker in a pushed head's message stops every workflow.
runtime_smoke: quality_ratchet: 5/6 pass · 0 fail · 1 unmeasured · results 534fea217641 · manifest f447be95addb; unmeasured: test-suite-warnings-zero (timeout 300 s) — by hand: the package suite on a git archive of 6931e95 (NOT_CRAN=true) [ FAIL 0 | WARN 0 | SKIP 0 | PASS 16993 ] (597 s); R CMD check --as-cran on 6931e95 Status 1 NOTE (R16's), installed 4,736 KB; the help section rendered by Rd2txt.
changelog_ref: CHANGELOG.md "2026-11-24 · [BL-Phase 17] S86: 17i2, the pointers to the speed vignette"
```
```handoff
session: S85
date: 2026-11-24
status: complete
self_score: 7
predecessor_score: 9
active_task: Phase 17. 17i1 DONE in S85 (R159): vignettes/speed.Rmd (8 tables, 1,218 cells, 38 definitions, no code) checked cell for cell, captions and prose numbers included, by tools/checkSpeedTables.R (base R; a Linux CI workflow); installed 4,732 KB; R CMD check R16's NOTE only. Next: 17i2.
what_was_done: claim 3874d69; R159 3100482; RED 2e40ecb (27 tests failing, 0 skipped); GREEN 4a7cfe9, 8656768; REFACTOR 2e7dda9 (output identical); close-out 1 a89868c (dragons 36-39); close-out 2, pushed.
next_steps: Orient as SESSION_NOTES.md "What You Must Do"; S85's push ran no workflow (its message quoted the skip marker; dragon 40): speed-tables and pkgdown were run by hand, green, the site lists 3 articles; R-CMD-check first runs on S85's changes at 17i2's push; the orient picker: 17i2 (recommended: pointers, help sentence T5, contract 7-8, site; docs tests first) or the Windows item (:11) or a backlog item (31, by line).
key_files: vignettes/speed.Rmd; tools/checkSpeedTables.R; tools/timing/speedTables.R:22, :110, :137; R/pedkindraw-package.R:52; vignettes/pedkindraw.Rmd:407; vignettes/drawing.Rmd:794, :808; R/drawPedigreeDiagram.R:178; docs/planning/pedkindraw-api-contract.md:323, :343; docs/planning/pedkindraw-timing-plan.md:633, :683, :795.
gotchas: the help sentence moves R/'s tree from ac123b7 (17n lists it); every prose number on the speed page is checked (dragon 36); a docs test of a new file must fail, not skip (dragon 37); failure words time/memory/error/crash/not timed, never refused; [skip ci] on the pushed head commit stops every workflow.
runtime_smoke: quality_ratchet: 5/6 pass · 0 fail · 1 unmeasured · results 534fea217641 · manifest f447be95addb; unmeasured: test-suite-warnings-zero (timeout 300 s) — by hand: the package suite on a git archive of 4a7cfe9 (NOT_CRAN=true) [ FAIL 0 | WARN 0 | SKIP 0 | PASS 16947 ] (1,155 tests, 592 s); R CMD check --as-cran on 2e7dda9 Status 1 NOTE (R16's); the page rendered, 8 tables; the script run with R's own library only, exit 0.
changelog_ref: CHANGELOG.md "2026-11-24 · [BL-Phase 17] S85: 17i1, the speed vignette and its check"
```
```handoff
session: S84
date: 2026-11-24
status: complete
self_score: 8
predecessor_score: 9
active_task: Phase 17. 17h4 DONE in S84 (R158): the drawing record a4b41da, 11 cases at 300-3,000 and the sample, 43 cells, 33 ok; pedkindraw's page 1,000 within 120 s (16.0 s), direct lines 2,000 (106 s); readable up to 1,000, zoomed in (T4). 17h DONE. Next: 17i, the speed vignette.
what_was_done: claim 70d5021; results a4b41da (the record 09:38:53-11:14:27, checked by script, 0 problems; re-runs -0.4% to -6.3%); R158 and the plans 2134e44 (dragons 33-35); close-out (backlog :36 READY, these notes, receipt, ledger), pushed.
next_steps: Orient as SESSION_NOTES.md "What You Must Do"; the orient picker: 17i (recommended, timing plan :631; measure the installed size and the draft 612eed9 first, then a scope picker and T5) or the Windows item (:11) or a backlog item (31, named by line).
key_files: tools/timing/results/drawingTiming.csv, drawingTimingRuns.csv, record.csv; docs/planning/pedkindraw-timing-plan.md:599 (17h4 Done), :631 (17i), :431 (5.8 outline), :661 (T5), :758-:772 (dragons 33-35); standalone plan :333 (R158); contract :343.
gotchas: saves time savePedigreeDiagram() only (widget built before the clock); pkd_svg and pkd_png at 3,000 not timed, never print "refused" (dragon 33); saves can have one slow run (dragon 34); an R/ change in 17i moves R/'s tree from ac123b7 (17n lists it); HANDOFFS.md over its trimmer, keep receipts short.
runtime_smoke: quality_ratchet: 5/6 pass · 0 fail · 1 unmeasured · results 534fea217641 · manifest f447be95addb; unmeasured: test-suite-warnings-zero (timeout 300 s) — by hand: the package suite on a git archive of 2134e44 (NOT_CRAN=true) [ FAIL 0 | WARN 0 | SKIP 0 | PASS 16862 ] (1,146 tests, 593 s); the record ran the installed package in 92 pedkindraw drawings. No package file changed.
changelog_ref: CHANGELOG.md "2026-11-24 · [BL-Phase 17] S84: 17h4, the drawing record"
```
```handoff
session: S83
date: 2026-11-24
status: complete
self_score: 8
predecessor_score: 9
active_task: Phase 17. 17h3 DONE in S83 (R157): the drawing harness in tools/timing/ (11 cases, drawOne.R, the browser timer, runDrawingTiming.R, summarizeDrawingTiming.R), 169 tests passing; a trial at 300 drew 9 of 11 cases (Pedixplorer's alignment refuses the colony) and 11 of 11 on the sample. Next: 17h4, the drawing record (no code).
what_was_done: claim 95c75ff; R157 46d8a23 (T2 and the copy's scope, measured first); RED 4ed5c8e (40 failing for the right reason); GREEN c7d6f89, 701d4f4; REFACTOR 7d57adc (pedkindrawPage(), colonyFile() shared); close-out 1 2499b6e; close-out 2 (backlog :36, notes, this receipt, ledger). Details: SESSION_NOTES.md "What Session 83 Did".
next_steps: Orient as SESSION_NOTES.md "What You Must Do" (drift 91/23/0; nprcgenekeepr's harness log from 3e06730c5); the orient picker: 17h4 (recommended, timing plan :598: R/ tree still ac123b7, read the machine and tell Mark, runDrawingTiming.R in the background, pictures opened for T4) or another item, every backlog item named.
key_files: tools/timing/runDrawingTiming.R:114 (runOnce), tools/timing/drawingTimingCases.R:131 (drawingCases), tools/timing/drawingTiming.R:249 (drawingRunRow); docs/planning/pedkindraw-timing-plan.md:564 (17h3 Done), :598 (17h4), :637 (T4), :724 (dragons 29-32).
gotchas: pdx_picture and pdx_plotly refuse the 300 colony (expected, R157); runDrawingTiming.R rewrites its results unless --append (dragon 28); a record here takes about 3x its process time (dragon 26); the test folder about 7 min now, run alone; HANDOFFS.md past its trimmer (backlog :321), keep receipts short.
runtime_smoke: quality_ratchet: 5/6 pass · 0 fail · 1 unmeasured · results 534fea217641 · manifest f447be95addb; unmeasured: test-suite-warnings-zero (timeout 300 s) — by hand below; the package suite by hand on a git archive of 2499b6e (NOT_CRAN=true) [ FAIL 0 | WARN 0 | SKIP 0 | PASS 16862 ] (1,146 tests, 596 s); the trial ran the installed package in 48 pedkindraw drawings. No package file changed.
changelog_ref: CHANGELOG.md "2026-11-24 · [BL-Phase 17] S83: 17h3, the drawing harness"
```
```handoff
session: S82
date: 2026-11-23
status: complete
self_score: 8
predecessor_score: 9
active_task: Phase 17. 17h2 DONE in S82: the computation record (tools/timing/results/record.csv, timing.csv, timingRuns.csv), pedkindraw at 7f13d98 from /Users/Shared/pkdtiming/pkdlib, 78 cases at 300-100,000, 416 cells ok, 22 failed sizes. Next: 17h3, the drawing harness (strict TDD, a copy; picker T2).
what_was_done: claim 7f13d98; results 14145a4 (1,686 runs, 14:42-22:17, every DONE criterion checked by script; re-runs +7.7%, -2.6%, +2.1%); close-out 1 3a9832c (plans, roadmap, dragons 26-28); close-out 2 (backlog :36/:295/:301 figures, notes, this receipt, ledger). Details: SESSION_NOTES.md "What Session 82 Did".
next_steps: Orient as SESSION_NOTES.md "What You Must Do" (drift 91/23/0; nprcgenekeepr's harness log from 3e06730c5, which 17h3 copies from); the orient picker: 17h3 (recommended, timing plan :562; measure T2's canvas and page first) or another item, every backlog item named.
key_files: tools/timing/results/timing.csv, timingRuns.csv, record.csv; tools/timing/runTiming.R:90 (runOnce); docs/planning/pedkindraw-timing-plan.md:526 (17h2 Done), :562 (17h3), :574 (17h4), :606 (T2), :685 (dragons 26-28); methodology/BACKLOG.md:301 (alignMates figures).
gotchas: a record here takes about 3x its process time (dragon 26); keep R/ at tree ac123b7 until 17h4 or both records say which they timed; PKD_LIB=/Users/Shared/pkdtiming/pkdlib; runTiming.R rewrites its results (dragon 28); HANDOFFS.md past its trimmer (backlog :321), keep receipts short.
runtime_smoke: quality_ratchet: 5/6 pass · 0 fail · 1 unmeasured · results 534fea217641 · manifest f447be95addb; unmeasured: test-suite-warnings-zero (timeout 300 s) — by hand below; the package suite by hand on a git archive of 3a9832c (NOT_CRAN=true) [ FAIL 0 | WARN 0 | SKIP 0 | PASS 16862 ] (1,146 tests, 589 s); the record itself ran the installed package 852 times. No package file changed.
changelog_ref: CHANGELOG.md "2026-11-23 · [BL-Phase 17] S82: 17h2, the computation record"
commit: the close-out 2 commit (session commits 7f13d98 to 3a9832c listed above)
```
```handoff
session: S81
date: 2026-11-23
status: complete
self_score: 8
predecessor_score: 9
active_task: Phase 17. 17h1c DONE in S81 (R156): each timing run's started is the time runLimited() launched it (launched), so started + realSeconds is the run's end; the copy wrote the end. Next: 17h2, the computation runs, on a quiet Mac.
what_was_done: claim e516629; R156 96a7f39; RED 7c6e8e7 (4 failing); GREEN c7cff5d; REFACTOR df6dbca (callStarted); close-out 1 19a5b43; close-out 2 (backlog :325, notes, this receipt, ledger). test_dir [ FAIL 0 | WARN 0 | SKIP 0 ] 129 tests. Details: SESSION_NOTES.md "What Session 81 Did".
next_steps: Orient as SESSION_NOTES.md "What You Must Do" (drift 91/23/0; nprcgenekeepr's harness log from 3e06730c5); read the machine's load (dragon 25); the orient picker: 17h2 (recommended, timing plan :526) or another item, every backlog item named.
key_files: tools/timing/timingHarness.R:291 (runLimited, launched), :389 (runRow); tools/timing/runTiming.R:90 (runOnce); docs/planning/pedkindraw-timing-plan.md:508 (17h1c), :526 (17h2), :604 (dragons 1-25); methodology/BACKLOG.md:325.
gotchas: a busy Mac holds runTiming.R up to 10 min per run (dragon 25); PKD_LIB at a neutral path, rebuilt after an R/ commit (dragons 22-23); scratch test runs outside the root lack renv (dragon 21); HANDOFFS.md past its trimmer (backlog :316), keep receipts short.
runtime_smoke: quality_ratchet: 5/6 pass · 0 fail · 1 unmeasured · results 534fea217641 · manifest f447be95addb; unmeasured: test-suite-warnings-zero (timeout 300 s) — by hand below; the package suite by hand on a git archive of df6dbca (NOT_CRAN=true) [ FAIL 0 | WARN 0 | SKIP 0 | PASS 16862 ] (1,146 tests, 600 s); a trial of runTiming.R as what_was_done's notes say. No package file changed.
changelog_ref: CHANGELOG.md "2026-11-23 · [BL-Phase 17] S81: 17h1c, each run's started is its launch"
commit: the close-out 2 commit (session commits e516629 to 19a5b43 listed above)
```
```handoff
session: S80
date: 2026-11-23
status: complete
self_score: 8
predecessor_score: 9
active_task: Phase 17. 17h1b DONE in S80 (R155): each timing run's row holds memFree; runTiming.R appends record.csv's row when a record starts, after a check that PKD_LIB holds the commit named. Next: decide backlog :325 (timingRuns.csv's started is each run's end); recommended 17h1c, then 17h2.
what_was_done: claim b3e18f3; R155 298091c; RED a2def9e (18 tests); GREEN c458ca4; REFACTOR 5efec3d (timeStamp()); close-out 1 2a9e4b1; close-out 2 (backlog :325, notes, this receipt, ledger). test_dir [ FAIL 0 | WARN 0 | SKIP 0 ] 126 tests. Details: SESSION_NOTES.md "What Session 80 Did".
next_steps: Orient as SESSION_NOTES.md "What You Must Do" (drift 91/23/0; nprcgenekeepr's harness log from 3e06730c5); build PKD_LIB; the orient picker: 17h1c (recommended) or 17h2 (timing plan :506), every backlog item named.
key_files: tools/timing/timingHarness.R:380-:567 (runRow, the record's functions); tools/timing/runTiming.R:65 (record row), :88 (runOnce); docs/planning/pedkindraw-timing-plan.md:489 (17h1b), :506 (17h2), :584 (dragons 1-24); methodology/BACKLOG.md:325.
gotchas: the record stops at once on uncommitted R/ or an older PKD_LIB build (dragon 22); scratch test runs outside the root lack renv and edition 3 skips (dragon 21); timingRuns.csv's pkdLib names the scratch path (dragon 23); HANDOFFS.md past its trimmer (backlog :316), keep receipts short.
runtime_smoke: quality_ratchet: 5/6 pass · 0 fail · 1 unmeasured · results 534fea217641 · manifest f447be95addb; unmeasured: test-suite-warnings-zero (timeout 300 s) — by hand below; the package suite by hand on a git archive of 5efec3d (NOT_CRAN=true) [ FAIL 0 | WARN 0 | SKIP 0 | PASS 16862 ] (1,146 tests, 597 s); trials of runTiming.R as what_was_done's notes say. No package file changed.
changelog_ref: CHANGELOG.md "2026-11-23 · [BL-Phase 17] S80: 17h1b, each run's free memory and record.csv"
commit: the close-out 2 commit (session commits b3e18f3 to 2a9e4b1 listed above)
```
```handoff
session: S79
date: 2026-11-23
status: complete
self_score: 7
predecessor_score: 9
active_task: Phase 17. 17h1 DONE in S79 (R154): the computation timing harness in tools/timing/ (copied from nprcgenekeepr's tools/pedigreeComparison/ at 3e06730c5, test-first), 78 cases, 108 tests passing. Next: 17h1b (backlog :325, free memory and record.csv), then 17h2, the computation runs.
what_was_done: claim 6281c07; T1 probes and R154 82ead90; RED 8fc668b, df2e102 (108 failing, SKIP 0); amendments 5b42ca0, d23cbbf; GREEN cd002dc, a8390fb ([ FAIL 0 | WARN 0 | SKIP 0 | PASS 1143 ]); REFACTOR b9d5893; close-out 1 78d6070; close-out 2 (backlog :325, notes, this receipt, ledger). Details: SESSION_NOTES.md "What Session 79 Did" and CHANGELOG.md.
next_steps: Orient as SESSION_NOTES.md "What You Must Do" (drift 91/23/0; nprcgenekeepr's harness log from 3e06730c5); build PKD_LIB and run savePedigrees.R; then the orient picker: 17h1b (recommended, backlog :325) or 17h2 (timing plan :484), every backlog item named.
key_files: docs/planning/pedkindraw-timing-plan.md:226 (3.8), :388 (5.4), :451 (17h1 Done), :484 (17h2), :559 (dragons 1-20); tools/timing/timingHarness.R:155 (waitForQuiet), tools/timing/runTiming.R:77 (runOnce); methodology/BACKLOG.md:325.
gotchas: PKD_LIB must be set (else SKIP and stopsRecord); the test folder takes about 3 min, run it alone; Pedixplorer's family_check stops on the colonies (R154); summarizeTiming.R says "none up to 100,000" on any trial; HANDOFFS.md is past its trimmer (backlog :316), keep receipts short.
runtime_smoke: quality_ratchet: 5/6 pass · 0 fail · 1 unmeasured · results 534fea217641 · manifest f447be95addb; unmeasured: test-suite-warnings-zero (timeout 300 s) — by hand below; the package suite by hand on a git archive of 78d6070 (NOT_CRAN=true) [ FAIL 0 | WARN 0 | SKIP 0 | PASS 16862 ] (566 s); the harness's own tests and trial as what_was_done says. No package file changed.
changelog_ref: CHANGELOG.md "2026-11-23 · [BL-Phase 17] S79: 17h1, the computation timing harness"
commit: the close-out 2 commit (session commits 6281c07 to 78d6070 listed above)
```
```handoff
session: S78
date: 2026-11-23
status: complete
self_score: 8
predecessor_score: 9
active_task: Phase 17 (CRAN submission). 17a-17f2 DONE (S33-S41); G1-G17 DONE (S42-S77); 17g DONE in S78 (R153): docs/planning/pedkindraw-timing-plan.md, the plan for pedkindraw's own timing runs: 37 of the 38 exports (all but runPedigreeApp()) timed beside kinship2 1.9.6.2's and Pedixplorer 1.8.0's functions that do the same, timed again in the same runs; each run a fresh Rscript started once half the CPU is idle; on the study's seed-1 colonies (rebuilt byte for byte, 7 of 7) and the 375-animal sample; by a copy of nprcgenekeepr's tools/pedigreeComparison/ harness in tools/timing/; the speed vignette shows pedkindraw's own runs only. Next 17h1 (computation harness, strict TDD, a copy), then 17h2 (its runs), 17h3 (drawing harness), 17h4 (its runs), 17i.
what_was_done: 17g, a planning session. Claim dd2d1c2; measuring scripts 66f1bf8 (docs/planning/timing-plan-prototype/s78Colonies.R, s78ProbePedkindraw.R, s78ProbeOthers.R: the colonies' md5s 7 of 7; one call of each function at 10,000 and 100,000 animals, twice, within 5%; findGeneration(alignMates = TRUE) 56.5 and 54.8 s at 10,000); the plan and R153 b327133 (docs/planning/pedkindraw-timing-plan.md sections 1-10; R153 in the standalone plan's section 2, its status and Phase 17 rows); close-out 1 03471dd (the cran plan's status, 17g Done, 17h four sessions, 17i's work and citations :52/:407/:794, 17n's timed-code diff, D5, the session map; roadmap; backlog :36 BLOCKED on 17h's runs, new :298 alignMates' speed); close-out 1c ad4ad82 (the plan's citations after close-out 1, Learning 7; R153's stated cost); close-out 2 (notes, this receipt, the ledger); close-out 2b (HANDOFFS.md not archived: its trimmer refused, SRF RED against 1d571a4, --force not used; backlog :316). Mark's picks, each the recommended option, first time: orient "17g: the timing plan"; R153's four ("All 37", "Time them again", "Half the CPU idle", "pedkindraw's own runs only"). No package file changed.
next_steps: Orient (drift expect 91/23/0; nprcgenekeepr's 4 commits at 3e06730c5; and git -C ../nprcgenekeepr log --oneline d75f07f6b..HEAD -- tools/pedigreeComparison tools/perf/harness.R tests/testthat/test_perfHarness.R, none through S78). S78's push is docs and methodology only, every commit [skip ci]: no CI to read. Then the orient picker: 17h1 (recommended) or the Windows item (BACKLOG :11), every backlog item named (30; new :298 alignMates' speed, :316 HANDOFFS.md's growth: the trimmer refused, write a short receipt). 17h1 (timing plan :406): pre-RED picker T1 (:482, the inputs of section 5.2 :324, each built on the 300-animal colony and each paired function called first, Learning 17); RED, the harness's tests copied into tools/timing/tests/ (section 4.1 :230) plus tests that each of the 78 cases returns at 300 and on the sample, each pairing agrees or the difference is recorded, PKD_LIB first, a child loading pedkindraw elsewhere fails; GREEN the files copied and changed, proved by diff (Learning 13); DONE test_dir 0 failed WARN 0 SKIP 0, savePedigrees.R 7 of 7 md5s, a trial runTiming.R --sizes=300 over 78 cases all ok (scratch), lint_dir 0, no R/ change.
key_files: docs/planning/pedkindraw-timing-plan.md:63 (3.1 method and harness), :118 (3.3 pairings), :160 (3.4 probe), :230 (4.1 what each copy changes), :306 (5.1 cases), :324 (5.2 inputs), :406 (17h1), :482 (T1-T5), :494 (dragons); docs/planning/timing-plan-prototype/s78ProbeOthers.R:1 (the counterpart calls); docs/planning/cran-submission-plan.md:754 (17h), :761 (17i); docs/planning/standalone-pedigree-package-plan.md:322 (R153), :446 (the study's method); methodology/BACKLOG.md:36 (speed vignette), :298 (alignMates); nprcgenekeepr tools/pedigreeComparison/timingHarness.R:1 and tools/perf/harness.R:24-:72 (the sources).
gotchas: copied tests run on testthat edition 3 below pedkindraw's DESCRIPTION (plan dragon 1, Learning 10: read WARN); the stale pedkindraw 0.0.1 in renv's library has the same version, so check the folder pedkindraw loads from (dragon 2, BACKLOG :227); zsh does not split an unquoted variable, run multi-word commands under bash -c (dragon 4; it bit S78); three counterpart calls stopped on the probe's inputs (kinship2 findAvailNonInform, Pedixplorer useful_inds and num_child; section 3.4); the study's tests source scripts by path, so run test_dir from the root; savePedigreeDiagram's own 60 s limit (dragon 7, for 17h3); never two Chrome jobs at once; the fidelity tool needs renv active; the ratchet's suite gate times out at 300 s (run the suite by hand).
runtime_smoke: quality_ratchet: 5/6 pass · 0 fail · 1 unmeasured · results 534fea217641 · manifest f447be95addb; unmeasured: test-suite-warnings-zero (timeout 300 s) — by hand: the full suite at ad4ad82 (NOT_CRAN=true) [ FAIL 0 | WARN 0 | SKIP 0 | PASS 16862 ] (588 s). Docs-only session: no file under R/, tests/, man/, vignettes/, inst/, DESCRIPTION or NAMESPACE changed (git diff --stat 8a1a549..HEAD empty); the measuring scripts run twice, as committed from an empty folder the second time.
changelog_ref: CHANGELOG.md "2026-11-23 · [BL-Phase 17] S78: 17g, the timing plan"
commit: the close-out 2 commit (session commits dd2d1c2 to ad4ad82 listed above)
```
```handoff
session: S77
date: 2026-11-23
status: complete
self_score: 8
predecessor_score: 9
active_task: Phase 17 (CRAN submission), gap phases before 17g (R97). G1-G16 DONE; G17 (gap A3, a ready-made app) planned in S73 (R148); G17a-G17c DONE in S74-S76 (R149-R151); G17d DONE in S77 (R152): the app saves the drawing as SVG, PDF or PNG through savePedigreeDiagram() at its own page (buttons greyed with a red sentence when chromote or Chrome is missing) and the Animals tab's rows as pedigree.csv, which it opens again to the same drawing; the documents name the app; the drawing vignette and the contract give pedkindraw's own drawing times (backlog :109 closed). So G17 DONE and every gap phase G1-G17 DONE. Next: 17g, the timing plan, a planning session (docs/planning/cran-submission-plan.md:740).
what_was_done: G17d, strict TDD, one session. Claim 7bfbcb8; measuring scripts 540a4aa (docs/planning/pedigree-app-prototype/g17d*.R); measures and R152 dbe4c8e (plan section 14: downloads lazy in testServer(); the app's SVG identical() to the direct call, 545 ids; a defined button live, an undefined one greyed; find_chrome() returns CHROMOTE_CHROME unchecked; both CSV choices reopen identical in 10 of 10 views; id sizes); RED 9581ea6 (test_pedigreeAppSave.R 10 tests, test_runPedigreeAppDocs.R 8, helper-docs.R, .startPedigreeApp(childEnv); 18 failing for the right reason, 70 others passing); GREEN 1d2fa87 (R/pedigreeApp.R: .appPictureProblem(), .appPictureDownload(), pictureProblem, outputs saves, saveSvg, savePdf, savePng, saveRows, saveCsv), 6257a9d (runPedigreeApp() help, NEWS), 09e8f45 (drawPedigreeDiagram() @seealso, package help), b064df2 (README both, both vignettes, drawing times), bd5df01 and 6512521 (contract 4.7, 7, 8); REFACTOR 720b6e4 (the docs helpers only in helper-docs.R; record identical()); close-out 1b 4f421fa (roadmap; backlog: G15-G17 and :109 done, :97 new, :190 page size); close-out 1 4f93a52 (plans, dragons 24-28, section 14.8). Verified: full suite at 6512521 and 720b6e4 [ FAIL 0 | WARN 0 | SKIP 0 | PASS 16862 ]; R CMD check --as-cran at 6512521 0/0/1 NOTE (new submission), [ FAIL 0 | WARN 0 | SKIP 14 | PASS 16794 ], 639 s; CRAN path 67 app tests 11.12 s; coverage 417/417 and 16/16; examples 0; lint 0; roxygen no change; drift 91/23/0; fidelity 600/600; by hand in Chrome each button clicked and its file saved.
next_steps: Orient (drift expect 91/23/0; nprcgenekeepr's 4 commits at 3e06730c5). S77's push read in S77 (run 45125145050): Ubuntu SKIP 19 PASS 16767, macOS SKIP 17 PASS 16778, Windows SKIP 19 PASS 16776 and the hang, as predicted. Then the orient picker: 17g (recommended; a planning session: read cran-submission-plan.md:740-:760, its section 2.1, the standalone plan's section 6, the contract's section 7 at :323, backlog :36 and its draft branch draft/speed-vignette 612eed9, S75's g17bSize.R; grep every function the speed vignette would time and every file stating a time; measure what a pick depends on first), or the Windows hang (:11), or the 26 other open items named in SESSION_NOTES.md's orient picker. Archive HANDOFFS.md at S78's close-out.
key_files: docs/planning/cran-submission-plan.md:740 (17g), :749 (17h), :753 (17i); docs/planning/pedkindraw-api-contract.md:323 (section 7); methodology/BACKLOG.md:36 (speed vignette), :97 (new, savePedigreeDiagram and CHROMOTE_CHROME); docs/planning/pedigree-app-plan.md:384 (dragons 1-28), section 14 (G17d's measures, 14.8 what was built); R/pedigreeApp.R (.appPictureProblem(), the server's G17d outputs at its end); tests/testthat/test_pedigreeAppSave.R, test_runPedigreeAppDocs.R, helper-docs.R.
gotchas: the fidelity tool needs renv active (plain Rscript from the root; dragon 28); .docsSection() ends at a "## " comment line in a code chunk (dragon 24); find_chrome() returns CHROMOTE_CHROME unchecked (dragon 25); a download button's greying lives in the page, testServer() shows the HTML alike (dragon 26); an output on a hidden tab is not drawn until the tab is shown (dragon 27); names inside testServer() code land in the server's environment, in measuring scripts too (dragon 14); HANDOFFS.md about 195 KB, archive at S78's close-out (S77's trimmer run: under budget, nothing to do); the Windows check step hangs (cancel at 40 minutes).
runtime_smoke: quality_ratchet: 5/6 pass · 0 fail · 1 unmeasured · results 534fea217641 · manifest f447be95addb; unmeasured: test-suite-warnings-zero (timeout 300 s) — by hand: the full suite at 720b6e4 (NOT_CRAN=true) [ FAIL 0 | WARN 0 | SKIP 0 | PASS 16862 ] (566 s). The app run by hand in headless Chrome: the sample drawn, each save button clicked and its file saved by Chrome (pedigree.svg 545 id texts, 375 distinct; pedigree.pdf; pedigree.png 3,000 x 1,534; pedigree.csv 375 rows, reopened through the page to 375 animals), and the page of an app without Chrome (buttons greyed, the sentence); pictures looked at (plan section 14.8).
changelog_ref: CHANGELOG.md "2026-11-23 · [BL-Phase G17] S77: G17d, saving and the documents; G17 DONE"
commit: the close-out 2 commit (session commits 7bfbcb8 to 4f93a52 listed above)
```
