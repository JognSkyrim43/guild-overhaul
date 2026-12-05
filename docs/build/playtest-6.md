# Playtest 6: Drevis double fix + Guild Companions first run

Date: 2026-12-05, 10:19-10:42. Windowed, one game process.
- Backup first: `backups/20261205-1018-pt6` (profiles + ModOrganizer.ini).
- SkyrimNet off through playtest-mode during the run (backup `backups/20261205-101847-playtest-mode`). Afterwards
  playtest-mode reports OFF and `globalAIEnabled: true`.
- OStim MCM and other mods' settings were not changed. OStimNet's Configure Scene never appeared (`ostimnet:ignore`).
- SkyrimNet "older save" box: Keep History (twice). Its "Jev Decision Request Failed / Global AI disabled" window came
  up 3 times (shot 00). Each was closed with Ignore, by real keys sent to the game window (Right, Enter).
- Profile files after exit: plugins.txt, loadorder.txt, modlist.txt and ModOrganizer.ini are byte-identical to the
  backup. MO2 did not reorder anything, so nothing was restored.
- No nspdev saves made. Engine autosaves: see the end.
- Evidence: shots in `playtest-6-shots/` (00, A01-A10, B01-B29), log copy `playtest-6-OStimVN.log`, OStim orgasm events
  from `3DCumFX.log` in `playtest-6-shots/orgasm-events.txt`, Papyrus lines quoted below.

Driven with `OSVCall next` / `OSVCall choose <i>` (whole beats), dialogue tools and the console.

## Results

| # | Check | Result |
|---|-------|--------|
| A1 | f-drevis natural start, Arcanaeum 11:00 | PASS |
| A2 | Double spawns, joins the 3-actor scene, stays the whole scene | PASS |
| A3 | Double removed after the thread ends, "removed Drevis (double)" | PASS |
| A4 | 3-actor climaxes once each, in order, on their own beat | FAIL (worse than pt5: 3 / 3 / 3) |
| B1a | Whelp starts by startsAfter (C00 >= 30) | PASS |
| B1b | yard topic with Aela 19:00 outdoors, osvg-cmp-yard to the end, onEnd | PASS |
| B2a | deal-water -> helper moves Aela to the creek marker | PASS (after removing a save-state confound) |
| B2b | creek topic -> osvg-cmp-caught to the end, onEnd | PASS |
| B2c | `water` beat pose: rider matches the text | PASS (BillyyCggrind-3, not the fallback) |
| B2d | Aela back at Jorrvaskr afterwards, wait quest stopped | PASS |
| B2e | call-off path | PASS |
| B3a | Farkas F start in the living quarters, bed found | PASS, but not his bed (bug 3) |
| B3b | seated choice beat, then a pace branch | PASS |
| B4a | spar (Njada) win route to the end | PASS |
| B4b | cut from the standing bout to the next beat (Astra 5) | PASS for the win route, see notes |
| B5 | dice-invite, then dice MFF with Ria present | PASS |
| - | MF "now + now" climax beats | FAIL in 3 of 5 (bug 2) |

### Part A. Drevis double (female save `nspdev_female`)
- Setup: `setstage OSVGuildCollege_Practicals 40` (save was at 5), `set gamehour to 11`, `coc WinterholdCollegeArcanaeum`.
  Drevis was in the Arcanaeum on his own (467 units). "Teach me to vanish properly." was offered; the story started in
  OStimChair2PSittingStandingMF (natural start: PASS).
- Route: Muffle me too, ..., lap: Let it drop, double: Grab the double -> handoff (end).
- Ending applied: `GO_ArgIndex 3`, `GO_ArgMarker -1`, `GO_Control 330`. Papyrus: `command 330`,
  `summoned Drevis (double) (FF0008F5)`. VN: `osvg-col-f-drevis-double` started in AnubsAfFmmThrone-2 with 3 actors
  (page header: Drevis (double), Drevis Neloren, Prisoner; shot A03).
- `GetDisabled` on FF0008F5 = 0 during the scene, also at `fade` ~2 min after the summon (past the 60 s join deadline).
- Scene end 10:25:07.3. `removed Drevis (double)` about 7 s later. `GetDisabled` = 1 afterwards (shot A10).
  Playtest 5 bug 1 is fixed.

