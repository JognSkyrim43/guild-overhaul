# Companions batch 1: fixes after critique 1 (2026-12-05)

Pack: `projects/ostim-vn/out/public/out/studio/guild-companions`. Backup from before the fixes:
`backups/20261205-companions-pre-crit1/`. Edit scripts (scratch): `scratchpad/crit1/fix_*.py`, `fix2-4.py`.
`quests.json` and every start/onEnd field are untouched (Codex is wiring the Caught mechanics). The Caught file was
re-read right before each write, and only beat text, scenes and lines changed.

The checker passes with 0 errors and 21 warnings (it was 22). All the new warnings were fixed; the rest are the
accepted ones from the build report. `would_play` walks: 74 routes, and all of them play and reach an end. Metrics:
`docs/design/build/metrics-companions-b1-v2.md`. The rule count is now 12 RED, 20 YELLOW and 107 GREEN; it was 16 / 19 / 104. Two
critique items were not done:
- The companions pack has no tags file, so the "bored" end type is not tracked.
- The batch-level REDs remain: lead balance, seven hard stories in a row in whelp, and vaginal 54%. The
  per-path player-dirty REDs in spar, yard and yard-vilkas sit on the "stay quiet" choices, where the silence is
  the choice.

## Restraint scenes (P1)

Every restraint pose under a leading actor was swapped for a pose with free arms. The two fitting cases now have
the binding in the text.

| story / beats | before | after |
|---|---|---|
| dice-mmf dp, dp2, dp3 | `Billyy3pydoggydp-1/3/4` (yoke) | `Billyy3pdp3-2/3/4`. Torvar is underneath now and Athis takes her arse. In dp2 she orders Athis to pull her arm, and in dp3 she has him pin both wrists. |
| dice-mmf turns, turns2, turns3 | `Billyy3pydogspit-1`, `Billyy3pacowspit-2/4` | `Billyy3pspit1-3`, `LeitoMmf1-2`, `Billyy3prcgspit-4`. In turns3 she swings round into reverse cowgirl. |
| yard-vilkas v-lead-ride / name / quiet / come | `BillyyYokecowgirl-1/2` | `BillyyCg2squatt-1/2/2/3` (palms on his chest, so "nails in his chest" now fits) |
| caught r-laugh, water | `BillyyAcg-1/2` | `BillyyCg2squatt-2`, `BillyyCggrind-3` |
| spar-athis win-ride / rival / private | `BillyyCcg-1/2`, `BillyyYcg-1` | `BillyyCowgirl1-1`, `BillyyCowgirl1-4`, `BillyyCggrind-3` |
| yard won branch (armbinder kept) | not explained | In won-kneel the player cinches Aela's wrists behind her back with her own belt ("Winner's right"). In won-side and won-quiet she's still belted. In won-come he loosens the belt and her wrists are striped red. won-quiet moved from `BillyySpooningfacing-3` to `BillyyAside-3`, because her arms are still bound. |
| spar-athis loss-mouth (cuffs kept) | not explained | Athis ties her wrists with her own sword-belt ("Loser's manners"). In loss-anal he takes it off: "You'll want your hands for clawing." |

## Per story

### W2 dice (MFF)
- **Coda logic:** the throw is now "Highest roll gets the last of me". Njada rolls a 1 and Ria a 6.
- **The show / whisper choice now changes the sex:**
  - *Show:* Torvar leaves the cellar. Njada is humiliated, so she competes harder: she deepthroats to the root to outdo Ria (njada-steal).
  - *Whisper:* Torvar stays on the bottom stair and listens. He makes a noise in together2 / turns2.
- **another2:** Ria's climax now has its own lines (2 narrated climax lines). Njada gets a dirty order, and there is a player thought.

### W2 dice-mmf (MMF)
- The six scene swaps are in the table above.
- **Climaxes:** dp3 and turns3 give each man his own climax line, plus a player thought. another2 gives three separate climaxes and a thought.
- **Athis's filth:** new lines in dp ("Feel him through you? That's Torvar. I'm the one you'll remember."), turns ("Look at me while he fucks you..."), dp2 and another.

