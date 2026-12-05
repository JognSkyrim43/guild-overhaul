# Playtest 7: final pass on the pt6 fixes (College climax merges, Companions split / creek / Farkas / spar)

Date: 2026-12-05, 11:16-11:39. Windowed, one game process.
- Backup first: `backups/20261205-1116-pt7` (profiles + ModOrganizer.ini).
- SkyrimNet off through playtest-mode (`backups/20261205-111642-playtest-mode`). After the run `playtest-mode status`
  = OFF, `globalAIEnabled: true` (the skyrim-use host had already turned it off).
- OStim MCM and other mods' settings were not changed. OStimNet's Configure Scene never appeared (`ostimnet:ignore`).
- SkyrimNet "older save" box: Keep History (2x). "Jev Decision Request Failed / Global AI disabled" came up 6 times
  (shot 00); each closed with Ignore by real keys (SetForegroundWindow + keybd_event Right, Enter). skyrim-use's
  injected `press_key` does not reach it.
- Profile files after exit: MO2 moved `True Light.esp` again (plugins.txt line 78 -> 76, loadorder.txt 158 -> 156).
  Both restored byte-identical from the backup (MO2 closed, CRLF kept). modlist.txt and ModOrganizer.ini unchanged.
- No saves made, no autosaves written. All quest stages, flags, moves and the torch were console-only, unsaved.
- Evidence: shots in `playtest-7-shots/`, log copy `playtest-7-OStimVN.log`, all OStim orgasm events (from
  `3DCumFX.log`) in `playtest-7-shots/orgasm-events.txt`.

Driven with `OSVCall next` / `OSVCall choose <i>`, dialogue tools and the console.

## Results

| # | Check | Result |
|---|-------|--------|
| 1a | Drevis double spawns, stays the whole scene, removed after | PASS |
| 1b | Drevis double MMF merged climax: one each on `both-c` | **FAIL** (double 2, Drevis 2, player 1) |
| 2 | College moved MF climax (destruction-hard `d-finish-c`, male) | PASS (1 / 1 on the merged beat) |
| 3a | Caught at the new waterline marker | PASS (scene on the gravel bank, water in frame) |
| 3b | Aela's torch stowed during Caught, restored after | **FAIL** (helper stows it 5x, she re-equips it each time; lit torch in every sex beat) |
| 3c | Caught fin-yes climax split | PASS (Aela 1 on `-c`, player 1 on `-c2`) |
| 4a | Farkas intro chains to his own bed 0794AB | PASS (player 32 units from 000794AB) |
| 4b | Farkas climax split | PASS (player 1 on `come-c`, Farkas 1 on `come-c2`) |
| 5 | Spar win-come climax | PASS (Njada 1 on `-c`, player 1 on `-c2`) |
| 6a | Yard smoke: start to end, onEnd | PASS |
| 6b | Dice text location | PASS for the story; the Torvar invite still says "below the hall" (bug 3) |
| extra | Dice together3 split (new 3-beat split) | PASS (Ria / Njada / player 1 each, each on its beat) |

### 1. Drevis double (female save `nspdev_female`)
- Setup as pt6: `setstage OSVGuildCollege_Practicals 40`, 11:00, `coc WinterholdCollegeArcanaeum`. "Teach me to vanish
  properly." offered; natural start in OStimChair2PSittingStandingMF.
- Route: Muffle me too, ..., lap: Let it drop, double: Grab the double -> handoff. GO_Control 330, Papyrus
  `summoned Drevis (double) (FF000A73)`, `osvg-col-f-drevis-double` in AnubsAfFmmThrone-2 with 3 actors.
- `GetDisabled` FF000A73 = 0 during the scene (after the climax), `removed Drevis (double)` after the end, then
  `GetDisabled` = 1. PASS.
- Climax (shots A01, A02):

| time | event |
|---|---|
| 11:21:29.368 | `both`: excitement 100 for all three, stall all three |
| 11:21:38.592 | `both-c`: permit double, permit Drevis, climax Prisoner |
| 11:21:38.595 | OStim: node AnubsAfFmmThrone-5 -> -6 (the group-climax transition) |
| 11:21:38.626 | orgasm Drevis (double) |
| 11:21:39.286 | orgasm Drevis Neloren |
| 11:21:41.952 | orgasm Prisoner |
| 11:21:43.799 | orgasm Drevis (double) **(2nd)** |
| 11:21:45.105 | orgasm Drevis Neloren **(2nd)** |
| 11:21:48.098 | back to -5 |

- Counters 2 / 2 / 1 (A02). All five land within the `both-c` beat, so the timing is fine; the count is not.
- Cause: `both` sets excitement 100 on all three. `allow` on `both-c` lets the two men come at once on their own
  (+0.03 s, +0.7 s). Then the -6 transition climaxes every `climaxing`-tagged actor, so they come a second time.
