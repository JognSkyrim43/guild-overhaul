# Practicals v2 (gate, enrolment, destruction, destruction-hard): critique A

Critic: Opus, 2026-12-05. I read all four MF stories in full from
`out/public/out/studio/guild-college/*.json`, diffed every line of the `-ff` versions against them, and read the
`practicals` starts in `quests.json`. I judged against R4 §6–7 and the user's amendments 1–7 with the 07:00 and 07:05
clarifications, R5 §2/§4, QUESTS §2 and `metrics-college-v2.md` §11. I spot-checked the scene ids with Studio
`scene_info`.

## Summary

| story | score | verdict | in one line |
|---|---|---|---|
| osvg-col-gate | **4.3 / 5** | **PASS** (fix 1 must-fix) | The "no spice?" complaint is fixed. It's explicit and public, the kink lands, and the power flip is real. Only the her-led route is weak: the player never talks dirty there. |
| osvg-col-enrolment | **3.4 / 5** | **REVISE** | Strong clerk voice and the pulse beat is good. But it leaks knowledge to players who skipped the gate, ignores the vouch, and the optional aroused second baseline is missing. |
| osvg-col-destruction | **3.6 / 5** | **REVISE** | The heat is good and the player really leads. It's still short (avg 572 words, 8.5 beats), the ending contradicts the coda, it reuses gate lines, and the gate has no consequence here. |
| osvg-col-destruction-hard | **3.7 / 5** | **REVISE** | The hottest premise of the four (unlocked door, Tolfdir knocking). The door menu breaks R4 §6: "Break" is the player ending a dom scene, and obeying her "beg" order is what fails you. Also short (avg 617). |

The `-ff` versions are real rewrites, not pronoun swaps: different acts (oral, fingers, fisting, tribbing, a wand) and
the same beats. Every must-fix below applies to the `-ff` twin as well, unless I say otherwise.

**Was the old complaint fixed?** ("what spice is in this scene? none?") **Yes, for the gate.** Every sex beat now has
plain dirty lines and real acts (a face-fuck, PIV against the parapet, a creampie licked clean, cunnilingus from
behind). The exhibitionism is felt in the text: the torch stops at the last flight, *"you know exactly what he sees"*,
she moans down the stairs on purpose, and the whole Frozen Hearth knows by supper. That is the bar for the rest.

---

## 1. osvg-col-gate: 4.3 / 5, PASS

### Must-fix

**G1. `her-step` → `held` → `mouth` → `taken`: the player never says one dirty line on the her-led route.**
His only spoken line there is *"Please. Faralda. He's at the steps..."*. Amendments 3 and 6 want dirty talk from both
sides in the character's voice, and R5 B7 wants at least 3 player lines on a hard path. The metric shows 0 on the
worst path, and here it's right. Being bound doesn't make him mute: a sub can beg dirty, and that's the heat of this
route. Add one spoken player line per beat. Don't add more thoughts; the thoughts are already good.

- `held` (after "Leaking already. Look down…"):
  > player: "Then stop admiring it and use it. You've been staring at my cock since the gate."
- `mouth`: replace "Please. Faralda. He's at the steps..." with
  > player: "Gods, put it back in your mouth. Please. He's at the steps. Let him watch you swallow it."
- `taken` (after "That's the whole entrance exam."):
  > player: "You're squeezing me like a fist. He can see my cock going in and out of you. Fuck, he can see everything."
- FF: `held` "Then stop admiring it and use me. You've been staring at my cunt since the gate." / `mouth` "Put
  your mouth back. Please. Let him watch you lick me." / `taken` "Deeper. He can see your fingers going into me.
  He can see everything."

### Should-fix
- **Beats per path 8–11 (avg 9.5, B2 yellow).** The shortest path is her route without `break` (8 beats). If you add
  anything, add one heated line to `taken` before the climax (the line above already helps). Don't add a transition
  stance.
- **Pose classes: standing and kneeling only (M9 yellow).** The place justifies it (R5 accepted standing for the gate),
  so leave it.
