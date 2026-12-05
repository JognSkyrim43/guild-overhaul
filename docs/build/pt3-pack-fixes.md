# Playtest 3: College pack fixes

Date: 2026-12-05. Pack: `projects/ostim-vn/out/public/out/studio/guild-college`. Not exported, not installed.
Backup: `backups/20261205-college-pre-pt3-fixes/` (quests.json, osvg-col-restoration.json, osvg-col-conjuration.json,
osvg-col-soft-night.json; soft-night was not changed). Validate: `node tools/check-scripts.js out/studio/guild-college`
gives OK, 0 errors (131 warnings, all older).

## 1. Restoration start moved to the Arcanaeum, 08-11 (bug 1)
- Colette (Skyrim.esm|01C19A). The NPC winner is AnukethNPCsReplacerAIO.esp, but its package list is vanilla. All of her
  packages are won by Skyrim.esm:
  - 4x `WCollegeColettePractice*13x2` (13:00, 2 h): UseMagic at MGConstanceSleepMarker in her quarters (the playtest
    found this).
  - `WCollegeColetteSandboxArcanaeum7x5` (036E9F): Sandbox in cell WinterholdCollegeArcanaeum, 07:00 for 240 min
    (07-11), no conditions.
  - `WCollegeColetteSleep20x10` (20:00, 10 h) and `WCollegeColetteSandboxRoom` (the rest of the day) are in her quarters.
- So the only public spot she's reliably in is the Arcanaeum, 07:00-11:00. The start `restoration` is now
  `hour [8, 11]` (the game hour is in [8, 11); 8 gives her an hour to walk there), place `Skyrim.esm|01EB79` (The
  Arcanaeum), indoors. It's still gated on stage 30.
- Opening text (MF + FF): "Morning in the Arcanaeum. Colette has claimed the far reading table behind the stacks and
  tilts your chin up with one finger. On the table beside her: a quill, a fresh page, a pot of healing salve. A training
  mat lies unrolled on the stone between the shelves."
- No plugin or helper change. A helper move (a GO_Refs move/return command, as in Guild Overhaul commit 39214cc for
  Aela) is not needed for this one.
- Not changed (another agent is editing quests.json): the stage 30 journal still says nothing about where she is. It
  would be good to add a hint like "She keeps the Arcanaeum mornings."
- Watch in the next playtest:
  - Urag is in the Arcanaeum in the morning too.
  - Whether OStim's start works between the shelves (camera, room).
  - After the story Colette walks back to her package spot. That's fine now, since her package spot is the Arcanaeum.

## 2. Vow: "Hold her eyes" is riskier (bug 5)
- `test-eyes` start excitement went from 60 to 66 (MF + FF). `test` (count) stays at 56 and `assisted-test` at 40.
- At the measured ~1.6/s, a 20 s run from 66 gives about 98, and a 23 s run goes past 100. The count route stays at
  about 93.

## 3. Conjuration she-overtime: text matches AnubsSwordCg-1 (bug 3)
- In `osvg-col-conj-she-overtime` and `-word`:
  - `refuse`: "Stand still." became "Down." (overtime: "The night is mine. Down."). The narration now reads: "Your knees
    fold and you land on the boards, propped on your hands. She stands over you and rests the point of her blade on
    your chest. Your arms won't lift you."
  - `refuse2`: "can't even take a step back" became "flat on the floor who can't even sit up".
  - `watch` / `watch-dare`: "Your knees give and you sit down hard on the boards" became "The blade lifts off your chest
    and you sit up on the boards, because she allows it" (he was already down).
- Scenes are unchanged. The `he` versions use AnubsTiedGentle (kneeling), which already matches.

## 4. Restoration coda-end: a calm lying end (bug 2)
- `coda-end` (MF + FF) went from OARE_StandingEmbraceCute to OARE_SpooningIdle. The fallback is OStim2PBothLyingMF
  (MF) or OStim2PKneelingLyingFF (FF).
- The coda is lying to lying now (after OStim2PMissionaryLegsUpMF / BillyyLtrib1-2), so there's no stand-up the
  engine can miss.
- The text line is now "She's curled against me on the mat, pink to her collarbone...".
- `notes` (from spooning) still ends standing, and that worked in the playtest. Soft-night has no coda-end and wasn't
  changed.

## Untested
- All four fixes in game, above all the natural Arcanaeum start at 08-11.
