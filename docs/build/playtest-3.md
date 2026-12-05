# Playtest 3: College slice (changes since playtest 2)

Date: 2026-12-05, 08:41-08:57. Windowed, one game process. Save loaded once: `nspdev_ostimvn_cinecam` (male Nord).
Backup first: `backups/20261205-0840-pt3`. SkyrimNet off through playtest-mode during the run; afterwards playtest-mode
is OFF and `globalAIEnabled: true`, as before the run. OStim and other mods' settings were not changed. No nspdev saves
were made (see "Instance side effects" for the engine autosave).
Evidence: `playtest-3-shots/`, OStimVN log copy `playtest-3-OStimVN.log`; Papyrus lines are quoted below.

## Results

| # | Check | Result |
|---|-------|--------|
| 1 | Helper runs each command once | PASS |
| 2 | Body render after 350/360 (fresh process) | PASS |
| 3 | Restoration natural start | FAIL (natural schedule); opening text PASS |
| 4 | Vow unassisted | PASS: held on both routes (count and eyes) |
| 5 | settle: Colette not on the floor | PASS |
| 6 | Conjuration overtime (she, MF) | dom/sub log line gone: PASS. Pose matches the opening text: FAIL |

### 1. Helper commands
- Finished `osvg-col-conj-she-overtime` (onEnd: stage 30, GO_Control 340, `osvg.do 120`, `osvg.arg.school 3`) at 08:56:47.
- Papyrus, each line once: `[GO_Helper] command 120` (seq 1232), `command 130` (1233), `command 340` (1234).
  There was no repeat in the next ~15 s.
- No `Delete() on a None` error. The only new Papyrus error was OSSO's own `Cannot cast from None to Actor[]` (OSSOEventSystem OnSceneEnd), which is not ours.
- GO_ColCredits went from 0 to 2 and GO_ColExamNights from 0 to 1. The +2 is one commit: the conjuration grade was excellent
  (`GO_ColGradeConjuration` = 2) and `CommitExam` adds the grade itself (pass 1, excellent 2). No specialization was set.
  In playtest 2 it was +3 for one pass, so the triple run is fixed.
- The dremora was gone afterwards (340).

### 2. Body render
This was done first in a fresh process, right after the load:
- `OSVCall flag osvg.arg.fx 1`, then `setstage GO_Control 350`, gave `command 350` and `invisible ... alpha 0.15`.
  `player.hasspell FE48482D` = 1 and `hasmagiceffect FE48482C` = 1.
- `setstage GO_Control 360` gave `command 360` and `visible`. hasspell and hasmagiceffect were both 0.
- The undressed beats in Restoration that followed show the player body normally: shot 02 (prepare-touch, bottom undressed), shot 03
  (u-count, fully nude torso), and shot 09 (overtime watch, all undressed).
- So the fixes (ActorValue = Invisibility and QueueNiNodeUpdate) work. The A/B list was not needed.
- Caveat: shot 02 shows the helmet and shield still worn while the clothes are off. That is the story's slot choice, not a render bug.

### 3. Restoration natural start
- `setstage OSVGuildCollege_Practicals 30`, then the time was set to 12:30 and waited one hour (Wait menu) to 13:30.
- Colette did **not** come to the Hall of the Elements. She stayed in the Hall of Countenance (her quarters) from 13:30 to past
  14:15, including in a loaded cell and after `evp`.
- Cause (houseCARL): all four of her 13:00 practice packages (`WCollegeColettePractice{Buff,Heal,Detect,Circle}13x2`,
  098BAF/098BAD/098BAE/098BB0, UseMagic) target **`MGConstanceSleepMarker` (036E9C), radius 100, which is in
  WinterholdCollegeHallofCountenance**. Her "practice" happens at her bed in her quarters. No package in her list puts her in
  the Hall of the Elements at any hour, so the 13-15 change could not fix this.
- In her quarters at 14:xx, `dialogue_topics` showed "May I try the Restoration practical?" failing only condition 359 (the
  location). Talking to her confirmed it: the topic was not offered. The vanilla blocking greeting still comes first
  ("You consider Restoration a valid school...").
- To go on, she was moved by console (`prid 1c1a8`, `moveto player`) at 13:36 in the Hall, as in playtest 2. The topic was then offered and the
  start played. Opening text (shot 01): "Practice hour in the Hall of the Elements. Colette tilts your chin up with one
  finger. On the practice table beside her: a quill, a fresh page, a pot of healing salve. A training mat lies unrolled on
  the stone." PASS for the text.
- Also seen: after the story, Colette walks back to her quarters, so later `OSVCall start` attempts failed with "OStim refused
  the start" until she was moved again.

### 4. Vow unassisted
`OSVG_Col_Vow_MF`, climax `allow`, onClimax player -> broke. The player didn't climax on either try:

| route | start excitement | sequence start | jump to `count` | length | result |
|---|---|---|---|---|---|
| Count her strokes | 56 | 08:51:16.730 | 08:51:40.155 | 23.4 s | held, `osvg.me.hold = 1`, went on to count |
| Hold her eyes | 60 | 08:53:03.215 | 08:53:23.208 | 20.0 s | held, went on to count |

- The eyes sequence ran 3.4 s shorter than the count sequence (same sequence file). That helped it hold.
- Assisted run for check 5 (start 40): 08:54:22.365 to 08:54:46.041 (23.7 s), held.
- One try each, so the eyes route can't be called a coin flip from this. It now looks easy, though: at about 1.6 excitement/s
  (the playtest 2 rate), 60 + 20 s would reach about 92.

