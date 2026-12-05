# College female-player batch, critique 1 (Opus, 2026-12-05)

Pack: `out/studio/guild-college`, files `osvg-col-f-*.json` and the nine `f-*` starts in `quests.json` (quest
`practicals`). Rules: R4 "Поправка пользователя" 1-7, R5 B1-B20, COLLEGE-F-PLAN, the rubric memo. I mapped every sex
beat's scene with `scene_info` (who leads, furniture, holds, restraints, standing or lying) against its lines and
read every route. Metrics are from `metrics-college-v4.md`. Gate 4.5. I edited nothing.

**Verdict:** the concepts are the best in the College set so far. Each story has its own kink engine: the invisibility
exam, the silence fine, the hunt, the interrogation by tits, and the shy giant. The scene mapping is mostly clean. No
restraint or choke goes unmentioned. Enthir's bound wrists, Onmund's held legs and the double's ankle grip are all in
the text. **No story passes yet.** Three general failures hold the batch back:

1. **Dirty talk (R4 п.3/п.6, B7).** 4 of 5 stories are RED in metrics v4, and the writer report doesn't mention
   it. Enthir has 0% of sex beats with a spoken dirty line, with 0 on both sides. Urag has 12%, with player 0 and
   Urag 1. J'zargo has player 0 and partner 0 on the worst path. Onmund's partner has 0. The filth is in the
   narrator and the thoughts, not in what people say. *Cause:* a model weakness that the guide hasn't fixed yet. The
   writer had the metrics and skipped the REDs. *Improvement:* the writer report must list every RED with a fix or a
   reason before it goes to the critic.
2. **A follow-on beat with no scene inherits a pose the text has left behind** (Onmund `peak` on the slow route), and
   one beat's text describes a different pose from its scene (Onmund `ride`). This is the same class of bug as the
   Companions batch. *Improvement:* the checker should flag any climax beat without its own scene that two parents
   with different scenes reach.