### W1 yard (M + Aela)
- **Binding:** written in, as in the table above.
- **Geography:** the run now goes through the yard behind the Temple of Kynareth (it was the barrels behind the Drunken Huntsman), and Aela's line follows it.
- **Foot motif:** the foot is now only in P1. In caught-again / -2 Aela turns round into reverse cowgirl (`BillyyRcgsquatup-1/3`) and says "Watch me take what's mine." The climax is in 2 lines. Because of this, `BillyyCgfemdom2-*` is no longer used in W1.

### W1 yard-vilkas
- The yoke beats were swapped (see the table).
- The climax line now matches the bouncing pose.

### W3 spar (M + Njada)
- **The quiet loss is crueller, not bored:**
  - She edges him three times with a handjob and denies him (climax hold).
  - She buckles his wrists to the practice dummy with his own belt: "Athis can untie you. Or not."
- **after:** the Athis line follows it (he takes his time over the buckle).

### W3 spar-athis (F + Athis)
- **Scenes and binding:** cowgirl swaps; the sword-belt binding on the loss.
- **Filth on the win path:**
  - win-lick2: "You're dripping down my chin. Njada never tasted like this."
  - win-ride: "You've been wet since the knee."
  - win-rival: "Ride it harder. Make me come in that greedy cunt and I'll tell her nothing."
  - win-private: "Your cunt's sucking at me."
- **The quiet loss gets curious, not bored:**
  - New beat `loss-quiet2` (`BillyySpoona-2`): he plays with her clit while fucking her arse and dares her to make a sound.
  - In loss-bored (now `BillyySpoona-4`), the silence breaks: she screams his name and they come together.
  - "Losing quietly is so dull" is gone.
- **Length:** the shortest path is 733 words (it was 685).

### W3 spar-athis-mm
- **The quiet loss is a tease, not a brisk end:**
  - loss-quiet is now `OARE_HJAndLicking`, a slow licking tease.
  - New beat `loss-quiet2`: Athis edges him five times until he swears, then makes him come in his mouth and swallows. "Found the word."
- **More heat** in loss-rival (his grinding dirty talk and a player thought), loss-rival-come and win-come.
- **Length:** the shortest path is now 718 words (it was 662). All six routes run 718-782.

### W4 farkas (F)
- **hard:** he sits on the bed edge and she kneels on the floor (this matches `AnubsBed69-2`).
- **ride:**
  - The text now matches the bed-edge pose.
  - New Farkas line: "You're so wet. It's running down me. I didn't know it did that."
- **come:** the scene is now `BillyyBmissedge-4` (bed missionary, legs locked round his waist), replacing the piledriver. It adds a player thought, a dirty order ("Fill me up") and one more line in Farkas's voice.

### W4 farkas-mm
- **New foreplay beat `hands`** (`OARE_HoldingChin`): he undresses you with the same careful hands.
- **Scene swaps.** All four OARE scenes it shared with spar-mm are gone:
  - slow2: `SittingFellatioHandOnHead`
  - hard: `FSquatting_FellatioHoldHead`
  - hard2: `SittingFellatioForwardBend`
  - grind: `MaleLyingKiss` (frot against his thigh)
  - come: `HJAndLicking` (the climax is on a sex scene, so it no longer causes a checker warning)
- **Length:** the shortest path is 866 words (it was 689). All four routes run 866-880.

### P1 caught (M + Aela)
- The scenes for r-laugh and water were swapped (see the table). water also gets an Aela order: "That cock's mine first, then the creek's, then yours."
- **again2-held:** the round no longer ends with him pulling out. Aela takes the end back: she clamps her thighs, grips the root and says "Leash is mine again. You didn't ask." The dom ends it.
- **again2:** the text now matches `BillyySide2-3` (fast from above, her on her side).
- **dress:** a new mark=2 line: "She rolls her collar down... 'Still there. Earn another.'"

### P1 caught-ff
- **kneel2:** the slap now lands "across your arse", which matches the spanking animation.
- **dress:** "My brother's teeth" is now "My shield-brother's teeth."
- **again2-held:** Aela takes the end back. She bites, pins your hips and finishes herself an inch from you.
- **fin-yes:** more heat. The player begs, the climax runs over 2 lines, and there is a thought. The shortest path is 704 words (it was 699).

