# Playtest 4: College final pass (male + female player)

Date: 2026-12-05, 09:21-09:45. Windowed, one game process.
- Backup first: `backups/20261205-0921-pt4` (profiles + ModOrganizer.ini).
- SkyrimNet was off through playtest-mode during the run. Afterwards `globalAIEnabled: true` again, and playtest-mode reports OFF.
- OStim MCM and other mods' settings were not changed. OStimNet's Configure Scene never appeared, because the scenes carry `ostimnet:ignore`.
- Profile files after exit: plugins.txt, loadorder.txt and modlist.txt are byte-identical to the backup, so nothing needed restoring.
- Evidence:
  - Screenshots: `playtest-4-shots/` (01-18).
  - OStimVN log copy: `playtest-4-OStimVN.log`.
  - Papyrus lines are quoted below.

How it was driven:
- Story progress: `OSVCall next` / `OSVCall choose <i>`.
- Time: `press_control Wait` + Accept, or `set gamehour`.
- Moving NPCs where noted: `prid` + `moveto player`.
- SkyrimNet's "Global AI disabled" popup kept coming back. Each time it was closed with Ignore, using real keys sent to the game window.

## Results

| # | Check | Result |
|---|-------|--------|
| A1 | Restoration natural start, Arcanaeum, to stage 40 | PASS |
| A2 | Vow "Hold her eyes" riskier at excitement 66 | FAIL (held again, no early climax) |
| A3a | overtime-she opening text vs pose (player on floor) | PASS |
| A3b | Restoration coda-end spooning | PASS |
| B0 | sexchange, female body, save `nspdev_female` | PASS |
| B4a | Onmund ask (courtyard 12-16), natural schedule | FAIL: he is in the Hall of the Elements; topic PASS after moving him |
| B4b | Onmund supper (HoA 18-22), end to end | PASS |
| B4c | J'zargo dare (courtyard 10-14), natural schedule | FAIL: same as Onmund; topic + onEnd PASS after moving him |
| B4d | Helper moves J'zargo to the Midden 20-22 and back | FAIL: wait quest cannot start |
| B4e | J'zargo Midden story (forced by hand) | PASS (route, flags) |
| B4f | J'zargo renders as Khajiit | PASS (fur body); hood stays on |
| B4g | J'zargo TNG genitals | INCONCLUSIVE (not captured on camera) |
| B4h | Climax timing (ride-peak) | FAIL: both climax at beat entry, line 1 of 5 |
| B5a | f-drevis natural start, Arcanaeum | PASS (13:00; absent at 12:00, start is 11-15) |
| B5b | Double route: spawn, MMF scene, removal | PASS |
| B5c | Climax timing in the double scene | FAIL: at line 1, then repeats |
| B6 | Conjuration term-he (male dremora, female player) | PASS: topic, roles, onEnd |
| B7 | FF check | not run |

### A1. Restoration natural start
- Load at 09:00, Wait 1 h (10:07): Colette came to the Arcanaeum on her own schedule.
- The vanilla greeting comes first; another mod adds a "(Sex)" branch. "May I try the Restoration practical?" was offered.
- Opening text "Morning in the Arcanaeum..." is set in the right place (shot 01).
- The story ended at coda-end. Log: `applying its end {"stage":40}` at 09:27:41.
- Side notes: Arcanaeum NPCs (Drevis) walk through the scene. The player's helmet and shield stay on (the story's slot choice).

### A2. Vow, eyes route
- At the start of test-eyes the log shows `excitement Prisoner 66` (09:26:06.3).
- The jump to `count` came at 09:26:26.4 (20 s), with `osvg.me.hold = 1`.
- Playtest 3 also held, from 60. Two holds from 60 and 66 mean the route is still not risky.
- One try only, so this is not a frequency, but the goal "now riskier" is not met.

### A3. overtime-she pose and coda-end
- Setup: ArgIndex 1, GO_Control 330, Conjuration stage 20, flag overtime 1. "Enough. I dismiss you." was offered.
- AnubsSwordCg-1 puts the player on the floor with her blade at his chest, which matches the new "Down." text (shot 04). Playtest 3's mismatch is fixed.
- Restoration coda-end (OARE_SpooningIdle): both lie dressed on the mat, with no legs-up pose (shot 03). The shield partly blocks the view.

### B0. Female player
- `player.sexchange` gives `GetIsSex female` = 1. The female nude body shows in a scene (shot 06).
- Saved as `nspdev_female`.

