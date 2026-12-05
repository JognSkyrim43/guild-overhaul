# Conjuration ticket 1 (dremora contract) — critique 1

Critic: Opus, 2026-12-05. Read in full: `osvg-col-conjuration.json` (10 stories: contract MF/MM, she/he × lead / taken /
overtime-word / overtime), the enrolment `school` → `conjuration` beat (MF + FF), the `conjuration` quest + starts in
`quests.json`, the builder report (`design/build/practicals-report.md` § Conjuration). Judged against R4 §6–7 + the user's
amendment 1–7, R5 B1–B20, QUESTS 2.1 #5.

## Score: 3.5 / 5 — REVISE

The heat and the voice are among the best in the College slice. The dremora's contempt ("We give receipts"), Phinis's
deadpan quill, the lip-read word, the strap tapped on the lips "the way you'd knock on a door", the snapped quill: all
very good. Every sex beat has a plain dirty line, the climaxes run over 2–3 lines, and the player's thoughts are horny
and specific ("My knees haven't read the contract." "I can feel her being bored around my cock.").

The verdict is REVISE because **the contract does not hold**. The whole premise is "the circle holds exactly what you
sign", and the text breaks its own clauses on routes the player will really take: the no-dawn route (the one Phinis
pushes you toward) contradicts itself inside a single playthrough. On top of that: one banned trope, a cloned F lead
route, and a grade hung on the coda. Most fixes are conditional lines, not rewrites.

Measured (all paths): one playthrough of a term route is 640–1045 words over 9–13 beats (B1/B2 OK). A no-dawn playthrough
is contract (277) + part 1 (~880) + overtime (~900), about 2050 words. Long is fine here, since the player chose the hole,
but it currently has two afterglows (see M2). There are 3 menus per path, mostly with 2 options (OK). Player lines are 27–40%
(OK). The narrator is 34–41% outside the mute routes and 56–58% in `taken`.

---

## Must-fix

### M1. `*-lead` on the no-dawn path: the bite contradicts the signed clause (same playthrough)
Page 1 is dawn **or** harm, so dawn=0 means harm=1. `noterm-*` plays `*-lead` when obey=1, and that route has `lay`:
"bites your wrist… 'Does no harm' was the page you skipped". Then the overtime opens with "You signed 'does no harm'". The
player reads both within minutes. The `notes` line "Bite on the summoner's wrist: noted" is wrong on that path too.
**Fix:** condition the bite on `osvg.col.pact.harm == 0`. For harm=1, add an alternative that turns the clause into
heat:
- narrator: "She bares her teeth at your wrist and stops a hair from the skin. The clause you signed hums in the circle like a plucked string."
- dremora: "'Does no harm.' Pity. You have such a bitable little wrist."
- Phinis (notes, harm=1): "Subject attempted a bite. Clause held. Disappointing."

### M2. On the no-dawn path, part 1 ends as if she were dismissed, then the overtime starts
`*-lead` and `*-taken` `after`/`notes` are written for the dawn route: "buckling her armour back on", "As the circle
starts to pull her back", "She's fading at the edges. I don't want her to", and Phinis's closing report. Then
`*-overtime` opens with "stays exactly where she is, buckling nothing back on", and a second afterglow and a second
report follow. The player gets two endings in one night, and the first one is false.
**Fix:** on `osvg.col.pact.dawn == 0`, replace the `after` + `notes` lines in part 1 with a short hook (2–3 lines, no
dress, no Phinis report), so the overtime is the only ending:
- narrator: "The circle should be dimming. It isn't. She doesn't reach for her armour."
- dremora (lead) / narrator (taken, mute): "She looks at the window, then at you, and smiles like someone who has read the contract to the end."
- player: "(Phinis told me to forget something on purpose. I'm starting to remember what.)"

Gate the `dress: all` on the same flag.

