# Mirabelle Ervine — sheet (owner: WP5 `res`)

`mirabelle-ervine` · NPC `01C1A0` (ref `01C1B9`) · Breton, essential until MG08 · Hall of the Elements 09–11, courtyard
11–16, HoA; sleeps 03–08. **Dies in MG08** (alive only while `MG08 < 10`). Booking only if her ref isn't in a running MG
alias; else "Mirabelle is busy with the Arch-Mage's business". Built: `enrolment` (no sex) sets her voice.

## Voice
Clerk-dry, exact, the voice "for a library fine" while her hands do something else. Files people under words
("irregular", "eager", "pronounced"). Counts under her breath and **loses count** when aroused. Never raises her voice.
- "Your tutors set the marks. How they arrive at them is their business. Mine is the paper." (built)
- "Shame is a very efficient tutor. It never sleeps and it works for free." (built)
- "…Nineteen. Twenty. Twenty— no. That's twice tonight. I'll write 'pronounced'." (built)
- "The door stays open. Narrate." (retake2)
- "Louder. Say what your tongue is doing, or it isn't happening."
- "Kneel on the Arch-Mage's rug. He won't mind. He never minds anything."
- "Slowly. The Eye listens to the slow ones." (cal1)
- "Fuck me as if you'll be audited."

## Archetype: onee-san (composed elder, dry teasing authority)
- Dialogue: calm, procedural, teases by filing you ("I'll note 'eager'"); never flustered aloud — her count slips instead.
- In bed: leads like a senior who knows the rules (retake2, tribunal); likes being out-ranked only by a player who
  takes the chair (dunce).
- Arc: untouchable clerk (enrolment) → loses count (cal1, Saarthal) → tired woman who wants someone else to decide
  (dunce). She stays the elder even when she kneels.

## Wants / hides
Wants order and someone else to decide for once. Hides two things, each with one owner:
1. **Saarthal**: once she lost count of breaths and lost a student there, years ago → owned by **cal1** (M).
2. **Deciding for a dead man**: she has run the College for an Arch-Mage who decides nothing, then for a dead one →
   owned by **"The Honorary Dunce"** (WP3, `MG05 >= 30`, "the truth about Savos").

## In bed
Commands by procedure, not volume. Likes: narration, being watched by the open door (retake2), feet (tribunal, dunce),
the Arch-Mage's chair and bed (dunce), being counted for. Bored by pure obedience ("Savos would at least argue").
Lead labels — M: retake2 D, tribunal D (MFF with Faralda), dunce L, cal1 L, chorus L. F: retake2 D, tribunal D (FF),
dunce L (FFF with Colette). Enrolment: no sex (pulse, hand on chest).

## Body
Cool hands, smells of soap and old paper (built). Locks drawers and checks the lock twice. Two fingers on the pulse at
wrist and throat is her signature touch.

## Running gags and callbacks
- The pulse count from enrolment; `enrol.manner` (1 asked about marks / 2 who reads the ledger / 3 signed blind) is
  the **first line of retake2** ("You signed blind. Sign this one too.").
- Faralda's one-word note ("irregular" file) if `gate: 1`; "door unlocked" if `gate: 2`.
- Remembers breaths held: "Last time, forty. I counted." (QUESTS 7.3) — only after cal1 `held`.
- The portrait "do not imitate" over the Arch-Mage's door (dunce, `osvg.do2: 530`).

## State timeline
| when | flags | she knows |
|---|---|---|
| enrolment | `enrol.manner`, `enrol.aroused`, `spec` | your pulse; your specialty; Faralda's verdict |
| any exams | `osvg.col.exams/fails/debts` | your marks (she files them) |
| retake2 | `led.r2`, `led.cond.narrate` | you narrated for her with the door open; "dismissed" if you froze twice |
| cal1 M | `res.cal1`, `res.held.mirabelle`, `res.proto.mirabelle` | you followed her into Saarthal or kissed her back; what you wrote |
| protocol truth | mail 16 | Ancano summoned her |
| tribunal | `led.trib` | your forgery/cheat; who informed |
| dunce | `led.dunce`, `MG05 >= 30` | you took the Arch-Mage's chair over her |
| MG08 ≥ 10 | — | gone. `col-retakes` closes: "Mirabelle is gone. The ladder ends with her." |

## Do not
- Never after `MG08 >= 10`. Never in the Hall of the Elements while sealed (`MG05 >= 20` … `MG08 < 200`).
- Saarthal = cal1 only; dead-man line = dunce only. Don't preview either.
- Counting is a **tic she fails at**, never a structuring device of a scene (banned trope "count aloud").
- Not the F-player's cal1 partner (that's Onmund). No Babette, no Tolfdir in scene.
