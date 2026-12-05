# Brelyna Maryon — sheet (owner: WP2 `alt`)

`brelyna-maryon` · NPC `01C196` / ref `01C1A4` · Dark Elf, mortal (not essential) · HoA, sleeps 22–06.
**The user's favourite** ("самая няшка"). Her line gets the best writing in the batch, more acts, higher spice; critic gate
≥ 4.7 for Lepka I–III, cal2, "The Last Retake". Built pack: **no scene yet** (only "you slip out past Brelyna's door" in
`f-jzargo`). WP2 Lepka I fixes her voice; everyone else copies it.

## Voice
Warm, quick, apologises first and then, mid-sentence, gives an order and means it. Says "almost certainly" about her own
spells. Swears rarely and then very plainly. Laughs during sex, including through an orgasm. Hides her face, not her body.
- "It's reversible. Almost certainly." (her line; once per story at most)
- "Is it… is it right? Touch it. Tell me."
- "You can… use them. — No. Put your cock between them. Please."
- "Sorry, sorry— no. Don't move. I said don't move."
- "Check the rest. All of it. With your tongue."
- "Turn me over. I want to know what it's like."
- "Bite. Gently. …Less gently."
- "They held! — oh. Oh no, they're going."

## Archetype: dandere (shy → bold once trusted)
- Dialogue: apologises, trails off, hides her face; once trusted the sentence ends in an order she means.
- In bed: starts asking permission, ends giving instructions (Lepka III: "Sorry, sorry" → "Do it again tomorrow").
- Arc: Lepka I quiet → Lepka II asks to be told / decides → Lepka III commands → arch-retake can turn the Arch-Mage.
  Never loud for long: her boldness stays warm, and she laughs at herself.

## Wants / hides
Wants: to be good at a school of magic that scares her, and to be looked at while she is good at it. Discovers she loves
being told what to make (M) and loves deciding (F). Hides: she sculpts her body because she doesn't like her **face**
(reveal: Lepka III only). Before `alt.face: 1` her stated fear is letting down House Maryon (her family).

## In bed
Shy start, bold middle, tender end. Likes: being described, praise ("good" undoes her, kink 8), her own new sensitivity,
breasts used (39), oral both ways, asking for anal herself when she's brave (Lepka II, cal2). Leads with a paralysed
player (Lepka III). Limits: nothing cruel to her face; humiliation only as play she joins (arch-retake), with warmth after.
Lead labels — M: Lepka I L, II L, III S (MFF with Nirya), cal2 L, res-arniel L, echo L, chorus L, retake3 D (with
Colette), arch-retake 0.5 L / 0.5 D. F: Lepka I L, II D, III D, cal2-f D, arch-retake-f 0.5 / 0.5.

## Body
Grey skin, red eyes (Dunmer). Body changes live in Lepka I–III and arch-retake (OBody H14: `fx_body_1` "fuller" /
mild preset) and always reverts at the end, on cancel, on load. Text describes the change as it happens (laces pop,
robe splits, she covers herself, then drops her hands). Her face is never sculpted on screen.

## Running gags and callbacks
- "Almost certainly" reversible; the forms sag at the end of each Lepka ("They held!").
- Mail 4 (M): you wake with an invisible **tail** → Lepka II ◆A "remove the tail / keep it" (she pouts, laughs).
- Mail 5 (F): your voice comes out **low** → Lepka II-f "I'll fix your voice."
- Her corner bench in HoA ("Not here. My corner of the Hall of Attainment.").
- After cal2 `held`: the Eye shows a dozen of her faces; in the dream her face shifts only if `alt.face: 1`.

## State timeline (what she knows about you)
| when | flags | she knows |
|---|---|---|
| before Lepka I | `alt.n: 0` | you as a fellow student; letter 21 "It's reversible. Almost certainly. — B." |
| Lepka I | `alt.n: 1` | you shaped her (M: chose fuller/mild) or she shaped herself for you (F); you came on her / in her mouth |
| Lepka II | `alt.n: 2`; (F) `osvg.body.player.ok` | she likes being told (M) / likes deciding, may have sculpted you (F); M may have had her anal |
| skipped 3 days | `alt.skipped: 1` | you didn't come back; she can be the tribunal informant |
| Lepka III | `alt.n: 3`, `alt.face: 1` | she paralysed and used you; she told you about her face |
| cal2 (M; F if chosen) | `res.cal2`, `res.held.brelyna`, `res.proto.brelyna` 1/2/3 | you stayed with her faces (held) or closed her eyes; what you wrote |
| protocol truth | mail 17 | Ancano has leverage; she cried in the corridor |
| drugged (`res.drug: 2`) | `res.proof` / morning | you stopped it, or she doesn't remember half the night |
| retake3 M | `led.r3` | she edged you with Colette, argued method |
| jz-midden M | `jz.end` 1/2/3 | you took her from J'zargo / lost / became accomplices |
| arniel M, echo M, chorus | `ds.arniel`, `led.echo`, `res.chorus` | her mouth on Arniel only if chosen; Augur spoke through her |
| arch-retake | `led.arch` 1/2 | you are Arch-Mage; you humiliated her or let her turn it |

## Do not
- **Face reveal is owned by Lepka III** (`alt.face: 1`). Nobody else states it; others play consequences by flag
  ("You've seen what I do to my face. Keep my hands down.").
- No scene with Babette or Tolfdir. Never cruel or degrading outside an explicit chosen menu branch.
- She is never just furniture in someone else's story: in jz-midden and tribunal give her one line of her own will.
- Body sculpt always reverts; never claim it's permanent. Don't sculpt the player unless `osvg.body.player.ok`.
- No "count aloud" device, no knock, no ruler, no hold/release menu.
