# Playtest 1: College slice (Guild Overhaul + guild-college pack)

2026-12-05, 06:24-06:47. One windowed session with no crash. SkyrimNet was off through `playtest-mode` (on before the run; off and verified after: `globalAIEnabled: true`). Start save: `nspdev_ostimvn_cinecam` (male Nord). Test save: `nspdev_pt1_base`, taken after the helper checks and before any MG01 change. MG01 was moved only on that copy.

Evidence:
- screenshots: `build/playtest-1-shots/NN-*.png`
- OStim VN log copy: `build/playtest-1-OStimVN.log`
- Papyrus lines are quoted inline below.

Driving: `OSVCall next` / `OSVCall choose i`, console, and real mouse clicks for Magelight popups.

## Results per check

| # | check | result |
|---|---|---|
| 1 | Load | **PASS** |
| 2a | Helper: repeated stage | **PASS** |
| 2b | Events after save/load | **PASS** (partly) |
| 2c | Invisibility 350/360 | **PARTIAL**: plugin not rebuilt; alpha works through the flag mailbox; fx fails |
| 2d | Summon 330 / dismiss 340 | **PASS**, one minor bug |
| 3 | Gate (Faralda bridge) + enrolment conditional lines | **PASS** for mechanics, but see bug B1 |
| 4 | Restoration vow (onClimax in a sequence, noBack) | **FAIL**: the sequence ends at once (B2), the story dies at the player's climax (B1). noBack Back-lock **PASS** |
| 5 | Conjuration | **PARTIAL**: contract and summon PASS; the "Face" prompt never appears (B4); the scene plays when started by console; text and animation roles mismatch (B5) |
| 6 | Animation samples | done, notes below |

### 1. Load: PASS

- No crash. `OStimVN 0.9.0 loaded`.
- `quests: pack guild-college: 2 quests, 21 starts (plugin OSVGuildCollege.esp)`; `scripts: 78 scripts ... 19 packs`. The scene check is clean (`0 versions off`).
- `GO_Helper` (FE484828) and `GO_Control` (FE484829) are running. Papyrus shows `[GO_Helper] helper started` (twice).
- `OSVGuildCollege_Practicals` is running at stage 5. `OSVGuildCollege_Conjuration` is present (stage 10 later).

### 2. Helper

- **Repeated stage: PASS.** `setstage GO_Control 100` ×2 took gold from 0 to 100 to 200, with two `[GO_Helper] command 100` lines.
- **After a save and load: PASS.**
  - On load the helper logs `[GO_Helper] visible [Actor <(00000014)>]` (the load handler ran).
  - A 3rd `command 100` after the load worked.
  - Every later mailbox and `ostim_thread_end` reaction happened after this load, so the events are registered.
- **Invisibility: PARTIAL.**
  - `setstage GO_Control 350` gives `Stage 350 not found`. The installed `GuildOverhaul.esp` (05:02) has no stages 350/360 and no `GO_InvisEffect` / `GO_InvisSpell` (bug B3).
  - Through the flag mailbox (`osvg.do 350`, set with `OSVCall flag` before the gate story), the end of the story logged `command 350`, then `invisible ... alpha 0.150000`. The player was visibly transparent (shot 08).
  - Alpha holds inside the next scene (shots 09, 18). The scene end restores it (`visible`), and so does a load.
  - `osvg.do 360` ran too (`command 360`, `visible`).
  - **The fx variant failed silently.** With `osvg.arg.fx 1`: no ability on the player, and no log line saying the spell form is missing.
- **Summon: PASS, with a minor bug.**
  - `GO_ArgIndex 1` + 330 places a female dremora at the player (`summoned [Form <(FE48482A)>]`, shot 01). The body and head read as female: long hair, face paint, female armour. The male-head risk did **not** show.
  - 340 removes her.
  - Minor bug: the summon shader errors with `(FF00245F): does not have 3d and cannot have an effect shader played on it` (`GO_HelperScript.psc` line 722). The shader plays before the 3D loads, so there is no summon effect.
  - OStim accepts her: a full MF scene ran with her and the strap-on equipped (check 5).