- Fix idea: on `both-c` give the double and Drevis `hold` instead of `allow` (pt6 showed -6 climaxes stalled actors),
  or don't raise their excitement to 100 on `both`. Destruction-hard (check 2) used the same merge and was clean
  because its `allow` actor was not at 100 when the transition fired.

### 2. Destruction-hard `d-finish-c` (male save `nspdev_ostimvn_cinecam`)
- The save's Faralda is pre-MG01 (bridge greeting), so the topic was not offered. Started with Faralda selected:
  `OSVCall start osvg-col-destruction-hard` in the Hall of the Elements, 21:00, stage 20, `osvg.col.gate 2`. No onEnd
  (not a quest start). The natural start was not tested.
- Route: suck: Talk back, d-door: Let him hear you, d-flip, d-finish, d-finish-c, Leave her there.
- 11:37:50.943 `climax Faralda`, `permit Prisoner`; 50.947 node Doggy2-5 -> -6; 52.460 Prisoner, 52.466 Faralda;
  60.395 back to -5. Counters 1 / 1 (G02). PASS.
- The player's helmet and back-slung shield stay on and block the camera (G01, G02; known, pt6 bug 5).

### 3. Caught at the waterline (male save)
- Setup: `stopquest C00GiantAttack`, `setstage C00 30`, `setstage OSVGuildCompanions_Prey 5`, 19:00.
- deal-water: `pending/route/trick 1/1/1`, Prey 10, GO_Control 300, Papyrus `Aela hunt: moved to marker 1`.
  `sqv GO_CmpAelaWait` Running, priority 81, alias Aela. Marker is `FE48482E` in this load order.
- Aela 138 units from the marker; player set to the marker (4 units). `GO_CmpAtCreek` = 1. No giant-attack
  confound this time (quest stopped first).
- Aela had her bow in the left hand (type 7), no torch. I gave her a torch (`additem/equipitem 0001D4EC`, type 11)
  to exercise the stow.
- "Well? Here I am." offered; osvg-cmp-caught started. Route: Beg, water: Ask her to let you come, answer, fin-yes.
- Waterline: the scenes play on the gravel bank at the water's edge; water is in the foreground of B05. The new
  "slid down to the waterline / shallows" text fits (B04, B05). PASS. Shot B01 is the arrival view.
- Torch: FAIL.
  - Papyrus `Aela hunt: stowed light [Light < (0001D4EC)>]` at 5 beats (11:30:10, :37, :45, :31:03, :31:25).
  - Each time she has the torch back: lit in `kneel2` (sparks, B03), `water` (B04), `fin-yes-c` (B05), and held
    over the player's chest in `fin-yes-c2` (B06). `GetEquippedItemType left` = 11 again a few seconds after each stow.
  - Cause: `GO_HelperScript.psc` line 966 `aela.UnequipItem(lightItem, false, true)`. `abPreventEquip` is false, and
    an actor outdoors at night re-equips a torch from her inventory on her own.
  - Fix idea: `UnequipItem(lightItem, true, true)`, or move the torch(es) to a holding container for the hunt and
    give them back in RestoreAelaHuntLight. She had 2 of 0001D4EC.
  - "Restored after": no `restored light` line, because her left hand was never empty at the end (she had
    re-equipped it). After the hunt she is at Jorrvaskr holding a torch (type 11).
- Climax split (fin-yes): 11:30:45.602 `climax Aela` -> Aela 45.613 (node Cg2squatt-3, no transition);
  11:31:03.123 `climax Prisoner` -> Prisoner 03.385. 1 / 1 each on its beat. PASS.
- onEnd: losses 1, runs 1, pending/route/trick 0, trophy 1, me.lead -2, globals 1/2, Prey 20, GO_Control 300,
  `moved to marker 2`. `GO_CmpAelaWait` Stopped, alias NONE. Aela `getdistance 000A3ECF` = 0. deal lines back.

### 4. Farkas (female save)
- `setstage C01 200`, `setstage C00 30` (Whelp 5), 21:00, `coc WhiterunJorrvaskrBasement`, Farkas moved to his chair
  0007954B (365 units from his bed).
- "Two mugs, Farkas? Waiting for someone?" -> `osvg-cmp-farkas` `door` on the standing idle (D01). Next:
  `chain: osvg-cmp-farkas -> osvg-cmp-farkas-bed (to a bed within 800) (a given reference first)`, then
  `chain: thread 0 plays osvg-cmp-farkas-bed (on the new furniture)`, AnubsAfBedP-1.