- **Thoughts about height and wind (R5 #5).** None. One clause in `kneel` or `parapet` would sell the place:
  *"Her back is against the only stone between us and a two-hundred-foot drop, and she's pushing against me, not
  away."*
- **`passed`:** *"Honest. That's rarer than talent at this College."* is the natural place for her one *"Acceptable."*
  (her only praise word, QUESTS §2), and she never says it in this story. Suggestion: *"Acceptable. ...That's the
  highest word I have, and you got it on a bridge."* This isn't a closing line, so R4 #10 holds.

### What's great
- *"That torch reaches the top in about the time it takes a nervous applicant to come."* The setup, the stakes and
  the kink in one line.
- `wind`: a fork about who leads, sold by thoughts (*"My cock votes for both."*). This is how the menu should work.
- `break`: the player tears a binding *"made for a novice"*. It pays off QUESTS ("she secretly waits for someone to
  take over"), and `break-after` (*"Nobody's supposed to. That's why it counts."*) is the best payoff in the slice.
- On the player-led route `her-turn` hands the lead to her as an optional coda (R4 idea 1 plus a change of who leads),
  and the cleanup of his own come is properly filthy.
- In R4 §6 terms the her-led route ends with the dom deciding: *"Come. Now. In me."* She also stays unsatisfied (hold)
  on the verdict path, which is a legitimate "bored / done with you" choice.

---

## 2. osvg-col-enrolment: 3.4 / 5, REVISE

The start wiring matters here: `enrol` runs when `osvg.col.gate != 1` (gate **skipped (0) or failed (2)**), and
`vouched` runs the same story when gate = 1. The text has **zero** `requires` lines, so one script speaks to three
different histories.

### Must-fix

**E1. `school`: the thought *"Faralda on the bridge."* is wrong for a player who skipped the gate.** QUESTS covers
skipping the bridge: Faralda only learns at the first lesson that you weren't there. Split it with `requires`:
- `{"requires":{"flags":{"osvg.col.gate":">=1"}}}` player:
  > *"Faralda on the bridge, with a torch on the stairs. Colette and her endless notes. Phinis and his chalk circles.
  > Every name in this column is a night I haven't had yet."*
- `{"requires":{"flags":{"osvg.col.gate":0}}}` player:
  > *"Faralda, who looks at apprentices like she's pricing them. Colette, who apologises to doors. Phinis and his
  > chalk circles. Every name in this column is a night I haven't had yet."*

(The Phinis knowledge is fine now. *"he won't have read either"* is Mirabelle telling you, not the player knowing it
in advance. Keep it that way.)

**E2. The vouch isn't acknowledged anywhere.** The gate's `passed` ending promises *"Tell her I'll vouch for you"*, and
the `vouched` reply says *"Sign only the line I point to"*. Then the story plays exactly as for a stranger: same
"Questions first, if you have them", same "You didn't read it". That's a continuity break the player will notice.
Add two conditioned lines to `register`, after her second line:
- gate = 1: mirabelle:
  > "Faralda sent a note ahead of you. One word. I've never seen her write it about a person. I filed it under
  > 'irregular'."
- gate = 2: mirabelle:
  > "Faralda sent a note about you as well. It's shorter. I'm not permitted to read it aloud, and I wouldn't."

**E3. The optional "aroused pulse" (second baseline) is not there.** What exists is `pulse`: one mandatory resting
baseline. It's good (*"Fourteen. No. I've lost it. You'll have to stop doing that."*) but it's the first baseline, it
has no choice, and it's the only reason this beat exists. Add a 2-option menu to `pulse` (it doesn't break the 2–4
menu rule: register, pulse, school = 3 per path):

`pulse` prompt: *"She hasn't let go of your wrist."*
- [Ask what the second column is for] → `pulse-2`
- [Take your hand back] → `school`

`pulse-2` (OARE_StandingTwoHandsHolding; no sex, clerk voice, she is the one who slips):
> narrator: She turns the page with her free hand. The second column is headed in a neat, small script: *Aroused.*
> Untouched.
> mirabelle: "The memorandum wants a second baseline. Aroused, but not touched. I'm not to touch you. So I'll tell you
> what Faralda's first ticket involves, and you'll stand still while I count."
> mirabelle: "She will lock the door and put the key somewhere you'd have to go looking for it. She grades the noise
> you make, not the spell. One. Two. Three..."
> player: *Her voice hasn't changed at all. It's the voice for a library fine. My cock is pressing against my
> trousers an inch from her ledger, and she's writing with her eyes on it.*
> mirabelle: "...Twenty-one. Twenty— no. That's twice tonight. I'll write 'pronounced'. It's the word we use."
> narrator: She closes the ledger a fraction too fast, and her own pulse is beating in her throat.

FF: *"My nipples are hard through my shirt and she's writing with her eyes on them."* Make her ticket description
match the school the player is likely to pick only if you condition it; a Faralda-first line is fine everywhere
(Faralda has the first ticket for every school).

This also lifts the path from 412–430 words to ~520–540, still short for a no-sex scene, which R5 calls "fine".

### Should-fix
- **`school` uses `OARE_HoldingChin`, but the text says she lets go and writes.** The animation doesn't match the
  action (R4 #11). Use `OARE_Standing` or `OARE_StandingTwoHandsHolding`.
- **The breath-counting tic appears twice on the `marks` path** ("Twelve. ...Sorry. I count breaths…" plus `pulse`).
  Cut it from `marks` and let `pulse` own it. With E3 it would otherwise be three times.
- `restoration` branch: *"Be kind about her notes. She writes everything down because nobody else ever remembers she
  was there."* Lovely. Keep it.

### What's great
- *"Shame is a very efficient tutor. It never sleeps and it works for free."* / *"She says 'shame' the way other
  people say 'ink'."*
- The ending trace: *"She was counting again when I turned to go. I'm almost sure she was counting me."*
- Three intro questions that each set `manner`, and each one is interesting on its own. None is filler.

---

## 3. osvg-col-destruction: 3.6 / 5, REVISE

Structure is right per R5 #4: the player leads by default, "Give her the lead" is the menu where the lead changes,
the player decides the end (`ink` "I leave her like that" vs. the coda), and this is the first oral coda.
Heat per beat is high. The problems are continuity, length and memory.

### Must-fix

**D1. `ink` contradicts the coda (MF and FF).** After `coda-mouth` → `coda-face` she's kneeling with come on her face
(FF: she sat up licking her lips). `ink` then says *"while she's still braced on the lectern, robe around her waist…
ass in the air"*. Use two conditioned narrator/thought lines, or a separate end beat `ink-coda`:
> narrator: You do up your trousers while she kneels there, wiping your come off her cheek with two fingers and then,
> thoughtfully, licking them.
> player: *I leave her on her knees in an empty hall. At the door I hear her laugh, low and ugly and delighted.*

(Do this through a flag set on `coda-mouth`, e.g. `osvg.col.d1.coda`, and `requires` on the `ink` lines.)

**D2. The gate has no consequence here.** R4 #8 requires at least one hidden branch on past flags. DECISIONS 12 says
"failed the bridge → lesson 1 is harsher" (that's handled by `destruction-hard`), but the skipped and the led gates
are silent too. QUESTS spells the line out. Add to `elements`:
- gate = 0: faralda: *"You weren't on the bridge. Pity. Things carry better out there. In here only I get to hear
  you."*
- gate = 1 and `osvg.me.lead >= 1`: faralda: *"On the bridge you took me by the robe. Tonight we find out whether that
  was nerve or weather."*
- gate = 1 and `osvg.me.lead <= -1`: faralda: *"On the bridge you stood still and let me. Tonight the spell is in your
  hands. Don't stand still."*

This also fixes part of D3.

**D3. Too short: avg 572 words (486–721), 8.5 beats. B1 and B2 are yellow, and amendment 2 says 700–1200.** The
`rushed` and `takeover` paths are the thinnest (~490 words). Add heat, not talk:
- `elements` is the whole setup, three lines. Add D2's line plus one thought that charges it: *"She dropped the key
  down her robe. The only way out of this hall is between her tits."*
- `rushed`: give the player one dirty line while he's losing it, and her contempt in two lines, not one:
  > player: "Take it. Fuck, take all of it—"
  > faralda: "That's not power, that's noise. You're humping a lesson plan."
- `takeover`: the player needs one line of real back-talk under her (see D5).
- `takeover-finish`: replace the summary *"narrates your technique… until the narration breaks"* with the actual
  narration (2 lines in her voice): *"Slower. Flatter. You lick like you're sealing a letter. ...Better. There. Don't
  you dare find another—"* That's text the user would enjoy reading, and it's currently summarised away.

**D4. Lines repeated from the gate, which the player reads one scene earlier.**
- gate `bold`: *"You're dripping on my wrist, Professor."* / destruction `spark-touch`: *"You're dripping down my
  wrist."* Change destruction to: *"Look at you. Wet to my knuckles over a spell a first-year could cast."*
- gate `her-turn-2` *"thighs clamping your ears"* plus gate `parapet` *"heel digging into your back"* /
  destruction `takeover-finish` *"Her thighs clamp your ears, her heels dig into your back"*. That's a B18 body
  phrase. Change destruction to: *"She hooks one knee over your shoulder, pins your face to her with it and comes in
  long, shuddering pulses, soaking your chin."*

**D5. Faralda's dirty lines go generic in the two places that matter most.**
- `ice-demand`: *"Harder. Faster. Fuck me like you mean it, or don't bother."* could be any NPC in any mod. Her voice is
  cold, exact and contemptuous of timidity:
  > faralda: "Harder. You're stirring soup. Put it in me like a spell you intend to finish."
- `takeover` (player): *"You want it? Take it."* hands her the lead without the player having a face. Give him one
  line:
  > player: "You want it so badly. Go on, Professor. Show me how it's done."

### Should-fix
- **The lightning path jumps location.** `lightning`/`spark-demand` are on the floor beside the rune, then `hold-pace`
  (AnubsChoke-5, standing bent over, holding her arms) and `ink` say *"braced on the lectern"*. Add a clause to
  `hold-pace` for that path: *"You haul her up off the rug by the braid and bend her over the lectern."*
- **`coda-face` final line is narration voicing her:** *"Warm. Salty. Excessive. Acceptable."* Make it her spoken
  line. It's her signature word, earned at the right moment:
  > faralda: "Warm. Salty. Excessive. ...Acceptable."
- **The anal turn in `hold-pace`** (*"That's not on the ticket. ...Keep going."*) is the strongest beat in the story.
  But destruction-hard is also built on her ass, and both codas are ass-to-mouth with a "Cheek…" line (see H4). A
  player only sees one of the two stories, but the author should still give them different signatures.
- **Choice texts "Keep it yours / Give her the lead" and the prompt "She orders you faster." appear twice.** That's
  fine because the branches are parallel, but the second prompt could be in her voice: *"Faster. That's an order,
  not a request."*
- FF `ice-demand` takes her from two fingers to a fist on the first lesson. It's hot, but it's one line. Let it take
  two lines, with her reacting in voice, or it reads like a sprint.

### What's great
- *"Faralda turns the key and drops it down the front of her robe."* The best opening image in the slice.
- `hold-pace`: *"No. You wanted force. You get patience."* The player wins by not obeying her "faster". The exam is the
  sex, which is exactly the 07:00 clarification.
- `rushed` → `early`: *"she lies under you perfectly still, waiting for you to finish"* and *"Now get off my rug."*
  It's humiliating and earned, with no grade number spoken aloud.
- `late`: *"Walk past the dormitory doors like that. Let them wonder."* It ends on a trace, not a grade.

---

## 4. osvg-col-destruction-hard: 3.7 / 5, REVISE

Right premise (the bridge, revisited indoors: the key left in the lock on the corridor side, *"Tonight you'll hear
them"*). The second menu before the door, asked for by R5, is in (`suck`: silent / talk back). The talk-back route
is a genuine change of lead (`d-flip`), and *"Tolfdir! She's busy!…"* / *"I'll note that as... a pronounced
response"* is the funniest beat in the College. But the door menu is broken.

### Must-fix

**H1. The door menu breaks R4 §6 and contradicts itself (`s-door`, `d-door`, `s-break`, `d-break`).**
- She orders: *"Now beg me to let you come. Out loud. So he hears."*
- Silent route: "Stay silent" **disobeys** her order, and she rewards it with grade 1. "Break" has the player do
  exactly what she ordered (*"Please... gods, please, let me..."*), then *"You don't wait for her answer"*, and the
  player ends the scene himself with a fail.
- So obeying the dom is the failure, and the failure is a player-chosen climax button. That's the "I can't anymore"
  exit R4 §6 bans, and R4 §11.3 names this exact beat (*"сейчас игрок кончает «не дожидаясь»"*, "right now the player
  comes without waiting").

Fix: offer tones of submission, and she decides the end and the mark:
- `s-door` choices: **[Bite it back]** → `s-hold` (unchanged: she gets herself off, bored, *"Thank you for the
  furniture"*, and you get no release. This is R5's no-release branch.) / **[Beg, loud enough for him]** → `s-beg`.
- `s-beg` (new; it replaces `s-break`; she climaxes him on her word):
  > player: "Please. Faralda, please, let me come in your arse, I can't—"
  > faralda: "Louder. Tolfdir is deaf in his left ear."
  > player: "*Please!*"
  > faralda: "There. Now he knows exactly what you are. Come."
  > narrator: You come on her word, bucking up into her ass, loud enough to carry, and she rides you straight through
  > every pulse with her eyes on the door.
  > faralda: "Tolfdir? He's finished. Do come in and look, if you like."
  → `early`, with its first line changed to *"Fail. I told you to beg. I didn't tell you to mean it."*
- `d-door` choices: **[Let him hear you]** → `d-flip` (unchanged) / **[Give her the beg, with your teeth in it]** →
  `d-beg`:
  > player: "Fine. Please, Professor. Let me fill your arse while the old man listens."
  > faralda: "Since you ask so sweetly— no. I'll tell you when." *(three strokes)* "...Now."
  > narrator: …you come at her word, not yours, and she laughs at the door while you do.
  → `early` (or a grade 1 end, which is your call; the point is that she decides).

This also gives R4 §6 pattern 2 for free: silent → bored, begged → satisfied/contempt, defiant → flipped.

**H2. Too short: avg 617 words (524–717), 10 beats. B1 is yellow.** The fix for H1 adds about 80 words on the
silent path. Add the rest as heat:
- `elements`: tie to the gate's `failed` verdict, which was *"You picked the bridge. You picked the torch. That's on
  you."*
  > faralda: "On the bridge you told me the spectacle was my fault. Tonight I pick nothing. You'll make every sound
  > yourself, and you'll own it."
- `s-ride`/`s-deep`: the player is silent by design, so carry it with one sharper thought per beat, e.g. *"Every time
  she drops, a little frost cracks off my balls. I'd give my staff hand to make a sound. I don't."*
- `d-finish`: one more line of the player talking while he takes her (*"Say it. Say whose ticket this is."* / faralda:
  *"Yours. ...Damn you, yours."*).

**H3. `d-end`: *"Top marks."* breaks her voice.** QUESTS §2: she praises only with "acceptable". This path doesn't use
it yet (`s-end` does, but that's a different path):
> faralda: "Tolfdir will want a word with me. Let him. ...Acceptable. Don't look at me like that, it's the highest word
> I own. And next time the key stays on the inside."

### Should-fix
- **H4. The coda duplicates destruction.** Both are ass-to-mouth "clean it", both with *"Mm. Cheek…"*. Change this one:
  > player: "On your knees. Facing the door. If he comes back, he can watch you clean me."
  > faralda: "If he comes back, I'll have you explain it to him."
- **`s-deep`: *"Everyone in the corridor can hear it but you."*** It doesn't scan, since he obviously hears it. Use:
  *"Everyone in the corridor can hear that. You'll pass them at breakfast."*
- **Scene ids the Studio index doesn't know:** `BillyyCganal-2/-3/-4` (here), `BillyyLegupa-3` (destruction),
  `BillyyLegup-2` (gate). `scene_info` says "not installed (10511 scenes)", but the metrics scan lists them, so the
  Studio index is probably stale after the Billyy install (DECISIONS 1). Verify in game or in a refreshed index. If they
  really are missing, the fallbacks play (`OStim2PCowgirlMF`, which is vaginal) under lines that say anal. The FF
  `BillyyL*`/`MNBV*` scenes need the same check.
- **Tolfdir** is "never in a scene" (QUESTS §2). As a voice through the door he isn't in a scene, so it's OK. Keep him
  outside the door on every path, including the `d-beg` rewrite.
- `s-hold`: *"lifts off and sinks your cock into her cunt instead"* is ass-to-vagina without a beat. One clause
  (*"wipes you on her robe"*) avoids the reader flinching for the wrong reason.

### What's great
- *"Cold mouth, warm cunt. You'll find the contrast instructive. Kneel."* / *"Since you ask so sweetly, Professor."*
  Dirty talk both ways in two lines.
- *"Thank you for the furniture."* plus `s-end` *"Acceptable, and dreadfully dull. I gave you an audience and you
  played dead."* The best "bored" end in the pack.
- `d-flip`: the player shouting at Tolfdir is a real change of power, in voice, funny and hot at once.
- The last thought: *"No it won't. She'll leave it out. I know she will."* It's a trace, not a grade.

---

## Cross-story notes

1. **Metrics proxy vs. reality.** "Player dirty lines on the worst path = 0" is a real problem on the gate's her route
   (G1) and destruction's takeover/rushed route (D3/D5). For destruction-hard's silent route the player is silent by
   design, and his dirty lines come before the menu ("Write that down"), so that one is not a must-fix past H1/H2.
2. **Faralda's praise word.** Gate: none. Destruction: narrated. Hard: twice on different paths, plus "Top marks". Give
   each story exactly one spoken *"Acceptable"*, at the moment it costs her something.
3. **Ass-play load.** Destruction (MF) `hold-pace`, and destruction-hard on almost every beat of both routes. The pack
   had no anal before, and R5 wanted it "by choice" in Fire or the Storm. One story only reaches it through a choice
   (good); the other is built on it (fine for a remedial dom scene). Keep the retake (pegging) and the future Fire away
   from anal-receiving-Faralda so it stays this story's signature.
4. **Gate-memory flags (`osvg.col.gate`, `osvg.me.lead`) are written but never read** in these four stories. D2, E1, E2
   and H2's `elements` line are the cheapest way to make the slice feel like one quest.