### 3. Gate: PASS for mechanics (see B1)

- **Start conditions.** At MG01 stage 0 the vanilla intro is a blocking topic, so the bridge option is not offered. After the intro (MG01 stage 23, "Cast a Fear spell"), "What about a different kind of magic?" shows next to vanilla's options, and the story starts. The `ostimnet:ignore` metadata worked: no Configure Scene dialog.
- **Run 1** ("Let her make the move"): lines, choices and scene moves all worked. Then `taken` sets `climax player: now`, and **the OStim thread ends 4.8 s later** (`scene end`, `OSV_ScriptEnd (osvg-col-gate, 0)`, "end effects wait for another try"). This is bug B1.
- **Run 2** ("Take her by the robe", then "Ask for her verdict", then "Own what you chose"; this path has no player climax):
  - `flag osvg.col.gate = 1`, `osvg.col.gate.credit = 1`.
  - The ending override applied: `Faralda's affection 0 -> 8` (the onEnd -2 was correctly replaced).
  - `OSVGuildCollege_Practicals stage 10`.
  - The start lines re-gated: bridge hidden, vouched shown, enrol hidden.
- **Enrolment (Mirabelle, after `setstage MG01 200` on the copy):**
  - Only "Faralda said you'd have a place for me." is offered. "Is there an additional programme?" is hidden. **PASS.**
  - **Conditional lines: PASS.** The gate=1 lines show (shot 09: "Faralda sent a note ahead of you. One word..."), and the gate=2 line is skipped (shot 10: it goes straight to "Questions first...").
  - Choosing Conjuration set `osvg.col.spec 3` and re-gated the Phinis starts (`conjuration-spec` shown, `conjuration` hidden). Stage 20 was applied at the end.

### 4. Restoration vow: FAIL

- The option shows (stage 30, 16:00) in Colette's quarters, Hall of Countenance.
- **The sequence `OSVG_Col_Vow_MF` (one scene, 19 s) ended after about 0.7-0.85 s** in both runs:
  - unassisted: `sequence -> OSVG_Col_Vow_MF` 06:40:13.398, `jump -> OStim2PReverseCowgirlMF` (count) 06:40:14.245
  - assisted: 06:42:30.065 to 06:42:30.745

  So the vow window is practically zero, and no climax can fall into it. This is bug B2.
- **The onClimax jump during a sequence was NOT RUN.** I couldn't force a climax inside the 0.7 s window: `cgf` is not available in this setup (`Script command "cgf" not found`).
- **noBack: PASS.** On `count` (noBack) the Back arrow is greyed out on its first line (shot 13).
- **Both runs then died at `release` / `a-release` (`climax player: now`)**: the scene ends 4.8 s later, the story ends with 0, stage 40 is not set, and the afterglow and coda beats are never seen. This is bug B1.

### 5. Conjuration: PARTIAL

- **Contract: PASS.**
  - Phinis (Arcanaeum, 21:00) offers "Mirabelle says you have my practical." The MM version `osvg-col-conj-contract-mm` plays.
  - The pact choices set flags. At the end: `osvg.do 330`, `osvg.arg.index 1`, `summoned 1`, and the quest `OSVGuildCollege_Conjuration stage 10`.
  - The helper ran `command 330` and summoned the female dremora. The same 3D shader error appeared again.
- **"Face" interact: FAIL** (shot 14).
  - The crosshair prompt on the dremora stays "Talk"; there is no "Face". Activating did nothing useful.
  - The conditions I checked all pass: `player.hasperk FE485842` = 1, the gate global `FE485845` = 1, quest stage 10, the base is FE48482A, and the perk entry conditions match (read with houseCARL).
  - The cause is not found (bug B4).
- **Story by console** (`prid` the dremora, `OSVCall check` returns "", then `OSVCall start osvg-col-conj-she-taken`):
  - The scene plays, with `equip Dremora strapon`.
  - The title shows "Contract: Her Lead"; the file has that title for `she-taken`.
  - I played `arrive` → `hold` → `kneel` → `strap` → `bend`, then ended it with the End button.