3. **Cross-story tics.** These repeat across the batch and against the male-player stories: "don't you dare (stop)"
   ×4, "Fuck me harder" ×2, "inch by inch" ×2, "slow and deep" ×2, "Good girl", the banned "watching your face", spit
   to open anal ×2, a bite on the shoulder ×3, honey ×4, and "turns a page" (Phinis's motif in conj). Onmund
   reuses 4 of soft-night's scenes, its honey and its morning coda.

## Scores

| story | heat | dirty both | thoughts | choices | length / beats | setup / plot | voice / lore | dom rule | scene = text | repeats | **score** |
|---|---|---|---|---|---|---|---|---|---|---|---|
| Drevis "Unseen" | 5 | 3.5 (player 2) | 5 | 3.5 (1-option menu w/o helper) | 5 (1040-1190, 11-12) | 4 (flag bug) | 5 | 5 | 5 | 3.5 | **4.3** |
| ↳ drevis-double (MMF) | 4.5 | 4.5 | 4.5 | – | 432, 4 (version) | 4.5 | 4.5 | 5 | 5 | 4 | **4.4** |
| Urag "Overdue" | 5 | **2** (12%, 0/1) | 5 | 4.5 | 5 (951-984, 12) | 4.5 (book never pays off) | 5 | 5 | 5 | 3.5 | **4.1** |
| J'zargo "Midden Game" | 4.5 | **2** (0/0 worst) | 4.5 | 5 (3) | 3.5 (705-860, **9**) | 4 | 4.5 | 5 | 5 | 3.5 | **4.0** |
| Enthir "Certainty" | 4 | **1** (0%) | 5 | 3.5 (wine choice inert) | 3.5 (773-827, **9**) | 5 | 3.5 (third-person slip) | 5 | 4.5 | 4.5 | **3.8** |
| Onmund "Steady Hands" | 4.5 | 3 (partner 0) | 5 | 4 | 5 (940-971, 11) | 4 | **3** (amulet lore) | 5 | **3** (`ride`, `peak`) | **3** (soft-night clone) | **3.9** |

The fixes below should bring Drevis, Urag and the double to about 4.6. J'zargo and Enthir also need the extra beat,
which gets them to about 4.6. Onmund needs everything in his section.

---

## Must-fix (bugs, ranked)

1. **Onmund `ride`: the text contradicts the scene.** `OStimSingleBedLeft2PCowgirlMF` has him **sitting on the bed
   edge**, with her kneeling astride, her arms round his neck, his hands on her ass and their faces level. The text
   says "You push him down onto his back… your hands flat on his chest." Change it to: "You push him down to sit on
   the edge of his narrow bed, climb astride and sink onto his cock in one long slide. Your arms go round his neck,
   his hands grab your ass, and your faces are a breath apart." Then change "hands flat on his chest, feeling his
   heart" to "your forehead on his, feeling him pant".
2. **Onmund `peak` has no scene and inherits from two different parents.** On the `slow` route the pose is
   `LeitoAfBedFeetMissionary-4`: she is on her back and he stands at the bed edge holding her calves. But `peak`
   says "shaking against him… he groans into your neck… holding you so tight you can't breathe", which only fits
   `go` (`AnubsHold-5`). Either gate the two narrator lines with a `slow`/`go` flag (slow: "he groans against your
   ankle, his grip on your calves tightening as he spills deep"), or split `peak` into `peak-slow` and `peak-go`.
3. **Drevis `shimmer`, player line 4:** "My cunt clenched at 'have you'". Nobody says "have you". Make it: "My cunt
   clenched at 'neither can they', and he's going to know it did."
4. **The `osvg.col.urag.heard` chain contradicts Urag's text.** `heard` is set only on Drevis `lap → Let it drop`,
   which is a *visual* slip, and it happens even under Muffle. But Urag opens with "You were loud in the Illusion
   stacks." Also set `osvg.col.urag.heard: 1` on the `voiced` choice ("Leave my voice"). In the `drop` set, add a
   second gated Urag opener for `loud 0`: "Neloren's chair was creaking for an hour. And something in it gasped. I
   wrote it down."
5. **Drevis `double`: a one-option menu until the helper is deployed** (R4 п.1: 2-4 options per menu). Add an
   always-shown second option, "The one in front", leading to `peak`, with one line gated on it: "Wrong," breathes
   the one inside you, and the one in front dissolves laughing. This also restores the "Guess" game.
6. **Dirty talk (B7), Enthir.** He is at 0% of beats and 0/0. Add one spoken line per sex beat, in voice:
   - `tie`, player: "Look at my cunt, not the door. Truth gets you my tits. Lies get you this, from over here."
   - `tits`, Enthir after "In a room": "Gods. Your tits are worth more than my whole stock. Don't stop."
   - `ride`, player before "Whose room?": "Feel that? That's my cunt, and it's not moving till you talk."
   - `haggle`, Enthir: "Ride it. Fuck, ride it, I'll give you the key to the Arch-Mage's quarters."
   - `edge`, player: "Beg for my mouth. Properly. Like a merchant."
   - `finish`, Enthir: "Come on your tits… I'm coming on your tits, oh gods."
7. **Dirty talk, Urag** (player 0, Urag 1). Make the bargain pay off: on the `allow 3` route the player **spends her
   three free sounds as words**. In `counter`, with a gated line under "Now I count. Out loud.", the player says:
   "Deeper. Harder. Fuck." Urag answers: "Three words. Wasted well." Add these to the shared beats:
   - `terms`, player last line: "Then fine me. Bend me over your counter and fine me."
   - `wet`, Urag: "Your cunt's louder than you are."
   - `throat`, Urag: "Take it to the root. Quietly."
   - `spit`, Urag: "Suck. Don't hum."
   - `moan`, player: "Fuck me, librarian. Write that down."
8. **Dirty talk, J'zargo** (0/0 on the worst path).
   - `dark-run`, player: "Run, cat. When I catch you, I'm riding that cock till you beg."
   - `ambush`, J'zargo: "Your hand is… J'zargo's cock has never been so well studied."
   - `mouth`, J'zargo: "Suck it, mage. J'zargo will remember this mouth on his deathbed."
   - `his-anal`, player: "Fuck my ass, then. Slowly, cat."
   - `ride`, J'zargo: "Ride him harder. J'zargo can take it."
   - `caught`, J'zargo: "J'zargo will lick that wet cunt until you forget your own name."
9. **Onmund partner dirty (soft, 0).**
   - `fingers`, Onmund: "You're so wet. Is that… for me? All of that?"
   - `ride`, Onmund: "Your cunt's squeezing me. Gods, ride me, I can't think."
   - `go`, Onmund: "I want to fuck you till the wall comes down. Is that all right?"

   All three stay shy and in voice.
10. **Onmund lore: the amulet.** In vanilla, Onmund's family amulet is held by **Birna** (Birna's Oddments), not a
    Khajiit. In `bedtalk`, change "from that Khajiit" to "from Birna".

## Should-fix (ranked)

11. **J'zargo: 9 beats → 10+.**
    - **His routes:** add a beat `scruff` on `AnubsAWallc-4` (doggy against the wall, vaginal) between `lift`/`mouth
      → Let him take it` and `his-anal`. In it he turns her to the stone, takes her cunt from behind, holds the scruff
      of her neck in his teeth and his claws on her hips (kink 44 from the plan, which is now missing), and says
      "J'zargo is not finished choosing which hole wins." This also fixes the jump from vaginal to anal, which now
      happens with no transition.
    - **Her routes:** add `clean` after `ride-peak` on `AnubsAWallc-3`. She turns, braces on the wall and pushes back:
      "Clean up, cat. With that tongue." His rough tongue cleans her while she counts the septims he owes. The
      player-led route then gets the cunnilingus that only his route has now.
12. **Enthir: 9 beats → 10, and a second position.** Add `throne` on `AnubsAfChairfemdom-5` between `ride` and
    `haggle`. She tips the chair over backwards with him still tied to it, then kneels over his face and strokes his
    cock behind her. The interrogation goes on with his mouth: "Talk with your tongue. Slower. That's a yes." The text
    must say that the chair goes over and his arms stay bound under it. This is player facesitting a bound NPC, and the
    banned phrase "sits on your face" is about the other direction. Then `haggle` needs its own scene: go back to
    `AnubsAfChairfemdom-4` "on the righted chair", or keep `throne` as the place where she comes.
13. **Enthir: the wine choice changes nothing after its own beat.**
    - In `haggle`, add two gated lines. `wine 1`, player thought: "(The vintage is making me honest too. I tell him
      exactly how good his cock is, and I mean it.)" `wine 2`, Enthir: "Two doses. I'm telling you things I've never
      told my mother."
    - In `bill`, add one more gated line per route.