### M3. `*-overtime-word`: the dismissal fails although "Leaves at my word" is signed
The overtime-word variant plays exactly when leave=1, yet it opens with "You say the dismissal… The circle stays dark"
and "There is no end in it at all". By the design (QUESTS 2.1: "without it, 'dismiss' doesn't work"), the signed clause
must work. The report's rationale ("the word sends the dremora from Phinis") only covers the later fork, not the
opening. **Fix:** make the failure the player's own desire, which is hotter than a plot hole. In `refuse`, after the
dismissal:
- dremora: "Leaves at *your* word, scrap. You just read his. Your word has to mean it."
- player: "Then go."
- narrator: "Nothing. The circle doesn't even flicker."
- dremora: "There. You heard it too."
- player: "(It doesn't mean it. Gods help me, my mouth doesn't mean it.)"

The `word` fork ("Leave him") then keeps working, because there you mean it. Change the opening line to "There's no
dawn in it" only, and drop "no end in it at all".

### M4. The overtime ignores obey and silent. The clause rules need one line of law
The overtime plays after `lead` (obey=1, she should obey) and after `taken` (silent=1, she should be mute), but it is one
text in which she commands and talks freely. "Bound the act you summoned me for. That's done." would excuse every
clause, yet the same text still leans on harm, leave and touch. QUESTS' "dawn **and** obey unsigned: the worst and most
desired variant" is not distinguished from "dawn only".
**Minimal fix (plant + pay off):**
- Contract `page2`, Phinis: add "Will and voice bind the act. Time, temper and touch bind the stay. Write that down; I won't."
- Overtime `refuse`, a conditional line:
  - obey=1: "'Obeys the summoner.' For the act, and I obeyed. Every dull order. This is after."
  - silent=1: "Ah. My mouth. Did you miss it? I have nine hours of things to say to you."

**Better (recommended, also fixes B5 balance):** give obey=1 an overtime opening in which she obeys *maliciously, to
the letter* ("Give me an order, scrap. Any order. I'll obey it until dawn, exactly as worded"). The player has to keep
ordering all night, and she twists each order. One fork is enough. Then the "both unsigned" night really is the worst
one, as designed.

### M5. The quill continuity after `look` (`*-overtime-word`)
The dremora snaps Phinis's quill, and Phinis "drops the notebook. He does not pick it up". Then `notes` says "In the
corner, Phinis is still writing" and "Hour nine". This breaks the scene's best gag, and it misses the payoff. **Fix**
(on the look branch):
- narrator: "In the corner Phinis sits with half a quill in each hand. He hasn't written a word since the third hour."
- Phinis: "No notes. I'll grade you from memory. That has never once gone well for a student."

This is also the natural **ungraded or odd-graded ending** that B8 / R4 §6 ask for (see S1).

### M6. Banned trope: counting aloud (`*-lead` `pace`)
R4 §7's "do not" list has "счёт вслух" (counting aloud). The `pace` beat has her "counting under her breath", then "Are you counting?" /
"Your heartbeats". It is the same in `he-lead`. The `pace` branch is also the weakest one: it is the shortest path (708–778
words), it gives "Keep your pace" as a non-choice, and it goes straight to the finish. **Fix:** rewrite it as a real
player-led move, **"Make her wait"**: you edge *her*, mirroring what she does to you in the overtime.
- player: "Not yet. You don't come until I say, dremora. Read the clause you're bound by."
- narrator: "You pull out to the tip every time her cunt starts to flutter, and slide back in slow, and stop. Her heels dig into your chest. Her lip curls back off her teeth."
- dremora: "You petty little — move, mortal, *move* —"
- player: "Ask nicely."

Give it its own `pace2` before `finish`, so it is 2 beats like the other branches.

### M7. Repeated lines inside one no-dawn playthrough (taken → overtime)
- "thin and aching, dribbling over your knuckles" (`taken.again2`) and "thin and aching, a few dribbles over her knuckles" (`overtime.more2`).
- "She has had her use of you" (`taken.again2`) and "I've had my use of you" (`overtime.float`), plus the he- versions. R4 rule 10: a signature phrase at most once per story, and not as the ending. Here it is the ending formula on every dom route.
- "Not rough now. Careful. That's worse." (overtime `more`) echoes the "slower, like she's learning" shape in `lead.again`.