## Repeated phrases (M15)
- "takes your cock in" was varied in the new text. So were "on his chest and sink" and "cunt clamping on".
- M15 is YELLOW now; it was RED.

---

# Round 2 (critique 2, 2026-12-05)

Source: `companions-b1-critique-2.md`. No `quests.json`, start or onEnd fields were touched. Caught was loaded
fresh right before its write, and only beat text changed there. No export, no install.

## Must-fixes 1-6
1. **yard caught branch (Amazon hold):**
   - caught-ride: "shoves your knees up to your chest… folded under her like a buck on a pole". `Amazon-1` has her hands on his shoulders, so the ankles come in from caught-loud onward.
   - caught-loud: she grabs your ankles and leans her weight on them. The lip bite is gone. New Aela line: "Legs in the air like a trussed buck…"
   - caught-quiet (`Amazon-4`, which also has the ankle hold): "takes your ankles in her fists, pins your legs back". Her line is dirtier now.
   - caught-come: "her fists locked on your ankles", then "She lets your legs fall" before the bite.
2. **yard-vilkas v-take-more:** the chair scene `AnubsAfASide-2` is replaced by `OStim2PLyingCunnilingusHoldingHeadMF` (ground; she is up on one elbow and grips his head). The text now says "onto his belly on the cloak… your fist knotted in his hair".
3. **dice-mmf another:**
   - "arse still slick" is gated on `osvg.cmp.dice.how: 1`.
   - how 2 gets its own line: "Haven't had this hole yet tonight. Spit for me…"
   - debt: Torvar reaches for "his dice cup".
4. **caught bank:** she leans back on her hands, plants both bare feet on your chest and pins you to the mud with her heels.
5. **spar win-again2:** the forearm goes under her chin and pulls her head back. She comes "with her head pulled back against your shoulder, swearing through your arm". The line was split in two for length.
6. **farkas-mm come:** the new thought is "*Farkas, sticky and wrecked and grinning at the ceiling. I did that.*"

## Polish 7-8
- **spar-athis:**
  - win-come: hands on her own knees, his hands behind his head.
  - win-again: you grip his wrists while he lifts and drops you.
  - win-again2: his hands are on your breasts, your hand is on his head.
  - loss-quiet2: the elbow thigh-pin is gone. He grips your waist.
  - The thigh lift moved to loss-bored and loss-rival-come (`Spoona-4`).
- **spar:** loss-quiet: "every time it twitches she laughs".
- **yard-vilkas:** v-lead-more-2: "leaning back on your hands so he can watch".
- **caught dress:** the rock is gone. "*There's a muddy print of her heel on my chest…*" (from bank).
- **caught-ff fin-bored:** "Your own hand creeps down…" "Touch. Don't finish."