### B4. Onmund and J'zargo
- **Schedule bug.** Onmund's and J'zargo's practice packages (12-16 and 10-14) use UseMagic targets XMarker 098B98 / 098B97. Both markers are in `WinterholdCollegeHallofTheElements`, not the courtyard.
  - At 13:40 both were in the Hall of the Elements.
  - Onmund's topics there lacked "Your flames are wobbling again." (location condition, place 076F3A).
  - So neither courtyard start is reachable by schedule. This is the same class of bug as Colette's in playtest 3.
- **Onmund ask**, after moving him to the courtyard: topic offered. onEnd set `osvg.col.f.onmund.ask = 1` (09:32:45).
- **Onmund supper**, natural (19:00, Onmund in the HoA by himself): "I'm here for supper." was offered, and the bed start worked.
  - Route: talk, Kiss, strip, feet, fingers, ride, Slow, peak-slow, bedtalk, candle.
  - AnubsAfBedP-5 (squat) matches the ride text (shots 09-10).
  - onEnd: affection onmund +30, `osvg.col.f.onmund = 1`.
  - Climax: both climaxed at 09:38:00.3 on beat entry. Line 1 of 5 was still on screen (shot 11). His climax line is line 4.
- **J'zargo dare**, after moving him (and `gamehour 12.5`, because the topic was gone after 14:00): topic offered.
  - onEnd: flags dare/midden 1, globals 000817 = 2, 000818 = 3, GO_Control 300.
  - Papyrus: `[GO_Helper] Midden visit booked`.
- **Midden visit**, waited to 20:00:
  - Papyrus: `Midden visit skipped: wait quest could not start`, then `Midden visit ended`. J'zargo never moved.
  - `startquest GO_CollegeMiddenWait` fails by console too, with the Midden cell loaded and after `resetquest`.
  - `GO_CmpAelaWait`, built the same way, starts fine.
  - The difference is the alias: GO_CollegeMiddenWait's "Guest" is a ForcedReference to `GO_CollegeMiddenMarker` (XMarkerHeading 000831). Aela's points at an actor.
  - So the f-jzargo start (global 000833 == 1) can never pass in normal play.
- **J'zargo story**, forced: J'zargo was moved to marker FE484831 and `set GO_CollegeAtMidden to 1` was run by hand (reset to 0 after).
  - "Five septims. Ready when you are, cat." was offered, and the wall furniture start worked (shot 05).
  - Route: Hunt me, caught, tongue, lift, Take it back, ride, ride-peak, clean, coda-yours, end.
  - onEnd: 000817 = 2, 000818 = -1, GO_Control 300. The return did nothing, because the visit had never started.
  - Render: furry Khajiit body, but his hood stays on after undress (shot 07).
  - TNG: not captured. Another mod showed "3D CumFX: no TNG genital showing - undress him first" in the Onmund and Drevis scenes, which is not ours.
  - ride-peak: both climaxed at 09:35:55.2 on beat entry. About 3 s later both counters read 1, with line 1 of 5 showing (shot 08). His line ("He comes the moment you say it") is line 4.

### B5. Drevis double
- At 12:00 Drevis was not in the Arcanaeum. After Wait to 13:00 he was, and "Teach me to vanish properly." was offered. The chair start worked.
- Route: Muffle me too, ..., lap (Hold it), double. Double showed 3 choices, so the gate passes. Then Grab the double, handoff.
- onEnd: `osvg.col.f.drevis = 1`, 000817 = 3, 000818 = -1, GO_Control 330.
  - Papyrus: `[GO_Helper] summoned [Form < (0001C198)>]`.
  - osvg-col-f-drevis-double started with 3 actors (AnubsAfFmmThrone-2) and ran real, lap, both, fade, end.
- Afterwards the double was gone and only the original (0001C1A6) remained. No Papyrus line marks the removal.
- Camera with 3 actors: first person, or aimed at the floor (shots 13, 15). TFC view of the throne pose is shot 14.
- Climax in `both` (9 lines):
  - 09:40:56.9: `climax Drevis Neloren` x2 + `climax Prisoner` on beat entry (shot 15, line 1).
  - At about 8 s the counters read 1/2/2, still on line 1 (shot 16), so the climaxes also repeat.
  - Both actors are named "Drevis Neloren" in the log, so per-actor log lines can't be told apart.

### B6. Conjuration term-he
- Setup: Conjuration stage 10, flags summoned 1 and pact.dawn 1, ArgIndex 2, ArgMarker 0, GO_Control 330.
  - Papyrus: `summoned [Form < (FE48482B)>]`, the male dremora (ref FF002469).
