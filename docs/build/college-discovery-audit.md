# College: how the player finds each quest (discovery audit, 2026-12-05)

Sources: built pack `out/studio/guild-college` (quests.json, 14 story files), `design/COLLEGE-B2-PLAN.md`,
`build/b2-helper-A-interface.md`, R4 amendments 10–11, R6 9–11. Engine facts were checked in the code: `quest-core.js`
`conditionsOf` and `dll/src/Quests.cpp` `ApplyEnd`. Nothing in the pack, the plan or the stories was edited.

Question for every entry point: can a player who plays normally, without a guide, find it? That means a journal
entry with a marker on the right NPC, or at least a clear line from an NPC or a letter, plus requirements the player
is actually told.

## 0. Three engine facts that shape everything below

1. **`refuse` lines never show for place or time.** `when.hour` and `when.where` are INFO conditions
   (`conditionsOf`: `GetCurrentTime`, `GetInCurrentLoc`, `IsInInterior`), so outside the window **the topic is
   hidden**. The `refuse` text shows only when `CheckScript` fails: the story's `requires`, or no version fits.
   So every "Not here. The dormitory, after dark." in quests.json is dead text. A requirement stated only in a
   `refuse` is told nowhere. All 17 starts with a `refuse` in quests.json state a time or place in it.
2. **`endings` override `onEnd` per key** (`ApplyEnd`: `e[k].update(v)`). Gate "passed" gives Faralda +8 and
   replaces the −2, so `destruction-vouched` (affection ≥ 8) is reachable. No problem there.
3. **Objectives follow quest stages only.** They can't be hidden by player sex or by a flag. A female-only hint needs
   either its own quest, started by a female-only start or mail, or a line in a female version of a story.
   `practicals` can't carry one.

Usable tools for fixes:
- Story-level `requires` supports `quest`, `flags`, `hour` and `where` (reference.md §11). Moving place/time from
  `when` into the story's `requires` makes the topic show everywhere and the `refuse` line speak, which is what
  amendment 10 asks for ("not here, in my rooms").
- The wake start's stories can be **self-gated**: `requires` reads vanilla stages and our flags directly, so a
  letter doesn't need someone to call command 600 first. The wake start's `endings` (keyed by each mail's end-beat
  id, which differs per version) can set a journal stage with an objective.

## 1. Discovery graph

Legend for **How found**: J = journal + objective with marker, D = NPC line in dialogue/story, M = mail, R = rumour in
journal text, E = automatic event, — = nothing.

### 1a. Built pack

| # | Entry point (start → story) | Sex | How found | Journal + marker on right NPC | Gate | Opens next |
|---|---|---|---|---|---|---|
| B1 | `bridge` Faralda → gate | both | J: practicals 5 starts with game, "Talk to Faralda on the College bridge" | yes | MG01 < 30, outdoors at Winterhold/College, `gate 0` | stage 10; `gate 1` → B2, `gate 2` → B5 |
| B2 | `vouched` Mirabelle → enrolment | both | J (stage 10) + D (Faralda: "ask Mirabelle… tell her I'll vouch") | yes | stage < 20, MG01 ≥ 200, `gate 1` | stage 20, `spec` |
| B3 | `enrol` Mirabelle → enrolment | both | J (stage 10). **— if stage 5 was never left** (see O8) | at stage 10 only | stage < 20, MG01 ≥ 200, `gate != 1` | same |
| B4 | `destruction` / `destruction-vouched` Faralda | both | J (stage 20, "at night, Hall of the Elements or dormitory") | yes | stage 20, 20–06, HoE or HoC, affection < 8 / ≥ 8 | stage 30; a fail sets `retake.pending` |
| B5 | `destruction-hard` Faralda | both | J (stage 20) + D ("indoors") | yes, but the journal names HoE too; the start is HoC only | stage 20, 20–06, HoC, `gate 2` | stage 30 |
| B6 | `restoration` Colette | both | J (stage 30, "Arcanaeum, by day") | yes; Colette is only in the Arcanaeum 07–12 | stage 30, 06–20, Arcanaeum | stage 40; fail → `retake.pending`, Colette names Faralda |
| B7 | `retake` / `retake-late` Faralda | both | R (stage 40: "a makeup exam after a few days, dormitory at night") + D ("Retake in four days. My room.") | **no objective** | stage 40–59 / ≥ 60, `pending 1`, `dawns ≥ 4`, 20–06, HoC | stage 50 (late: nothing); dismissed → `pending 1` again |
| B8 | `after-class` Colette | both | J (stage 40) + D ("Come back… do that again") | yes | stage ≥ 40, HoC | `colette.visited 1` → dawn → 2 |
| B9 | `soft-night` Colette | both | old stage-40 objective still points at Colette; `refuse` "after dark" never shows | stale | stage ≥ 40, 20–06, HoC, affection ≥ 30, `visited 2` | stage 60 |
| B10 | `conjuration-spec` Phinis → contract | both | D (Mirabelle: "find him in the evening; Arcanaeum until ten, his rooms after") | **no** (Phinis not a practicals alias, conjuration quest not started) | stage ≥ 20, 20–06, indoors, `spec 3`, `contract 0` | conjuration 10 |
| B11 | `conjuration` Phinis → contract | both | **—** | no | stage ≥ 40, 20–06, indoors, `spec != 3` | conjuration 10 |
| B12 | `term-*` / `noterm-*` dremora | M→F dremora, F→M dremora | J (conjuration 10, "Face what stands in Phinis's circle", marker on Phinis) + D | marker on Phinis (fine, the dremora is temporary) | conj 10, `summoned 1`, `pact.dawn` 1/0 | 30 (done) / 20 |
| B13 | `overtime-*` dremora | same | J (conjuration 20, marker on Phinis) + D (dremora hook) | yes | conj 20, `overtime 1` | 30 |
| B14 | `f-drevis` Drevis | F | **—** | no | stage ≥ 30, Arcanaeum, `f.drevis 0` | `urag.heard` → B15 |
| B15 | `f-urag` Urag | F | weak D: f-drevis coda "Urag is writing… in capitals" (only on the loud path) | no | stage ≥ 30, 20–06, Arcanaeum, `urag.heard 1` | — |
| B16 | `f-urag-retake` Urag | F | **—** | no | stage ≥ 30, night, Arcanaeum, `heard 0`, `retake.pending 1` | — |
| B17 | `f-jzargo-dare` J'zargo (no story) | F | weak R: stage 30 "someone in the Hall of the Elements has started taking bets" | no | stage ≥ 40, GO_CollegeAtMidden 0 | `jz.dare`, Midden booking 20–22 |
| B18 | `f-jzargo` J'zargo | F | D (dare reply: "Tonight, after eight, below the courtyard") | no marker on the Midden | stage ≥ 40, 20–06, Midden, global 1 | `f.jz`, `jz.ally`; "ticket" beat names Enthir |
| B19 | `f-enthir-ask` Enthir (no story) | F | weak D: only via f-jzargo "ticket" beat ("Enthir keeps everything under a floorboard") | no | stage ≥ 40 | `enthir.ask` |
| B20 | `f-enthir` Enthir | F | D ("My room, after supper") | no | stage ≥ 40, 20–06, HoA | `cheat 1` (planned readers) |
| B21 | `f-onmund-ask` Onmund (no story) | F | **—** | no | stage ≥ 40 | `onmund.ask` |
| B22 | `f-onmund` Onmund | F | D ("In my room. Tonight.") | no | stage ≥ 40, 20–06, HoA | `f.onmund` (read by cal1-f) |
| E1 | `retake-dawn` / `colette-dawn` (hour 6) | — | E | — | — | counters (move to H9) |