14. **Enthir voice: "Enthir respects a thief! Enthir would respect one more…"** Speaking in the third person is
    J'zargo's tic, and the story right next to this one uses it. Change it to: "I respect a thief! I'd respect one
    more if she closed the door!"
15. **Urag: the book never comes back.** The terms say "Every sound you make, you get this," and the bargain says
    "Three. Then the book." After `spank` the book is gone. In `counter`, after "That was your three", add (gated on
    `allow 3`): "His palm cracks down on your thigh, where the welts are, without breaking rhythm. Four." In `mark`,
    add: "He slides the book under your head like a pillow. Within reach."
16. **Onmund against soft-night (no male-player repeats).** It shares `OStimSingleBedLeft2PBothSittingKissMF`,
    `…SittingOnLapMF`, `AnubsABed2-1`, `OStim2PStandingApartMF`, honey ("Do you take honey?") and a morning coda.
    - Swap `fingers` off `AnubsABed2-1` to a different bed fingering scene.
    - Swap `kiss` to a standing kiss by the bed.
    - Replace the honey with something of Onmund's: smoked salmon from home, or mead "from my father, who'd hate why
      I'm opening it". Change the burnt bread line to match.
    - If you keep `AnubsABed2-1`, write in what it shows: he stands with a knee on the bed, **kisses her**, and cups
      the back of her head. None of that is in the text now.
17. **Tics across the batch.** Replace these:
    - "Don't you dare stop" in jz `tongue`, onmund `fingers` and double `both`, and "Don't you dare" in jz `ride`.
      Keep at most one.
    - "Fuck me harder" in jz `lift` and double `lap`.
    - "Inch by inch" in urag `counter` and jz `his-anal`.
    - "slow and deep" in jz `mouth` and onmund `slow`.
    - "Good girl" in drevis `mouth`. Use something of Drevis's: "Gorgeous concentration. Deeper."
    - **"watching your face"** in urag `wet`, which is on the plan's banned list. Make it "his eyes on your mouth,
      waiting for a sound".
    - Spit-then-anal in jz `his-anal` and double `both`. Give the double "oil from nowhere, an illusionist's trick".
    - Shoulder bites in drevis `peak`, jz `lift` and onmund `go`. Keep J'zargo's.
