# Companions batch 1, critique 1 (Opus, 2026-12-05)

Pack: `out/studio/guild-companions` (5 stories, 11 scripts, quests.json), state of 08:04. I read every beat of every
script, the plan cards (COMPANIONS-PLAN §4, §8), R4 "Поправка" 1-7, R5, the writer's report and the metrics, and I
checked about 60 scene ids with `scene_info`. Gate is 4.5. **No story passes yet.** The writing is the best the mod has
produced so far: player thoughts in nearly every beat, a real hook in every story, plain dirty words, two-to-three
line climaxes in most places, good Companion voices. The pack fails on one mechanical-visual pattern (restraint
animations under the wrong actor) and on a few scene/text mismatches. Fix those and W1, W3-Njada, P1 and W4-F should
clear 4.5 on the next pass.

## Scores

| story / script | heat | dirty talk both | thoughts | choices | length | setup | voice / lore | dom rule | scene = text | **score** |
|---|---|---|---|---|---|---|---|---|---|---|
| W1 yard (M + Aela) | 5 | 4 | 5 | 5 | 5 (885-1067) | 5 | 4.5 | 5 | 3.5 | **4.4** |
| W1 yard-vilkas (F + Vilkas) | 4.5 | 4 | 5 | 4.5 | 4.5 (829-979) | 4.5 | 5 | 5 | **2** | **4.0** |
| W3 spar (M + Njada) | 5 | 4.5 | 5 | 4 | 4.5 (714-902) | 4.5 | 5 | 5 | 4.5 | **4.4** |
| W3 spar-athis (F + Athis) | 4 | **3** | 4.5 | 4 | **3.5** (685-778) | 4.5 | 4.5 | 5 | **2.5** | **3.8** |
| W3 spar-athis-mm (M + Athis) | 4 | 4 | 4.5 | 4 | **3.5** (662-767) | 4.5 | 4.5 | 5 | 4 | **4.0** |
| W2 dice (M + Ria + Njada) | 4.5 | 4 | 4.5 | 3.5 | 5 (905-1060) | 4.5 | 5 | 5 | 4 | **4.3** |
| W2 dice-mmf (F + Athis + Torvar) | 3.5 | **3** | 4 | 3.5 | 4 (704-825) | 4 | 4.5 | 5 | **1.5** | **3.5** |
| W4 farkas (F, bed) | 4 (soft) | 3.5 | 5 | 4.5 | 4.5 (797-818) | 5 | 5 | 5 | **3** | **4.2** |
| W4 farkas-mm | 4 (soft) | 3.5 | 4.5 | 4.5 | **3.5** (689-726) | 4.5 | 5 | 5 | 4 | **3.9** (pose pool reused, see P4) |
| P1 caught (M + Aela) | 5 | 4 | 5 | 5 | 4.5 (759-925) | 5 | 4.5 | **4** | **3** | **4.2** |
| P1 caught-ff (F + Aela) | 4.5 | 4 | 5 | 5 | 4.5 (699-843) | 5 | 4.5 | **4** | 4 | **4.3** |

Lead balance (batch, main stories): player leads 2 (W2, W4), NPC leads 1 (P1), shifts by choice 2 (W1, W3) =
40 / 20 / 40 against 40 / 40 / 20. Acceptable for a first batch because W1 and W3 each contain a full NPC-led branch,
but P2-P6 must not all be player-led. Pronouns: clean, women are she/her everywhere. College overlap: 0 shared
scenes; one shared motif (see P5).

---

## General failure patterns (cause → one improvement)

**P1. Restraint animations used as if they were plain poses. 22 sex beats in 5 scripts, 15 of them under the
leading actor. Cause: tool gap + writer picked by id family.** The Billyy `A*` (armbinder), `C*` (cuffed), `Y*` /
`Yoke*` (iron yoke) and `3py*` / `3pa*` scenes pose the woman with her arms locked behind her back or in a yoke.
No line in the pack mentions it, and in 15 beats the bound actor is the one who leads ("your nails in his chest",
"you set the pace for both of them", "her hands flat on your chest").