- "The terms are signed. Let us begin." was offered. Story `osvg-col-conj-he-taken` ("Contract: His Lead") started in OStim2PStandingKneelingMF.
- Roles match the text: he stands, she kneels with his hand at her head (shot 17). The log shows `actors: mute Dremora`.
- Route: arrive, stare, mouth, mouth2, strip, Command him, command (AnubsAnubdoggystyle-3), command2, peak, again, again2, after (OStim2PStandingDrainedFemaleMF, both dressed, unmute; shot 18), notes.
  - The camera was inside the wall at `command`, so there is no useful shot of it.
- peak: `climax Dremora` + `climax Prisoner` both at beat entry (09:44:18.8). The text says she comes first and he comes later, after she stops shaking. This is the same timing issue as B4h and B5c.
- onEnd at 09:44:41: flags `osvg.arg.school 3`, `summoned 0`, `osvg.do 120`; GO_Control 340; `OSVGuildCollege_Conjuration stage 30`.
  - `getstage` = 30.
  - Papyrus: `[GO_Helper] command 120`.
  - The dremora ref is disabled (`GetDisabled` = 1), so the dismissal worked. The `command 340` line wasn't in the log snapshot taken 2 s after the end.
- The term-she and term-he lines are hidden after the end, which is correct.

## New bugs, ranked

1. **HIGH: the Midden wait quest cannot start.**
   - `GO_CollegeMiddenWait` (FE484832) fails Start() by script and by console. Its forced-ref alias points at XMarkerHeading 000831, which is flagged persistent.
   - Result: J'zargo is never moved, and `f-jzargo` (global 000833 == 1) is unreachable.
   - Suspects:
     - The alias fill on a marker in an interior cell that isn't loaded at quest start. Try "Allow Reserved" / optional, or fill by a script `ForceRefTo` after Start().
     - A missing alias flag compared with GO_CmpAelaWait.
2. **HIGH: the courtyard starts are unreachable by schedule.**
   - The Onmund 12-16 and J'zargo 10-14 practice packages are in the Hall of the Elements (markers 098B98 / 098B97).
   - Fix: move the `f-onmund-ask` / `f-jzargo-dare` place to the Hall of the Elements, or give them a courtyard package.
3. **MEDIUM-HIGH: `climax: now` fires on beat entry, before the text.**
   - Seen in J'zargo ride-peak, Onmund peak-slow, Drevis-double both and conj-he peak.
   - In the 3-actor beat the climaxes also repeat (1/2/2 within 8 s).
   - Astra suggestion 3 is confirmed: delay the climax to the line that describes it, or put the peak beat's first line on the climax.
4. **MEDIUM: the vow eyes route still holds from 66.** It held in 2 of 2 runs (60, 66).
5. **LOW**
   - 3-actor camera: first person, or aimed at the floor.
   - Hoods stay on after undress all (Onmund, J'zargo).
   - NPCs walk through Arcanaeum scenes.
   - `[GO_Helper] helper started` still appears twice per load (playtest 3 bug 6).
   - No Papyrus line when the double is removed.
   - Both Drevis actors have the same name in the log.
   - The SkyrimNet "Global AI disabled" popup recurs during playtest mode. It is test-only and from SkyrimNet itself.

## Untested
- J'zargo's natural Midden move and return; the HoA fallback line (blocked by bug 1).
- J'zargo TNG genitals in a live scene.
- noterm-he, he-lead, overtime-he and overtime-he-word.
- FF stories; Urag and Enthir female stories.
- A second eyes-route try.
- overtime-she run to its end. This run only checked its opening and pose; playtest 3 covered its onEnd.

## Instance side effects
- New save `profiles/Nordic Souls 3 PBR-devtools/saves/nspdev_female.ess/.skse` (09:28).
- Engine autosaves in the same folder, written by the game during the run:
  - `Autosave1_..._Tamriel_000014_20261205053408`
  - `Autosave2_..._WinterholdCollegeArcanaeum_000018_20261205053826`
  - `Autosave3_..._Tamriel_000010_20261205053021`
  - `Autosave2_..._Arcanaeum_000010_...052434` (.skse only)
  - `..._HallofTheElements_000011_...044445` (.skse only)
- Console-only changes (helper globals, quest stages, `GO_CmpAelaWait` start/stop, `GO_CollegeAtMidden`) lived only in that session. Nothing was saved after them.