## Power-prop sweep (all 11 stories, each sex beat's description read against its text)
Further fixes beyond the critique:
- **caught fin-yes:** the nails are in his shoulders (her hands are there).
- **dice:**
  - together: your arm is round Njada's waist, and her fist is on the root of your cock (it was "strokes your balls").
  - turns2: your hands pin Ria's arms.
  - turns3: one hand grips her arm, the other pulls her hair. She comes with her head yanked back (it was face in Ria's neck).
- **dice-mmf another2:** "both hands on your shoulders, holding you down" (it was fingers in hips).
- **farkas-mm hard2:** she is on all fours, not flat on her belly. He bucks up into her mouth instead of pushing her head (the scene has no head hold).
- **spar:**
  - loss-ride: she leans back on your arms while your hands steer her waist.
  - loss-ride-come: she leans back on her hands either side of you (it was hands on your knees).

Left as they are: the hand over her own mouth in caught kneel and spar loss-face (not a power prop). Every other beat matched.

## Recommendations
- **9a, spar-mm thighfuck split:**
  - win-rival is now `OARE_ButtjobFromBehind` (hips gripped, cock between his cheeks).
  - win-come is now `OStim2PStandingButtjobMF`.
  - No path holds one scene more than 2 beats.
- **9b:** the new beat `loss-rival-mouth` (`OARE_HJAndLicking`) sits between loss-rival and loss-rival-come. Athis takes more of him in his mouth each time he says "Njada". The Mouth-off loss is no longer hands only. The MM pool has no anal scene.
- **10:** not done (P1's femdom ride stays the spine).
- **11, dirty lines:**
  - Ria: "Fuck me harder than her. Make her watch."
  - Aela: one line each in won-loud, caught-loud and caught-quiet.
  - Njada: "Fuck me hard. Like you hate me."
- New repeated-phrase hit ("takes your cock" ×4) avoided.

## Validation
- `check-scripts`: 0 errors, 21 warnings. All of them are older (big steps, versions shorter than main); none comes from these edits.
- `would_play` walk: all 74 routes end. The shortest is 704 words, and spar-mm runs 751-849.
  The dice (M) walk needs Ria's id (`Skyrim.esm|01A6D7`) in the actor list, because the name lookup no longer resolves her. That is a tool or data change, not the pack.
- Metrics: `design/build/metrics-companions-b1-v3.md`: 12 RED, 18 YELLOW, 109 GREEN (v2 was 12/20/107).
  The remaining REDs are worst-path dirty-line counts in spar, yard and yard-vilkas.

---

# Round 3 (critique 3, 2026-12-05)

Source: `companions-b1-critique-3.md`. The 14 dirty-talk items are applied as worded. Only the spar and yard files
changed. No `quests.json`, start or onEnd edits, no caught edits, no export.

## spar
- **Player lines:**
  - loss-face: "Gods, you're soaked. Grind it on my tongue."
  - loss-spit: "Then sit on my cock and let me earn it."
  - loss-bored: the silence breaks with "Fuck... Njada, please, let me come.", which her "now there's a voice" answers.
  - loss-ride: "your cunt's squeezing me like a fist".
- **Njada:**
  - win-mouth2: "Again. Deeper. Choke me on it."
  - win-private: "Fuck my arse like you mean it." This is merged into her "I hate nice" line, so she doesn't get two lines in a row.
  - win-come: "Not yet. Stay in my arse."

## yard
- **Player lines:**
  - caught-kneel: "Sit on my mouth and use it."
  - caught-ride: "your cunt's tight. Ride me slower".
  - caught-loud: "riding your septim right off my cock".
  - caught-come: "Fuck... Aela..." before her "Now".
- **Aela:**
  - won-quiet: "Mm... harder. Fuck me like I can't stop you."
  - won-throat: "So fuck my mouth louder." This comes after the player's "Then be louder", as her answer.

## yard-vilkas
- **Player lines:**
  - v-take-mouth2: "my mouth on your cock since my first day".
  - v-take-side: "Then fuck me like you mean it. Deeper."
  - v-take-quiet: "Someone will hear you fucking me."
- **Vilkas:**
  - v-lead-quiet: "Your cunt's milking me and I can't make a sound."
  - v-lead-more: "Again? Then ride me. Ruin me."

## Polish
- **15:** spar-mm loss-rival-come opens with "He swings a knee back over you and grinds down."
- **16:** spar-mm loss-hand2: "...grey bastard. Stroke it properly."

## Validation
- **`check-scripts`:** 0 errors, 22 warnings. The one new warning is v-take-mouth2, lines 2/3 "nearly the same". It is the intended echo ("since my first day" / "Since your first hour"), kept as the critique worded it.
- **Walk:** all 30 spar and yard routes end; the shortest is 725 words. The other files are unchanged since the round-2 walk (74/74).
- **Metrics:** `design/build/metrics-companions-b1-v4.md`: 8 RED, 20 YELLOW, 111 GREEN (v3: 12/18/109). The four M5 dirty-talk REDs in spar, yard and yard-vilkas are now YELLOW.

---

# Astra accepted (2026-12-05)

Source: `companions-b1-astra.md`. Astra had already polished the text in 8 stories, so every file was re-read before
editing. Suggestions 1, 2 and 4 are applied. 3 is skipped. 5 goes to the playtest checklist. No `quests.json`, start or
onEnd edits.

1. **caught MF `water`:** the fallback `OStim2PStandingBehindFuckMF` is now `OStim2PCowgirlMF`. Slot order is [player (lies on back), aela (kneels on top)], the same rider as `BillyyCggrind-3`. The text and the next beat's "squats lower" now agree on both paths.
2. **farkas MF `clasp`:**
   - The shared decision now plays the seated `OStimSingleBedLeft2PBothSittingKissMF` (fallback `OStimSingleBedLeft2PBothSittingMF`). The text adds his arm round your shoulders and a kiss; the prompt is "His arm is still round your shoulders." The long line is split.
   - Farkas's bottom undress moved from clasp to `slow` and `hard`.
   - The Slower branch now runs `slow` (`BillyyBlaysidebj-1`, seated handjob, text rewritten to match), then the new `slow-mouth` (`BillyyBlaysidebj-2`, carries the mouth line and thought from the old `slow`), then `slow2`.
   - The hard branch is unchanged: it already starts on the floor at the bed edge.
3. **yard sparsest route (caught-quiet, player share 17%):**
   - In `caught-deep`, the two-voice porch line is cut to Torvar alone: "Not a septim till the whelp says it himself!"
   - The player now reacts to it, muffled: "Two septims on whether I beg? Bastard... mmf..."
   - Aela answers: "Want to answer him? Your mouth's busy."
   - The breakfast callback is unchanged.

**Validation:**
- `check-scripts`: 0 errors, 20 warnings.
- The walk: 74 of 74 routes end, the shortest at 712 words. farkas Slower runs 952-960 words; the yard caught-quiet route's player share is 19% (was 17%).

---

# pt6 (playtest 6 bugs 2, 3, 4, 7, 2026-12-05)

Sources: `playtest-6.md`, plus the College split rules (`pt4-pack-fixes.md`, `college-climax-split-review.md`) and
`companions-b1-mechanics.md` (helper 8895130). Backup: `backups/20261205-companions-pre-pt6/guild-companions`. No
export. I didn't touch any start, `onEnd` or `quests.json` field. Caught was loaded fresh right before its write.

## 1. Climax split + double climax (bug 2)
- **Cause of the double climax.** The pack's Billyy/Leito `-4` clips have `autoTransitions.climax` to their `-5` clip, and every actor in `-5` is tagged `climaxing`. One `now` sends the whole cast through it, and the player comes again (fin-yes, win-come, farkas come). Clean clips such as `Amazon2-2` and `Rcgsquatup-3` have no autoTransition, which is why the yard and dice runs were fine. I checked this in the scene JSON in the mods folders, because the API doesn't show it.
- **The split.** All 42 beats with `now` are split the College way:
  - The build-up stays on the beat id and holds every actor who comes later.
  - Each climax gets its own `-c` / `-c2` / `-c3` beat (`noBack`). It opens on the line that shows that climax and runs 2-4 lines.
  - Routing (`next`, choices, prompt) moves to the last split beat.
  - Actors who have already come are held in the later split beats, so they can't come twice.
  - Beats whose first line already shows the climax keep that one `now`: caught-come, spar loss-ride-come, spar-athis win-come, spar-mm win-come, vilkas v-lead-come and v-take-come.
- **Scene swaps for autoTransition clips.** Every climax beat that used one now plays the `-3` sibling (same pose, no autoTransition), and its text is adjusted to that pose:
  - Cg2squatt-4 → -3 (caught fin-*)
  - LeitoLesbian1-4 → -3
  - Lcfingmiss-4 → -3 (FF fin-yes, player's beat)
  - 3pdp3-4, 3prcgspit-4, 3p69a-4 → -3
  - Bmissedge-4 → -3 (mating press, so the text folds her thighs back)
  - Doganal2-4 → -3
  - Layanal-4 → -3 (he lets go of her throat at the climax)
  - Spoona-4 → -3
  - Aside-4 → -3
  - Doggy1-4 → -3

  The build-up beats keep the `-4` clip and its holds. The one remaining `now` on such a clip is FF `fin-held-c`: Aela climaxes on `Lcfingmiss-4`, but only the player's slot carries the autoTransition there.
- **New lines.** Every new beat got 2-3 lines of heat plus one in-voice line where it had narrator lines only. No beat carries two `now`s; there were 71 `now` beats after the split.

## 2. Farkas bed (bug 3, mechanics input 2)
- `osvg-cmp-farkas` (the quest start's story id, unchanged) is now a short standing intro: `door`, on `OCR_MF_StandingConversationLoop`. He is by his bed with the two mugs.
- Its end beat chains with `then: {story: "osvg-cmp-farkas-bed", furniture: "bed", ref: "Skyrim.esm|0794AB", radius: 800}`.
- `osvg-cmp-farkas-bed` holds the whole MF bed story. It keeps the "his narrow bed" wording, because the ref prefers his bed.
- The MM version is unchanged (it is still a version of `osvg-cmp-farkas` and has no furniture).
- `would_play` shows that the chain plays. The intro's `requires.furniture` was dropped: the start is already gated to the living quarters.
- "onto his blanket" is now "onto the blanket".

## 3. Caught at the water's edge (bug 4, mechanics input 1)
- **kneel:** "at the water's edge, the shallows lapping round your knees" (MF and FF).
- **water:** "You've slid down to the waterline. Icy water from the shallows seeps under your back…" Shoulder-deep water is no longer claimed.
- **r-laugh:** "soaked to the knees".
- **FF again:** Aela kneels "in the shallows".

## 4. Locations (bug 7)
- **dice:** "Below the mead hall" is now "In the mead hall" (MFF and MMF).
- **spar bout:** no sparring or fight scene exists among the 9,869 installed scenes; I checked by name, tags and actions. So the `bout` text (M, F and MM) now cuts to after the first round: they stand facing each other, and the jab, the wrist grip and the chest-to-chest moment are told as just past. `dirty` and `fair` are unchanged.
- **yard porch stairs: not fixed in the pack. Report:**
  - The scene plays where the player talks to Aela. The yard start's `where` is Jorrvaskr outdoors, and the story has no placement field except furniture (`move_to` / `then`).
  - Keeping the actors off the steps needs either a VN-side "flat ground / marker" placement, or the helper moving Aela to a yard marker before the talk (like the creek marker).
  - I left `quests.json` alone.

## Checks
- `check-scripts`: 0 errors, 19 warnings (older types only).
- The walk: every route ends. Without Farkas, 66 routes run 727+ words. Farkas runs as the intro (door) plus the chain; the bed story runs 958-984 words, and farkas-mm 874-879.

## pt6 review fixes (`companions-pt6-review.md`)

**Must-fixes**
1. **yard-vilkas `v-take-come`:**
   - The middle line now matches `BillyySide-2`: one hand on her thigh, the other round her waist. The hand over her mouth is gone.
   - The thought is gated. With `yard.name 0` it is the old one. With `yard.name 1` it is "*He's still saying my name into my ear. I can't stop clenching.*"
2. **dice geography (MFF and MMF):**
   - The stair lines are now "top step of the stairs to the quarters", "stairwell" and "head of the stairs".
   - "Upstairs" is now "Down in the quarters".
   - Both `table` beats get "Tilma has banked the fire and gone down to bed. The hall's empty but for the four of you…".
   - turns2-c: "laughs down at Ria's face".
3. **dice-mmf `another2-c`:** the third "I said when" thought is now a sensory one: "*Torvar's beard is soaked. Athis hasn't moved an inch. I can feel him pulse.*"

**Should-fixes**
- **4:** all 18 "through it" lines are rewritten. Each is now a body reaction or a voice line; spar win-come-c's became Njada's "Don't you dare go soft in me." No "through it" is left in the pack.
- **5:** each of the six thin player climaxes gets one more body line: spar win-again2-c2, yard won-again-2-c2, caught again2-c2, farkas-mm come-c2, dice turns3-c2, and spar-athis loss-rival-come-c2 (Athis).
- **6:** spar-mm loss-rival-come build-up: "His cock drags up yours, slick with his own spit, and your hips jerk off the grass."

**Minor**
- Farkas door thought: "the size of a wardrobe".
- caught-ff fin-yes-c2: Aela is "rubbing herself with her free hand".

**Checks**
- check-scripts: 0 errors, 19 warnings (older ones).
- The walk: all routes end. Without Farkas, 66 routes run 728+ words. The Farkas bed chain runs 958-984 words; the MM version also ends.