### 6. Animation and furniture samples

| shot | beat / scene | notes |
|---|---|---|
| 03 | gate `wind` OARE_StandingHolding | aligned |
| 04 | gate `held` AnubsMbf-1 | aligned against the parapet. The player keeps the **helmet** while undressed (seen in every scene) |
| 05 | gate `mouth` AnubsMbf-2 | aligned, camera very low |
| 06 | gate `kneel` AnubsD6s-3 | camera straight down behind the player; Faralda is completely hidden |
| 07 | gate `parapet` BillyyLegup-2 | good alignment, good framing |
| 11 / 12 | restoration in Colette's room | cinematic camera **inside the wall** for `briefing` (cramped room); later beats are framed tight and dark |
| 16 | conj `kneel` OARE_MaleStandingFemaleSquatting | text/role mismatch (B5) |
| 17 | conj `bend` OARE_StandingSexForwardBend | text/role mismatch (B5); the dremora clips into a chair |

## Bugs, ranked

**B1 (blocker): a male climax mid-story ends the OStim scene.**
- Repro: any beat with `climax: {player: "now"}` before the end, for example gate `taken`, restoration `release` / `a-release`, or conjuration `peak`. About 4.8 s later the log shows `scene end` and `OSV_ScriptEnd (..., 0)`, and no onEnd is applied.
- Cause: OStim NG `ThreadActorClimax.cpp` calls `thread->setStopTimer(4000)` when `endOnMaleOrgasm` (MCM `SetEndOnOrgasm`, default **1** in this list) is set. OStim VN does nothing against it.
- Effect: in Restoration, the vow route can never reach stage 40. Every story that climaxes the male player before its last beat is cut short. A natural climax under `allow` triggers it too.
- Fix options:
  1. In OStim VN (preferred): while a story runs, cancel or extend the thread's stop timer after a climax, or ask OStim for a per-thread "no end on climax" (OStim's `endAfterSequence` exists; there is no climax flag, so this may need an upstream PR or a hook).
  2. In the stories: move player "now" climaxes to the last beat.

  Do not change the user's OStim MCM.

**B2 (blocker for the vow): a one-scene sequence ends at once.**
- Repro: restoration `test` / `assisted-test` → `sequence -> OSVG_Col_Vow_MF`, and the next beat follows about 0.7 s later.
- Cause: OStim NG `Thread::playSequence` with `NavigateTo` builds the route to the first scene and gives that scene the route step's duration, not the sequence's 19 s. With one scene the queue is then empty, so `inSequence` is cleared and the page's `seqTick` sees the end.
- Fix options: pack side, make the sequence two entries (a short lead-in, then the hold scene with `duration: 19`); or DLL side, call `PlaySequence` with `NavigateTo = false` for these. Then retest onClimax during the sequence.
- Files: `Guild College (Claude)/SKSE/Plugins/OStim/sequences/OSVG_Col_Vow_MF.json` (and `_FF`).

**B3 (high): the installed `GuildOverhaul.esp` is stale.**
- The file dates from 05:02. It is byte-identical to `projects/guild-overhaul/plugin/` and to the backup.
- It has no GO_Control stages 350/360 and no `GO_InvisEffect` (00082C) / `GO_InvisSpell` (00082D).
- The changelog entry "06:15 playtest prep" says the plugin was rebuilt with them, but that write never landed. The .pex files (06:10) are new.
- Effect: `setstage GO_Control 350` returns "Stage 350 not found"; stories that use `onEnd.quests 350` will fail; the `osvg.arg.fx` ability silently does nothing.
- Fix: re-run the houseCARL create for `plugin/invis.json` + `control.json` into the mod folder, copy it to `plugin/`, then check the form ids.
- Also: the helper should log when `GetFormFromFile(0x82D)` returns None.