**Climax order, FAIL.** VN calls against OStim orgasm events:

| beat | VN | OStim orgasm | counters (double / Drevis / player) |
|---|---|---|---|
| both 10:23:17 | stall all, excitement 100 | none in 24 s | - / - / - (shot A05) |
| both-c 10:23:41.5 | climax Prisoner, stall the two Drevises | Prisoner + Drevis Neloren 10:23:43.15 | - / 1 / 1 (A06) |
| both-c2 10:24:11.4 | climax double, stall Drevis | double 10:24:11.45; Prisoner + Drevis 10:24:14.7; double 10:24:17.1 | 2 / 2 / 2 (A07) |
| both-c3 10:24:39.1 | climax Drevis Neloren | all three 10:24:40.68 | 3 / 3 / 3 (A08) |

- So the double was not the cause. Every OStim orgasm in this scene drags the other actors along.
- Likely cause: the scene data. `AnubsAfFmmThrone-5` has `autoTransitions: {climax: AnubsAfFmmThrone-6}` on all three
  actors. `-6` is a 9.3 s transition scene where all three actors carry the tag `climaxing` and there is no navigation
  out. One climax sends the whole cast through a group climax, and VN's stall does not stop it.
  - The 1.5 s delay seen in pt5 is this transition.
- Pose side effect: after the first climax the pair is left standing hand in hand at the chair (shots A07, A08). The
  both-c2 / both-c3 texts ("spills in your ass", "the one under you floods your cunt") no longer match.
- Fix idea (pack): pick a 3P scene without a group-climax autoTransition for `both`..`both-c3`. Or re-`jump` each -c beat
  back to Throne-5. A VN-side option: suppress OStim's climax autoTransition while an actor is stalled.

### Part B. Companions (male save `nspdev_ostimvn_cinecam`; Farkas on `nspdev_female`)

Save-state notes (both saves): C00 is at 1, and the vanilla giant fight at Pelagia Farm (`C00GiantAttack`) is still
running. Njada and Athis are in the vanilla Jorrvaskr brawl. For the test I used, console only and never saved:
- `setstage C00 30` (starts Whelp through startsAfter)
- `setstage OSVGuildCompanions_Prey 5` (to avoid running vanilla C03 fragments)
- `stopquest C00GiantAttack`
- `stopcombat` on Njada and Athis
- `moveto` for Aela, Ria and Farkas
- `setstage C01 200` on the female save

**1. Whelp + yard.**
- `setstage C00 30`, then VN logged `OSVGuildCompanions_Whelp stage 5 (starts after C00 at stage 30)`.
  `sqv`: Running, stage 5.
- 19:00 on the porch (outdoors, Jorrvaskr): "You keep sniffing in my direction, Huntress." offered (B01). The Prey deal
  lines were hidden (correct).
- Route: Let her catch you, then Answer Torvar (loud), then caught-come, caught-again, caught-again-2, morning.
- Flags: `yard.chase 2`, `yard.loud 1`, `mark 1`, then at the end `yard 1`, `yard.with 1`.
- onEnd: Whelp stage 10. Lines afterwards: yard hidden; dice-invite, dice-f, spar, spar-athis shown.
- Pose vs text:
  - wager kiss (B02) OK.
  - caught-kneel standing cunnilingus OK (B03).
  - caught-ride cowgirl OK, but on the porch stairs with clipping into the steps (B04).
  - come and again OK (B05, B06).
  - The text says "wet grass" while the place is the porch.
- Climaxes: caught-come Aela + player at the same ms, caught-again-2 within 150 ms. Once each. OK.

**2. Prey.**
- deal-water (19:46, Aela): onEnd `pending/route/trick 1/1/1`, Prey stage 10, globals 1/1, `GO_Control 300`.
  Papyrus `Aela hunt: moved to marker 1`. `sqv GO_CmpAelaWait`: Running, alias Aela.