| script | beats | bound actor | conflict |
|---|---|---|---|
| yard-vilkas | v-lead-ride, v-lead-name, v-lead-quiet, v-lead-come (`BillyyYokecowgirl-1/2`) | player, who leads | **must fix** |
| spar-athis | win-ride, win-rival (`BillyyCcg-1/2`), win-private (`BillyyYcg-1`) | player, the winner | **must fix** |
| dice-mmf | dp, dp2, dp3 (`Billyy3pydoggydp`), turns (`Billyy3pydogspit-1`), turns2, turns3 (`Billyy3pacowspit`) | player, who leads the whole story | **must fix**: every sex path after the choice |
| caught | r-laugh (`BillyyAcg-1`), **water** (`BillyyAcg-2`, on every path) | Aela, the dom | **must fix** |
| yard | won-kneel, won-throat (`BillyyAkneelbj`), won-side, won-loud, won-come (`BillyyAside-2..4`) | Aela, who lost | fits the power, but unexplained |
| spar-athis | loss-mouth, loss-mouth2 (`BillyyCkneelbj`) | player, who lost | fits, but unexplained |

Improvement: `check` should warn when a beat's scene description contains armbinder / cuffs / yoke /
bound, and error when the bound actor is the beat's leader (`setup.dominant`, the lead flag of the branch, or the
actor with the most lines that give orders). `find_scenes` should hide restraint scenes unless asked
(`restraint: true`). For the fitting cases, either swap to the free-arms sibling or write it in: one line where the
winner binds her wrists behind her back with his belt, and later lines that use it. A tied Aela in W1-won is
a real kink, so write it in instead of dropping it.

**P2. Stage jumps inside one animation family without rereading the stage. 3 cases. Cause: model weakness, picks
"next stage" for "more intense".** `farkas/come` uses `AnubsAfBedP-6`, a **piledriver** (he squats on the bed over
her folded legs). The text says missionary: "you pull him over on top of you... heels in his back... deep slow rolls,
careful even now". That is the tender climax of the only soft story. `farkas/hard` uses `AnubsBed69-2` (he sits on the
bed edge, she kneels on the floor), but the text says "push him back against the wall". `caught-ff/kneel2` uses
`BillyyLccunnknl-3`, where Aela spanks the player's arse, but the text has "a slap lands across your cheek". Improvement:
the guide should say "reread `scene_info` for every stage you pick; the stage number is not intensity". The checker
could compare pose words in the lines (on top of you / against the wall / on her side) with the scene's actor tags.