- `player.getdistance 000794AB` = 32.5. His own bed. PASS (D02). Tested at 21:00, the hour pt6 failed.
- Route: Slower, slow, slow-mouth, slow2, ride, fear, come, come-c, come-c2, Go before Tilma's up.
- Climax: 11:24:19.315 `climax Prisoner` (node Bmissedge-3) -> 19.323; 11:24:37.885 `climax Farkas` -> 37.896.
  1 / 1 (D05). PASS.
- Camera clipped into the wall / the bed's rug in several beats (D01, D04, D05); the poses could not be checked well.

### 5. Spar win-come (male save)
- 10:00, `stopcombat` Njada and Athis (vanilla brawl), yard. "Second round?..." -> osvg-cmp-spar.
- Route: bout, rule: Fight dirty, win-mouth, win-mouth2, win-anal: Keep his name out of it, win-come, -c, -c2,
  Let her go, after.
- 11:33:03.827 `climax Njada` -> 03.837 (Doganal2-3); 11:33:21.067 `climax Prisoner` -> 21.942. 1 / 1 (C01, C02).
  PASS.
- Njada keeps her helmet on (C01, C02).

### 6. Smoke
- Yard (male): Aela at 19:00 in the training yard. Route: Let her catch you, caught-kneel, caught-deep, caught-ride:
  Don't give them a word, caught-quiet, caught-come, caught-come-c, caught-done, morning.
  - Aela 1 (11:27:23.430), player 1 (11:27:40.138), each on its beat.
  - End: `yard 1`, `yard.with 1`, Whelp 10; dice-invite / dice-f / spar / spar-athis lines show. PASS (F01, F02).
- Dice (male): Torvar "I hear there's a game below the hall." -> "Come down after dark." Then 20:30 in the main hall,
  Ria moved in, Njada "Deal me in." -> osvg-cmp-dice, tt_ffm_regular, 3 actors.
  - Opening line: "In the mead hall, by the last lamp on the long table..." and the scene plays at the long table in
    the main hall (E01). Story text PASS.
  - Route: Show the table, bench, ria-mouth, njada-steal: Both together, together2, together3, -c, -c2, -c3,
    The debt's paid, morning. Ria 11:35:30.071, Njada 43.460, player 55.651: 1 each on its beat (E02).
  - End: Whelp 30.

## New bugs, ranked

1. **HIGH: Drevis double group climax 2 / 2 / 1.** `both` raises the men to excitement 100 and `both-c` lets them
   (`allow`), so they come at once and again in the -6 transition. Use `hold` for both men on `both-c` (or keep their
   excitement below 100 on `both`).
2. **MEDIUM: Aela's torch is not stowed.** `UnequipItem(..., abPreventEquip=false)`; she re-equips it within seconds,
   five times. Lit torch over both bodies in every Caught beat. Fix in `GO_HelperScript.psc` StowAelaHuntLight.
3. **LOW: dice invite text.** Torvar's topic "I hear there's a game below the hall." and his reply "Come down after
   dark" still put the game below; the story now says "In the mead hall". (Also the `table` line "Tilma has banked
   the fire and gone down to bed": at 20:30 Tilma was still in the hall.)
4. **LOW (known): equipment.** Player helmet and back shield (all male scenes; the shield blocks the camera in
   destruction-hard), Njada's helmet.
5. **Test-only:**
   - The SkyrimNet Global AI disabled window came up 6 times and needs real keys.
   - `dialogue_select`: the reply comes about 10 s late; `dialogue_wait` returns `topics` at once, so it looks ignored.
     One select plus a ~12 s wait works; a second select is not needed.
   - Twice `page: director: unknown script '<id>'` right after a page reload at scene start (yard, destruction-hard);
     the first beat played normally both times.

## Untested
- Destruction-hard through its natural quest start (Faralda topic, onEnd stage 30); the male save's Faralda is pre-MG01.
- Restoration `release-c` and the other College swaps listed in pt4-pack-fixes "pt6" (conj-he-lead, destruction-ff
  rushed, f-drevis peak, f-onmund peak-slow, f-urag bite, gate-ff taken-c, retake-ff kneel-2), soft-night-ff close-c,
  destruction-hard-ff.
- Caught other finishes (fin-held / fin-bored / fin-again), again2 split, the FF Caught.
- A natural night torch on Aela (I equipped one); torch restore after a hunt that started with her hand free.
- Farkas at 19:00-20:00, farkas-mm; Farkas `stay` branch.
- Yard won route and caught-again split, yard-vilkas; spar win-again, loss routes, spar-athis(-mm); dice turns, dice-f.
- Repeated hunt after the cooldown, save/reload at the creek, call-off after the helper change.
- Carried from pt6: Prey startsAfter via C03, deal-stones, hoods (pt5).
