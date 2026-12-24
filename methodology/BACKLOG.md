# Backlog

*Open, actionable work only. Completed history → `methodology/CHANGELOG.md`; feature inventory and future plans →
`methodology/ROADMAP.md`; each phase's scope and DONE criteria → `docs/planning/standalone-pedigree-package-plan.md`
section 4. Each item is tagged (READY | BLOCKED | DECISION NEEDED, Effort S | M | L). An item leaves this file in the
commit whose `methodology/CHANGELOG.md` entry records it done (plan R23: open work lives here, not in GitHub
issues).*

## Up Next

- [ ] **Reword `DIVERGENCE.md`'s older rows to R98's "at the switch"** (READY, Effort S, documentation only; R98)
      -- measured S42: of its 16 rows, only G1's say "At the switch (R98)" (`makePedigreeDiagramData()`,
      `.checkShrinkInput()`, and the G1 sentence of `makePedigreeMatingLayout()`'s row; S43 added three G2 rows and
      G2 sentences in three more, all "at the switch", 19 rows now); the 14 written before R98
      each say "Port later", "Not yet made in nprcgenekeepr: a session there makes the same change" or "Not
      mirrored", which R98 and R101 replaced (nprcgenekeepr keeps its copies unported and takes pedkindraw's at
      N3). The P1 item below already describes every row as so marked. One commit; the drift tool reads only the
      function names.

- [ ] **After nprcgenekeepr's switch to pedkindraw: retire the drift and fidelity tools (Phase P1)** (BLOCKED on
      nprcgenekeepr's N3; CRAN accepted pedkindraw 2026-12-23; Effort S; R98, R101) -- the ports R81 (legend section
      pictures), R94 (`__jog_` prefix) and R95 (legend lines) are no longer made in nprcgenekeepr: R98 keeps its copies
      unchanged until it imports pedkindraw, so every `DIVERGENCE.md` row is marked "at the switch". Then: retire
      `tools/compareWithNprcgenekeepr.R` and `tools/compareResultsWithNprcgenekeepr.R` (with their set-asides
      `withoutConditionSymbols()`, `withoutJogSelections()`, `withoutLegendLineStyle()` and `eachDrawing()`), empty
      `DIVERGENCE.md`'s open rows, say in README and NEWS that nprcgenekeepr uses pedkindraw, and put nprcgenekeepr's
      reverse-dependency check into every later release plan (plan section 5.3).

- [ ] **The legend's labels in a narrow drawing** (READY, Effort S-M, a guess; found S53) -- `drawPedigreeDiagram()`'s
      legend is 0.28 of the drawing's width, 140 px in a 500 px drawing (an RStudio viewer pane is about that),
      and there G2's row "Affected status unknown" runs 9 px past its canvas (measured in headless Chrome, the
      widget's width set before `saveWidget()`, the gaps plan's dragon 36), so its end is cut off; at the saved
      widget's 960 px it fits (269 px). A label wider than the widest row shrinks the whole legend instead. Choose
      by picker: a wider legend, shorter words, or a line break; measure each at 500 and 700 px.
      (S69, G16a: `savePedigreeDiagram()` records the legend as the widget draws it, so a file made at a narrow
      page shows the same cut-off; its 7 x 7 in page, 672 px, was compared with the live widget at 0.8% of the legend's
      ink differing, and the cut-off was not looked for. This item is unchanged.)

- [ ] **The drawing vignette shows a measured trait drawn by a cut-off** (READY, Effort S, documentation; G12,
      R131-R132) -- `vignettes/drawing.Rmd`'s "Conditions" (`:181`) says how true-or-false columns are drawn but not
      `conditionThresholds`; a paragraph and one drawing (such as `c(affected_glucose = ">= 126")`), with a hidden
      check of the legend's label and the fills, as that section's other checks do. Mark asked in S52 whether the
      tutorials say how conditions are drawn.

- [ ] **A twins table with no rows stops the layout, and an empty cell gets R's own words** (READY, Effort S; found
      S76, G17c; copied code, the same in nprcgenekeepr at `3e06730c5`) -- `makePedigreeMatingLayout(ped,
      twinRelations = <a data frame with id1, id2 and code and no rows>)` stops in `.buildTwinConnectorEdges()`
      (`R/makePedigreeDiagramData.R`, "arguments imply differing number of rows: 0, 1"), though
      `checkTwinRelations()` passes such a table; and `checkTwinRelations()` on a table with an empty `id2` or `code`
      stops with "missing value where TRUE/FALSE needed" (`docs/planning/pedigree-app-plan.md` section 13.2). The app
      guards both (it passes no table when no pair is drawn, and names an empty cell itself), so this reaches only a
      script. A fix changes two copied functions: the drift rule (plan section 5) needs the same change in
      nprcgenekeepr or a `DIVERGENCE.md` row each; a test of each first.

