# Practicals (guild-college) — critique 1

Pack: `out/studio/guild-college` (8 stories x MF/FF, `quests.json`). Read through the Studio MCP: `read_story` for every
story, `scene_info` for all 25 scenes used (roles checked per slot order), `check` (0 errors, 1 warning), `would_play`
walks, and two `preview_quest` runs (fail route: enrol → destruction-hard → restoration → after-class → soft-night;
four counted dawns → retake). Measured against the user's newer direction: story first, the only in-scene mechanic is
Colette's vow, the bridge test is pure story, ~80% hard / 20% soft, kinks from KINKS.md.

**Overall: 2.5 / 5.** Everything is wired correctly and can be reached in game. The quest skeleton (bridge →
enrolment → two lessons → makeup → Colette) is good, Mirabelle and Colette are on-voice, and choosing to fail as a
way to get the rougher scene is the right instinct. But the pack is not hard. Apart from the vow and two short femdom
fail beats, the "hard" lessons are standing fingering plus one missionary. The makeup exam has no sex at all.
`destruction-hard` is a near-copy of `destruction`. The FF side is thinner again (Destruction FF is fingering only).
Signature kinks from 4.1 (frost on nipples, rune/cut-and-heal, the risk of being seen paying off) are set up in
text and never delivered. Against the ~80% hard target it lands at about 40% hard by content.

## Scores

| Story | Dialogue | Character | Heat | Coherence | Story/choices | Overall |
|---|---|---|---|---|---|---|
| `gate` (bridge) | 3 | 3 | 2 | 3 | 3 | **3** |
| `enrolment` | 4 | 4 | – (talk) | 4 | 2 | **3** |
| `destruction` | 3 | 3 | 3 MF / 2 FF | 2 | 3 | **3** |
| `destruction-hard` | 3 | 3 | 2 | 2 | 1 | **2** |
| `restoration` (vow) | 4 | 4 | 3 | 3 | 3 | **3** |
| `retake` | 3 | 3 | 1 | 1 | 2 | **2** |
| `after-class` | 4 | 4 | – (soft talk) | 3 | 1 | **2** |
| `soft-night` | 4 | 3 | 3 (soft, fits) | 3 | 2 | **3** |

What works: Mirabelle ("Sign only the line I point to", the sand and the unlabelled drawer) is exactly the dry admin
she should be. Colette's chatter ("I have never once prescribed a leech", "I had a whole speech prepared in case you
failed") is good. Faralda's takeover ("On your back. You had your turn…") and the bridge handjob line are strong. Grade
outcomes map cleanly onto flags. The four-dawn counter and the MG01 gating hold up in `preview_quest`.

---

## MUST-FIX (bugs): 6

**M1. `retake` (MF + FF): the lines don't match the scene.** Every beat runs on `OStim2PStandingApartMF` /
`OStim2PStandingCloseFF`: two clothed people standing apart. Meanwhile the text says "Turn around", "the whole desk
creaks under your hands", ruler strikes, and "whatever part of you still knows how to stand". There is no undress
either. Installed scenes have no woman-spanks-man (only `NibblesAnalfingering-1`, which runs the other way), so put
the ruler on a pose that fits:
- MF: `summons` → `OStim2PFaceSittingMF` (she kneels on his face, facing away, with the ruler on his thighs) or
  `AnubsAnubdomcow-2` (dom facesitting). `@undress ["bottom"]` at `question-one`.
- FF: `AnubsLesbiandomination-6` / `-5` (Faralda in slot 0 pins your wrists and sits on your face).
- Rewrite the strike lines to fit the pose. Example: "The ruler cracks across the inside of your thigh. Faralda
  doesn't lift her weight off you. 'First question.'" Then have the answer beats come *after* she lifts off, since
  the player speaks (see M3).

