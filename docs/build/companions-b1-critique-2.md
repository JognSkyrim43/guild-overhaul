# Companions batch 1, critique 2 (Opus, 2026-12-05)

Pack: `out/studio/guild-companions` as of the critique-1 fixes (`companions-crit1-fixes.md`). I read every beat of all
11 scripts again and mapped every sex beat's scene to its OStimNet description, with the actors put in slot order
(`setup.positions`). For the Billyy 3p / lesbian scenes that have no OStimNet text I used `scene_info`. `check`
reports 0 errors and 21 warnings, all of them accepted ones (big steps from talk to foreplay, version-missing-beats,
two near-repeat lines). Gate: 4.5.

**Verdict:** every critique-1 fix landed. No restraint pose is left under a leading actor, and the two kept on purpose
(Aela's belt in W1-won, Athis's sword-belt in spar-athis loss) are now written in and released in the text. Five scripts
pass. Five miss by one beat each, and one (spar-mm) needs a little more. The new failure pattern is the round-1
restraint pattern with other props: limbs and holds that change the power in the scene (ankles held, a forearm round
the throat, feet on the chest, a chair) are still left out of the text.

## Round-1 fixes: did they land?

| # | fix | status |
|---|---|---|
| 1 | dice-mmf: six restrained scenes swapped, climaxes split, Athis filth | **landed.** `Billyy3pdp3-2/3/4`: Torvar holds her hand, Athis pulls her forearm, then her arms are pinned. All of it is in the text. dp3, turns3 and another2 each have separate climax lines and a thought. **New bug in `another`** (see fix 3 below). |
| 2 | yard-vilkas v-lead: yoke → free cowgirl | **landed.** In `BillyyCg2squatt-1/2/3` her palms are on his chest, and "nails in his chest" now fits. |
| 3 | caught r-laugh / water swapped | **landed.** `Cg2squatt-2` and `Cggrind-3` match the text. |
| 4 | spar-athis win scenes + filth + quiet-loss length | **landed.** The cowgirl scenes match, the filth is in, and loss-quiet2 was added. |
| 5 | farkas come / hard | **landed.** `BillyyBmissedge-4` matches the new text word for word (head over the edge, fingers on his forearms, legs locked round his waist). `AnubsBed69-2` (bed edge, floor) matches. |
| 6 | W1 won: binding written in | **landed.** Belt on in won-kneel, the bound hands claw in won-side, she strains at it in won-quiet, it comes off in won-come and her wrists are striped. This is now a real kink. |
| 7 | caught again2-held: the dom takes the end back | **landed** in both M and FF. |
| 8 | caught-ff slap on the arse, shield-brother, M mark=2 line | **landed.** |
| 9 | dice coda logic, show/whisper changes the sex | **landed.** On show Njada deepthroats to the root (fits `kdb-6`); on whisper Torvar makes noises from the stairs. |
| 10 | pose repeats: foot only in P1, farkas-mm off the spar-mm pool | **landed.** `Cgfemdom2` is gone from W1. farkas-mm shares no OARE scene with spar-mm now. |
| 11 | geography (Temple of Kynareth) | **landed.** |
| 12 | MM lengths | **landed.** farkas-mm is 866+ words and spar-mm 718+. |
| P4 | "bored" end varied | **mostly.** The spar quiet losses are now cruel (Njada edges him and belts him to the dummy) or curious (Athis). The P1 Laugh path still ends with "prey that isn't scared is boring" in both M and FF. That is acceptable as the one bored end left in the pack. |
| Mech 1 | P1 creek gate | Fixed in the mechanics (`GO_CmpAtCreek`, 500 units from the marker, both actors outdoors). Verify in game. |
| Mech 4 | Farkas F start | Fixed (`023E5D`, indoors). |
| Mech 3 / 7 | `dice-invite` uses `pairing: "MM"` as the male-player switch; F journal skips stage 20 | **Still open** (quests.json unchanged). |

## Scores

