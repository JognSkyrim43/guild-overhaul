# Practicals v2, round 2: critique A2 (gate, enrolment, destruction, destruction-hard)

Critic: Opus, 2026-12-05. I re-read in full `osvg-col-enrolment`, `osvg-col-destruction` and
`osvg-col-destruction-hard`, plus their `-ff` versions, and the changed beats of `osvg-col-gate` (MF and FF). Then I
checked every `requires.flags` line against what the gate and enrolment set and against the start wiring in
`quests.json`: `enrol` needs gate != 1, `destruction`/`destruction-vouched` need gate != 2, and `destruction-hard`
needs gate = 2. A missing flag counts as 0 (reference.md).

## Summary

| story | R1 | R2 | verdict | in one line |
|---|---|---|---|---|
| osvg-col-gate | 4.3 | **4.6 / 5** | **PASS** | G1 is fixed: the bound player now talks dirty in all three beats. "Acceptable" is in the right place. |
| osvg-col-enrolment | 3.4 | **4.3 / 5** | **PASS** (1 trivial fix) | E1–E3 are done well. `pulse-2` is the best no-sex beat in the pack. One line has no antecedent for "She". |
| osvg-col-destruction | 3.6 | **4.4 / 5** | **PASS** (1 small fix) | D1–D5 are fixed, it's long enough now, and the gate memory works. The one gap is a player who tore the binding being told "you stood still". |
| osvg-col-destruction-hard | 3.7 | **4.4 / 5** | **PASS** (1 line fix) | The door menu is fixed structurally: she decides every climax and every mark. Only the beg text still slips into "I can't" give-up wording. |

## Flag logic: correct

- **Enrolment** (gate 0 or 2 through `enrol`, gate 1 through the vouch). `register`: gate 1 gets the note and the
  player's thought, gate 2 gets the shorter note, gate 0 gets nothing. Right. `pulse-2`: `!=2` gets the locked key and
  `2` gets "door unlocked". Right, and it matches what each player actually meets next. `school`: `>=1` gets the
  bridge thought and `0` gets the no-bridge one. Right; a failed gate was still on the bridge. Nobody who skipped the
  gate sees a bridge line.
- **Destruction** (gate 0 or 1 only). `elements` covers gate 0, gate 1 with lead >=1 and gate 1 with lead <=0. That's
  complete, because the gate always sets lead ±1 and nothing else moves it before this ticket. `hold-pace` and its
  thoughts key on `osvg.col.grade.destruction` 1/2, which are set on the "Keep the pace" choice right before. That
  works, but the grade flag is doing double duty as an element marker. It's harmless while the grade isn't read
  elsewhere as "lightning was better".
- **Destruction-hard** (gate 2 only). The unconditional "On the bridge you told me the spectacle was my fault" is
  safe, because only a player who failed the gate reaches it.
- The `-ff` versions have identical conditions.

## Round-1 must-fixes: status

| id | status |
|---|---|
| G1 player dirty lines on the her-led route | Fixed (`held`, `mouth`, `taken`; FF too). |
| E1 bridge knowledge leak | Fixed. |
| E2 vouch acknowledged | Fixed, and better than I asked: the thought "One word. I can guess which one" pays off the gate's "Acceptable". |
| E3 aroused second baseline | Fixed, as the `pulse` menu and `pulse-2`. |
| D1 `ink` contradicting the coda | Fixed with a separate `ink-coda`. |
| D2 gate consequence | Fixed, with a hole (see D-A below). |
| D3 length | Fixed (the report says ~700–930 words per path). `takeover-finish` now shows her narrating instead of summarising it. |
| D4 repeated gate lines | Fixed. |
| D5 generic Faralda / faceless player | Fixed ("stirring soup", "Show me how it's done"). |
| H1 door menu | Fixed structurally (see the judgement below). |
| H2 length and gate tie | Fixed. |
| H3 "Top marks" | Fixed. |

## Must-fix (round 2)

**E-A. enrolment `register` (MF and FF), gate 1 line: "She did send a note ahead of you."** "She" has no
antecedent; the line before it is Mirabelle talking about "your tutors". Name her:
> mirabelle: "Faralda sent a note ahead of you. One word. I've never seen her write it about a person. I filed it
> under 'irregular'."