**Fix:** keep "had my use of you" once (overtime float), and change `taken.again2` to its own exit, e.g. "She stops
mid-stroke, looks at the window, and pulls out as if you were a book she'd finished." Rewrite `more2` with its own image
(e.g. "barely a pulse; your cock jerks dry in her fist and she laughs, delighted").

### M8. The grade sits on the coda (`*-overtime` float: "Ask for more" = 1, "Stay down" = 0)
R4 §7.6: both coda options write the same plot flags. This setup punishes a submissive "Stay down" with a fail grade
in a dom route, and it caps the no-door night (the "jackpot" route) at grade 1. **Fix:** move the grade to the tone fork
(`beg` = 1, `bite` = 2: she "likes quiet", and she tells you "most of you cry by the third hour"), and make the coda
grade-neutral.

---

## Should-fix

- **S1. The endings are one shape, and the grade is in the last line every time (B8, R4 §6 anti-pattern).** All four routes end
  with a dremora quip, then Phinis's verdict, then a player thought "I'll never admit / I'm not telling him". The
  "I'm not telling him" thought appears in 3 of the 4 endings. Phinis's notes are a good motif, so keep them in 2 routes. Use M5
  (no quill, no notes) for one, and end the he-overtime on the dremora's affection with no Phinis line at all (his
  "Curiosity. Don't tell your mage." is the better last line). Cut the repeated "You could X" / "I could," says Phinis
  exchange to one route.
- **S2. The F lead route is a genre-swapped clone (B15).** `he-lead` reuses the goat, "Shall I clap?", "Steady as a mill",
  "Make me remember your name", "Who's bored now? / Shut up and…", "say thank you", "In a century or two…", "receipts".
  `he-overtime` is properly distinct (anal, the invisible knot, the affection ending). Rewrite at least `taunt`, `lay`,
  `hard2`, `again2` and `after` of he-lead in their own words. A male dremora being sat on by a girl should have his own humiliation
  and his own break ("Lord of the Deadlands with his legs in the air" is the right direction, so build on it).
- **S3. Is the lead route really player-led? In the body, yes. In the voice, no.** The player gives the orders, but the dremora
  wins every exchange and gets the last word in `after` and `notes`; the player is the straight man ("Is that a compliment?",
  "I'll put it in my diary."). One of the three forks hands her the lead with "…Thank you." That is a fine kink, but then it is
  a switch route, not a lead route (R4 amendment 5: when the player leads, the player ends it). **Fix:** give the player
  the last word in `pin2` and in `after` on the pin branch. Example after "receipts": player: "Then here's yours. Kneel. Kiss
  it. Then go." Cut "I'll put it in my diary" (used in both leads); replace it with something that wins, e.g. "Adequate.
  You came on it twice."
- **S4. The hair-pulling motif is saturated in the F-player routes (B18).** Hair appears in `he-taken` mouth2, command, offer
  and peak, and in he-overtime anal, anal-dare, prone, hard, mouth and more: about 10 beats. "Wrist/arm behind your back + head
  pulled back by the hair" is the same composite three times (taken.command, taken.offer, overtime.hard). Keep it in 3–4 beats
  and swap the rest: a hand on the throat (no harm signed, so it is light), a thumb in the mouth, a knee between the shoulder
  blades, a hand flat on the lower back.
- **S5. The mute routes are 56–58% narrator.** This is *acceptable* because the mute is the kink (QUESTS: "worse than
  words"), but it wastes the device and gives zero partner dirty talk (B7 wants ≥4). Two cheap fixes that bring it to
  about 48%:
  1. Lip-read dirty talk. The story already sets up reading her lips (`arrive`, `kneel-ask`), so use it during sex.
     `command2` currently says "You still can't hear a word." Change it to: narrator: "Her lips move against your ear,
     slow enough to read. *Tight.* Then, smiling: *Mine.*" Do this once more in `carry2` / `offer2`.
  2. If the format allows a cast-less speaker, give Phinis his own `who` in the sex stories. His in-scene lines are now
     narrator lines with quotes, which also inflates the narrator share.
- **S6. No furniture in any of the 10 stories (B12 ≥15%).** Phinis's desk and chair are in the room and never used. One
  beat per side: the dremora bends the player over Phinis's desk in the overtime, scattering his notes ("touches no one
  else" is still technically honoured; he has to lift his notebook out of the way), or the player pins her on it in
  `pin2`. That is the exhibition kink (47) right under his nose.
- **S7. Thin or filler lines (amendment 7 test):** `she-taken.hold` "Thank you, Phinis." (cut); `she-lead.mouth` "rough as a cat's
  and hot as tea" (tea deflates; "rough as a cat's and scalding" is enough); `throat` "Something funny, Phinis?" (keep
  Phinis's note, cut the player's prompt and let the note interrupt).