**M2. `soft-night-ff` beat `touch`: the roles are swapped.** In `MNBVLyingSideRub`, slot 0 (Colette, since positions
are `["colette","player"]`) does the rubbing, yet Colette says "Do that with your fingers again. I like your hand
there." Rewrite the line to match: *colette: "Let me. No, keep kissing me, I'll lose my place otherwise. There? Oh,
you're lovely when you do that."* (This also adds the praise she lacks; see S9.)

**M3. `restoration-ff` beat `broke`: the player speaks while sat on.** `AnubsLesbiandomination-6` has the player's
mouth on Colette. "You wrote the time down?" can't be said. Make it narration ("You try to ask whether she wrote the
time down. It comes out muffled against her.") or move the exchange to a new afterglow beat on `MNBVLyingSideKiss`.

**M4. `destruction`, `destruction-hard`, `destruction-vouched`: the start doesn't match the text.** The opening line
says "The hall is empty. Tolfdir will be back at dawn, and he dislikes finding anything on the floor but chalk", and
`spark-demand` says "that evening". But the starts allow `01EB74` (the **Hall of Countenance**, Faralda's quarters,
where COLLEGE-TECH puts her most of the day) and have no hour. So the usual playthrough has "the hall… chalk…
Tolfdir" spoken in her bedroom at noon. Pick one:
- (a) Gate the starts to `01EB7A` (Hall of the Elements) plus `hour 19-22` (she sleeps 22–05), and add a matching
  "it's late" line.
- (b) Keep both places and rewrite to fit either: *faralda: "The door locks. Tolfdir won't come looking until
  morning, and he dislikes finding anything on the floor but chalk."* Drop "that evening".
(The location ids themselves are correct: `01EB74` = Hall of Countenance, `01EB7A` = Hall of the Elements. The swap
is handled.)

**M5. `gate` beat `release`: a line claims a climax that may not happen.** `release` sets both climaxes to `allow`
and goes straight to the report prompt, while Faralda says "When you can speak in a steady voice, answer me." Nothing
makes anyone finish, so a player who clicks on has a finish described that never played. Use the built-in instead:
`"climax": {"player": "now"}` on `release` (MF: the handjob/fingering lands; FF: `"faralda": "now"` on `bold`'s
route). Or split it into a `release` beat with `onClimax → report` and a fallback line.

**M6. `gate-ff` beat `bold`: "Faralda's mouth is warm against yours"** is on `MNBVStandingNeckKissFingering`, where
the player kisses Faralda's *neck* and rubs her. Fix: *narrator: "The lantern stops at the bend. Her throat is warm
under your mouth, and the stone under your boots is slick."*

---

## SHOULD (quality), by priority

**S1. `restoration`: the vow has no payoff on a win.** A successful hold (`held` / `held-assisted`) dresses everyone
right away. The player never gets released, and the only climax the story allows routes to `broke`. Orgasm control
is about permission, so add a `permission` beat before the grade on `OStim2PCowgirlHoldingBodyMF` (FF:
`MNBVKneelingLyingLeanScissoring3`) with `"climax": {"player": "now"}`:
*colette: "Book's closed. There. Now you may. Go on, come for me, you've earned it. Oh, look at you. Good. So good."*
Then the existing `held` lines as afterglow, still in the scene (`OStim2PBothLyingMF` / `MNBVLyingSideKiss`), before
the dress. This also clears the FF one-position warning.

**S2. `destruction-hard` is a copy, not a harder ticket.** Four lines differ. It's the "you failed the bridge, now
pay" route, the thing a player fails *for*. Make it actually rougher:
- Pay off "I've left the key in the lock" with a new beat after `*-demand`: footsteps, Tolfdir's voice through the
  door, and Faralda doesn't stop. *faralda: "Keep going. He's deaf in that ear and blind in the other. Louder, if
  you like. Let him write it down."* (kink 14/16)