### 1b. Plan, batch 2

| # | Entry point | Sex | How found (per plan) | Journal + marker | Gate | Opens next |
|---|---|---|---|---|---|---|
| P1 | `ds-open` Faralda (dialogue) | both | D: built Destruction I ending says "Next ticket is fire" | **not specified** | after Destruction I, MG02 ≥ 50 | `ds.open` → P2 |
| P2 | `ds-fire` Faralda | both | D after P1 | col-destruction 30 only after the story | `ds.open 1`, `debt.destruction 0`, HoC | `ds.fire`, mail 1 → P3 |
| P3 | `storm-call` Faralda (two-step) | M: Faralda; F: + Onmund | J after invitation; **invitation itself not hinted** | after the invite | `ds.fire 1`, MG04 = 200 | `ds.storm`, mail 2 |
| P4 | `ds-funny` Faralda | both | "journal adds the objective at the flag" (no mechanism) | unclear | `led.faralda 1` (ledger), `ds.funny 0` | affection |
| P5 | `ench` Sergius (two-step) | both | **—** | after the invite | `exams ≥ 1`, MG03 = 200 | `ds.ench` |
| P6 | `illusion` Drevis (M new; F = rewritten f-drevis, R2) | both | **—** ("Drevis (marker)", no setter) | unclear | `exams ≥ 1`, MG02 ≥ 200, day | col-illusion 20; F keeps the Urag link |
| P7 | `res-arniel` Arniel (two-step) | both | J "90 Arniel (objective)", **no setter** | unclear | `res.cal3 1`, `06A119 < 200` | `ds.arniel` |
| P8 | `lepka1` Brelyna | both | "objective as soon as the flag opens" (no trigger exists) | unclear | `exams ≥ 1`, `alt.n 0`, HoA | `alt.n 1`, mail 4/5 |
| P9 | `lepka2` Brelyna | both | M 6 | not specified | `alt.n 1` | `alt.n 2`, `alt.wait` timer |
| P10 | `lepka3` Brelyna | both | **—** | journal 40 only after | `alt.n 2`, MG02 ≥ 200 | `alt.face`, mail 7 |
| P11 | `colette-stay` Colette | both | M 8 + J (col-colette 10, "leaves in three days") | yes | helper `alt.letter 1` (5 Winterhold days after `exams ≥ 2`) | stay / cold (30) |
| P12 | `res-dream` (wake) | both | E | — | `res.dream 1` | — |
| P13 | `ledger` invite at Urag → `arrive` Arcanaeum night | both (no sex) | J after invite; **invite not hinted** (enrolment names Urag only on an optional branch) | after the invite | `exams ≥ 2`, cooldown, visits < 4 | `led.*` → P4, P20, P24 |
| P14 | `led-retake2` Mirabelle | both | J text given, **no setter** | unclear quest | `fails ≥ 2`, `debts ≥ 1`, `r2 0`, MG08 < 10 | `led.r2`, `cond.narrate` |
| P15 | `led-retake3` Colette | both | **—** | unclear | `fails ≥ 3`, `r2 1`, `r3 0` | `led.r3`, `cond.hands` |
| P16 | `led-dunce` Mirabelle (two-step) | both | **—** | after invite | `fails ≥ 4`, `r3 1`, MG05 ≥ 30, MG08 < 10 | `led.dunce` → portrait in P18 |
| P17 | `led-tribunal` Mirabelle | both | **—** | unclear | any of `led.caught`, `cheat ≥ 1`, `jz.sheet2`, `jz.accomplice`; MG08 < 10 | `led.trib` |
| P18 | `arch-retake` (wake mail on Arch-Mage desk) | both | M + J | yes | MG08 = 200, `exams ≥ 1` | College done |
| P19 | `res-echo` Urag | both | D (Urag's line is the topic itself) | **—** | MG02 = 200, MG05 ≥ 20, `res.chorus 0` | `led.echo` |
| P20 | `col-rival` (mails 13/14, talk) | M | M 13, **sender not defined** | stages 10–60 defined | MG02 ≥ 200 | `jz.swap`, `jz.sheet2`, `jz.ready`? |
| P21 | `jz-midden` J'zargo (two-step) | M | **—** | journal 60 after | `jz.ready 1` (**never set**) | `jz.end`, `jz.accomplice` |
| P22 | `jz-wager` J'zargo (two-step) | F | M 13 (**sender not defined**) | after invite | `jz.bet 1` | `jz.wager`, `jz.said.i` |
| P23 | `conj3` Phinis | both | **—** | journal 20 after | `conj.done 1` (**never set**), MG04 = 200 | `jz.conj3` |
| P24 | `ancano` Ancano | both | resonance 60 "Ancano (objective)", no setter; mail 16 | unclear | `res.cal2 1`, MG05 < 20 | `jz.ancano` |
| P25 | `res-incident` arrive HoE | both | E (walking into the HoE) | journal 10 | MG02 = 200, MG05 < 20, `exams ≥ 1` | `res.started` |
| P26 | `res-request` Tolfdir | both | J (resonance 20) | yes | after P25 | P27 |
| P27–29 | `cal1`, `cal2`, `cal3` partner (two-step) | M: Mirabelle, Brelyna, Nirya; F: Onmund, Brelyna/J'zargo, Nirya | J (30/40/50 chain) | yes, once the stage exists | `res.cal(n−1)`, MG05 < 20 | `res.held.*`, `res.dream`, `res.drug`/`proof` |
| P30 | `chorus` Tolfdir (two-step) | both | J ("before whatever is wrong with the Eye gets worse") | yes | `res.cal3 1`, MG04 = 200, MG05 < 20 | `res.chorus` → closes P19 |
| W1 | R1 `destruction-onmund` | F | D: menu inside Faralda's FF start | follow-up journal yes | as B4 | stage 30 |
| W2 | R13 `restoration-arniel` | F | D: menu inside Colette's FF start | follow-up journal yes | as B6 | stage 40 |

### 1c. Main links (mermaid)

```mermaid
flowchart TD
  MG01[MG01 First Lessons] --> B1[bridge: Faralda gate]
  B1 -->|gate 1| B2[vouched: Mirabelle]
  B1 -->|gate 2 / none| B3[enrol: Mirabelle]
  B2 & B3 --> B4[Destruction I]
  B2 & B3 -.spec 3, dialogue only.-> B10[Phinis contract]
  B4 --> B6[Restoration]
  B4 -.fail: 'retake in 4 days'.-> B7[Retake I]
  B6 -.fail.-> B7
  B6 --> B8[after-class] --> B9[soft-night]
  B6 -. nothing .-> B11[Phinis contract non-spec]
  B10 & B11 --> B12[dremora] --> B13[overtime]
  B6 -. nothing .-> F1[f-drevis F] --> F2[f-urag F]
  B6 -. weak rumour .-> F3[f-jzargo-dare F] --> F4[f-jzargo F] -.ticket beat.-> F5[f-enthir F]
  B6 -. nothing .-> F6[f-onmund F]
  B4 -.'Next ticket is fire'.-> P1[ds-open] --> P2[ds-fire] --> P3[storm]
  EX[exams counter, helper 120] --> P8[Lepka I] --> P9[Lepka II] --> P10[Lepka III]
  EX --> P13[Ledger] --> P4[ds-funny]
  EX --> P11[Colette timer]
  FAILS[fails/debts] --> P14[Retake II] --> P15[Retake III] --> P16[Dunce]
  P13 & F5 --> P17[Tribunal]
  MG02[MG02 = 200] --> P25[Resonance incident] --> P27[cal1-3] --> P30[Chorus]
  P27 --> P24[Ancano]
  P27 --> P7[Arniel]
  MG05[MG05 >= 20] --> P19[Echo]
  MG04[MG04 = 200] --> P23[Conj III]
  B13 -. conj.done never set .-> P23
  MG08[MG08 = 200] --> P18[Last Retake]
```

## 2. Orphans (found only by chance)

| # | Entry point | Sex | Sev | Why | Fix |
|---|---|---|---|---|---|
| O1 | `conjuration` (non-spec Phinis) B11 | both | **HIGH** | A whole quest, and the only male-teacher exam, with no word anywhere. The player has to try Phinis at night after stage 40. | Add conjuration **stage 5**: "Phinis Gestor sets a Conjuration practical for anyone who asks. He keeps the Arcanaeum until ten and his rooms after; he sees students in the evening." Objective "Ask Phinis Gestor about his Conjuration practical (evening)", target `phinis-gestor`. Set it from the `vouched` and `enrol` onEnd (`quests: {conjuration: 5}`) and lower the non-spec gate to stage ≥ 20 so the marker never points at a closed topic. This also fixes B10 (spec 3 gets a marker). |
| O2 | `f-drevis` B14 → R2 / P6 illusion | F (and M in P6) | **HIGH** | No hint at all. In the Arcanaeum Drevis shows the topic only there, by day. | One quest `col-illusion`, stage 10, set by a self-gated wake letter (§7, mail 22, M and F text) once `exams ≥ 1` and MG02 = 200: "Extra Illusion practice. My chair at the end of the stacks, Arcanaeum, while the lamps are lit. Bring a spell you can hold. — D. Neloren". Journal "Drevis Neloren offered me extra Illusion practice in the Arcanaeum, by day." Objective on Drevis. Until R2 lands, use a female-only side quest (§7 `col-side`). |
| O3 | `f-onmund-ask` B21 | F | **HIGH** | No hint, no journal. The only female romance at the same level as Colette's. | Female mail 23 (self-gated: `practicals ≥ 40`, `f.onmund.ask 0`): "Your Flames were steady in the Hall today. Mine never are when you're there. Sorry. That's all. — Onmund". `col-side` stage 30, journal "Onmund's Flames wobble whenever I'm in the Hall of the Elements. He won't say why." Objective on Onmund. The ask's onEnd sets stage 31: "Onmund asked me to supper in his room in the Hall of Attainment, tonight." Objective on Onmund. |
| O4 | `f-urag-retake` B16 | F | MED | Nobody mentions Urag for retakes. Also the line in f-urag "Faralda's had you back for a retake" contradicts the gate (`pending 1` = not retaken yet). | In the FF fail endings (`destruction-ff` early/late, `restoration-ff` broke-end), add one line: Faralda "Urag keeps the reading for makeups. He opens the Arcanaeum after dark if you ask him nicely." Set `col-side` 40 "Urag has the reading for my makeup exam. Arcanaeum, after dark." with an objective on Urag. Change Urag's line to "Faralda wants you back for a retake. You were loud on the stairs last time. I wrote it down." |
| O5 | `f-jzargo-dare` B17 | F | MED | The only hint is the stage 30 rumour about bets on Colette's candidates, which points at the wrong thing. | Female mail 24: unsigned, a paw print: "J'zargo will race any apprentice through the dark for five septims. Most are too slow to ask." `col-side` 10 "J'zargo is offering a race for five septims. He trains in the Hall of the Elements by day." Objective on J'zargo. In the dare's onEnd add `osvg.arg.journal` for `col-side` 11 "Tonight after eight, the Midden, below the courtyard. J'zargo waits until ten." with its objective on GO marker 3 (`000831`). |
| O6 | `f-enthir-ask` B19 | F | MED | Hinted only if f-jzargo reaches the "ticket" beat. | In f-jzargo `ticket`, set `osvg.col.hint.enthir: 1`. Mail 25 (self-gated on that flag, or on `practicals ≥ 40` after 2 more dawns): "Certainty, wholesale. Enquire in person, Hall of Attainment. — E." `col-side` 20 with an objective on Enthir, and the ask sets 21 "Enthir's room, Hall of Attainment, after dark. Come thirsty." |
| O7 | `f-urag` B15 | F | LOW–MED | Hint only on the loud path. `heard` is also set on the quiet `lap` path, with no hint. | Mail 26 (self-gated `urag.heard 1`, `f.urag 0`): "Noise in the Illusion stacks. Five points. Collect after dark. — Urag gro-Shub". `col-side` 41 with an objective on Urag. |
| O8 | `enrol` B3 for players who never pass stage 5 | both | MED | Practicals 5 says "Faralda on the College bridge". With MG01 ≥ 30 (mod installed mid-College, or the player walked past her) the bridge start can never fire and nothing points at Mirabelle. | Add a second objective to stage 5, index 6, target Mirabelle: "Or ask Mirabelle Ervine about the additional programme, after my first lesson". Better: an `hour` event start (stage 5, MG01 ≥ 30) that sets stage 10 with the journal "I missed Faralda's test on the bridge. Mirabelle runs the additional programme anyway." |
| O9 | P5 `ench` Sergius | both | **HIGH** | Nothing in the plan points at Sergius. | Mail 27 (self-gated `exams ≥ 1`, MG03 = 200): "Enchanting practical. A gem filled at the peak, not at a death. Find me in the Hall of the Elements; I'll name the night. — Sergius". `col-enchanting` 10 with an objective on Sergius. |
| O10 | P13 Ledger invite at Urag | both | **HIGH** | It is the hub for ds-funny, J'zargo's swap and the tribunal, and its only hint is an optional enrolment branch. | Mail 9, Urag (self-gated `exams ≥ 2`): "Your marks are in my ledger. Night reading by arrangement. Ask at the counter by day. — U." `col-ledger` 10 with an objective on Urag. |
| O11 | P1 `ds-open` | both | MED | "Next ticket is fire" is said, but the MG02 ≥ 50 requirement is told nowhere. | From Destruction I's onEnd, set `col-destruction` 5: "Faralda's next ticket is fire. She won't set it until I've seen real field work (Saarthal)." Objective on Faralda. Put MG02 ≥ 50 in the ds-open *story* `requires` with the refuse line "After Saarthal. Fire isn't for people who've only seen classrooms." |
| O12 | P3 `storm-call` | both | MED | Nothing tells the player about the storm. | col-destruction 30 journal (after ds-fire): "Faralda wants a storm for the last lesson, once the business with the Psijic is done." Objective on Faralda. Mail 1 (the bill) can repeat it in one line. |
| O13 | P10 Lepka III | both | MED | No hint, and the `alt.wait` 3-day clock runs meanwhile (C5). | Lepka II's coda, or mail 7 moved earlier: "Brelyna wants to try once more. Something harder." `col-alteration` 30 with an objective on Brelyna, and the MG02 requirement told in the journal ("after the Saarthal expedition"). |
| O14 | P14–P17 Retake II, III, Dunce, Tribunal | both | **HIGH** | No setter for their journal stages; these are punishments the player can't be expected to look for. | Summons letters from the WP3 range: 10 Mirabelle (Retake II), 11 Colette (Retake III), 12 Mirabelle (Dunce, "The Arch-Mage's quarters. We need to talk about your portrait."), plus one tribunal summons (needs a number, e.g. 28, Urag: "Tribunal. Arcanaeum. Daytime. Bring nobody."). All self-gated on the plan's flags. One host quest `col-retakes` (§6, fix D2) carries their stages and objectives. |
| O15 | P19 Echo | both | MED | Urag's line is the topic itself, so the player never learns to talk to Urag. | `hour` event start (MG05 ≥ 20, `res.started 1`, `res.chorus 0`) → resonance 110 "The Eye is sealed. Urag sent word that 'the Augur' asked for me." Objective on Urag. Add `res.started 1` to the Echo gate (C9). |
| O16 | P23 Conj III | both | MED | No hint, plus a dead gate (D9). | Mail 13 is taken; use 29 (self-gated MG04 = 200, conjuration done): "Fire can't read. Come and prove me wrong. — Phinis". `col-conj-final` 10 with an objective on Phinis. |
| O17 | P20/P22 rival and wager via mail 13 | M / F | **HIGH** | Mail 13 is the only way in and nothing sends it. | Make mail 13 self-gated (MG02 = 200, `exams ≥ 1`, `jz.bet 0`) with M and F versions whose end beats differ. The wake start's `endings` set `col-rival 10` (M) or `col-wager 10` (F) with objectives on J'zargo; the mail sets `jz.bet 1`. |
| O18 | P6 Illusion M, P7 Arniel, P24 Ancano | both | LOW–MED | Objectives exist in the plan, but no stage setter is named. | cal3 onEnd stage 50 also lists an objective on Arniel ("Arniel wants me in the Midden"). cal2 onEnd stage 40 also lists Ancano. Illusion M: see O2. |
| O19 | P8 Lepka I | both | MED | "Objective when the flag opens" has no trigger. | Mail 4 is used for the aftermath. Add 21 (Brelyna, self-gated `exams ≥ 1`, `alt.n 0`): "Could you help with an Alteration exercise? It's reversible. Almost certainly. — B." `col-alteration` 10 with an objective on Brelyna. |

**Partly found** (told in dialogue, but no marker or wrong details):

| # | Entry point | Sev | Fix |
|---|---|---|---|
| H1 | B10 `conjuration-spec` | MED | Covered by O1 (conjuration stage 5). |
| H2 | B7 retake | MED | See D2: own quest stage with an objective on Faralda when the 4 dawns are up. |
| H3 | B9 soft-night | LOW | after-class onEnd → practicals 45: "Colette says the chair in her room is mine. If I come back after dark, she'll make tea." Objective on Colette. |
| H4 | B18/B20/B22 second steps (J'zargo, Enthir, Onmund) | LOW–MED | `col-side` stages 11/21/31 as in O3, O5, O6. The Midden is hard to find without a marker (target `000831`). |

## 3. Dead ends and dangling links

| # | Problem | Sev | Fix |
|---|---|---|---|
| D1 | `practicals` never completes, and stages 50/60 have no objectives. | LOW | Mark 60 `complete` once R3's 65 is placed, or add stage 100 "complete" set by soft-night or f-onmund. Keep retakes out of practicals (D2). |
| D2 | **Retake gate vs. what Faralda says.** A Destruction fail at stage 20 gets "Retake in four days. My room." The retake needs stage ≥ 40, so it doesn't open until Restoration is passed, and nobody says so. | **HIGH** | Gate the retake on `pending 1`, `dawns ≥ 4` only (stage ≥ 30, or a flag per §0.2). Move the retake journal into its own quest `col-retakes`: stage 10 "Faralda's makeup exam is due. Her room in the Hall of Countenance, after dark.", objective Faralda, set by an `hour` event when `dawns` reaches 4. The plan's retake II–IV and Dunce stages go there too (O14). |
| D3 | Retake "dismissed" leaves stage 50 and no new journal; the player doesn't know about the second try. | MED | In `col-retakes`, dismissed → stage 10 again via `endings.dismissed` ("Faralda sent me away. Four days, and she starts with the ruler."). |
| D4 | Practicals stage 50 (retake) hides the after-class objective on Colette (stage 40). | MED | Solved by D2 (retakes leave practicals). |
| D5 | Dremora gone (load, cell change, summon timer) at conjuration 10/20: the objective points at Phinis, `contract 1` blocks re-signing, so it's stuck. | **HIGH** (verify in playtest) | The helper clears `osvg.col.conj.summoned` when its 330 summon despawns. Add a Phinis start (conj 10 or 20, `summoned 0`, night): "It's gone. The circle's cold." / "Then draw it again. Same contract." onEnd re-sends 330 with the same index and sets `summoned 1`. |
| D6 | Clauses `pact.silent` and `pact.touch` are signed but never read: the player chooses them and nothing changes. | MED | Add one line each in the dremora stories (`requires` on the clause): silent → the dremora can't speak (use `mute`); touch → she can't touch first, and the player starts it. |
| D7 | Set but never read (built): `colette.night`, `enrol.manner`, `enrol.aroused`, `gate.credit`, `f.drevis.double`, `conj.start`, `retake.result`, the 1/2 split of `f.urag` and `f.jz`, `cheat` (planned readers only). | LOW | Fine as future hooks. Two cheap reads: `enrol.manner` in Mirabelle's first line of P14, and `colette.night` in colette-stay's first beat. |
| D8 | Promises in text with no follow-up: f-enthir bill "Third board under J'zargo's bed. Now I need an excuse to be in his room."; f-drevis "Same chair, same time… Tomorrow." (once only); f-jzargo "Next time he brings a second lantern"; dremora "Summon me again" (Conj III M uses an atronach). | MED | The floorboard: let `col-wager` (F) or the tribunal read `f.enthir 1` (the stolen ticket is the evidence: `jz.sheet2` for F). f-drevis: the R2 rewrite should drop "tomorrow", or the M/F illusion quest should honour it. The others are fine as flavour. |
| D9 | **Planned flags read but never set**: `osvg.col.conj.done` (Conj III gate); `jz.ready` (Midden gate; col-rival stage 40 has no setter); `alt.colcold` (plan) vs `alt.colgone` (helper, at 8 days); `res.drug` from `osvg.do: 400` (in neither H-a nor H-b; verify it exists); `GO_ColRep` (wager; verify); `res.started` (in the dependency table but missing from the Echo gate). | **HIGH** | `conj.done: 1` in the onEnd of every term/overtime start (add to R5). `jz.ready: 1` in jz-sheet's onEnd + col-rival 40 "J'zargo is ready for the Midden." with an objective. Rename the helper flag to `alt.colcold` and its rule to "cold, Colette stays". Confirm command 400 or assign it to H-b. |
| D10 | **Mails never sent**: mail 13 (no sender); mail 6 (Lepka I's ending can't queue both 4/5 and 6: command 600 args are shared per ending, helper §"Grade"); mails 3, 9–12 reserved but unused. | **HIGH** (13), MED (6) | 13: self-gated (O17). 6: mail 4/5's own ending queues 6 (`osvg.do: 600`, index 6, days 1). Use 3 and 9–12 as in O10–O14. |
| D11 | Existing saves: Destruction I, Restoration and Retake I don't send command 120 yet (R5), so `osvg.col.exams` stays 0 for players who already did them, and every `exams ≥ N` gate stays shut. | **HIGH** (upgrade path) | H5 migration on load: if `exams` is 0, set it from the legacy grade flags (`grade.destruction`, `grade.restoration`, `grade.conjuration` set) or from `GO_ColExamNights`, once. |
| D12 | Plan stages with no owner quest: Retake II's "journal 20", Retake III, the tribunal. | MED | Host them in `col-retakes` (D2) and `col-ledger`. Write the stage table in the WP3 brief. |
| D13 | Wake mail needs sleep. A player who never sleeps in Winterhold never gets letters. | LOW | Also let each self-gated letter fire as an `arrive` at the College (HoA or HoC) after `days+1`. Or accept it and say so in the README. |

## 4. Conflicts

| # | Problem | Sev | Fix |
|---|---|---|---|
| C1 | **Refusal lines for time/place never show** (§0.1). The requirement is told nowhere for `f-drevis` ("Find me in the Arcanaeum"), `f-urag(-retake)` ("after dark"), `soft-night` ("after dark"), `conjuration(-spec)` ("Come back after dark"), `restoration`, and the `refuse` of every destruction/retake start. | **HIGH** | For every start whose `refuse` states a time or place: move `hour`/`where` from `when` into the story's `requires` (the topic then shows anywhere and the refusal speaks), and put the same requirement in the journal objective text. Keep `when` for stage and flags. |
| C2 | Restoration: the journal says "Arcanaeum, by day" (06–20), but Colette is in the Arcanaeum only 07–12; afternoons she's at practice or in HoC, so the topic is hidden while she stands there. | MED | Add HoC (`01EB74`) to `where.places`, and say "in the Arcanaeum or her rooms, by day". |
| C3 | Stage 20 journal: "Hall of the Elements or the dormitory, at night". Faralda sleeps in HoC from 22, and `destruction-hard` is HoC only. | LOW | Journal: "in her rooms in the Hall of Countenance, after dark" for both. Drop HoE from `where`. |
| C4 | **Seal phase vs. bookings.** H4 allows only markers 3 (Midden) and 6 (Arch-Mage) while MG05 ≥ 20 and MG08 < 200. The plan's §5 map still lists Storm and Conj III in the "Seal" phase, and Enchanting, Retake II/III, Lepka III, Illusion, Wager and the tribunal also book other markers with no MG05 cap. Their invitations then fail with `book.fail` and no line. | **HIGH** | Give each two-step invitation `MG05 < 20` plus a second copy gated `MG08 ≥ 200`, or keep one start and add a story-level `requires` so its refusal says "Not while the Thalmor are watching the College. After the Eye business." Update §5: Storm and Conj III resume after MG08, not during the seal. |
| C5 | `alt.wait` counts from `alt.n 2`, but Lepka III also needs MG02 ≥ 200. A player who does Lepka II early gets `alt.skipped` (Brelyna informs at the tribunal) for a story he couldn't play and was never told about. | MED | Count `alt.wait` only while MG02 = 200, and tell the window in the journal (O13). |
| C6 | Colette timer: the plan says "while Colette hasn't been visited", but the helper counts from `exams ≥ 2` regardless of `colette.visited` or soft-night (stage 60). "Nobody comes to me for real" then lands on a player who stayed the night. In the same days after-class, soft-night and colette-stay are all on Colette at once. | MED | Helper: count only while `colette.visited = 0` and practicals < 60, or decide that the visit lengthens the timer, and make colette-stay read `visited`/`night` for its first lines. |
| C7 | J'zargo, female, after R9: the dare (five-septim race) and the wager (a bet in the Ledger) both open at MG02 = 200. Two "bet" premises at the same time. | LOW–MED | Gate the wager on `f.jz ≥ 1` (after the race), and have mail 13 F refer back: "He lost five septims to you once. He wants them back with interest." |
| C8 | Mirabelle objectives (Retake II, Dunce, tribunal; cal1 for M) live on past MG08 ≥ 10, when she dies, and during MG alias use (booking blocked). | MED | `hour` event at MG08 ≥ 10 that moves open `col-retakes` stages to a Faralda variant ("Mirabelle is gone. Faralda will take my retake.") or closes them with a journal line. During alias use, the block line from §0.1 item 13 must be a real story `requires` so it shows. |
| C9 | Echo opens for a player who never started Resonance (gate lacks `res.started`); "The Augur asked for you" makes no sense then. | MED | Add `res.started 1` to the gate. |
| C10 | Practicals stage 5 gate MG01 < 30 can be false at install, with the objective still on (O8). | MED | See O8. |
| C11 | Objectives on temporary actors: none in the built pack (conjuration targets Phinis, not the dremora). Plan: Nirya invisible (H13) is never a target. OK. Make two-step objectives target the GO marker (`osvg.arg.journal`), not a guest who may be walking. | LOW | Keep. |
| C12 | `res-request` is a Tolfdir dialogue at the Eye, and §0.1 item 11 says "don't touch Tolfdir at all". | LOW | A dialogue topic with no scene is fine. Write that into item 11 so a later reviewer doesn't cut it. |

## 5. Pacing (amendment 11)

Entry points a player can find (talk starts that begin a story or an invitation; automatic events and letters not
counted), after R9:

| Phase | Both | M only | F only | Total M / F | Notes |
|---|---|---|---|---|---|
| Joining (MG01) | gate, enrolment | — | — | 2 / 2 | fine |
| Early (MG01 = 200 → MG02) | Destruction I, Restoration, Retake I, after-class, soft-night, Conj I, Lepka I, Lepka II, Ledger, ds-funny, Colette letter, Retake II/III and tribunal (by failures) | — | f-enthir, f-onmund, Onmund demo (R1), Arniel patient (R13) | **14 / 18** | **Bunching** |
| Mid (MG02 = 200 → MG04) | ds-fire (from MG02 ≥ 50), Resonance (incident, cal1–3), Ancano, Lepka III, Illusion, Enchanting (MG03) | rival, Midden | wager, f-jzargo, f-urag (MG03) | 10 / 11 | heavy but spread |
| Late (MG04 = 200 → MG05 < 20) | Chorus, Storm, Conj III, Arniel | — | — | 4 / 4 | narrow: one vanilla quest long |
| Seal (MG05 ≥ 20 → MG08) | Echo, Dunce (MG05 ≥ 30) | — | — | 2 / 2 | Storm and Conj III are blocked by H4 (C4) |
| After MG08 | Last Retake | — | — | 1 / 1 | thin |

**Flag bunching.** The `exams` counter reaches 1 after the first night and 2 after the second. At that moment (practicals
40) these open together: Lepka I (exams ≥ 1), Ledger and the Colette timer (exams ≥ 2), Retake I (if failed), after-class,
Conj I, and for F the dare, Enthir and Onmund asks (f-drevis and f-urag from stage 30, before R9). That's 6 for a male
player and 10 for a female one, in two days.

Recommendations:
1. Letters arrive one per sleep (pick first). Making the hints self-gated letters (§7) spreads the early phase over
   about a week on its own. That's the cheapest staggering.
2. Raise the gates a step: Lepka I on `exams ≥ 2`; Ledger on `exams ≥ 3` or MG02 started; Colette timer from `exams ≥ 3`
   or 2 dawns after after-class.
3. Late is one vanilla quest long, and after MG08 has a single story. Let Storm and Conj III also open after MG08
   (copy of the start, `MG08 = 200`), and fix C4. That gives 3 post-line entries without new writing.
4. Links that already exist and should be kept: "Next ticket is fire" (Destruction I → ds-fire), Colette naming Faralda
   for retakes, J'zargo naming Enthir, Drevis → Urag, `f.onmund` → cal1-f, `alt.face` → cal2 and the dream, the dunce
   portrait → Last Retake.

## 6. Sex parity of discovery

| Entry | Male player | Female player |
|---|---|---|
| Practicals main line (B1–B9) | found (journal) | found (journal, FF versions) |
| Conj I (B10–B13) | only spec 3, by dialogue (O1) | same |
| Built side stories | none exist | 5 exist (f-drevis, f-urag, f-jzargo, f-enthir, f-onmund), **all orphans or weak** (O2–O7) |
| Male-teacher exams for F (R6 23) | — | Onmund demo and Arniel patient: found (menus in the FF starts). Phinis Conj III, Sergius, Drevis: orphans (O9, O2, O16) |
| Illusion | orphan (O2) | orphan (O2) |
| J'zargo line | rival/Midden: mail 13 never sent, `jz.ready` never set (O17, D9) | wager: mail 13 never sent (O17) |
| Resonance | found (journal chain); M partner Mirabelle can be alias-blocked (C8) | found; cal2 partner choice found in the invite |
| Last Retake | Brelyna (one objective) | both petitioners (two objectives) |

Verdict: once the main line is done, **a female player can't find any of her built extras without a guide**, and both
sexes lose Conj I (non-spec), Enchanting, Illusion and the whole J'zargo strand. A male player in the built pack has no
extras to find. Every fix in §7 has M and F texts (versions by pairing), and each female-only hint goes into a
female-only quest (`col-side`), because practicals objectives can't be split by sex.

## 7. The fix package (top fixes, in order)

1. **Hint letters.** Use the wake list for discovery, not only for aftermath. Each hint is a self-gated letter
   story (`requires`: vanilla stages + our flags + `osvg.col.hint.<n> 0`; `sets` the hint flag) with M/F versions
   whose end beats differ. The wake start's `endings` map each end beat to a journal stage with an objective.
   Numbers: WP1 3, WP3 9–12 (already reserved), plus a new integrator range 20–29 placed after 19 in the wake
   list. Letters to write: 9 Urag ledger, 10–12 retake summons, 20 conjuration (if O1 is not enough), 21 Brelyna,
   22 Drevis, 23 Onmund (F), 24 J'zargo race (F), 25 Enthir (F), 26 Urag noise (F), 27 Sergius, 28 tribunal, 29 Phinis
   Conj III, and mail 13 self-gated. One per sleep spreads the early phase out (§5).
2. **New quest `col-side`** (female side stories, not starting with the game, started by letters 23–26): stages 10/11
   J'zargo, 20/21 Enthir, 30/31 Onmund, 40/41 Urag, each with an objective (Midden: marker `000831`). This removes all
   five known orphans without touching `practicals`.
3. **Conjuration stage 5** set on enrolment, and the non-spec gate lowered to stage 20 (O1).
4. **Refusals that speak**: move `hour`/`where` into story `requires` for every start with a time/place `refuse`;
   repeat the requirement in the objective text (C1). Fix Colette's place (C2) and Faralda's (C3).
5. **`col-retakes` quest**: the retake opens on `pending` + 4 dawns, not stage 40; a "due" stage with an objective
   on Faralda; dismissed loops back with a line; the plan's Retake II–IV and Dunce stages go here (D2, D3, D4, O14).
   after-class sets practicals 45 for soft-night (H3).
6. **Planned flags that no one sets**: `conj.done`, `jz.ready`, `alt.colcold`/`colgone`, mail 13 and the mail 6
   chain, command 400 (`res.drug`), Echo's `res.started`, `exams` migration for old saves (D9, D10, D11).
7. **Seal phase**: cap two-step invitations at `MG05 < 20` or give them a spoken refusal; reopen Storm and Conj III at
   MG08 = 200 (C4, §5).
8. **Dremora re-summon** fallback at Phinis (D5). Check it in the next batched playtest.

## 8. Counts

- **Orphans:** 19 (built: 8, namely O1 conjuration, O2 f-drevis, O3 f-onmund, O4 f-urag-retake, O5 f-jzargo-dare,
  O6 f-enthir, O7 f-urag, O8 enrol after a missed bridge; planned: 11, namely O9–O19), plus 4 partly found (H1–H4).
  HIGH: O1, O2, O3, O9, O10, O14, O17.
- **Dead ends / dangling:** 13 (D1–D13). HIGH: D2 retake gate, D5 dremora gone, D9 flags never set, D10 mail 13,
  D11 exams on old saves.
- **Conflicts:** 12 (C1–C12). HIGH: C1 refusals never show, C4 seal-phase bookings.

## 9. Not verified (needs a playtest or a houseCARL read)

- Whether the 330 dremora survives a load or cell change (D5).
- Whether command 400 and `GO_ColRep` exist in the current helper (D9).
- What `Skyrim.esm|06A119` is (Arniel's gate, P7), and Colette's and Faralda's exact AI windows on this list (R6 9).
- Whether `requires` by sex works in a mail story, or only versions by pairing do (the letters use versions).