- **Confound:** 40 s later Aela was 6,300 units from the marker, back at Pelagia Farm with Farkas, Ria and the dead
  giant. The vanilla `C00GiantAttack` package beats the wait quest's stay package.
  - After `stopquest C00GiantAttack` and re-sending `GO_Control 300` (index 1, marker 1), she stayed 226 units from
    the marker. `GO_CmpAtCreek` = 1 (B08).
  - On a real run C00 is long done before C03 200, so this is a test-save issue. It still shows that any quest package
    with higher priority wins over the hunt (see bug 6).
- Marker spot: grass on the bank under Whiterun's walls; the river is about 10 m south (B09, B10).
- Creek topic "Well? Here I am." offered (creek hidden indoors, correct). osvg-cmp-caught with trick water ->
  `trick.water = 1`.
- Route: Beg, then water, Ask her to let you come, answer, fin-yes, dress.
- `water` ran **BillyyCggrind-3** (the preferred clip, not the fallback). Aela kneels astride the lying player: rider and
  position match the text (B14). The bank cowgirl matches too (B13).
- But the scenes play on dry grass. "You kneel in the shallows", "Icy water licks at your shoulders" don't match where
  the actors are (B11, B14).
- Aela keeps her lit torch through the whole scene. Flames and sparks over both bodies (B11, B13, B14, B15).
- onEnd: Prey stage 20; pending/route/trick 0; runs 1; losses 1; trophy 1; `me.lead` -1 -> -2; globals 1/2; 300.
  Papyrus `moved to marker 2`.
  - `sqv GO_CmpAelaWait`: Stopped, alias empty.
  - Aela `getincell WhiterunJorrvaskrBasement` = 1, `getdistance 000A3ECF` = 0.
  - deal lines shown again, with a 24 h cooldown (`rests until day 1.83`).
- Call-off: `OSVCall flag osvg.cmp.prey.pending 1`, Aela at Jorrvaskr offered "Call it off. Not today." Reply as
  written; onEnd cleared flags and sent 300 marker 2. Papyrus `command 300`, `moved to marker 2`. PASS.
  - The helper ran only after a SkyrimNet popup that had paused Papyrus was closed.

**3. Farkas (F, female save).**
- 21:00, living quarters. Farkas moved by his chair 0007954B, 249 units from his bed 000794AB.
- "Two mugs, Farkas? Waiting for someone?" offered; story started in AnubsAfBedP-1 on a bed (B25).
- **The bed was 000794AA** (base 000F50F9, at 1251, -977): the player ended 49 units from it and 847 from Farkas's
  own bed. Farkas's bed was ~335 units away and was not used.
- clasp (OStimSingleBedLeft2PBothSittingKissMF): seated together, kiss (B26). Slower -> BillyyBlaysidebj-1 (B27): the
  player beside him, hand on his cock, "Sit back. Let me." Matches.
- ride / fear OK (B28); come missionary at the bed edge OK (B29).
- Leave before Tilma: `farkas.night = 1`, line hidden. No onEnd (none defined).

**4. Spar (Njada, win route).**
- 10:00, yard. "Second round?..." offered. Route: bout, Fight dirty, win-mouth, win-mouth2, win-anal, Bring up Athis,
  win-come, Let her go, after.
