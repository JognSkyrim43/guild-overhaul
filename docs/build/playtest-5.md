# Playtest 5: College checks after the playtest 4 fixes

Date: 2026-12-05, 09:55-10:12. Windowed, one game process.
- Backup first: `backups/20261205-0954-pt5` (profiles + ModOrganizer.ini).
- SkyrimNet was off through playtest-mode during the run (backup `backups/20261205-095447-playtest-mode`). Afterwards
  playtest-mode reports OFF and `globalAIEnabled: true`.
- OStim MCM and other mods' settings were not changed. OStimNet's Configure Scene never appeared (`ostimnet:ignore`).
- SkyrimNet's "older save" box: Keep History. Its "Jev Decision Request Failed / Global AI disabled" window came up
  3 times; each was closed with Ignore by real keys sent to the game window (injected keys don't reach it).
- Profile files after exit: plugins.txt, loadorder.txt and modlist.txt are byte-identical to the backup. Nothing restored.
- No game saves were made. The engine wrote autosaves (see the end).
- Evidence: shots in `playtest-5-shots/` (01-16), log copy `playtest-5-OStimVN.log`, Papyrus lines quoted below,
  OStim orgasm times from `3DCumFX.log` (it logs every OStim orgasm event).

Driven with `OSVCall next` / `OSVCall choose <i>` (both move whole beats, not lines), the Wait menu, and the console.

## Results

| # | Check | Result |
|---|-------|--------|
| 1a | J'zargo dare in the Hall of the Elements at ~11:00 by schedule | PASS |
| 1b | GO_CollegeMiddenWait starts, J'zargo at the Midden by 20:00 | PASS |
| 1c | f-jzargo topic in the Midden, story to its end | PASS |
| 1d | J'zargo returns after the story | PASS |
| 1e | J'zargo nude in a live scene, Khajiit body + TNG | PASS (fur body; TNG seen in a forced second run) |
| 2 | Onmund ask in the Hall of the Elements at ~13:00 by schedule | PASS |
| 3a | J'zargo ride-peak climax timing | PASS (2 runs) |
| 3b | Drevis double MMF climax timing, once each in order | FAIL |
| 4 | Hoods off when undressed (J'zargo) | FAIL |
| 5a | `[GO_Helper] helper started` once per load | PASS |
| 5b | Double removal logged with a distinct name | PASS for the line; the removal itself is a new HIGH bug |
| 6 | Vow "Hold her eyes" from 74 (male) | Climaxed early: broke at 16.3 s (one run) |

### 1. J'zargo, full chain (female save `nspdev_female`)
- Setup: `setstage OSVGuildCollege_Practicals 40` (the save was at 5), `set gamehour to 10.2`, `coc` to the Hall of
  the Elements, Wait 1 h to 11:21.
- 11:21: J'zargo was in the Hall of the Elements on his own package. "I watched your sparks. You think you're faster
  than me?" was offered (shot 01). Reply as written. Papyrus: `[GO_Helper] command 300`, `Midden visit booked for (0001C1A3)`.
  Flag `osvg.col.f.jz.dare = 1`.
- Waited to 19:47, `player.moveto` the Midden marker (FE484831), waited 1 h to 20:51.
  - Papyrus: `[GO_Helper] Midden visit started for (0001C1A3)`.
  - `sqv GO_CollegeMiddenWait`: Running, alias `guest` -> 0001C1A3. J'zargo 53 units from the player,
    `GO_CollegeAtMidden` = 1 (shot 03). Playtest 4 bug 1 is fixed.
- "Five septims. Ready when you are, cat." was offered; the story started in OStimWall2PStandingLeaningMF.
- Route: Hunt me, dark, caught, tongue, lift, Take it back, ride, ride-peak, -c, -c2, clean, coda-yours,
  Tell me about the ticket, ticket (end). Flags `osvg.col.f.jz = 2`, `osvg.col.f.jz.ally = 1`.
- End: onEnd globals 000817 = 2, 000818 = -1, GO_Control 300. Papyrus `Midden visit ended for (0001C1A3)`, then
  `command 300`. `sqv`: wait quest stopped, alias empty. J'zargo was back in the Hall of Attainment (`getincell` = 1).
- Both J'zargo starts are hidden afterwards (log: flag conditions fail).
- Render: furry Khajiit body when undressed (shots 05, 06). TNG: in the Midden route the poses hide his groin. A second,
  forced run (`OSVCall start` with J'zargo selected, "Run, cat" route) shows his cock in `mouth` (BillyyWbj-2, shot 09).
  This forced run applied no onEnd. Afterwards J'zargo was sent home with `evp`.

### 2. Onmund ask
- 13:33 after a 2 h Wait from 11:2x: Onmund in the Hall of the Elements on his own package. After the vanilla intro
  topic, "Your flames are wobbling again. Half the Hall can see it." was offered (shot 02). Reply as written.
  `osvg.col.f.onmund.ask = 1`; the ask line hides and `f-onmund` shows. Playtest 4 bug 2 is fixed for both starts.

### 3. Climax timing
**J'zargo ride-peak (MF), PASS.** VN log against OStim's orgasm events (3DCumFX.log):

| run | beat opens | VN | OStim orgasm |
|---|---|---|---|
| 1 | ride-peak 10:03:03.7 | stall both | none in 17 s (shot 06, counters empty) |
| 1 | ride-peak-c 10:03:21.110 | climax Prisoner, stall J'zargo | Prisoner 10:03:21.121 |
| 1 | ride-peak-c2 10:03:35.606 | climax J'zargo | J'zargo 10:03:35.614 |
| 2 | ride-peak 10:05:28.4 / -c 10:05:33.5 / -c2 10:05:38.6 | same | Prisoner 10:05:34.1, J'zargo 10:05:38.6 |

- Each -c beat opens on its climax line: "You come first, loud, clenching on him..." (shot 07) and "He comes the moment
  you say it..." (shot 08). Counters end at 1 / 1. No early climax on the build-up beat, no repeats.

**Drevis double MMF, FAIL.** Natural route to the handoff (f-drevis by topic; Drevis moved to the player because he was
not in the Arcanaeum at 14:00), then `osvg-col-f-drevis-double` with 3 actors (AnubsAfFmmThrone-2).

| beat opens | VN | OStim orgasm | page counters (double / Drevis / player) |
|---|---|---|---|
| both 10:07:46.2 | excitement 100 all, stall all | none | - / - / - (shot 11, ~12 s in) |
| both-c 10:07:59.8 | climax Prisoner, stall double + Drevis | Prisoner + Drevis Neloren 10:08:01.4 | - / 1 / 1 (shots 12, 13) |
| both-c2 10:08:39.7 | climax Drevis (double), stall Drevis | Prisoner + Drevis Neloren 10:08:41.2, double 10:08:49.1 | - / 2 / 2 (shot 14) |
| both-c3 10:09:24.2 | climax Drevis Neloren | Drevis Neloren 10:09:25.7 | 1 / 3 / 2 (shot 15) |

- The build-up beat `both` is clean: nobody comes in it.
- But the original Drevis comes 3 times (once at each -c beat, held or not), the player twice, and the double's own
  climax comes 9.4 s into its beat. Expected 1 / 1 / 1, in order.
- In this scene every OStim orgasm lands ~1.5 s after the VN call; in the MF scene it is ~10 ms.
- The texts match their beats ("You come screaming...", "The one behind you loses the rhythm first...", "Then the one
  under you groans..."), so the beat split works; the actors don't follow it.
- Likely cause: bug 1 below. The double was disabled and deleted 1 s into this scene, so OStim ran the whole scene with
  a disabled actor. Retest after that fix before touching the pack.

### 4. Hoods
- J'zargo `lift` / `ride`: VN logs `clothes: undress J'zargo slots 0FCB508F`; `ambush` logs `slots 03C85003`. Both
  masks include slot 31 (and 42).
- The Novice Hood (`0010DD3A`, winner Thaumaturgy.esp, slots 31 + 42) stays `Worn` (console `inv`), while the robes and
  boots come off. Shots 04, 05, 10.
- So VN asks for the head slots and the hood still stays. That matches the pt4-fixes note: OStim applies its own undress
  slot list. Not changed here (other mods' settings stay as they are).

### 5. Helper
- `[GO_Helper] helper started`: 0 lines on `nspdev_female` (helper already initialised in that save), exactly 1 on
  loading `nspdev_ostimvn_cinecam` (Papyrus seq 2159). Playtest 4's double line is gone.
- Papyrus: `summoned Drevis (double) (FF000F7E)` then `removed Drevis (double)`. VN and OStim also name it "Drevis (double)".
- But the removal came 1.0 s after the summon, at scene start, not at scene end. `GetDisabled` on FF000F7E = 1 while the
  scene was still at `fade`. See bug 1.

### 6. Vow, eyes route (male, `nspdev_ostimvn_cinecam`)
- Forced start (`OSVCall start osvg-col-restoration` with Colette 0001C1A8 selected): I'm fine, Hold her eyes.
- `test-eyes` at 10:11:38.8: `excitement Prisoner 74`, `permit Prisoner`, sequence OSVG_Col_Vow_MF.
- OStim orgasm Prisoner 10:11:54.7 (16 s), then `broke` (grade 0, retake flags set, shot 16).
- Runs so far: held from 60 (pt3), held from 66 (pt4), broke from 74 (pt5). One run each.

## New bugs, ranked

1. **HIGH: the Drevis double is deleted right after its scene starts.**
   - `BeginDrevisDoubleStory` sets `doubleUsed = true` as soon as `StartScriptWith` returns. The OStim thread only
     picks the actors up ~0.8 s later.
   - The next `OnUpdate` (registered 0.5 s after the summon) sees `drevisDouble`, `IsInOStim` false and
     `doubleUsed` true, and calls `DismissSummon()`. That disables and deletes the double while the scene runs.
   - Evidence: summon and `removed Drevis (double)` 1.0 s apart; `GetDisabled` = 1 during the scene.
   - It probably causes check 3b.
   - Fix idea: set `doubleUsed` only once `IsInOStim(drevisDouble)` has been seen true. Or give it a start grace
     (e.g. 10 s real time) before a not-in-OStim double counts as released.
2. **MEDIUM (blocked by 1): 3-actor climaxes don't follow the beats.** Original Drevis 3x, player 2x, double late.
   Retest after the fix.
3. **LOW-MEDIUM: hoods stay on.** VN sends slot 31/42; the Novice Hood stays worn under OStim's undress list.
   It needs a different route (e.g. an explicit unequip of the hood item) if hoods should come off.
4. **LOW, carried over:** the 3-actor camera points at the table or the ceiling (shots 11-15). In the Midden the
   cinematic camera sometimes points at the floor.
5. **Test-only:** SkyrimNet's "Global AI disabled" decision window still recurs in playtest mode.

## Untested
- J'zargo's HoA fallback line, and the 22:00 time-out return without a story (this run returned through the story end).
- A save and reload during a Midden visit.
- Onmund's hood (only J'zargo's was checked); Onmund supper with the new split beats.
- The 3-actor climax order after bug 1 is fixed.
- f-drevis natural start this run (Drevis wasn't in the Arcanaeum at 14:00 on day 2; he was at 13:00 in pt4).
- A second eyes-route run from 74 to see if it's now always early.
- noterm-he, he-lead, overtime-he, overtime-he-word; FF stories; Urag and Enthir female stories.

## Instance side effects
- Engine autosaves in `profiles/Nordic Souls 3 PBR-devtools/saves/`:
  - `Autosave1_..._WinterholdCollegeArcanaeum_000019_20261205060650` (.ess/.skse)
  - `Autosave3_..._WinterholdCollegeArcanaeum_000019_20261205060643` (.ess/.skse)
  - `Autosave2_..._WinterholdCollegeMidden01_000012_20261205055935` (.ess/.skse)
  - `Autosave1_..._WinterholdCollegeHallofTheElements_000012_20261205055919` (.skse only)
- Console-only changes (practicals stage 40, game hour, moved NPCs, forced story starts) were never saved.