**D-A. destruction `elements`: the broken binding is forgotten.** A player who went her-led on the bridge and then
chose `break` (tore her binding and fucked her over the parapet, the best payoff in the gate) has lead = -1. That
player is told *"On the bridge you stood still and let me. ... Don't stand still."* It contradicts the one thing
they will remember. The fix:
- In the gate (MF and FF), set `"osvg.col.gate.broke": 1` on the `taken` → [Break her spell] choice.
- In destruction `elements`, add `"osvg.col.gate.broke": 0` to the `<=0` line, and add this line:
  > faralda: "On the bridge you tore my binding like wet paper. I've had it re-cut. Tonight we see whether that
  > was talent or a lucky night."

  Condition it on `{"osvg.col.gate": 1, "osvg.col.gate.broke": 1}`.

**H-A. destruction-hard `s-beg` (MF and FF): the beg slides into the player giving up.** You asked me to judge this
directly. **Structurally it is now right.** "Beg, loud enough for him" obeys her explicit order; that's submission,
not surrender. She sets the climax ("...Come."), she sets the mark, and she gets the last word on every path. The
player never ends the scene and never comes on his own word. The "Fail" is coherent: her first order was silence,
the beg was the trap, and *"I told you to beg. I didn't tell you to mean it."* is her deciding, not him quitting.
**But the wording undercuts it.** *"...let me come in your arse, I can't—"* and *"I'll do anything—"* are the
"I can't anymore" register the user's rule bans. Make it an obedient, filthy performance, not a collapse:
> player: "Please. Faralda, please, let me come in your arse. Let him hear how badly I want to fill it."
> faralda: "Louder. Tolfdir is deaf in his left ear."
> player: "*Please!* Please, Professor, let me come in you, I'm begging, *please*—"

FF: "...let me come on your cunt. Let him hear how badly I want it." / "*Please!* Please, Professor, let me come,
I'm begging, *please*—". The fail line still lands, because he meant every word.

## Should-fix

- **d-beg (MF and FF): "Faralda— I can't hold it—".** It's milder because she answers "You can. You will. I haven't
  said.", so it's her control, not his exit. For consistency with H-A: *"Faralda— I'm right on the edge—"*.
- **FF d-beg-end: "I can still feel the way she clenched when she said 'Now'."** In FF it's the player on the wand,
  so she doesn't clench. Use *"I can still feel the way I clenched when she said 'Now'."*
- **FF destruction `hold-pace`: "grinding yourself on the practice wand from her desk"** while your face is buried in
  her from behind is hard to picture, and `hold-finish` then "turns the wand around" without saying where it was.
  Suggestion: *"...lick her slow and deep, the practice wand from her desk in your other hand, its cold tip resting
  on her clit."*
- **FF destruction-hard reuses `AnubsLesbiandomination-4`** for `s-hold`, `s-beg` and `d-ride`, and `-3` for both doors.
  The paths differ, so a player never sees it twice in a row. It's fine, but a second scene for `d-ride` would help a
  replay.
- **Enrolment `pulse-2`** has "cool as a ledger page" and "checking the ink is dry" two lines apart: two
  stationery similes. Drop one.
- **MF destruction frost path:** `hold-finish` is a leg-up standing scene (BillyyLegupa-3), and `ink` says "braced on
  the lectern... ass in the air". It holds if she folds onto the lectern afterwards. One clause in `ink` (*"She's
  slumped forward over the lectern where you left her"*) would make it airtight.

## Rules check (R4 + amendments 1–7, R5)

- **Plain dirty words in every sex beat:** yes, in all four, MF and FF. The non-sex beats (enrolment, `bridge`,
  `spark-kiss`, `frost-prep`) carry heat through thoughts.
- **Real acts:** yes: face-fucking, PIV, anal, ass-to-mouth, cunnilingus, a fist, a wand, tribbing, a titfuck.
- **Climax over 2–3 lines:** yes, everywhere except the deliberate anti-climaxes (`rushed`, `s-hold`), which are
  short on purpose and called out as such in the text.
- **Dirty talk both ways:** yes. The gate's her-led route is fixed. Destruction-hard's silent route is silent by
  design and carries its heat in thoughts; the player talks before the menu.
- **Horny, specific player thoughts:** strong throughout ("a little frost cracks off my balls", "the only way out
  is between her tits").
- **No filler:** none found.
- **The dom ends dom scenes and the player never gives up:** yes, except for the wording in H-A.
- **Varied endings:**
  - Gate: passed, failed, plus the break coda.
  - Destruction: leave her, the coda, fail-early, denied-late.
  - Hard: bored no-release, fail with come on his lips, "Acceptable" flipped, "Pass. Barely."
  - Nothing repeats across the stories.
- **"Acceptable":** spoken once per path, at a moment that costs her something. That holds in every story.