- **S8. Simile density.** The narrator reaches for "like a X" in almost every line: market, horse, mule, cart, throne, candle,
  stool, pump handle, dropped sack, dropped cloak, quartermaster, farmer, sparrow. The livestock/market family is on theme
  and good, so keep it. Cut about a third of the others, especially where two similes sit in one beat (`arrive`, `strip`).
- **S9. "You bought an hour of me"** (both leads, and he-lead "mine for the hour"). The term clause is "until dawn", and on no-dawn
  there is no term at all. Use "You bought me until dawn" when dawn=1 and "You bought me. For how long, you didn't write"
  when dawn=0. The second line is better and plants the overtime.
- **S10. The grade forks telegraph:** "Pin her down" = 2 against two 1s, and "Command her" = 0 against "Push back" = 1. In
  `taken` the maximum grade is 1, so a term-taken player can never excel. Let the dom read the choice in her reaction (she
  already does) and spread the grades so that one surprising choice scores high, e.g. in taken "Command her" = 1 (she
  respects the nerve and fucks it out of you), "Push back" = 2.
- **S11. The `over` → `finish` mismatch (she-lead):** she is riding you leaning back (`over2`), and `finish` says "You grab
  her hips and slam into her". Add an over-branch line: "She grinds down and doesn't let you move; you come because she
  decides you will."
- **S12. Enrolment `school`:** the player's thought "Phinis, who apparently doesn't read" comes *before* Mirabelle says so in
  the `conjuration` beat. Move it, or change it to "Phinis and his circles". Mirabelle's "Read whatever Phinis gives you.
  All of it." is a great plant against Phinis's "I'd forget something on purpose", so keep both.
- **S13. Verify:** "the Hall of Countenance" (`she-taken.peak`) against the cells 01EB74/01EB79 where the start runs, and the
  slot order on the OARE `* + *` pegging scenes (the dremora must be slot 0 for `kneel` / `bend`: "pushes down until
  you're squatting at her feet" on `OARE_MaleStandingFemaleSquatting`).

---

## What's great (keep)

- **The contract as a choice system:** 3 two-option pages, each clause readable, and Phinis's "I'd forget something on
  purpose. It makes for better notes." gives a reason to take the hard routes. "When the smoke stops, it's yours, or
  you're its."
- **The dremora's voice:** "Daedra don't give compliments. We give receipts." "Furniture doesn't move." / "Then you're bad
  furniture. I'll keep you anyway." "Bastards get tired." The livestock / scrap names land.
- **Phinis as the third person in the room:** the quill as a sex-scene sound effect, "Subject's teeth are retracted.
  Interesting.", "Commands to an unbound will. Ineffective. Underline that." Here the exam *is* the sex (amendment 7,
  clarification), so these lines are heat, not filler.
- **The `touch` fork in overtime-word:** "Like a cat finding a second mouse" → the snapped quill → "I wanted to see his face. I'm a
  terrible student." This is the best beat in the ticket.
- **Mute done right in places:** the mouthed "you", "tapping it against your lips… the way you'd knock on a door", "Her laugh is
  silent. You feel it shake through her chest into your back."
- **Dom endings come from the dom:** no stop button. Tone forks (Say it / Make me, Beg / Bite your tongue) are answered in
  character ("begging only made her decide later"). The he-overtime close (head on your stomach, "Curiosity. Don't tell your
  mage.") is the one tender line, and it is earned.
- **Real acts and explicit climaxes on every path:** pegging, facesitting, anal, edging, a levitation rune. B13 oral runs
  both ways.