- Frost route: put the frost on her (and, FF, on the player's) nipples (39). *narrator: "Frost blooms where your
  thumb was. Her nipple goes hard and white under it."* *faralda: "Again. The other one. Don't ask."*
- Takeover as Faralda's real scene: MF `NibblesCowgirlfemdom-2` → `NibblesCowgirlfemdom-3` (2 positions, her hand on
  your throat, 44). FF: `AnubsLesbiandomination-5` → `-6` facesitting instead of standing fingering.
- Different title: "Destruction I (Remedial): The Bridge, Revisited".

**S3. FF Destruction is fingering only, and FF takeover is softer than MF's.** All 8 sex beats are
`MNBVHoldingHandsFingering(2)` / `MNBVStandingNeckKissFingering`. Design 2.5 wants the FF player to lead with
facesitting (34/5) or hands. Lightning FF: `spark-touch` → `MNBVHoldingHandsFingering2` → an oral or facesitting
scene for `spark-release`. *player: "Down. On your knees, Professor. You can grade me from there."* Takeover FF →
`AnubsLesbiandomination-6` (Faralda sits on you): *faralda: "Mouth. Not hands. You lost the right to hands."*

**S4. Faralda breaks her own voice card (praises only with "acceptable").**
- `destruction*` `excellent`: "Excellent. In ink." → *narrator: "She writes a word in the ledger that isn't
  'acceptable'. She turns the page so you can't see it." / faralda: "Acceptable. Take the paper. Don't read it
  here."*
- `excellent`: "Something I would like you to repeat." → use her closeness tell (she stops grading out loud):
  *faralda: "…" / narrator: "For once she says nothing at all. Her hand stays on your chest a moment too long."*
- `retake` `correct`: "Stamina. Good. An apprentice who reads the primer." → *"Stamina. Acceptable. Hold that
  thought in whatever part of you still knows how to stand."*
- `retake` `answered`: "Correct. For once…" → *"Acceptable. For once you took the lesson instead of whatever I was
  about to give you."*

**S5. `retake`: no heat, and the first question goes nowhere.** `correct` and `wrong` rejoin after one beat with no
effect. Both endings are text and then the end. Make it a ladder (design: a theory question after every strike):
- Three questions. A wrong answer adds a strike *and* a beat of edging (`"climax": {"player": "hold"}`, she keeps
  grinding). Count the wrong answers in a flag (`osvg.col.retake.wrong`), and let the count change the ending.
- `answered` (pass): she lets you finish. *faralda: "Acceptable. You may. Now. Not a breath later."*
  (`climax: now`)
- `dismissed` (fail): ruined or denied. *faralda: "No credit. And no finish. Get dressed with that."* (hold, then end
  while held)
- Lore check passed: Frost does drain stamina and Shock drains magicka in Skyrim. Good questions; keep them.

**S6. The bridge's risk of being seen is set up and never pays off (kink 14).** The lantern "moves up the road",
"stops at the bend", "recedes". Nobody ever comes close. Give `bold` / `let-her-lead` a second beat where it does:
*narrator: "The lantern is twenty paces off now. A Winterhold guard, squinting into the snow." / faralda: "Don't you
dare stop. Let him see what passes for an entrance exam."* The report choice then has something real to own or to
blame her for.