- [ ] **`savePedigreeDiagram()` takes a `CHROMOTE_CHROME` that names no file for a Chrome found** (READY, Effort S;
      found S77, G17d; pedkindraw's own code) -- `chromote::find_chrome()` (chromote 0.5.1) returns
      `CHROMOTE_CHROME` as it is, without looking for the file, so `savePedigreeDiagram()`'s check
      (`R/savePedigreeDiagram.R:113`, `is.null(find_chrome())`) passes a path with nothing there and the save
      fails later inside chromote, in chromote's words (`docs/planning/pedigree-app-plan.md` section 14.3). The
      app's `.appPictureProblem()` (`R/pedigreeApp.R`) already asks that the path be a file or a command on the
      path. A fix: the same test in `savePedigreeDiagram()`, its message unchanged; RED first (mockery's stub of
      `chromote::find_chrome` returning a path with no file, as `test_pedigreeAppSave.R` does).

- [ ] **Saving a drawing with no animals waits out the time limit, then says it did not finish** (READY, Effort S, a
      guess; found S105; pedkindraw's own code, a shipped file) -- a pedigree whose animals all have no parents,
      mates or offspring gives a layout of 0 nodes and 0 edges (`makePedigreeMatingLayout()` leaves them out, with
      its message), and `savePedigreeDiagram()` of its drawing waits the whole limit, then stops with "did not finish
      drawing within 60 seconds" (measured S105 alone, the limit set to 10: 10.3 s for an SVG and for a PNG; three
      unrelated animals). The wait (`.waitUntilDrawn()`, `R/savePedigreeDiagram.R`) needs both canvases drawn,
      which an empty network apparently never does (not traced). A fix, by Mark's pick: stop at once with a message
      that there is nothing to draw, or save an empty page; RED first. nprcgenekeepr has no such function.

- [ ] **A converted Pedixplorer object's `avail` is not drawn as genotyped** (NEEDS DECISION, Effort S; found S54, G13,
      R134) -- `asPedFrame()` returns Pedixplorer's `avail` under that name (`R/asPedFrame.R:315`), and
      `makePedigreeMatingLayout()` reads only `genotyped` (Mark's pick over `avail`, which would change 10 of
      samplePed's 50 compared results), so a converted object's genotyped animals are drawn unmarked until the user
      renames the column. Choose by picker: `asPedFrame()` also writes `genotyped` from `avail`, or says so in its
      help and the drawing vignette, or nothing. Also measured: text "1" and "0" (a CSV read with every column as
      text) stops, as R134 says; numbers 1 and 0 read.

- [ ] **Long names at the drawing's edges are cut at the default text size** (NEEDS DECISION, Effort S; found S61,
      G14, R140) -- vis.js's fit leaves out a label's overhang past its symbol (the gaps plan's dragons 57 and 63),
      and at `textSize = 1` nothing keeps room for it: measured S61 in headless Chrome at 500 px, a sibship's
      15-character names (`maxNameChars`' default) at both edges were cut by 4.1 and 6.3 px in both edge styles
      (3-letter names had 26-30 px to spare). `.textSizeRoom()` (`R/textSize.R`) keeps labels inside only above
      14 px (the same names at 1.4: 16.8 and 16.3 px inside), so that every drawing at 1 stays as before. Choose
      by picker: the same points at 14 px when a label reaches past its symbol (count first the comparison cases
      with names, whose drawings would change), or say so in the help, or nothing.

- [ ] **A colony's ids are under a point high on the page that holds it** (NEEDS DECISION, Effort M-L, a guess; found
      S72, G16c, picture plan section 15.1, dragon 41) -- the 375 animals' every id is written as text, but an id is 0.75
      pt high on 14 x 7 inches, 0.45 on letter portrait and 2.8 px in a 300 dpi PNG: the files are to zoom in on, not to
      print. Choose by picker: say so in the help (done in the vignette and NEWS), or a way to split a large drawing across
      pages or tiles at a readable size (a design of its own, not G16), or a larger default page for a large pedigree, or
      nothing.

- [ ] **Correct pedkindraw's `smallPed` fixture after nprcgenekeepr corrects its dataset** (READY since nprcgenekeepr's
      S1189 finished N1, R99: its `0e2bc137e` corrects `smallPed`'s generations, found at S44's Orient; Effort S) --
      `tests/testthat/fixtures/smallPed.rds` stores the same wrong generations as nprcgenekeepr's
      `smallPed` (8 of 17 differ from `findGeneration()`, measured S41); S35 made the one test that used them compute
      `gen` instead. Replace the fixture from nprcgenekeepr's corrected dataset (R21's provenance) and run the suite.

- [ ] **`makePedigreeDiagramData()` returns two nodes with one id for a repeated id** (DECISION NEEDED, Effort S;
      found S89) -- `makePedigreeDiagramData(data.frame(id = c("A", "A"), sire = NA, dam = NA, sex = "M", gen =
      0L))` returns 2 nodes, both `A`; what visNetwork then draws was not measured. R163 made
      `makePedigreeMatingLayout()` stop on a repeated id, naming it; the same stop here would change copied code (a
      `DIVERGENCE.md` row). It draws a parent with no row: S89's three typed cases each drew every animal.

## nprcgenekeepr sessions (Mark starts them there; R8, R98-R101)

*Not pedkindraw sessions: listed so they are not lost. Each runs under nprcgenekeepr's own protocol and checks;
`docs/planning/gaps-and-shared-code-plan.md` section 5.2 gives the work, DONE and order.*