- Flags `spar.rival 1`, `spar.with 1`; spar and spar-athis lines hidden afterwards.
- Astra 5 (the cut):
  - `bout` and `rule` play OCR_MF_BasicIdle. The text describes a fight ("a jab to the ribs, a shoulder in your
    chest"), so the bout itself is two people standing and talking (B20).
  - `dirty` is a text-only beat on the same idle ("she goes down hard on her hands and both knees", B21).
  - Then `win-mouth` jumps straight to BillyyDogbj-2 (B22).
  - The narrated beat makes the jump readable. But nothing on screen shows the fall, and Njada is still in full
    armour in win-mouth. She is undressed at win-anal.
  - Verdict: acceptable for the win route. The loss route was not previewed.
- Sex beats on the yard's stone stairs (B22-B24); poses match the text.

**5. Dice (MFF, male).**
- dice-invite with Torvar (no hour gate): `dice.ready 1`, Whelp stage 20; dice line shown.
- After stopping the brawl and moving Ria into the hall (1,110 units), Njada's "Deal me in." started osvg-cmp-dice in
  tt_ffm_regular with **3 actors: Prisoner, Ria, Njada** (B16).
- Route: Show the table, bench, ria-mouth, njada-steal, Both together, together2, together3, debt, The debt's paid,
  morning.
- together3: all three come within 12 ms, once each (B19).
- End: `dice 1`, `dice.how 1`, `dice.ready 0`, `torvar.debt 2`, Whelp stage 30.
- Poses match (B17, B18, B19). The text opens "Below the mead hall"; the scene runs in the main hall.

## New bugs, ranked

1. **HIGH: 3-actor climax order still broken (Drevis double MMF), now 3 / 3 / 3.**
   - Cause: AnubsAfFmmThrone-5's climax autoTransition to the group-climax scene -6.
   - The double fix is fine. Details and fix ideas are in Part A.
2. **MEDIUM: MF "now + now" climax beats make the player come twice.**
   - Seen in caught fin-yes, spar win-come and farkas come.
   - Pattern: player at +0.03 s, the NPC at +3.2 s, the player again at +1.3-4.7 s after that.
   - Counters end at 2 / 1 (B15, B24, B29). The yard (Amazon2 / Rcgsquatup) and dice beats were clean.
   - Probably the same autoTransition mechanism on the Billyy clips used there; check those scenes' `climax`
     autoTransitions.
   - Also, the Companions pack has not had the College "split climax beats" pass, so climaxes land on build-up text
     (e.g. farkas `come` text is "You pull him over on top of you").
3. **MEDIUM: Farkas's story didn't use Farkas's bed.**
   - OStim/VN picked 000794AA (base 000F50F9), about 770 units from Farkas, not his own 000794AB (about 335).
   - Likely his own bed was reserved by his 21:00 sleep package, or ranked lower.
   - The text says "his narrow bed". Consider preferring the bed he owns, or test at 19:00-20:00.
4. **MEDIUM: Caught plays on dry grass.**
   - The creek marker is on the bank and the river is ~10 m south.
   - Kneel / water / dress talk about shallows, water at the shoulders, a cloak half in the water.
   - Fix ideas: move `GO_CmpCreekMarker` to the waterline, or soften the text.
5. **LOW-MEDIUM: equipped items stay through scenes.**
   - Aela's lit torch (fire over the bodies in every Caught beat).
   - The player's helmet and back-slung shield (yard, dice, spar).
   - Related to the pt5 hood bug.
6. **LOW: the hunt wait quest loses to higher-priority quest packages.**
   - Only seen with `C00GiantAttack` (save-state).
   - A real game could meet other Aela quest packages (radiant CR quests, C04+).
7. **LOW: locations.** Yard sex on the porch / yard stairs clips into the steps (B04). Dice text "below the mead hall"
   vs the main hall. Spar `bout` is an idle, not a fight.
8. **Test-only:**
   - SkyrimNet's Global AI disabled window still recurs (3x). While it is open, Papyrus is paused.
   - skyrim-use `dialogue_select` was ignored on the first call each time; the second call went through.

## Untested
- Prey startsAfter via C03 >= 200 (started by setstage instead), deal-stones / trick stones, the FF Caught version,
  repeated hunt after the 24 h cooldown, save/reload during a hunt, interrupted Caught.
- yard-vilkas (F), Run for real route; spar loss routes (Astra 5 loss preview) and spar-athis / -mm; dice-f (MMF);
  farkas hard route and the -mm version; mm-on.
- Farkas with his own bed free (19:00-20:00).
- Drevis double: a manually ended double scene; stage 330 with the story unavailable.
- College items carried from pt5 (hoods, Onmund supper, eyes vow).

## Instance side effects
- Engine autosaves in `profiles/Nordic Souls 3 PBR-devtools/saves/` (rotation replaced two older ones):
  - `Autosave2_..._WhiterunWorld_000010_20261205062657` (.ess/.skse), replacing
    `Autosave2_..._WinterholdCollegeMidden01_..._20261205055935.ess`
  - `Autosave3_..._WhiterunWorld_000019_20261205063625` (.ess/.skse), replacing
    `Autosave3_..._WinterholdCollegeArcanaeum_..._20261205060643.ess`
- All quest-stage, flag and actor moves were console-only in an unsaved session.
