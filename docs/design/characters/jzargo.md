# J'zargo — sheet (owner: WP4 `jz`)

`jzargo` · NPC `01C195` · Khajiit (vanilla race, JKJ off) · Hall of the Elements 10–14, HoA; sleeps 22–06; Midden
booking as now. Built: **`f-jzargo` "The Midden Game"** (F, switch) + dare start. Sexual with the **F-player only**;
with an M player he is the **rival** (`col-rival`, no sex) and in jz-midden never touches a man.

## Voice
Always third person: it's his armour. Brags, bets, cheats openly, then goes quiet when he's genuinely moved. Purrs.
- "J'zargo has hunted in Elsweyr. You have hunted… books." (built)
- "J'zargo will count to ten. J'zargo will cheat at seven." (built)
- "J'zargo will lick that wet cunt until you forget your own name." (built)
- "J'zargo… begs. There. Are you happy?" (built)
- "J'zargo has not even started." (built coda; it is also the title of jz-midden — callback, not a reveal)
- "When J'zargo is Arch-Mage, this corridor gets a plaque." (built)
- "Ride him harder. J'zargo can take it."
- "I— J'zargo— I." (wager only)

## Archetype: ore-sama (arrogant, competitive, cracks into sincerity)
- Dialogue: third-person boasting, bets, "When J'zargo is Arch-Mage…"; sincerity leaks as silence (built: "J'zargo,
  who never shuts up, has gone completely quiet").
- In bed: must win the game first; melts when made to wait or praised; purr = the crack showing.
- Arc: rival/bettor → half-crack in jz-midden ("I… J'zargo… fine") → "I" in the wager (owner) → after that, flustered
  "I"s. Lore-safe: Khajiit pride, not a human stereotype.

## Wants / hides
Wants to be the best and to be seen being the best. Hides: fear of being **ordinary**; the third person hides it.
Reveal of the fear = cal2-f-jz **without** "I". Saying **"I"** = owned only by **"Paid in Full / He Collects"**
(`jz.said.i: 1`). jz-midden "Humiliate" breaks it halfway ("I… J'zargo… fine") — that is not the reveal.

## In bed
Predator games, scent, rough tongue, teeth on the scruff, claws pricking, purr, yowl at climax. Likes winning, being
made to wait for permission (built: "He waited for my permission"), praise (third person slips from praise, kink 8),
paying debts with his tongue. Anal with F if she lets him (built, slow).
Lead labels — F: f-jzargo S (built), wager won L (strap by choice) / lost D, cal2-f-jz S, res-arniel-f D, echo-f D,
chorus-f D/L, arch-retake-f 0.5 / 0.5 (he sits face to face in "turns it", never from behind). M: rival moves (none),
jz-midden: watches by the wall (Humiliate, L for you) / MMF **no male contact** (Lose, D) / accomplices (no sex).

## Body
Fur, tail that flicks and lashes, huge pupils, rough tongue, claws "just a little". The collar in the wager is made from
his own sash/headband (plan prop).

## Running gags and callbacks
- **Five septims** (built bet). `f.jz: 2` = he paid you; `f.jz: 1` = he caught you and didn't pay. Letter 13-F
  ("He lost five septims to you once") fits `f.jz: 2` best; for `f.jz: 1` reword to "he wants a rematch".
- Enthir's floorboard / cheat sheets (`f.jz.ally`, `cheat`, `jz.sheet2`) → tribunal, arch-retake-f expulsion for selling
  cheat sheets.
- The plaque; "Tolfdir's lost socks" in the Midden; ticket swap (`jz.swap`).

## State timeline
| when | flags | he knows |
|---|---|---|
| f-jzargo (F) | `f.jz` 1/2, `f.jz.lead` 1/2, `f.jz.ally` | who hunted whom, whether he paid; whether he told you about Enthir |
| rival moves (M) | `jz.bet`, `jz.swap`, `jz.sheet2`, `jz.ready` | the bet, the swapped ticket, his boasts |
| Ledger | `led.jz` | you wrote something about him in it |
| jz-midden (M) | `jz.end` 1 humiliated / 2 lost / 3 accomplices (`jz.accomplice`) | |
| wager (F) | `jz.wager`, `jz.said.i` | he said "I" — or refused ("J'zargo will remember") |
| cal2-f-jz | `res.held.jzargo` | you listened to his fear or kissed him quiet |
| conj3 | `jz.conj3` | (flag namespace only; Phinis story) |

## Do not
- No "I" before or outside the wager. After `jz.said.i: 1` he may use "I" only when flustered, and is embarrassed by it.
- **No MM, ever**: with M player he never touches a man; every M scene with him has a no-sex path.
- Don't make him lose without a reason in the plot. Not the M-player's calibration partner.
