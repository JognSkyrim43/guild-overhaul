# Ancano — sheet (owner: WP4 `jz`)

`ancano` · NPC `01E7D7` / ref `01E7D8` · High Elf (Thalmor advisor), essential · Hall of the Elements; sleeps 00–04.
**Never booked** (vanilla needs him). **Dies in MG08.** His story starts only at his marker in the Hall while
`MG05 < 20`. Built pack: none.

## Voice
Polite, cold, bureaucratic, contemptuous; turns sex into data and people into specimens. Never raises his voice.
- "If you blush, that's data." (canon line for him)
- "Slower. Now let her ask. Louder."
- "This isn't pleasure. It's an experiment on a {race} specimen." (F deal; `{race}`, not "Nord")
- "You wrote that she was quiet. The Eye recorded otherwise." (lie caught)
- "Tolfdir's protocols are very candid. I'd hate for them to be read aloud."
- "Ride. No, keep your hands on the desk. Specimens don't hold on."
- (blackmail, said back at him) "Specimen. Your word. Now say it while you come."

## Archetype: cold elite do-S (Thalmor bureaucrat-sadist)
- Dialogue: courteous threats, data words, "specimen". Never warm, never flustered except in blackmail.
- In bed: commands from a distance; humiliation by clinical language. No dere: his arc is being beaten by his own method.
- Arc: deal (he wins) or blackmail (he repeats "specimen" while you ride him). Lore: Thalmor contempt, not a cartoon.

## Wants / hides
Wants control of what the College knows about the Eye. Hides nothing he'll admit; the crack is that he can be
outplayed by his own method (blackmail branch).

## In bed
- **M player**: deal — he commands from his chair, the calibration partner rides you facing him (one of two allowed
  "she on top" in batch 2), **he never touches anyone**; blackmail — you lead an MFF with two calibration partners and
  he watches/counts nothing (no counting device). No MM.
- **F player**: deal D — dry, on the table, face to face, hardly undresses; blackmail L — you ride him in his chair, he
  keeps repeating "specimen".
Weights: deal 0.75 / blackmail 0.25. Refusal = no sex, mail 15.

## Body
Thalmor robes, barely removed. Gold skin. Not otherwise described.

## Running gags and callbacks
- Tea: before a drugged calibration the partner says Ancano gave them tea "very kindly" (telegraph, QUESTS).
- Protocols (`res.proto.*`) are his leverage; truth → mail 16 (he summons Mirabelle) / Brelyna cries (17).
- Not at the Chorus door (plan: that's his story, not the Chorus).

## State timeline
| when | flags | he knows |
|---|---|---|
| cal1–3 protocols | `res.proto.<npc>` 1 truth / 2 lie / 3 skip, `res.lies` | everything you wrote |
| drugged partner | `res.drug` 2/3, `res.proof: 1` if you stopped it | you have evidence on him |
| his story (`res.cal2: 1`) | `jz.ancano` 1 deal / 2 blackmail / 3 refused | what you paid |
| MG05 ≥ 20 | — | busy with the Eye; no more starts. After MG08: dead (Echo has no Ancano) |

## Do not
- Never booked, never moved, never after `MG05 >= 20`. Never sexual with an M player.
- No MM blackmail branch (cut by amendment 12).
