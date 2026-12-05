# Practicals v2: critique B (restoration, retake, after-class, soft-night)

Critic: Opus, read-only on the pack. I read the MF JSON for each story in full and the -ff versions line by line
against MF. I judged against R4 §6–7 plus the user's correction ("Поправка пользователя") 1–7 with the 07:00 and 07:05
clarifications, R5 §2/§4, QUESTS §2.1 (Colette's voice, the Vow, retake 1, soft romance) and metrics-college-v2 §11.
The dirty-line counts in the metrics come from a word list. Where they disagree with the actual text, I went with
the text.

## Summary

| story | score | verdict | in one line |
|---|---|---|---|
| restoration | **4.0 / 5** | **PASS** (fix 3 MF before ship) | Best mechanics-to-heat fit in the pack. The `broke` route is rushed, and the player barely talks dirty out loud |
| retake | **3.0 / 5** | **REVISE** | Faralda is hot and the endings vary well. It's too short, the player never says one dirty word, two of the three menus are trivia, and one ending line contradicts itself |
| after-class | **3.5 / 5** | **REVISE (light)** | The setup is charming and the voice is the best Colette in the pack. The MF sex is a single beat with two orgasms in it, the FF version is better, and there are repeats inside the story |
| soft-night | **4.2 / 5** | **PASS** | Tender and still explicit. Colette's "lecture" dirty talk is the best voice work in the College. Every finish uses the same climax formula |

---

## 1. restoration: 4.0 / 5, PASS

### What's great
- The Vow is the scene, not a mini-game stuck on top of it. `warmup` asks "heal me / I'm fine", and the thought
  under the choice states the real stakes: *"Healing means admitting I can't take her."* The second menu ("count her
  strokes / hold her eyes") is exactly the "how you endure, not a way out" menu that R5 asked for.
- `test`: *"Frost. Urag. Not her tits. Not her tits."* That's the best single inner-thought line in the four stories:
  horny, specific and funny. That's the standard.
- The assisted branch is its own kind of cruelty (*"She rides me so carefully, as if I'm made of glass. It's cruel."*),
  not a weaker copy of the main one.
- The coda flips the power for real. *"Book's shut, Colette. My turn."* / *"You praised me all night. Now beg for
  it."* The player leads, and she comes over two lines (ankles by her ears, squirting, "half a healing spell"). It
  hits R4 idea 1, the user's 40/40/20 split and B17 in one beat.
- The endings are all different: `notes` (the page between her breasts), `settle` (looked after), `coda-end` (a
  syllabus joke + "come back"), `broke-end` ("diligent"). The `broke-end` → retake hand-off ("Faralda runs the
  makeup exams") is good continuity, and the flags (`retake.pending 1`, `dawns 0`, grade 0, `me.hold -1`) match.
- The mechanics flow: `test` (allow, onClimax→broke, sequence) → `count` (hold, noBack) → `release` (now). The hold
  comes before the count, which comes before the release. noBack is on everything after the climax.

### Must-fix
**MF-R1. `broke`: three events squeezed into one beat (rule 6: no one-line orgasm).** The player comes early, she
climbs off and turns round, she sits on his face and comes, all in two narrator lines. Her orgasm is one clause
("grinds until she comes"). By QUESTS this route is "not a failure but **a different scene**", and right now it's the
thinnest stretch in the story. Split it:
- `broke` (keep the scene): the early climax only, plus her first reaction.
  > [narrator] You come too early. It rips out of you, spurt after spurt into her, and Colette goes very still while you twitch inside her.
  > [colette] Oh. Oh, sweetheart. No. That's all right. That's perfectly all right. *(sad)*
  > [player] *Her quill's still in her hand. She hasn't written it down yet. I watch her decide to.*
- New beat `broke-face` (OStim2PFaceSittingMF, climax colette now): her dirty talk, clinical and rattling, then her
  orgasm over 2–3 lines.
  > [narrator] She climbs off, turns and lowers her dripping cunt onto your mouth, your own cum smearing over your lips.
  > [colette] Tongue out. Flat. No, flatter. You've made a mess in my patient, you can tidy my... oh. Oh, there. Stay exactly there, that's the — don't you dare move —
  > [narrator] She comes grinding down on your face, thighs clamped over your ears, her cunt pulsing on your tongue in slow, heavy squeezes.
  > [narrator] She keeps riding it out in little twitches, one hand flat on your chest as if she's taking your pulse.
  > [player] *I failed and she's using my tongue like a towel. I'm hard again. I hate that I'm hard again.*
- Do the same in FF `broke` (AnubsLesbian-4). Use the same split and keep the FF lines.

**MF-R2. The player's spoken dirty talk is thin (B7: ≥ 3 spoken lines by the player on a hard path).** On the main
route the player says "And if I hold?", "Stop teasing and touch me properly", a count or "Don't look away", then
nothing. The `broke` path has no spoken player line after `prepare-touch`. The thoughts are dirty. Out loud he's
polite. Add one line each:
- `warmup` (after her "That's the edge" line): `[player] Then stop sucking me like that, or I'll fail your test in your mouth.`
- `test`: `[player] Keep squeezing like that and I'll fill you before you finish the sentence.`
- `assisted-test`: `[player] Ride me harder. Please. Gentle is worse.` (begging as tone, not as a way out. The Vow still decides.)
- `broke-penalty`: `[player] Colette — it's too much — gods, don't stop.`

**MF-R3. Colette's dirty talk at the peaks is generic, not her voice.** QUESTS: she rattles on, uses medical words,
says "умничка" (clever girl/boy). The talk-heavy beats are good ("Pulse up", "Patients should feel their treatment",
"Examiner, recovery of"). Her climax lines are stock: `count` "Now fill me up", `coda-fuck` "Please. Please fuck me,
harder, please...". Rewrite in her voice:
- `count`: `You held. Clever, clever boy. Now fill me up — I want it noted, I want to feel it — on three. One...`
- `coda-fuck`: `Please. I'm — the clinical term — fuck the clinical term, fuck me, harder, please, please...`
- FF `coda-fuck`: `Please — clever girl — harder, grind it, I'm going to lose the word, please...`

### Should-fix
- `u-eyes` sits on OStim2PCowgirlHoldingBreastMF, where `gropingbreast` belongs to the player (slot 0), but the line
  has her nipples brushing his chest. Give him the grab: *"She leans down until her tits fill your hands and rides you
  slower, watching your face come apart."* (`assisted-ready` already does this right.)
- `a-eyes` on CowgirlHoldingBody: "cups your face in both hands" fights the "hands flat on your body" pose that
  critique 3 already checked. Change it to *"She spreads both hands on your chest and rides you gently, never looking
  away."*
- Counting is everywhere: the player counts strokes in `u-count`, and then Colette counts "On three. One... Two.
  Three." on the same route, while retake also has "Count. One. ...Two." R4's "don't" list names "counting out
  loud". Keep the player's count (R5 asked for it) and drop Colette's countdown on that route only. On the `u-count`
  route, have her say `Book's shut. Now.` instead of the countdown.
- Repeated lines: "Shh. Done." is the exact example line from R4 §6, so write your own. "she's stopped talking in
  sentences" (`coda-mouth`) is in soft-night too. "Oh. That's very forward" is in after-class. "like a frightened
  horse" (`release`) sits next to retake's "like a horse at market". Swap three of them.
- R4 rule 8: no hidden branch by flags. Cheap win: one line in `briefing` on `osvg.col.colette.told == 1` (from
  after-class): *"You told me you came for me. I'm going to be very unfair about that."*
- Length 697 is at the floor. Gain the ~100 words through MF-R1 and MF-R2, not by padding.

---

## 2. retake: 3.0 / 5, REVISE

### What's great
- Faralda's dirty talk works and sounds like her: *"The ruler marks the answers. The rest of me marks you."*,
  *"Rub that striped ass on me like you want what's coming."*, *"You're taking your examiner's cock very nicely."*,
  *"I'll waste this on you instead."*
- The inner thoughts are strong and shameful in a good way: *"She's looking at my hole. Just looking."*, *"What is
  wrong with me."*, *"Every time I sit down, I'll pass this exam again."*
- The dom-ending rule is followed well. No choice of the player's ends the scene. Faralda ends it four different
  ways: `called` (the bell), `credit` (a pat like a dog: satisfied), `marked-end` (a ruined orgasm, then the ruler
  laid on gently: mercy), `dismissed` (bored, no finish). That's the best spread of endings in the College. The
  bored and called endings fix R4 §11 item 4.
- The real acts are there: pegging to a hands-free orgasm (climax over 2 lines), a ruined orgasm, oral for her with
  her orgasm over 2 lines.

### Must-fix
**MF-T1. Too short: RED on B1/B2 (458 words, 7.8 beats; the shortest path is 402 words / 7 beats).** The fix is
more heat in the middle, not more setup. The pegging runs **one beat** before the last question on every route.
That's the hottest part of the story and it's over in four lines. Add, per route:
- `peg` → new beat **`peg-deep`** (OARE_StandingRearSexHoldingArms or OARE_StandingSexForwardBend at a higher speed,
  `speed` up, `climax player hold`). Here the exam *is* the sex (clarification 07:00): she makes him hold back while
  she fucks him.
  > [narrator] She finds her rhythm, slow and long, hips slapping your welts on every stroke, the strap dragging over the spot that makes your cock jerk.
  > [faralda] You're clenching. Don't. A mage who comes when he's fucked hard is a mage who casts when he's frightened.
  > [player] Then stop fucking me like that, Professor. I can't think with your cock in my ass.
  > [player] *She does it harder. Of course she does it harder.*
- `peg-hard` → **`peg-hard-2`**: a pose change with a reason (she bends him lower by the neck) and one dirty line
  each.
- `two-wrong`: add the **tone menu** (R4 pattern 2, see MF-T3) and let each answer play out for one beat.
- `credit` route: one beat of afterglow before the end (she wipes the strap on his thigh and writes).
Target: ~750 words, 10–12 beats on the main route.

**MF-T2. The player never says one dirty word out loud (B7 RED: 0).** His spoken lines are "One. ...Two." and the
quiz answer. User rule 3: "dirty talk on both sides". Add at least 3 per path, in his voice (he's a man getting
pegged, defiant and ashamed). Examples:
- `tease`: `[player] Just put it in me. I'll answer anything you want with it in me.`
- `tease-marked`: `[player] I'm begging with my hips. Want me to beg with my mouth too?`
- `peg-hard`: `[player] Gods — deeper — I can't come like this, Faralda, I can't —`
- `kneel`: `[player] Sit on my face and I'll thank you properly.`

**MF-T3. Two of the three menus are trivia, and none is about tone.** By the 07:00 clarification, exam talk mid-sex
is allowed when the exam *is* the sex. Q3 ("What proves control?" mid-pegging) passes: the answer is about holding
back, which is what his body is doing. Q1 and Q2 ("Frost steals what?", "Shock drains what?") are Skyrim trivia.
The ruler makes them half-hot, but the choice itself is a quiz button (R4 rule 5: "no quizzes"), and the player gets
no say in *how* he submits on any path. Fix: keep Q1 (the ruler round) and Q3 (control). Replace **Q2** with a
how-to-submit menu at `tease` / `tease-marked`, read by Faralda and steering her ending (pattern 2):
- *"Push back onto her"* (defiant) → she's interested, harder fuck, ending `credit` / `called`
- *"Hold still and take it"* (obedient) → on the wrong route this feeds **bored** `dismissed` ("You do exactly what I say and still can't think" then lands for a reason)
- *"Beg for it"* → she's pleased but makes him wait: `marked-end` (ruined)
The `wrong` counter can still come from Q1 + Q3.

**MF-T4. `called`: the last line contradicts the scene.** *"She's going to teach a class with my taste in her mouth
and my welts under her robes."* He licked *her*, so it's her taste in his mouth, and the welts are on him. Fix:
> [player] *She's going to teach twenty first-years with my spit still drying on her thighs. And I'll sit through supper on her welts.*
(FF too.)

### Should-fix
- `summons`: *"You didn't fail the spell. You failed your nerve."* The retake is also reached from restoration
  `broke` ("I'll send her your name"), where he failed by coming early, not by nerve. Add the College's first real
  condition line (R4 rule 8): if `osvg.col.grade.restoration == 0` → *"Colette tells me you went off like a
  first-year's firebolt. She wrote 'diligent'. I don't write 'diligent'."*
- Faralda's voice per QUESTS: she **praises only with "acceptable"**. The story has "Good." (`peg`), "Correct" ×4
  and "That will do". Make `peg` read "Magicka. Acceptable. Now the practical." (once per story, not at the end).
- `kneel` (MF): "leans on her desk, robes hiked" on OStim2PKneelingBehindCunnilingusMF, which has no furniture
  (she's standing). That's the same desk slip as critique 3 MF1. Use *"plants her hands on her knees, robes hiked"*.
  Also verify the slots. Positions are `[faralda, player]` and the scene's slot 0 is the squatting licker. Make sure
  OStim seats the player there (would_play or one playtest) so Faralda isn't the one licking.
- `answered` prompt "still hard as wood" for a strap is a stray joke at a choice header. Use "She pulls out slowly,
  oil-slick and dripping."
- An older checker (osv-studio `check`) flags `OARE_StandingSpank` in `q1-right` / `q1-wrong` as a transition
  scene. Confirm with the current ostimvn `check`. If it's real, put the spank on `OARE_StandingSpankIdle` + an
  expression and let the text carry the blows.
- "like a horse at market" (`present`) and "as if you're a dog that finally fetched" (`credit`): two animal similes
  in one short story, plus "frightened horse" and "sick puppy" in restoration. Keep one.

---

## 3. after-class: 3.5 / 5, REVISE (light)

### What's great
- The best Colette in the College, and the remove-the-line test passes on the setup: the leech joke, the coffin in
  the margin, *"You did the voice. Nobody does the voice."*, her stomach rumbling on his ear, *"I'm going to stop
  describing things."* This is the "interesting setup is good" clause (07:05) done right.
- The thoughts are tender and physical: *"I can feel her pulse through the cloth. It's going faster than mine."*,
  *"She fits. That's the stupid thing."*
- The sex path is opt-in and earned (`chair` → "Stay a while longer"), and the kiss goes from "quick and clumsy" to
  "properly, wet and greedy". Good escalation.
- `breast`: *"Use your teeth a little, I can heal anything you... oh gods, that's going straight down to my cunt."*
  That's exactly her dirty voice, medical and rattling.

### Must-fix
**MF-A1. The MF sex is one beat with both orgasms in it, and the FF version is better.** In FF, `breast` → `lick`
(he licks her to orgasm over 2 lines) → `her-hand` (she gets the player off, a separate climax) → `late`. In MF,
`breast` → `lotus` (penetration + her orgasm + his orgasm, all in one beat). The MF player gets less than the FF
player, and "soft must still be explicit and hot" isn't met by one beat. Add a beat to MF between `breast` and
`lotus`, giving her what she asked for (*"Your mouth. On me."*):
- **`lick`** (OARE_SittingCunnilingusLegsLocked, the FF scene; `climax colette hold`, not now: save her orgasm for the lotus):
  > [narrator] She leans back on her hands and spreads her knees. You lie down between them and lick her from her hole to her clit, slow, and she makes a noise like a dropped tray.
  > [colette] That's — the flat of the tongue, yes, the clinical term is — don't stop, I'll remember it, don't stop —
  > [player] I'm not stopping till you're dripping down my chin. Then I'm fucking you.
  > [player] *She tastes of lavender soap and herself. Her thighs keep closing on my ears and she keeps apologising and doing it again.*
- Then `lotus` keeps both orgasms (they're tender and well written), but split the climaxes over 2 lines each,
  which they already are. Fine.

**MF-A2. The player has zero spoken dirty lines (B7 RED; the target for soft is ≥ 1).** His only line in the sex is
"Don't. Tell me what you want." Add one or two:
- `breast`: `[player] You've thought about this in lectures? Which lecture. I want to picture you sitting there wet.`
- `lotus`: `[player] Look at me. I want to watch you come on my cock.`

**MF-A3. Repeats inside one path.** `tease` and `beside` both have Colette saying "do it again some time", and
both are on the path margin→tease→…→beside. `sit` ("People come here to laugh") and `stroke` ("They come to laugh,
or to get patched up") make the same point twice. Cut `stroke`'s first line to *"You're the first in years who
just... sat."*, and change `beside` to *"That was very — no. Stay. Don't move."*

### Should-fix
- "Oh. That's very forward" is also in restoration `u-eyes`. "Don't move, no, move" is in soft-night `together`
  too. Colette's tics need more than one shape. Give `lotus` a new one: *"You're so deep. You're — I had a word.
  I've lost the word. Keep going till I find it."* (Careful: soft-night `taste` already uses "lose the word". Pick one
  per story.)
- B20 RED: the first sex beat comes at 80% into the path. That's fine for a rest scene that's mostly talk, but with
  `lick` added the sex goes from 3 beats to 4 and the curve gets better. Don't move the sex earlier.
- `late`: the player's one word, "Good.", is nice. Add one thought as a trace: *"I'm going to sit in that chair
  every day this week and think about her rug."*

---

## 4. soft-night: 4.2 / 5, PASS

### What's great
- Colette's lecture dirty talk is the best voice work in the four stories, and probably in the College:
  *"The patient presents with... oh. Considerable... considerable. He fills me right up. That's my diagnosis."*,
  *"Section five: I'm going to come on your cock, I'm afraid, and lose marks for it."* That's dirty, funny and her
  own. Rules 3 and 6 are met in voice, and the exam talk works because it *is* the sex.
- Real variety of acts across the routes: fingering, 69 with a handjob, standing-edge missionary, then on the
  worship route a deep blowjob, a titjob (*"There's not much of me here. Make do."*), cowgirl and reverse cowgirl.
  This is the most physically varied story in the four.
- The power choice at `kiss` is real (player lays her down vs. "let her have you"), and on the worship route she
  leads with intent: *"You've spent all term being polite to me. I'm going to be thorough with you."*
- The coda menu (`again` / sleep) is the R4 coda done right, and the trace at `morning` (*"She's wearing my shirt.
  She hasn't noticed."*) plus the chair callback to after-class ties the two stories together.
- I checked the scenes against the text: LeitoAfBed69-3 (he licks, she gives a handjob), AnubsABed2-1 (fingering +
  kissing), NibblesAfTablefuck-3 (him standing, her lying back, leg lock, hug) and LeitoAfBedAnalReCow-4 (vaginal +
  her masturbating, despite the name) all match.

### Must-fix
None blocking. One borders on it:

**SF-S1 (nearly must). Every finish is the same climax formula.** `close`, `close-lesson` and `again-slow` (and
after-class `lotus`, restoration `release`) all go: she comes first → that "pulls you over" → he comes deep inside
→ she "rocks you through every pulse". That's three times in one story and five in Colette's three stories. The
user wants varied endings and poses. Change at least one:
- Worship route `close-lesson`: she pulls off at the last second and finishes him between her tits, the titjob paying off.
  > [colette] Not inside. I want to see it. I've never — I want to *see* it.
  > [narrator] She slides off, kneels between your legs and wraps her small tits round your cock, jerking the head against her skin until you spurt across her chest in hot, thick ropes.
  > [narrator] She watches every pulse with total scientific concentration, then drags a finger through it and tastes it.
  > [colette] Salt. Confirmed.
- Or on the `touch` route, let *him* decide: *"Pull out and come on her belly"* / *"Stay in her"*. That would be a
  third menu on that path, which is fine (2–4).

### Should-fix
- Repeats across stories: "Don't move. Move." (after-class), "pink to the collarbones" (restoration),
  "stopped talking in sentences" (restoration), "watching my face like it's the best thing she's ever read" (variants
  in restoration and after-class). Change two.
- The player's dirty talk on the worship route is mild ("Your mouth is wicked", "It's good. You're perfect."). Give
  him one real line at `mouth` or `lesson`: `[player] Take it deeper. I want to feel your throat when you say "considerable".`
- `morning`: "Leave the kettle here" is odd, since it's her room and her kettle. Use *"Keep the leaves. I'll bring
  more."*
- FF: good, and not a lazy clone (rug, spoon-fingering, tribbing). The FF `again-slow` gives only the player a
  climax. Fine.

---

## Cross-story notes (the four together)

1. **No condition lines anywhere** (`condition` isn't used once in the pack, though PR #67 merged it). R4 rule 8
   asks for one hidden branch per story. The cheapest wins: retake `summons` reacts to restoration `broke`;
   restoration `briefing` reacts to after-class `told`; soft-night `door` reacts to `osvg.col.retake.result == 0`
   ("Faralda again? Sit. I'll heal the welts. No — I'll look at them first").
2. **Climaxes in Colette's three stories:** 7 of 8 of the player's finishes are inside her. See SF-S1. One finish
   outside (tits, belly, mouth) across the three stories is enough.
3. **Animal similes:** horse ×2, dog, puppy across restoration and retake. Keep one.
4. **The player's spoken dirt** is the one weakness all four share. The thoughts already do the heat work well (60–85%
   of player lines are thoughts), but the user wants it *both ways in voice*. Rule of thumb for the reviser: in every
   hard story, the player says one dirty thing in the warm-up, one at the peak and one in the coda/ending.

## Priority for the reviser
1. retake MF-T1 + MF-T2 + MF-T3 (length, player's voice, tone menu), MF-T4 (contradiction).
2. after-class MF-A1 (MF `lick` beat), MF-A2, MF-A3.
3. restoration MF-R1 (`broke` split), MF-R2, MF-R3.
4. soft-night SF-S1 (one different finish).
5. Cross-story: one condition line each, the repeated-phrase swaps.
