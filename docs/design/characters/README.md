# College batch 2: character sheets (wave 0)

Read the sheet of every shared NPC in your story before writing. Each sheet has voice samples (built lines are marked
"built"), archetype, wants/secret, how they are in bed with lead labels by player sex (L player leads, D NPC leads,
S switch; from plan §4.1), body, running gags, a state timeline with flags, and "Do not".
Flags are written short as in the plan: `alt.face` = `osvg.col.alt.face`. Sources: `COLLEGE-B2-PLAN.md` (after review),
R4 amendments 1–13, R5, R6, `DENIAL-REPLACEMENTS.md`, built pack `out/studio/guild-college/osvg-col-*.json`.
Races checked in the load order (houseCARL). The sheet's owner package edits it as stories land; everyone else only
reads. (The plan §0.5 says `design/chars/`; the sheets are here, in `design/characters/`.)

| NPC | sheet | owner | archetype | reveal and its one owner |
|---|---|---|---|---|
| Brelyna Maryon (Dunmer) | [brelyna.md](brelyna.md) | WP2 | dandere: shy → bold | face: Lepka III (`alt.face`) |
| Nirya (Altmer) | [nirya.md](nirya.md) | WP5 | tsundere, possessive streak | "nobody ever held me": cal3 |
| Mirabelle Ervine (Breton) | [mirabelle.md](mirabelle.md) | WP5 | onee-san | Saarthal: cal1; dead man: Dunce (WP3) |
| Onmund (Nord) | [onmund.md](onmund.md) | WP6 | wanko (puppy) | father's staff: cal1-f |
| J'zargo (Khajiit) | [jzargo.md](jzargo.md) | WP4 | ore-sama | "I": wager only (`jz.said.i`); fear of being ordinary: cal2-f-jz |
| Faralda (Altmer) | [faralda.md](faralda.md) | WP1 | kuudere, do-S edge | "thirty years": Fire M (see conflict 1) |
| Colette Marence (Breton) | [colette.md](colette.md) | WP2 | deredere | "nobody comes to me for real": Before the Temple |
| Sergius Turrianus (Imperial) | [sergius.md](sergius.md) | WP1 | fussy perfectionist | years without touch: Enchanting F |
| Arniel Gane (Breton) | [arniel.md](arniel.md) | WP6 | tennen genius | "one alone isn't allowed": Always Two (WP1) |
| Phinis Gestor (Breton) | [phinis.md](phinis.md) | WP4 | deadpan observer-scholar | — |
| Ancano (Altmer) | [ancano.md](ancano.md) | WP4 | cold elite do-S | — |
| Drevis Neloren (Dunmer) | [drevis.md](drevis.md) | WP1 | ijiwaru sensei (teasing) | — |
| Enthir (Bosmer), no sheet | — | — | sly fox trickster | sells certainty; `cheat`, floorboard under J'zargo's bed |
| Urag gro-Shub (Orc), no sheet | — | — | gruff old man (ganko oyaji) | "Noise. Five points."; reads the Ledger aloud |

Archetype changes from the coordinator's suggestions (no two characters share one):
- Colette is **deredere**, not tsundere: the built Colette is never prickly, she babbles and praises. Tsundere goes to
  **Nirya**, which fits her plan voice ("sneers", "Don't write this down") better than yandere; her yandere-lite
  jealousy stays as a possessive streak, with no violence.
- Drevis is a **teasing sensei**, not an airhead: in the built text he's sharp and never loses his place. Airhead goes
  to **Arniel**.
- Urag is a **gruff old man**, not kuudere: kuudere is Faralda's.

## Rules for everyone
- **Babette is never sexual** and does not appear. **Tolfdir is never in a scene**: voice through a door, a note or a
  dialogue topic only.
- **MM is never forced.** Male NPCs are never sexual with an M player (Onmund, J'zargo, Sergius, Phinis, Drevis,
  Ancano). Arniel and J'zargo "lose" always have a path with no contact between men and the same progress.
- Not booked: Tolfdir, Urag, Ancano, Savos. Mirabelle is booked only with the alias check. Nothing in the Hall of the
  Elements while `MG05 >= 20` … `MG08 < 200`.
- Death and exit gates: Mirabelle `MG08 < 10`; Ancano `MG05 < 20` and dead after MG08; Arniel `06A119 < 200`.
- Women are she/her. Denial only in Restoration (built) and Retake III. Banned: knock, counting aloud as a device,
  ruler, "You may. Now.", frost on nipples, pass/excellent/early triple, the six banned phrases.

## Where the plan contradicts the built stories (for the coordinator)
1. **"Thirty years" is already used twice.** Built `gate` ("Thirty years I've set that binding on bad applicants",
   M and F) and `destruction` ("Thirty years that spell held", `gate.broke: 1`, M and F). The plan reserves "Thirty
   years" for a single use in Fire M (§0.3, §0.5). Either Fire M gets a different line, or WP6 trims one built use.
2. **Onmund's shyness order.** R1 `destruction-onmund` (confident demonstrator) can play at practicals stage 20, before
   `f-onmund` (stage ≥ 40, nervous, "my fire spells go wild"). Also, `f-onmund` ends with his hands **steady**, but
   cal1-f (non-soft, so after `f-onmund`) has him "not knowing what to do with his hands". The sheet's rule: orders
   make him sure, his own desire makes him shake, and in cal1-f the Eye shakes him, not you.
3. **The father's staff and the amulet.** Built `f-onmund` uses the vanilla family amulet (`06BC33`). The plan's cal1-f
   reveal is "his father's staff" (from R4 scene 7, which was the amulet quest). They can both be true, but cal1-f
   must not erase the amulet.
4. **Colette's "Before the Temple" start.** The start needs `colette.visited = 0`, but its first lines "read
   `colette.visited` and `colette.night`". `colette.night` is set only in `soft-night`, which needs `visited: 2`. So the
   reads can never fire. Also, a player who did after-class / soft-night has already "come for her", so the
   premise only fits `visited: 0`.
5. **Counting aloud is banned, but planned anyway.** "Loud" F has Faralda counting your moans aloud as marks. Mirabelle's
   breath-counting is cal1's premise and is already in built `enrolment`. The built `f-jzargo` (septims), `f-urag` and
   `f-drevis` ("I counted") also count aloud. The sheets treat Mirabelle's counting as a tic she fails at. "Loud" F
   needs another device.
6. **J'zargo's five septims.** Letter 13-F says "He lost five septims to you once". In built `f-jzargo` he pays only
   when `f.jz: 2`. With `f.jz: 1` he caught you and didn't pay. The letter needs a version for `f.jz: 1`.
7. **Nirya and Sergius.** Nirya's vanilla 23–02 visits to Sergius plus R4 scene 9 (an affair) would contradict both
   reveals: Nirya's "nobody ever held me" and Sergius's "years without touch". The sheets fix the visits as work.
8. **Old QUESTS lines superseded by the plan.** These are not built, so they are only a note. QUESTS §2.2 gives
   J'zargo's first "I" to cal2, uses the "Hold / Release" menu, and puts Ancano at the Chorus door. The plan overrides
   all three. Writers follow the plan and these sheets.
9. **Phinis's race.** Phinis Gestor is a **Breton**, not an Imperial. The plan doesn't state his race, so don't
   describe him as Imperial.