**S7. Kinks from 4.1 that never show up: 51 (fire rune; Colette's cut-and-heal circle), 39, 45, 7.**
- Restoration "Heal me" should *show* the cut-and-heal. *narrator: "She draws a thin red line along your hip with a
  fingernail of rune-light, then closes it with her palm. The sting goes, and so does some of the edge."* *colette:
  "There. Healed. You'll want it back in a minute. Everyone does."*
- Spark route: a small fire rune on her stomach or the desk, with steam where the frost meets it (45). Text only is
  fine.

**S8. `restoration`: small fixes.**
- `briefing` "Between rounds I can heal you" doesn't fit a single scored round. Change it to *"Before the scored
  round I can heal you."*
- `test` / `assisted-test`: one line over a 19-second window. Add 2–3 short lines the player clicks through while the
  sequence runs, in her voice (chatty, praising, insecure): *"You're doing so well. Better than the last three. Not
  that there were many."* / *"Don't look at me like that, I'll lose count. Seventeen. Eighteen, was it?"* /
  *"Almost. Almost. Good."*

**S9. Colette's card driver (praise in return) is almost missing.** She praises once ("Good. A little more"). Add a
praise line per sex beat in `restoration` and `soft-night`, and in `soft-night` give the *player* a praise choice
that makes her ramble faster (her closeness tell).

**S10. `soft-night` and `after-class` have no choices.** It's a VN. Add one real fork each:
- `soft-night` `kiss`: *"Kiss her quiet"* (player leads, MF missionary as now) / *"Let her talk you through it"*
  (Colette on top, `OStim2PCowgirlHoldingBodyMF`, narrating like a lesson. "Now, this part is in no textbook I own").
  They can rejoin at `close`. Both should feel different for 2+ beats.
- `after-class` `margin`: *"Read her reply aloud"* / *"Tell her the coffin was earned"* (teasing; she laughs and
  shoves you). Both give +30. Then `soft-night` should open the next day, not straight after (add
  `days`/cooldown ≥ 12 h on `soft-night`, or gate it behind a dawn as with `retake`). Right now two talks run back
  to back.
- `after-class`: "May I sit with you" while both stand (`OStim2PStandingApartMF`). If a sitting idle or chair scene
  works in her room, use it. Otherwise narrate the chairs.

**S11. `enrolment`: the specialty choice does nothing, and Conjuration is a dead option.** All three choices lead to
the same next step. Until the specialty weighting exists, have the flag change at least one line downstream:
Faralda (`spec 1`): *"My specialist. Then I'll grade you harder."* Colette (`spec 2`): *"You chose my school?
Nobody chooses my school."* Or hide Conjuration until Phinis's ticket exists.

**S12. `destruction-vouched` plays the plain `destruction` story.** The topic says "You said you'd vouch for me",
but the story never mentions it. Add a vouched opening (a version or a gated first line): *faralda: "I put my name on
you. If you embarrass me, I'll take it back in front of Mirabelle."*

**S13. Journal stage order.** `retake` sets stage 50 and `soft-night` sets 60. Both run from stage ≥ 40 in either
order, so "retake after soft-night" moves the quest back to 50. Check `SetStage` going backwards in game. Otherwise
make 50 and 60 journal-only stages (objectives/flags) or let `retake` keep the higher stage.

**S14. The destruction choice is telegraphed.** Faralda shouts "Faster", and "Keep your own pace" is clearly right.
Fine as story, but give `rushed` and `takeover` their own climax lines (`climax: now` on the player in `rushed`:
*faralda: "And there it goes. On my thigh, in the middle of a sentence. Fail."*). That way a fail lands as a scene,
not a text card. Same for `takeover` → she finishes on you, *then* "Fail."

**S15. Samey endings.** `held` and `held-assisted` share three of four lines, and `pass` / `excellent` /
`early` / `late` share structure across both Destruction files. Give each ending one line of its own.

---

## Kink / hard-soft tally (this slice)

| Present | Weak or text only | Missing (4.1 promised) |
|---|---|---|
| 1 femdom (takeover, broke), 2 player leads (spark), 3/4 orgasm control (vow), 40 teacher/student, 44 (MF broke: neck grip), 46/48 soft night | 9 ruler (no scene), 8 praise (one line), 14 being seen (lantern/key, no payoff) | 39 frost on nipples, 51 rune/cut-and-heal, 45 steam, 7 degradation, 34 facesitting FF lead, 15/16 open door (ladder 2) |

Hard by content: vow MF/FF, the two takeover beats, the two `broke` beats. Everything else is mild. Do S1–S3, S5
and S6 to reach the 80/20 target.
