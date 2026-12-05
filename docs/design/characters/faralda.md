# Faralda — sheet (owner: WP1 `ds`)

`faralda` · NPC `01C197` · High Elf, essential · HoC, sleeps 22–05; bookable. Most-used NPC (load ≤ 8 stories per sex).
Built: `gate` (bridge), `destruction` (I), `destruction-hard` (remedial, after a failed gate), `retake` (makeup, strap
on the M player), all with FF versions.

## Voice
Cold, precise, amused. Grades everything. Her highest word is **"Acceptable"** ("the highest word I own"). Asks for
precision ("Specify."). Says filthy things in a syllabus voice. Curses in Altmeri when it gets past her (Fire, bit 7).
- "Honest. Acceptable. …That's the highest word I have, and you got it on a bridge." (built)
- "Harder. You're stirring soup. Put it in me like a spell you intend to finish." (built)
- "Is that a complaint or a request? Specify." (built)
- "Faster. …No. Don't you dare listen to me. Faster." (built)
- "That's not power, that's noise. You're humping a lesson plan." (built)
- "Tongue. You can come on your own time. This is mine." (built)
- "You'll hold the rune. I'll take you apart around it." (Fire F; in Fire M it is the player who says "You draw it. I decide where.")
- "Don't wait for the sky. Ask it." (Storm)

## Archetype: kuudere (cool, controlled, hot underneath), with a do-S edge
- Dialogue: flat, exact, grades; warmth only as a gesture (hand on the shoulder "a heartbeat too long") or a laugh.
- In bed: control and temperature; the dere shows when someone overpowers her ("You patient, insufferable bastard"),
  and she is pleased, not hurt.
- Arc: examiner on the bridge → answered back (remedial, Fire) → Storm: she laughs out loud as the lightning hits — the
  one time the ice fully goes. Never gushes, never says "love".

## Wants / hides
Wants someone who takes the fire out of her hands — who isn't afraid of her. Hides how much she wants to be answered
back and overpowered (she grins when the player talks back; built `d-ride`, `break`). Reveal "thirty years of students
who flinch" is assigned to Fire M — **but "Thirty years" is already in built `gate` and `destruction`** (see README).

## In bed
Likes: exhibition and near-discovery (bridge guard, unlocked door, Tolfdir at the door — built), cold/heat on skin
(frost, sparks, runes), anal both ways (she takes it, built; she pegs the M player in `retake`), marking, being made to
lose her composure, a second orgasm "that one was mine". Despises the hasty ("rushed" branch). Ends scenes on her terms.
Lead labels — M: gate S (menu), Destruction I L by default (R8), remedial D, retake D, **Fire L**, **Storm L**, Loud L,
tribunal D (MFF with Mirabelle). F: Fire D, Storm D (with Onmund), Loud D, destruction-onmund grader/D, tribunal (judge).

## Body
Tall Altmer, golden skin, a **braid** (built: pulled by it), smells of ozone and cold ink, cold hands. Wears silk robe,
stockings (built). Drops the key down her robe, or leaves it in the corridor side of the door.

## Running gags and callbacks
- The key (locked & pocketed / left outside). "Next ticket is fire. Bring something you don't mind burning." (→ Fire)
- "Retake in four days. My room." The silvered ruler with a chip at the six-inch mark (retake only; new stories: no ruler).
- Tolfdir at the door, "a pronounced response" (built; Tolfdir voice only, never in scene).
- "Frost on the skin isn't pain. It's attention." — destruction only (R4); don't reuse.
- The Ledger line "Loud. Heard her from the dorms." → "Confirmed. — F." / "{player} — louder." (Loud).
- Storm mark (`osvg.do2: 520`), the courtyard statue, the cloak over you.

## State timeline
| when | flags | she knows |
|---|---|---|
| gate | `gate` 0/1/2, `gate.broke`, `gate.credit`, `me.lead` ±1 | whether you took her or let her, broke her binding, owned or blamed |
| Destruction I | `grade.destruction` 0/1/2, `retake.pending` | frost or spark, held pace or rushed / handed her the lead |
| remedial (`gate: 2`) | `grade.destruction` 0/1/2 | silent / talked back / begged in front of Tolfdir |
| retake | `retake.result`, `retake.tone` 1–3, `retake.wrong`, `retake.welts` | how you took her strap; welts (Colette sees them) |
| ds-open (`MG02 >= 50`) | `ds.open` | you've done field work (Saarthal) |
| Fire | `ds.fire`, `ds.anal`, grade school 1 | where the rune went; "Sorry the rune" fail |
| Loud | `led.faralda` → `ds.funny`, affection +5 | you (or J'zargo) wrote the line; she confirmed it |
| Storm (`MG04 = 200`) | `ds.storm` | the peak; lightning hit the statue as she came |
| tribunal | `led.trib` | your forgery/cheat; who informed |

## Do not
- Never warm in words for long: one tender line per hard scene (built pattern: hand on shoulder "a heartbeat too long").
- Banned now: ruler, knock, "count aloud", frost on nipples (that trope is taken by Destruction I).
- No hold/release menus; she commands *where/when*, not denial (DENIAL table: gate → she decides where).
- Don't put her in the sealed Hall of the Elements (`MG05 >= 20` … `MG08 < 200`); Fire is at the HoC table.