**P3. Three-person climaxes compressed to one line. dice-mmf dp3, turns3 and another2; dice another2 (Ria's).
Cause: model weakness, running out of budget at the end of a long group path.** R4 п.6 asks for 2-3 lines per climax.
In `dice-mmf/another2` three people come in one narrator line. The MMF climaxes also have no player thought. Improvement:
a checker rule "climax beat with N `now` needs ≥ N+1 lines including one player line".

**P4. Choice where one option is simply "the wrong answer" punished by boredom. In 4 of 11 scripts (spar ×3
loss-quiet, caught r-laugh), and in College (dremora "bored", Conjuration).** Right-answer choices are allowed. But
"silence makes the dom bored, then a brisk handjob" is now the pack's default bad end, and in spar-athis F and
spar-mm it is the same sentence ("Losing quietly is so dull"). Improvement: vary the price of the "wrong" choice.
Examples: the dom gets crueller instead of bored (Njada edges him and leaves him tied to the dummy), or the dom gets
curious (Athis keeps going until the silence breaks). Track "bored" as an end type in tags.json so R5's ≤ 35% per tone
can count it.

**P5. Motif repeats inside the pack. Cause: one writer, same character twice.** Aela's foot on the player's mouth
appears in both W1 (`caught-again-2`, `BillyyCgfemdom2-2`) and P1 (`r-mouth`, `BillyyCgfemdom2-3`), and
`BillyyCgfemdom2-1` opens both `yard/caught-again` and `caught/bank`. Aela riding him with a palm on his chest is in both
too. The MM pool repeats as well: farkas-mm uses 4 scenes that spar-athis-mm already uses (`OARE_MaleLyingHJ`,
`OARE_MountedGrind`, `OARE_SittingFellatio`, `OARE_FKneeling_FellatioHoldingLegs`), so an MM player sees the same
grind-and-handjob night twice. Metrics M15 is also red: "round your cock" is in 4 stories. Improvement: a pack-level
check that lists scene families and kink lines used by the same NPC in two stories.

---

## Ranked fixes (line level)

1. **dice-mmf: swap all six restrained group scenes** (`dp`, `dp2`, `dp3`, `turns`, `turns2`, `turns3`) for free-arms MMF
   DP / spitroast / cowgirl-spitroast scenes (`find_scenes` MMF, no armbinder/yoke in the description). Then rewrite
   `dp3`, `turns3` and `another2` so each climax gets its own line, plus one player thought. Add 2 dirty lines for
   Athis, who is all wit and no filth now. For example, in `dp2`: "Feel him through you? That's Torvar. I'm the one
   you'll remember." And in `turns`: "Look at me while he fucks you. My cock stays in your mouth till you come."
2. **yard-vilkas v-lead-ride…v-lead-come: replace `BillyyYokecowgirl`** with an open-armed cowgirl (e.g.
   `BillyyCg2squatt-*` is free of restraints). Otherwise the leading player rides in a yoke while "nails in his chest"
   is impossible.
3. **caught water (every path) and r-laugh: replace `BillyyAcg-1/2`.** Aela is bound behind her back in the beat
   where she holds the player at the edge. `BillyyCg2squatt-2/3` or `BillyyAmazon2-*` fit "she grinds, watching your
   face".
4. **spar-athis win-ride / win-rival / win-private: replace `BillyyCcg-*` and `BillyyYcg-1`** with free cowgirl scenes.
   The winning player is cuffed. While there, give Athis real filth on the win path. Now it is "This is a better loss
   than most", "Mmh. Bossy". Add for example `win-lick2` "You're dripping down my chin. Njada never tasted like this."
   and in `win-rival` "Ride it harder. Make me come in that greedy cunt and I'll tell her nothing." Also lift the F loss-quiet path above 700 words
   (one more loss beat).
5. **farkas come: replace `AnubsAfBedP-6` (piledriver)** with a bed missionary scene (`find_scenes` bed + missionary), or
   rewrite to match. The tender "careful even now" over a piledriver reads as a bug. `farkas hard`: change "push him back
   against the wall" to "push him down to sit on the edge of the bed and drop to your knees on the floor". Add one
   player thought in `come` (the soft climax has none) and one more dirty line from Farkas in his own plain voice, e.g.
   in `ride` "You're so wet. It's running down me. I didn't know it did that."
6. **W1 won branch: write the binding in.** In `won-kneel` add a line: "You pull her belt off and cinch her wrists
   behind her back. Winner's right." Add a callback in `won-come` ("you let her hands loose only after"). This turns
   five unexplained armbinder beats into the win kink. Same for `spar-athis/loss-mouth`: one line where Athis ties her
   wrists with her own sword-belt.
7. **caught again2-held: the player-led round ends in self-denial** ("you pull out... because you never asked").
   That contradicts "you pick how" and R4 п.5. Instead, Aela takes the end back: she clamps her thighs, grips the root
   of your cock and says "Leash is mine again. You didn't ask." The dom ends it, which is the R4 dom rule. Same fix in
   caught-ff again2-held.
8. **caught-ff kneel2:** change "across your cheek" to "across your arse" (the animation spanks). In `dress`, "My
   brother's teeth" can read as a sibling. Use "My shield-brother's teeth." Add a mark=2 line in M `dress`, so the bite
   the player left on Aela in W1 pays off: "She rolls her collar down so you can see your own scar on her. 'Still
   there. Earn another.'"
9. **dice coda logic:** "Lowest roll gets my cock last", then Ria rolls a one and "I won". This is confusing. Use
   "Highest roll gets the last of me" and swap the numbers (Njada 1, Ria 6). Choice 1 (show/whisper) changes only one
   morning line and Njada's suspicion. Give it one beat of consequence in the sex: on "show", Njada is humiliated and
   competes harder (`njada-steal`); on "whisper", Torvar stays on the stairs as a listener.
10. **Pose repeats:** move Aela's foot kink out of one story. Keep it in P1 r-mouth (it is the "mouth off" payoff) and
    give W1 caught-again-2 a different coda act (e.g. she turns round, reverse cowgirl, "Watch me take what's mine").
    For farkas-mm, swap at least two of the four shared OARE scenes. His grind can be a frot lying side by side, and
    his oral can happen with Farkas on the bed edge instead of the chest.
11. **Geography (yard run):** "barrels behind the Drunken Huntsman" is in the Plains District, far below the run
    route (Wind District → Gildergreen → back to Jorrvaskr). Use "behind the Temple of Kynareth" or "through the
    Hall of the Dead's yard".
12. **MM versions' length:** farkas-mm 689-726 and spar-mm 662 on the shortest path. Add one foreplay beat each
    (farkas-mm: he undresses you with the same careful hands. spar-mm loss-quiet: one tease beat before the brisk end).

---

## Mechanical risks (fix or verify before the playtest)

1. **P1 start gate does not match the text (must-fix).** `prey/creek` is gated on place `016772` (Whiterun Hold),
   outdoors. Jorrvaskr's yard and all of Whiterun city are outdoors inside Whiterun Hold. Until `GO_Refs[1]`,
   `GO_Markers[1/2]` and Aela's wait package exist (report open item 1), command 300 moves nothing. Aela stays at
   Jorrvaskr, and the Talk "Well? Here I am" plays "the creek below the watchtower runs fast and grey" in the
   yard. Gate the start on distance to the creek anchor, or at least exclude `018A56` / `01F877`. Do not playtest P1
   before the records are in.
2. **Interrupted P1.** It is unknown whether `onEnd` (pending=0, the return trip with 300) runs on an aborted thread.
   If it does not, Aela waits at the creek forever, and only call-off fixes it. Call-off has no place gate, which is
   good. Test both.
3. **dice-invite uses `pairing: "MM"` as a "male player" switch.** Verify that this does not follow the user's
   pairing filter. If MM pairings are off in the settings, the M player never gets `dice.ready` and the MFF story is
   locked. A direct player-sex condition is safer if the format has one.
4. **Farkas F bed.** The start allows all of Jorrvaskr (`01F877`), but `requires.furniture: bed` (800 units) only
   finds his single bed `0794AB` from inside the living quarters. If Farkas spends 19-23 in the mead hall (check his
   package), the start rarely opens. When it opens in the corridor, the nearest bed may be a whelp's bed or Vilkas's
   double, while the text says "his narrow bed". Restrict to `023E5D` and verify the picked bed in game.
5. **Aela / Vilkas / Njada in the yard at the start hours.** W1 (18-23) and W3 (8-18) need them outdoors in the
   yard. Check their schedules once in game before blaming the gates.
6. **MF conversation scenes in MM versions** (`OCR_MF_StandingConversationLoop` in spar-athis-mm and farkas-mm):
   would_play passed, but confirm in game that OStim seats two men in it and doesn't fall back mid-thread.
7. **Journal gap for F players:** whelp stage 20 is set only by the M `dice-invite`, so the F journal goes 10 → 30.
   Add `onEnd.stage 20` to an F-side step or reword stage 30.
8. **`osvg.cmp.skjor` is never set in batch 1.** The Skjor line in P1 `stood` is unreachable until the diary story
   ships. This is fine and expected, just noting it.
9. **Climax holds:** all `allow` beats have an earlier `hold`. `fin-held`, `fin-bored` and `again2-held` end with the
   player held, which is intended. No bugs found here.

## What to keep

The W1 bet and chase with the porch as audience. Torvar's "Ysgramor's own dice". Vilkas's "Precise. There's a
difference" and his yellow glint. Farkas's two mugs and the bread cut in half. Njada's "Sand. I lost to sand". Aela's
"look for the shape that doesn't move" as P1's spine. The cross-story marks (Athis and Aela reading Vilkas's bite) are
the best continuity in the mod so far.