**B4 (high): the conjuration "Face" activate prompt never shows.**
- Repro: after the contract (quest stage 10, gate `FE485845` = 1, perk FE485842 present), look at the summoned female dremora. The prompt says "Talk".
- Nothing checked so far explains it. Next things to try:
  - a higher-priority Activate/ReplaceDefault perk from another mod (the list has a "talk to summons" ability, `talkToSummonsSpell`)
  - `Priority 0` on our entries
  - a placed reference from `PlaceAtMe` versus `GetIsID`

  Compare with the working dog "Pet" entry (`OSVEx_Meeko`) in game: is it Talk or Pet on a dog? Without this the whole conjuration route is unreachable by a player.

**B5 (medium): text and animation disagree on roles in `osvg-col-conj-she-taken`.**
- `kneel`: the text says "you're squatting at her feet", but the scene has the male standing and the female squatting (shot 16).
- `strap` / `bend`: the text has her pegging the player (and the strap-on is equipped), but OARE_StandingSexForwardBend has the player behind her (shot 17).
- Pick FM/pegging scenes (as the retake did, DECISIONS #19), or rewrite the text. Check `he-taken` and the FF versions the same way.

**B6 (medium): restoration plays in Colette's cramped quarters.**
- The cinematic camera sits in the wall (shot 11) and the framing stays dark and tight.
- Cause: `where.places` matches the Hall of Countenance (her room) at 15-20h.
- Fix: limit the start to the Hall of the Elements (her lecture spot), or set furniture/positions.

**B7 (low): the helper's summon shader plays before the 3D loads.**
- Effect: no summon visual, and a Papyrus error each time (`GO_HelperScript.psc` 722).
- Fix: wait for `Is3DLoaded()` (with a timeout) before `Play`.

**B8 (low): the helmet stays on in undressed scenes.**
- The undress slots `01C80000` / `0C030004` leave the head slot, so the player is naked in a helmet.
- Either add the head slot (30/31 → 0x1/0x2) for the sex beats, or accept it.

**B9 (low): the camera hides the partner in `AnubsD6s-3`** (gate `kneel`, shot 06).

**B10 (low): the specialization never reaches the helper.**
- Enrolment sets only the flag `osvg.col.spec`; it doesn't run stage 140 / `osvg.do 140`, so `GO_ColSpecialization` stays 0 and the x2 credits won't apply.
- Fix: add `osvg.do: 140, osvg.arg.school: N` to the school choices.

**B11 (low): the vow mode isn't used.** The restoration `test` beats are not called `vow*`, so the helper's vow mode and race grading never run for Colette; the story sets `osvg.col.grade.restoration` itself. This may be intended; if so, the README's "vow (Colette's vow)" line is stale.

Not ours, but seen:
- **Jev popup.** With AI off, SkyrimNet's "Jev Decision Request Failed" Magelight popup opens on cell changes and over scenes (shots 00, 02). Close it with Ignore (keys don't reach it; a mouse click does).
- **SkyNet message box.** "SkyNet has detected an older save" asks on every load: answer Keep History.
- **Vanilla blocking intros.** MG01 Faralda (stage 0) and Colette's first greeting are blocking topics, so a fresh character must finish them before the pack's options appear. This works as intended, but tell players.

## Untested

- The onClimax jump that stops a running sequence (blocked by B2; and `cgf` isn't available to force a climax).
- The rest of the restoration route: afterglow / coda / notes / settle, `broke`, retake ladder flags, stage 40.
- Exam grading and rewards: no graded `race` / `vow` / `window` beat ran; `GO_AutoReward`, stage 120/130/500.
- The conjuration starts through the player path ("Face", B4): term / noterm / overtime, the `Dismiss` entry, stage 20/30, `osvg.do 120`, and 340 from onEnd.
- `GO_DremoraM` (male) appearance and scenes.
- `destruction`, `destruction-hard`, `retake`, `after-class`, `soft-night`, the dawn hour starts, morning mail.
- Gate route "Break her spell" (noBack) and the `failed` ending (gate=2 lines in enrolment).
- The fx invisibility (needs B3 fixed): do guards still notice the player?
- `osvg.arg.actor` -2 (invisible dremora).
- FF versions (female player).