### 5. settle
- Assisted route, `a-afterglow` -> "Let her hold you" -> `settle`. The scene jumped to OARE_LapPillowHeadStroke (OStim log).
- Shot 06: Colette sits up, the player lies with his head against her lap. She is not lying on the floor. PASS.
- `notes` (unassisted run 1, after the lying afterglow): it jumped to OARE_StandingEmbraceCute, and the top-down shot 04 shows both
  standing in an embrace. OK.
- `coda-end` (run 2): FAIL. See bug 2.

### 6. Conjuration overtime (she)
- Setup: `set GO_ArgIndex to 1`, `setstage GO_Control 330` (`summoned [Form < (FE48482A)>]`),
  `setstage OSVGuildCollege_Conjuration 20`, `OSVCall flag osvg.col.conj.overtime 1`. "Enough. I dismiss you." was offered on the dremora and the story ran
  to `notes` (refuse -> refuse2 -> watch -> ride -> ride2 -> face/bite -> rune -> float/after -> notes).
- The OStimVN log has **no** "0 of 2 actors ... dom / sub" line. PASS.
- Pose at `refuse` (AnubsSwordCg-1), shots 07 and 08: the **player is down on the floor**, sitting back on his hands, and
  the dremora stands over him at sword's length with the blade at his chest. The text says: "Stand still." / "Your
  feet won't lift from the boards and your hands hang useless at your sides. She steps in until her breath is on your
  mouth." refuse2 (the same scene) says "can't even take a step back". So the pose does not match. FAIL.
  - The playtest 2 note said both stood in this scene. That was probably during the blend from the start scene.
- `watch` (AnubsSwordCg-2, shot 09): he sits on the floor and she squats nude beside him with the sword. This matches "you sit down hard
  on the boards. She squats beside you".

## New bugs (ranked)

1. **High: the Restoration start still can't be reached by Colette's own schedule.**
   - Her 13:00-15:00 practice packages put her at her bed (`MGConstanceSleepMarker`) in the Hall of Countenance, not the Hall
     of the Elements.
   - Fix options:
     - (a) Add her quarters' location to the start's `where.places` and change the briefing ("Practice hour in her rooms..."),
       or allow both places with a version per place.
     - (b) Keep the Hall and drop the hours, then have the start bring her there (a summoning line / an escort).
   - Changing her vanilla AI packages is not recommended.
   - Check which place id is the Hall of Countenance: the after-class start already uses 01EB74 for Colette.
2. **Medium: `coda-end` leaves Colette lying in the missionary legs-up pose.**
   - The OStim log says node OARE_StandingEmbraceCute (08:53:48.905), but shot 05 shows her on her back with her legs up and
     dressed. The jump from OStim2PMissionaryLegsUpMF doesn't get her up.
   - I clicked through coda-fuck in 0.4 s, which a player wouldn't do. Still, `notes` jumped as fast from spooning and worked.
   - Fix: give coda-end a fallback that a lying pair can reach (e.g. OARE_SpooningIdle / OStim2PBothLyingMF, or the
     LapPillow path used by settle), or put a sitting beat before it.
3. **Medium: she-overtime `refuse`/`refuse2` text says standing, but AnubsSwordCg-1 has the player on the floor.**
   - Rewrite: "Down." / he is pinned on the boards with her blade at his chest, can't get up. Or pick a standing femdom
     scene. Same check for `-word`.
4. **Low (test setup): SkyrimNet's "Jev Decision Request Failed / Global AI disabled" popup comes with playtest-mode on.**
   - It shows on load and again on cell changes (seen 3 times). It pauses the game until Ignore is pressed (shot 00).
   - skyrim-use `press_key` did not reach it. It took real OS input with the window in front (SetForegroundWindow +
     keybd_event Right, Enter).
   - Future playtest agents need this step, or playtest-mode should also stop that SkyrimNet feature, if SkyrimNet has
     its own switch for it.
5. **Low: Hold her eyes is no longer risky.** It held as well as the count route (one try each). If it should be a near coin flip,
   raise its start excitement, e.g. to 65-70.
6. **Low:** `[GO_Helper] helper started` is logged twice at load (seq 866 and 879). Probably OnInit plus the alias's
   OnPlayerLoadGame. Harmless, but check that it doesn't register two update loops.

## Instance side effects (not caused by edits)
- MO2 rewrote `plugins.txt` / `loadorder.txt` when the game exited (08:57) and moved `True Light.esp` from line 78 to 74.
  It now loads before Fury, TheNewGentleman, PGPatcher.esp and DynDOLOD.esm instead of after them.
  - Nothing else changed. modlist.txt and ModOrganizer.ini are identical to the backup.
  - Left as is (no profile edits). Undo: copy `backups/20261205-0840-pt3/profiles/Nordic Souls 3 PBR-devtools/{plugins,loadorder}.txt` back with MO2 closed.
- The engine's own autosave on `coc` replaced the test character's `Autosave2_..._RiverwoodSleepingGiantInn_..._20261204193551`
  with `Autosave2_..._WinterholdCollegeHallofTheElements_..._20261205044445`. The old file is in the backup.

## Untested
- The Restoration start through Colette's natural schedule (blocked by bug 1).
- The vow `broke` route this time (nobody climaxed). The eyes route was tried only once.
- Conjuration `term-she` this run (only overtime ran). All `he` stories need a female player save.
- The `-ff` Restoration and the FF versions.
- Invisibility: real NPC detection.
- Overtime `order` branch (`osvg.col.pact.obey 1`) and its new `order-come` scene.
- Retake and after-class follow-ups.