18. **Drevis "turns a page".** This echoes Phinis's "turns a page" motif from conj, which is in 4 stories. In
    `shimmer` and `fingers`, give Nirya a different tell, e.g. "Nirya mutters a formula under her breath and moves her
    lamp closer." Keep the coda gag "hasn't turned a page in an hour", because it pays the motif off.
19. **Onmund `feet`: "You lie back."** In `LeitoAfBedFeetMissionary-2` she **sits** on the bed edge, leaning back on
    one hand. Change it to "You lean back on one hand and set one bare foot on his chest."
20. **J'zargo `go`** says "climb back up toward the cold and the light". That's wrong on the HoA fallback
    (`jz.midden 0`). Gate the line, and add a fallback line: "You slip out of his room past Brelyna's door, still
    smelling of him."
21. **J'zargo `ticket`:** "Worth every bruise on my ass". On the `Run, cat` → `ride` route nothing bruised her ass.
    Change it to "Worth every bruise" or gate it on `lead 1`.
22. **Double `both`: the player's orgasm is one line** ("You come screaming into the chair-back"). R4 п.6 asks for
    2-3 lines. Add "Your cunt and your ass clench on both of them at once, and you can feel each of them twitch through
    the other." Also have the double speak once more in `both` ("Guess which of us
    is coming first").
23. **J'zargo lore flavour (optional).** He has the third person and the swagger, but not his ambition. Add one line
    in `coda-his`: "When J'zargo is Arch-Mage, this corridor gets a plaque."

## Starts (quests.json)

| start | check | issue / fix |
|---|---|---|
| f-drevis | Arcanaeum 10-15 matches his sandbox | Nirya is only there 11-17, and the text needs her in every beat. Change the hour to **[11, 15]**. |
| f-urag / f-urag-retake | 20-24, he stands at the counter until 00, Arcanaeum empty | Fine. The `heard` source is wrong (must-fix 4). The two starts exclude each other through `heard 0/1`. |
| f-jzargo-dare | courtyard 10-14 matches the duel marker | Not gated on `osvg.col.f.jz.dare: 0`, so it can be repeated and re-books the helper each time. Add the gate. |
| f-jzargo | Midden 20-22, before his 22:00 sleep | His reply "Count to ten. Then run." gives away the `Hunt me` / `Run, cat` choice, and the story's `dark` beat repeats it. Change it to "J'zargo has been ready since noon. Tonight somebody runs. We'll see who." |
| f-enthir-ask → f-enthir | Elements 15-17 → HoA 18-22 (his room time) | Fine. The `where` is the whole HoA, while the text says "his room". This is acceptable and noted as a risk. |
| f-onmund-ask → f-onmund | courtyard 12-16 → HoA 18-22 | Fine. The text needs *his* single bed. The `bed` setup with `OStimSingleBed*` scenes needs the single-bed furniture check in game. The amulet gate `06BC33 >= 200` is right. |
| chains | drevis → urag; jz `ticket` → `jz.ally` → enthir thought; enthir → `osvg.col.cheat` | The chain logic is fine apart from `heard`. Enthir names "the cat's room" whether or not `jz.ally` is set, which works both ways. |

## What works (keep)

- **Drevis:** "You can't see me. Good. Neither can they." Calm as a want-without-hurry device, the lecture read
  aloud during the blowjob, and Urag's "Five points. From whoever that is." The exam *is* the sex, which is R4 п.7
  exactly. Every scene matches its text (BigguySitting-2/1, ChairDoggy-1, AChairCg-3/5).
- **Urag:** the counting and the black line in the ledger, his come on her name, and "Under review. I think that's a
  love letter." The under-counter blowjob (`Counthideblow-3/4`) matches down to her hand between her legs.
- **J'zargo:** the hunter/hunted fork, with the wall poses swapping who is against the stone (`MLCWallHandjob` and
  `MLCWallFacingVaginal` put *his* back to the wall, and the text says so). "J'zargo… begs. There. Are you happy?"
- **Enthir:** the price per stroke ("In my heart." / "They're kept in a room."), "Receipt." and the bill. All six
  femdom chair beats match their scenes, including the bound wrists.
- **Onmund:** "Then hold something else," the foot worship, and the steady Flames in the morning.
- **Dom rule:** it holds everywhere. The leader decides the peak in every story. Neither player-led story ends with
  her giving in.
- **she/her:** no they/them for female characters anywhere.