- [ ] **Tell nprcgenekeepr: its layout stops on a parent id with no row, and on a repeated id** (READY, Effort
      S-M, a guess; R163; found S88, repaired here S89) -- nprcgenekeepr's `makePedigreeMatingLayout()` (at
      `3e06730c5`) stops with R's or an internal check's message when an animal's only recorded parent has no row:
      `data.frame(id = "A", sire = "X", dam = NA, sex = "F", gen = 1L)` alone (`.orderRootSubtrees()`'s check);
      such an animal mated to a drawn one (`.penaltyMatrix()`, "NAs are not allowed in subscripted assignments");
      or beside others (`.addRectilinearWaypoints()`, "subscript out of bounds"): 676 of 1,181 random pedigrees
      with a parent that has no row. A repeated id gives "node stack overflow". pedkindraw's repair, `22fa0a4` and
      REFACTOR `89f39e7` (the `DIVERGENCE.md` rows of `makePedigreeMatingLayout()`, `.buildMatingUnitForest()` and
      `.positionMatingUnitForest()`): no line from a parent with no row, every animal with no line in a root, a
      repeated id stopped. A session there ports it (Learning 16's patch) or leaves it to the switch (R98).

- [ ] **N3: nprcgenekeepr imports pedkindraw** (READY, an nprcgenekeepr session Mark starts: CRAN accepted pedkindraw
      2026-12-23; Effort M, 2 sessions, a guess; R98, R100) -- `Imports: pedkindraw`; the 22 shared exports re-exported; its 82 copied definitions and 43 copied
      test files deleted (its 7 internals and `addIdRecords()` kept); NEWS for its users. Then pedkindraw's P1.

## Waiting on Mark

- [ ] **The dashboard does not see `methodology/BACKLOG.md`** (DECISION NEEDED, Effort S) -- the synced
      `methodology/methodology_dashboard.py` (v2.23.0) looks for `BACKLOG.md` only at the root, `docs/` and
      `docs/planning/` (`_BACKLOG_LOCATIONS`, and `BACKLOG.md` is not among the names it moves into `methodology/`),
      so its compliance table shows Backlog ✗ although this file exists (S6). The runner reads it here ("look beside
      this runner"), so Phase 0 is not affected. Synced files are not edited here: report it to the methodology
      repository (outward-facing, Mark's call), or leave it.

- [ ] **Whether pedkindraw copies nprcgenekeepr's colony overview** (DECISION NEEDED -- later, Effort L, a guess) --
      nprcgenekeepr is building a colony overview (its issue #138;
      `nprcgenekeepr:docs/planning/colony-overview-design.md`, ruling D8: "Whether pedkindraw copies it later is
      Mark's call"; scoping
      `nprcgenekeepr:docs/planning/colony-overview-scoping.md:117-118`). Not in the plan or the contract; it would
      need a ruling and a plan change first.

- [ ] **The app's features left for later** (DECISION NEEDED -- later, after G17; Effort S-M each, a guess; R148,
      S73) -- Mark's scope pick for G17 built 16 of the 21 things Pedixplorer's app and nprcgenekeepr's Pedigree
      Browser do (`docs/planning/pedigree-app-plan.md` section 2.3) and left five: **F2** open an Excel file (`readxl`
      in Suggests, 14 packages to whoever installs it, what R13 kept out); **F10** choose the colours (shiny has no
      colour input; `colourpicker` not measured); **F14** add matings with no offspring (`matings`, G15; a third file,
      or a code in the twins file as Pedixplorer's "Spouse"); **F20** a colony too large to draw shown as its
      maternal lines (the item above: copy nprcgenekeepr's colony overview first); **F21** the symbol, text and
      spacing sizes and the line width (G14's arguments); and (R152, S77) **a page size for the saved pictures**
      (width, height and dpi boxes beside the SVG, PDF and PNG buttons; G17d saves at `savePedigreeDiagram()`'s own
      page, 10 inches wide, where the 375-animal sample's ids are 0.5 pt high, `docs/planning/pedigree-app-plan.md`
      section 14.5). Each needs a ruling, then a session of its own.

- [ ] **An animal with two or more mates drawn once, between them, as kinship2 draws it** (DECISION NEEDED,
      Effort M-L, a guess; found S65, G15a) -- pedkindraw draws a founder sire with two dams at each mating,
      the second time as a repeat node with a dashed arc (`[A B A' G]`, measured S65, both matings with
      offspring), where kinship2 draws him once, `B A G`; the anchor rule (D2, the partner with fewer matings
      anchors) of the copied `.buildMatingUnitForest()` (`R/makePedigreeDiagramData.R:655`). Mark's G15a pick
      kept that rule for matings with no offspring and sent this here. Changing it changes today's drawings, so
      the fidelity results with nprcgenekeepr (600 of 600) and the `DIVERGENCE.md` rows; it needs a ruling and
      a plan with pictures first.

- [ ] **Upload 1.0.1 to CRAN** (DECISION NEEDED, from 2027-01-07; prepared S121, R185) -- 1.0.0 on CRAN can write
      a blank or partly drawn `.pdf` or `.png` with no error. `master` is at 1.0.1 with NEWS and `cran-comments.md`;
      the local check read 1 NOTE (days since last update). **Left:** read CRAN's check page for 1.0.0 (item below);
      rebuild the tarball from the commit to be uploaded; GitHub Actions, win-builder (three) and R-hub on it
      (`docs/planning/cran-submission-runbook.md` names the 1.0.0 file: change the name); fill `cran-comments.md`'s
      TO RUN lines; Mark uploads; after acceptance tag `v1.0.1`, the GitHub release, `1.0.1.9000` and NEWS's
      development heading (as 17q). Until then any package change on `master` ships in 1.0.1, so it needs a NEWS line
      under that heading. The website says 1.0.1 while CRAN gives 1.0.0.

## Ready, small

- [ ] **Can the primate centres' public test data be used here?** (READY, Effort M, a guess; **Mark's pick for the
      next session**, sent during S121: "see if we can use these test data sets") -- SNPRC, ONPRC and WNPRC keep
      small test data sets in public repositories: <https://github.com/labkey/snprcEHRModules>,
      <https://github.com/LabKey/onprcEHRModules>, <https://github.com/LabKey/wnprc-modules> (Mark's description;
      not yet opened). To find out: which files hold pedigree data (id, sire, dam, sex, birth, death), each
      repository's and file's licence and whether it allows a copy in a CRAN package, whether the ids are made up or
      real animals', what pedkindraw's checker and drawing do with them, and what they would add beside the data
      already in `inst/extdata` and the fixtures.

- [ ] **The drift tool does not watch copied constants** (READY, Effort S) -- `tools/compareWithNprcgenekeepr.R`
      compares only functions assigned at the top level, so `R/sexCodes.R` (a named character vector, R25) is
      copied but unwatched: it reports "21 copied functions in 21 files" with 22 copied files (S7). The results
      tool still refuses a clone whose `R/sexCodes.R` changed, and its `sexCodes` case compares the value, but only
      at the copy's commit. S8: Phase 7 added a second, `mzTwinIdsAbsentMessage` (in `R/mzTwinGroups.R`, beside a
      function), and the drift tool now reports "24 copied functions in 24 files" with 25 copied files; the results
      tool's `mzTwinIdsAbsentMessage` case compares its value. Fix: compare every top-level assignment, not only
      functions, or list the constants by name.

- [ ] **Point the context-budget tool at `methodology/`** (READY, Effort S) -- R18: a session of its own.
      `methodology/.context-budget.json` names `SESSION_NOTES.md` at the root, but this repository keeps it in
      `methodology/`, so `python3 methodology/context_budget.py --status` reports it "file does not exist" and the
      budget is UNMEASURED (S6). Its `LEARNINGS.md` entry names a file this project does not keep (learnings are in
      `CLAUDE.md`; the seed's own note says to delete the entry then). S18: `5631f2e` (run from the methodology repository, its S444)
      gave the notes row and the two synced rows their `methodology/` paths, so they read `ok`; left here: the
      `LEARNINGS.md` row, and `CLAUDE.md`, over its 28,000 B ceiling (29,371 B at S18's Orient, 30,063 B after
      S18's Learning 21; `context_budget.py --check` exits 2): move, archive or delete rows as the tool lists, or
      raise the ceiling only by plan-mode approval.

- [ ] **Move `renv.lock` to Bioconductor 3.24** (READY, Effort S-M, a guess; Mark's pick at S99, "Stand-in test;
      keep lock (Recommended)", made it an item of its own; S100's orient pick ran 17n first, on the lock's 3.23 with
      3.24 checked beside it in a scratch library (17n's DONE paragraph); `renv.lock` is not in the tarball
      (`.Rbuildignore:4`), so the move changes no package file, but it changes every local run after the freeze,
      so it waits for Mark's word) -- the lock names
      Bioconductor 3.23 (BiocGenerics 0.58.1, BiocVersion 3.23.1, Pedixplorer 1.8.0, S4Vectors 0.50.3), so every
      local run reads a release CRAN's machines no longer install (dragon 43); 3.24 is the release for R 4.6.2.
      Pedixplorer 1.10.0 imports the same packages as 1.8.0, so the move is those 4 packages and no CRAN package
      (S99). Measured on 3.24 in a scratch library after S99's fix: the 29 test files naming Pedixplorer 367 tests,
      0 failed, 0 errors; `R CMD build` and `check --as-cran` Status 1 NOTE (R16's), CRAN-mode `PASS 2697`. Not
      measured: renv's steps for changing the Bioconductor release (`renv/settings.json` has
      `bioconductor.version: null`; Learning 3's traps: set the dated CRAN repository first, install each package by
      name with `rebuild = TRUE`, snapshot with `dev = TRUE`, then the `renv-lock-no-latest-repository` gate). S99's
      stand-in test (`tests/testthat/test_asPedFrameS4Vectors.R`) keeps working on either release.

- [ ] **The Windows CI job warns that `install-dependencies` is for Linux only** (READY, Effort S; found S11; moved
      here S95 from the CI-notices item, done) -- `browser-actions/setup-chrome@v2`'s `install-dependencies: true`
      (`.github/workflows/R-CMD-check.yaml:78`) is a Linux option, so the Windows job notes it (run 45760561429, S95).
      Harmless; `install-dependencies: ${{ runner.os == 'Linux' }}` would silence it. nprcgenekeepr's workflow has
      the same line.

- [ ] **A Chrome at a PDF or PNG save's second start hangs now and then on CI** (READY: the diagnostic, by Mark's
      pick; Effort M, a guess; found S89, S91, S92; S93 R166) -- every start failure CI has shown since S71 is at
      `.renderPicture()`'s start (`.startChrome()` with LCD text off, `R/savePedigreeDiagram.R:301`), 27 of the 109
      starts a trace of the tests counts: S89 (`:458`) and S92 (`:426`) Ubuntu release, "port not open after 10
      seconds"; S91 macOS, port open, `/json/version` unanswered for 60 s; S93 Ubuntu release twice on the REFACTOR
      push (run 45737321097, attempts 1 and 2, `:366` and `:653`), "port not open after **60** seconds", each leaving
      an `org.chromium.Chromium.*` folder (a detritus NOTE). `:653` stubs the recording, so no browser had just
      closed. 4 of the 5 on Ubuntu with R release, 0 on oldrel-1 (the same Chrome for Testing 158.0.8127.88).
      S97: the first on oldrel-1 (run 45921649070, job 140253524596, attempt 1): `test_savePedigreeDiagram.R:381`,
      a PDF save at `width = 7`, "port not open after 60 seconds" at `.renderPicture()`'s start (`:310`), an
      `org.chromium.Chromium.*` folder left (Chrome for Testing 158.0.8127.88); so 5 of 6 on Ubuntu, 1 on oldrel-1.
      S98: **the first at a save's first start**, the recording's (run 45930893462, job 140283002437, Ubuntu release,
      attempt 1): `test_savePedigreeDiagram.R:575`, `.recordDiagramSvg()` (`R/savePedigreeDiagram.R:137`) to
      `.startChrome()` (`:185`, `chromote::Chrome$new()` at `:381`), "port not open after 60 seconds", a folder left
      (the same Chrome); so 6 of 7 at `.renderPicture()`'s start, 1 at the recording's, and the title's "second
      start" no longer covers every case.
      S107: the second at the recording's start (run 46218390539, job 141207535620, Ubuntu release, attempt 1):
      `test_savePedigreeDiagram.R:207`, `.recordDiagramSvg()` (`R/savePedigreeDiagram.R:138`) to `.startChrome()`
      (`:186`, `chromote::Chrome$new()` at `:382`), "port not open after 60 seconds", a folder left
      (`org.chromium.Chromium.zOcUEx`); Status OK at its rerun (job 141213559201); so 6 of 8 at
      `.renderPicture()`'s start, 2 at the recording's.
      S108: perhaps the first on this Mac, not counted above: in 17n's A/B timing one warm-up
      (`tools/timing/drawOne.R pkd_svg rhesus375`, HEAD's build, an SVG save, so the recording's start) ran 63 s and
      printed no TIMING line, at load about 7; its output was not kept and no `org.chromium.Chromium.*` folder was
      left, so the cause is unread; the other 139 of its 140 timed runs, 83 of them saves, each printed theirs.
      S120 (2026-12-23): the third at the recording's start, on this Mac, in a full suite:
      `test_savePedigreeDiagram.R:207`, "port not open after 60 seconds" (15-minute load average about 14); the
      next full run passed. The same day, CI run 51520317521's oldrel-1 job (attempt 1) failed `:788`: 3 Chrome
      starts counted where 2 were expected (a retried start is one reading, not shown); its rerun passed.
      S93 added a 60 s start wait (R166): an 11-s-slow stand-in passes, a hung Chrome does not. **Next (Mark's
      pick):** a diagnostic push, as S91's for the Windows hang (`89e28f1`; dragon 35): on the runners, many starts
      of each kind (with and without `--disable-lcd-text`, right after a close and alone), on release and oldrel-1,
      counting hangs and keeping each hung Chrome's stderr (chromote writes it to a temp file); then one fix by
      Mark's pick: one browser per save, a retry of a hung start, or the arguments the count points to.

- [ ] **The test comparing a saved SVG with the live widget fails now and then** (DECISION NEEDED, Effort S, a
      guess; found S95, S96, S106; its own item since S120, which fixed the blank PDF it was filed under) --
      not S120's defect: the comparison photographs with `$go_to()`, which waits for the load. Picture plan
      dragon 16. S95, a second
      Windows-only picture fault, at the SVG's comparison: run 45760561429's Windows job (attempt 1) failed
      `test_savePedigreeDiagram.R:184`, 45.4% of the `matesNoOffspring` legend's ink differing between the saved SVG
      and the live widget (bound 0.5%; the other 13 shapes and the feature pedigree within it); the rerun passed
      (PASS 17044). Not shown whether the SVG or the live widget's photograph was the one drawn short. S96, the
      same comparison on Ubuntu release: run 45888606992's attempt 1 failed `:184` with the feature pedigree's
      legend 50.2% differing (bound 1.0%), its rerun passed (PASS 17045); and S96's second local full run had 1
      error in the same test at load average 9-10 (the file alone 235 of 235; its message not kept). So it is not
      Windows-only. S106, locally on macOS: GREEN's first full run (1,343 s; load average 54-66, the 15- and 5-minute
      averages as it ended, from work outside the session) failed the comparison (now `:217`) with the feature
      pedigree's legend 53.4% differing (bound 1.0%); the file alone then failed 1 of 240 once (which expectation
      not kept) and passed once; the next full run (691 s, load falling from 18) passed. A vignette-only change,
      which neither the file nor its helper reads.

- [ ] **The app's click test times out on macOS now and then** (DECISION NEEDED, Effort S, a guess; found S88,
      S93) -- `test_pedigreeAppBrowser.R:103` ("a click on a repeat or an animal makes it the focal animal"):
      `.appWaitFor()` waited 60 s for the focal box to read `g1`, on macOS only: run 45519040454 (S88) and both
      attempts of run 45737321097 (S93), attempt 1 of run 45946860858 (S99, job 140333435751; Status OK at its
      rerun, `PASS 17099`), and attempt 1 of run 46043167677 (S100, job 140655739961, 17n's push; Status OK at its
      rerun, `PASS 17099`): two pushes in a row. The browser had started; the click did not take. Not read further.
      S105: attempt 1 of run 46184940902 (job 141102631231), now at `test_pedigreeAppBrowser.R:91`, waiting for
      `s1` (the file's lines moved since); Status OK at its rerun (job 141108686541, `PASS 17126`).
      S107: attempts 1 and 2 of run 46218390539 (jobs 141207535719, 141213559358), at `:103`, waiting for `g1`;
      Status OK at attempt 3 (job 141234016366, `PASS 17149`), by Mark's pick of a third run. It was the first CI
      run with S107's Chrome guard (`test_drawPedigreeDiagramMoves.R`), which runs before this file in the same
      shared browser; here the click test passed in all 3 of S107's full suites, each with the guard before it.

- [ ] **The 11-second-start PNG test finds a process left after its save, now and then** (READY: the diagnosis,
      Effort S-M, a guess; found S105) -- `test_savePedigreeDiagram.R`'s "a Chrome that takes 11 seconds to open
      its port is waited for: the picture's browser" (its last check, `setdiff(.saveRunningChildren(), before)`)
      read one process still running after the save in 3 of 17 runs of the file on macOS 27.2, Chrome 158: 3 of 8
      from the working tree (2 before S105's GREEN 1, 1 after), 0 of 8 on `git archive` copies (4 at `bf26fa6`, 4
      with S105's RED tests), 0 of 3 with the check instrumented to name the process, 0 of 4 full suites. Not the
      start hang above (the save finished). Next: the check's names printed on CI too, or a short wait before
      reading, then a picker; the process is not yet named.

- [ ] **Measure a browser close that waits for Chrome's answer** (READY, Effort S; found S105, Mark's pick "Record
      it, no fix") -- websocketpp prints "[warning] got non-close frame while closing" when Chrome's answer to
      chromote's "Browser.close" arrives while the connection closes: 6 and 10 of 8 and 20 closes before S105's
      fix, 7 and 17 after (the fix sends the command a little sooner before the close; a guess); 63 lines in a full
      suite. C++ writes it to the process's error output, outside R (R captured 0 of 40), so no test sees it; it
      shows in a terminal and in check logs, and was not reported from RStudio. If wanted: measure a
      `.closeChrome()` that sends "Browser.close" and waits for the answer (a short `timeout_`) before
      `chrome$close()`, counting the line, the time and the processes left, then a picker.

- [ ] **Tell nprcgenekeepr: its help says a re-routed marked mate line falls back** (READY, Effort S; found S96,
      checked S97) -- nprcgenekeepr's `?makePedigreeMatingLayout` (`R/makePedigreeDiagramData.R:1622` at
      `3e06730c5`) says a marked mate edge replaced by a right-angle projection "currently falls back to the generic
      routing color and width", and its comment at `:2339` says the same; its own code keeps them (its S563 fix),
      and its issues #143 and #144 left no drawing that re-routes one (R162). pedkindraw corrected its copy's help
      and comments in S97 (R169; the copy's header lists it; help text is not drift). For an nprcgenekeepr session.

- [ ] **Tell nprcgenekeepr: its layout breaks a founder couples' tie by id** (READY, Effort S; found S103, fixed
      here S104, R176) -- nprcgenekeepr's `.positionMatingUnitForest()` at `3e06730c5`
      (`R/makePedigreeDiagramData.R:1031`, `sweepMinSepBackstop()`'s `order(tier1X[rowIds], rowIds, method =
      "radix")`) puts two animals the S666 centring step leaves at one x in id order, which can draw a founder couple
      on the far side of another from its offspring, the lines crossing, and override an order hint (pedkindraw's
      hand test, ED5PDV's drawing). pedkindraw's copy keeps the order the row had before the step (`DIVERGENCE.md`,
      the `.positionMatingUnitForest()` row; `tests/testthat/test_layoutTieOrder.R`), and its fidelity tool compares
      a run with nprcgenekeepr's rule put back. For an nprcgenekeepr session (R98: at the switch it takes the copy's).

- [ ] **Tell nprcgenekeepr: its tests' close of the shared browser can print an unhandled promise error** (READY,
      Effort S; found S103, fixed here S105, R177) -- nprcgenekeepr's `tests/testthat/helper-live-render-positions.R:126`
      at `3e06730c5`, `withr::defer(chromeParent$close(), envir = testthat::teardown_env())`: chromote 0.5.1's close
      leaves a timer when Chrome's answer is lost, and once R's event loop runs (RStudio's console after Test
      Package) it prints "Unhandled promise error: Chromote: timed out waiting for response to command
      Browser.close". pedkindraw's copy closes through `.closeChrome()`, which sets `default_timeout` to `Inf` first
      (its header's Changes line). nprcgenekeepr has no `.closeChrome()`, and its
      `test_helper_live_render_positions_teardown.R` reads the helper's teardown, so its fix is its own. For an
      nprcgenekeepr session.

- [ ] **Report a vacuous test to nprcgenekeepr** (READY, Effort S) -- the first expectation of
      `test_findPedigreeNumber.R` checks the ids containing "1", and the Lacy pedigree's ids are letters, so it
      checks nothing (0 ids match; found S3, rechecked S6). pedkindraw copied the file unchanged
      (`tests/testthat/test_findPedigreeNumber.R:26`). For an nprcgenekeepr session: a fix there is then mirrored
      here or recorded in `DIVERGENCE.md` (plan section 5).

- [ ] **Tell nprcgenekeepr's edition-3 conversion about the copies' changes** (READY, Effort S) -- plan R29:
      nprcgenekeepr will move its tests to testthat edition 3 (its `DESCRIPTION` names none today). Its
      `tests/testthat/test_kinshipHasBothParentsHelp.R:159-162` will then leak a warning, as pedkindraw's copy did:
      `hasBothParents()` warns twice for 3 IDs and one `expect_warning()` catches one. pedkindraw's copy expects both
      with two `expect_warning()` calls (`tests/testthat/test_kinshipHasBothParentsHelp.R`, the last test); the
      conversion can use the same lines so the copies match again. S9: five more, the only lines in nprcgenekeepr's
      tests that save `expect_message()`'s value (`tests/testthat/test_makePedigreeMatingLayout.R:1622`, `:1644`,
      `:1662`, `:1678`, `:1950` at `baef1e12c`; edition 3 returns the message); pedkindraw's copy assigns inside
      (gate `tests-no-saved-expect-condition`). And R33: that file's tests at `:2074` and `:2365` let a collision
      warning through, which pedkindraw's copy handles. S95: `tests/testthat/test_isAddedRecord.R`'s three tests that
      use mockery have no `skip_if_not_installed("mockery")`, so off CRAN without mockery they error (testthat skips
      a missing package only on CRAN); pedkindraw's copy guards them (S95, R167). For an nprcgenekeepr session, like
      the item above.

- [ ] **Trace kinship2's and Pedixplorer's label counts in `tools/gapCases.R`'s `largeIds`** (READY, Effort S; found S72)
      -- the picture plan's G16c line and section 2 quote kinship2's 517 and Pedixplorer's 472 labels at `cex` 0.5; the
      case, run in S72 on the rhesus pedigree without its twins table, prints 520 (375 distinct) and 473 (357). Find which
      input or version gives each, and correct the plan's figure or the case.

- [ ] **Bring the gaps plan's stale cells up to date** (READY, Effort S, documentation only; Mark's request, S87) --
      `docs/planning/gaps-and-shared-code-plan.md` section 5.1's table still reads as if G15-G17 were open, though
      each is DONE (that plan's own status block, the cran plan's status block and section 6's Done notes; close-out
      commits `2066715` S67, `fc73f5b` S72, `4f93a52` S77): the G15 row's sessions cell (`:388`) ends at "(S64 the
      plan)", with no G15a-c (S65-S67); the G16 row's (`:389`) names "S69 G16a DONE, S71 G16b DONE" but not G16a's CI
      repair (S70) or G16c (S72); the G17 row's (`:390`) ends at "(S73 the plan)", with no G17a-d (S74-S77). And the
      status block (`:15`) says "G14 under way (...), so G14 DONE". Record each as the G13 row does ("DONE in 6 (S54
      the first, ...)"), each with its phase "DONE" in its row; find each cell by its words, since edits move lines
      (Learning 7). No package file changes.

## Later

- [ ] **The CI guard test cannot see R-hub's install step** (READY, Effort S; found S101, R173,
      the CRAN plan's dragon 46) -- `tests/testthat/test_ciWorkflows.R`'s `.jobsStartingRenv()` looks for
      `r-lib/actions/setup-r-dependencies` in a workflow's text, and `.github/workflows/rhub.yaml` (S101) reaches
      that action only inside `r-hub/actions/setup-deps`, so the guard flags 0 of its jobs (measured S101 on R-hub's
      published file, whose jobs run that action in the checked-out folder, where `.Rprofile` starts renv; read from
      R-hub's actions, not run). S101 turned renv off in both of its check jobs by hand. Extend the guard,
      test-first, to every action known to call r-lib's (R-hub's `setup-deps` at least). After 17q: `tests/` is in
      the tarball, so a change before then reopens 17n.

- [ ] **Read CRAN's check page for 1.0.0** (READY from about 2026-12-28, Effort S; 17q's last step, S116) --
      <https://cran.r-project.org/web/checks/check_results_pedkindraw.html>: every flavor and the additional checks,
      noSuggests among them; record it in the CRAN plan's 17q. On 2026-12-23 it showed 2 flavors, both OK. Check
      that the README's DOI link resolves too (404 that day, at S117 too; **200 on 2026-12-23, S119**); so take the DOI
      allowance out of `CLAUDE.md`'s "Full package check" row (plan R184), which can be done now. A problem found there is a new item; CRAN takes no
      submissions until 2027-01-07.
- [ ] **A test-coverage badge (Codecov)** (READY, Effort S-M, a guess; Mark's pick at S116, "Backlog both") --
      nprcgenekeepr's README shows one. It needs a `test-coverage.yaml` workflow that uploads covr's results and a
      `CODECOV_TOKEN` secret Mark sets; covr took about 13 min here (S101). The badge then goes in `README.Rmd` and its
      test (`tests/testthat/test_releaseTextDocs.R`, "the README shows the eight badges").
- [ ] **A REUSE badge** (READY, Effort S-M, a guess; Mark's pick at S116, "Backlog both") -- nprcgenekeepr has
      `LICENSES/` and `REUSE.toml`; pedkindraw has neither. Set both up, keep them out of the tarball as CRAN requires
      (`.Rbuildignore`), then add the badge to `README.Rmd` and its test (`tests/testthat/test_releaseTextDocs.R`).

- [ ] **`findPedigreeNumber()`'s speed** (READY, Effort M) -- 12.9 s for 100,000 animals, close to the square of the
      size (contract section 7); new work after the copy (contract section 10 item 5). A faster version here is a
      divergence from nprcgenekeepr: a `DIVERGENCE.md` row marked "at the switch" (R98, R101). S82's record
      (`tools/timing/results/timing.csv`, case `pkd_fam`): 12.4 s at 100,000 and 1.26 s at 30,000, where kinship2's
      `makefamid()` takes 0.609 s and 0.150 s and Pedixplorer's `make_famid()` 0.644 s and 0.139 s. S114's pedtools
      study: 15.2 s at 100,000 against pedtools' `connectedComponents()` 3.66 s
      (`docs/research/pedkindraw-pedtools-comparison-2026-12.md` section 5.1). How pedtools does it (S115's opinion,
      `docs/research/pedkindraw-pedtools-cross-benefits-2026-12.md` idea K1): parents matched to row numbers once
      (pedtools 2.12.0 `R/ped.R:125`), then TRUE/FALSE vectors spread through them (`R/ped_connected.R:36`). Write it
      fresh from that description: pedtools is GPL-3, pedkindraw MIT.

- [ ] **`kinship()`'s time moves between measurements on this Mac** (READY, Effort S-M, a guess; found S114) -- the
      dense kinship of synthetic_10000 (with `findGeneration()`, pedkindraw installed from the CRAN tarball, a fresh
      process per run, each started at half the CPU idle or more) took 2.75 s in the speed vignette's record
      (2026-11-23, median of 3), 4.55 s in S114's pedtools study (16:29, 79-86% idle) and 3.43-3.59 s in 3 runs
      just after (17:31-17:34, 64-70% idle); at 30,000, 28.1 s against the study's 46.9 s. The code is the same at
      `7f13d98` and `6dfe0c6`, and so is the heap peak (1,131.8 MiB; 9,926 MiB at 30,000). ribd's kinship of 10,000
      read 2.05-2.46 s that day. Measure what moves it (for example many runs across a day, with the user and system
      seconds `/usr/bin/time -l` reports beside the elapsed) before the vignette's kinship figures or the
      comparison's ratio (ribd 2.2 times as fast) are quoted again: section 5.4 of that document. The vignette is a
      shipped file (frozen until CRAN answers, R172). After this: S115's idea K2, ribd's
      generation-at-a-time fill in blocks of rows (`docs/research/pedkindraw-pedtools-cross-benefits-2026-12.md`
      section 3.1).

- [ ] **`findGeneration(alignMates = TRUE)`'s speed** (DECISION NEEDED: before or after the release; Effort M, a
      guess; found S78) -- one call took 56.5 s and 54.8 s at 10,000 animals and passed 60 s at 100,000, where
      `findGeneration()` without it takes 0.009 s at 10,000 (the November study) and kinship2's `kindepth(align = TRUE)`
      7.7-7.9 s (Pedixplorer's `kindepth(align_parents = TRUE)` passed 60 s): `docs/planning/pedkindraw-timing-plan.md`
      section 3.4, single calls by `docs/planning/timing-plan-prototype/s78ProbePedkindraw.R`, not the timing method.
      `alignMates` is pedkindraw's own (G8, R123-R124; nprcgenekeepr has none), so no drift row; the drawing does not
      use it. 17h2 measures it by the method; decide with those figures. S82's record (`timing.csv`, the median of 3
      runs): pedkindraw 0.295 s at 1,000, 2.36 s at 3,000, 60.6 s at 10,000; kinship2 0.038, 0.818, 8.19 s;
      Pedixplorer 0.304, 3.97, 67.0 s; all three over 120 s at 30,000.

- [ ] **Install poppler in CI so the PDF word tests run there** (READY, Effort S; found S71, picture plan section 14.7)
      -- GitHub's Ubuntu and macOS runners have no `pdftotext` (S71's push: Ubuntu `SKIP 4 PASS 16268`, macOS `SKIP 2
      PASS 16279`, against this Mac's `SKIP 0 PASS 16283`) and Windows has Git's, which cannot read the PDF (now skipped), so
      the two tests that read a PDF's words, the guard against a PDF printed without its shapes and ids, run only on this
      Mac and in the Linux box. Add `poppler-utils` (Ubuntu) and `poppler` (macOS) to `.github/workflows/R-CMD-check.yaml`.
      S72 settled the other way (R147, picture plan section 15): `pdftools` counts the colony's 545 id words and 375
      distinct but reads whole-number boxes, so it cannot check overlap and does not replace `pdftotext`; the colony's
      SVG test (ids and overlap read in Chrome) runs on every job, and the colony's PDF test, the third that reads a PDF's
      words, again runs only where `pdftotext` reads a PDF.

- [ ] **Tell nprcgenekeepr its timing rows' `started` is each run's end** (READY, Effort S; found S80, fixed here
      S81, R156) -- its `tools/pedigreeComparison/runTiming.R`'s `runOnce()` makes each run's row after
      `runLimited()` returns, so `timingRuns.csv`'s `started` is the run's end (at `3e06730c5`); pedkindraw's copy now
      writes the time `runLimited()` launched the child (`tools/timing/timingHarness.R`, `launched`; timing plan dragon
      24). For an nprcgenekeepr session (R8), like `:270` and `:276`. S112: nprcgenekeepr's S1195 (`a0b240a2a`,
      `2c957ebb7`, 2026-12-04) fixed its version script from its own backlog item and left `runTiming.R` and
      `runDrawingTiming.R` frozen ("pedkindraw's copies carry the fix"), so this item may close (Mark's call).

- [ ] **`tests/testthat/test_isAddedRecord.R:12` says nprcgenekeepr's copy has no mockery guard** (READY after
      CRAN answers, a shipped file, R172; Effort S; found S112) -- nprcgenekeepr's S1194 (`b32b5c44f`, 2026-12-03) added
      `skip_if_not_installed("mockery")` to its five mockery tests, the guard pedkindraw added in S95 (R167). The
      header's last clause is true of the copy's source commit `baef1e12c` and no longer of nprcgenekeepr's HEAD.