| story / script | heat | dirty both | thoughts | choices | length | voice | dom rule | scene = text | **score** | Δ |
|---|---|---|---|---|---|---|---|---|---|---|
| W1 yard (M + Aela) | 5 | 4 | 5 | 5 | 5 | 4.5 | 5 | **3.5** (caught branch) | **4.4** | 0 |
| W1 yard-vilkas | 4.5 | 4 | 5 | 4.5 | 4.5 | 5 | 5 | **3.5** (v-take-more) | **4.4** | +0.4 |
| W3 spar (M + Njada) | 5 | 4.5 | 5 | 4.5 | 4.5 | 5 | 5 | 4 (win-again2) | **4.4** | 0 |
| W3 spar-athis (F) | 4.5 | 4 | 4.5 | 4.5 | 4.5 | 4.5 | 5 | 4.5 | **4.5 ✓** | +0.7 |
| W3 spar-athis-mm | 4 | 4.5 | 4.5 | 4.5 | 4.5 | 4.5 | 5 | 4.5 | **4.3** | +0.3 |
| W2 dice (MFF) | 4.5 | 4 | 4.5 | 4.5 | 5 | 5 | 5 | 4.5 | **4.5 ✓** | +0.2 |
| W2 dice-mmf (MMF) | 4.5 | 4 | 4.5 | 4 | 4.5 | 4.5 | 5 | 4.5 | **4.4** (one bug) | +0.9 |
| W4 farkas (F, bed) | 4.5 | 4 | 5 | 4.5 | 4.5 | 5 | 5 | 5 | **4.6 ✓** | +0.4 |
| W4 farkas-mm | 4.5 | 4 | 4.5 | 4.5 | 4.5 | 5 | 5 | 4.5 | **4.5 ✓** | +0.6 |
| P1 caught (M + Aela) | 5 | 4 | 5 | 5 | 4.5 | 4.5 | 5 | **4** (bank) | **4.4** | +0.2 |
| P1 caught-ff | 4.5 | 4 | 5 | 5 | 4.5 | 4.5 | 5 | 4.5 | **4.6 ✓** | +0.3 |

Pass now: farkas, farkas-mm, caught-ff, spar-athis, dice. **With must-fixes 1-6 below, all except spar-mm reach
4.5-4.6.** spar-mm also needs recommendation 9.

---

## General failure patterns (round 2)

**G1. Power props in the animation that the text leaves out. 4 beats, all in NPC-led or kink beats. Cause: guide/tool
gap. The round-1 fix searched only for restraint words (armbinder/cuffs/yoke), so the same miss survives with other
props.** These are the holds and limb positions that decide who has power in the picture:
- `yard caught-ride…caught-come` (`BillyyAmazon-*`, `Amazon2-2`): the player lies with his knees folded to his chest
  and Aela holds his **ankles**. That is a classic femdom pose, and it fits "Mine. Lie there" perfectly. The text
  never says it. It even contradicts it: "leans down, takes your lower lip in her teeth" (caught-loud), "nails dragging
  down your chest… leans down and bites your shoulder" (caught-come), both while her hands are on his ankles.
- `spar win-again2` (`BillyyLayanal-4`): the player hooks his **forearm round Njada's throat** and pulls her head back.
  The text says "with her face in her arms".
- `caught bank` (`BillyyCgfemdom2-1`): Aela leans back with her **feet planted on his chest** and her hands behind on
  his thighs. The text says "her hands flat on your chest pinning you to the mud". This is also the set-up the foot kink
  in r-mouth needs.
- `yard-vilkas v-take-more` (`AnubsAfASide-2`, "Anubs Adult **Chair** Side", `furniture: null`): she reclines on one
  elbow *in a chair*. The story has no chair, so in game she floats in the air over the grass.

Improvement: (a) the checker should extend the restraint warning to a "power prop" list in scene descriptions
(holds ankles / feet on chest or face / forearm round the throat / hand over mouth / pulls arms back / chair, bench,
table), and warn when no line in the beat or the one before it mentions the prop. (b) `find_scenes` should mark
furniture poses that have no furniture record (AnubsAfA* "Adult Chair", etc.) as "needs chair", and hide them when the
story has `furniture: false`. (c) Guide line: "Read the holds, not just the act. Who grips what is the power in the
picture."

**G2. Patches that assume a route. 2 cases, both new in the fix pass. Cause: the fixes were line edits without
re-reading each route.** `dice-mmf another` adds Athis's "Your arse is still slick from the last time", but on the
`turns` route nobody touched her arse. `farkas-mm` now says "He tastes of salt and smoke" in both `slow2` and `come`, and
both are on the Slower route. Improvement: after a fix pass, read the `would_play` walk of every route as text, and have
the checker flag the same 4+ word phrase twice on one path.

**G3. One scene held for 3+ beats in a row. Cause: model weakness, the pool for the pairing is thin.** spar-mm's
win path plays `OARE_ThighfuckFromBehind` for 4 beats (win-thighs, rival/private, come). P1's main path is cowgirl
from `bank` to `fin-*` (6-7 beats; only the Mouth-off route breaks out). For P1 this is a recommendation only, because
the femdom ride is the point.

**G4. Metrics misread who leads (tool).** M3 reports "M player, NPC leads 0% of 8", but P1 is NPC-led from start to
end. It carries no `osvg.me.lead` flag, so the metric counts it as something else. Give stories a `lead` tag (player /
npc / shift), or teach M3 to read `setup.dominant` + the dom's line share. Until then the B5 REDs overstate the problem.

---

## Ranked fixes (line level)

**Must-fix (scene = text, or a route bug):**

1. **yard caught branch: write in the Amazon hold.**
   - `caught-ride`: replace "heels dug into the grass… one palm on your chest to keep you flat" with "She shoves your
     knees up to your chest, grabs you by the ankles and drops onto your cock, folded under her like a buck on a
     pole." Then Aela: "Mine. Lie there."
   - `caught-loud`: change "leans down, takes your lower lip in her teeth" to "leans her weight on your ankles and
     drops harder".
   - `caught-come`: change "nails dragging four lines down your chest" to "her fists locked on your ankles". Add
     before the bite: "She lets your legs fall."
   - `caught-done` (Amazon2-1, no ankle hold) works as it is.
2. **yard-vilkas `v-take-more`:** replace `AnubsAfASide-2` (chair) with a ground cunnilingus scene. `OStim2PLyingCunnilingusMF`
   is already in the story; a different ground scene is better for variety. Keep the text, which already says "into the
   grass".
3. **dice-mmf `another`:** gate Athis's line on `osvg.cmp.dice.how: 1`. For `how: 2` add for example "Haven't had your
   arse yet tonight. Spit, then push back on me." Also in `debt`, on the show route Athis has the die, so make the
   line "creeps toward the dice" a `dice: 2` line or say "toward his dice cup".
4. **caught (M) `bank`:** change "her hands flat on your chest pinning you to the mud" to "she leans back on her hands
   and plants both bare feet on your chest, pinning you to the mud with her heels". r-mouth's foot then follows from it.
5. **spar `win-again2`:** add the chokehold: "You hook your forearm under her chin and pull her head back off the dirt."
   Change "She comes again with her face in her arms" to "She comes again with her head pulled back against your
   shoulder, swearing through your arm."
6. **farkas-mm `come`:** change the repeated thought to a new one, e.g. "*Farkas, sticky and wrecked and grinning at the
   ceiling. I did that.*"

**Polish (minor scene=text mismatches, one line each):**

7. spar-athis `win-come` (`Cg2squatt2-3`: her hands are on her own knees, his arms are behind his head): change "nails in
   his chest" to "hands braced on your knees". `win-again` (`Revlotus2-2`: she grips his wrists): change "His hands
   find your breasts" to "You grip his wrists while he lifts and drops you". The breasts belong in win-again2
   (`-3`). `loss-quiet2` (`Spoona-2`): drop "pins your top thigh up with his elbow" (that is `Spoona-4`) or move it to
   loss-bored.
8. spar `loss-quiet` (`Facesitcunn2-3`: Njada has both hands on top of her head): change "flicks the head with a
   fingernail" to "every time it twitches she laughs". yard-vilkas `v-lead-more-2` (`Lotuscrab-2`: she leans back on
   both hands): change "with his face in your neck" to "leaning back on your hands so he can watch". caught M `dress`:
   "where she braced herself" refers to a rock that exists only in FF. Cut the clause. caught-ff `fin-bored`
   (`Ltrib2-2`, both touch themselves): add "Your own hand creeps down. 'Touch. Don't finish.'" This is hotter and
   matches the picture.

**Recommendations (not gate items):**

9. **spar-mm:** (a) break the four-beat thighfuck. Give `win-rival` or `win-private` a different standing or kneeling
   scene, or move `win-come` to a sitting one. (b) The Mouth-off loss ends on handjob + frot and the whole MM version
   has no penetration. The F version's loss is anal. If the OARE / Billyy MM pool has an anal or spoon scene, use it
   for `loss-rival-come`, with Athis on top and the "say her name again" line kept. Otherwise give the loss-rival route
   one oral beat so it isn't hands only. This lifts spar-mm to about 4.5.
10. **P1 pose variety:** one non-cowgirl beat on the Beg / Laugh routes (e.g. `answer` as her on all fours pulling you
    up behind her by the hair, while she keeps the pace) would lift M9.
11. **Dirty-line YELLOWs** (dice 38% of sex beats, yard 41%, caught 47%): Ria's lines are all "is this right?". Give her one
    filthy line in `together` ("Fuck me harder than Njada. Make her watch.") and Aela one in `won-loud` / `caught-loud`.

## Mechanical (open from round 1)

- `dice-invite` still uses `pairing: "MM"` as a male-player test. If the user turns MM pairings off, the M dice story
  locks. Use a player-sex condition if the format has one.
- The F journal still goes 10 → 30 (stage 20 only comes from the M `dice-invite`). Add `onEnd.stage 20` to an F step or
  reword stage 30.
- Interrupted P1 (`onEnd` on an aborted thread → Aela left at the creek) and the `GO_CmpAtCreek` gate: in-game test as
  listed in `companions-b1-mechanics.md`.
- Untested in game: MF conversation idles with two men (`OCR_MF_StandingConversationLoop` in spar-mm / farkas-mm); the
  M yard/spar schedules.

## Keep

Everything from critique 1's keep list still holds. New since the fixes: Aela's red-striped wrists that she "doesn't rub",
Njada belting him to the dummy and Athis "taking a very long time over the buckle", Athis's "Found the word" in both
quiet losses, Farkas's "I didn't know it did that", and Ria clapping at her six.
