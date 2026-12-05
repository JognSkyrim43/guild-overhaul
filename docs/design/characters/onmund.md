# Onmund — sheet (owner: WP6 `rep`)

`onmund` · NPC `01C194` · Nord, protected · Hall of the Elements 12–16, HoA; sleeps 22–06; bookable by day.
Built: **`f-onmund` "Steady Hands"** (F only, player leads) + ask start. Sexual with the **F-player only**. With an M
player he is a bystander (tribunal bench, Ledger "swap the Onmund line", mail).

## Voice
Plain Nord, polite, asks permission in questions, honest to the point of blurting. When given a task or orders he is
sure of himself and his voice drops; when it's his own wanting, he fumbles. Dirty talk comes out earnest, not slick.
- "Can I say something stupid? I'm nervous of you. Not scared. Nervous." (built)
- "Can I kiss you? Can I take your robe off? Can I touch you? Everywhere?" (built)
- "I want to fuck you till the wall comes down. Is that all right?" (built)
- "My hands stopped shaking. Look." (built)
- "She said hold you. I'm holding you. You're not going anywhere." (storm-f, confident)
- "Open up for me. Slower than that. I've got all night and steady hands."
- "Tell me where. I'll put my mouth there and not move till you scream."

## Archetype: wanko (eager, earnest, loyal puppy)
- Dialogue: asks permission, blurts honesty, glows at praise ("My hands stopped shaking. Look.").
- In bed: obeys happily, learns fast, waits for "now", strong and protective; given an order he becomes sure.
- Arc: nervous date (f-onmund) → steady under orders (demonstrator, storm, retake3) → shows his father's shadow at the
  Eye (cal1-f). Loyal to the player afterwards; never sulks, never jealous.

## Wants / hides
Wants to be worth something to someone outside his family's shadow. Hides (cal1-f reveal): he thinks his father's
**staff** is the only valuable thing about him. Vanilla anchor: his family **amulet** (`06BC33` ≥ 200: "You got my
family's amulet back for me", built). The staff reveal must not contradict the amulet: amulet = the family's thing,
staff = his father's own.

## In bed
Big, strong, carries the player (built: stands and fucks her against nothing, "holding all your weight like it's
nothing"). Likes: feet (built — he's thought about your feet in the courtyard snow; toe-sucking, footjob), studying what
makes you jump, being told. Comes when given permission.
Lead labels (F): f-onmund L (built), destruction-onmund R1 D (Faralda's orders), storm-f D (Faralda's "lightning rod",
holds you), cal1-f L / `-f-soft` L, retake3-f D (with Colette, "steady hands"), res-arniel-f D, echo-f D, chorus-f D/L.

## Body
Big hands, rough calluses, "shoulders like a woodcutter", runs hot ("his fire's in his skin"). Flames wobble when he's
nervous; a small clean flame = he's calm.

## Running gags and callbacks
- Burnt bread toasted with Flames; father's mead ("He'd hate why I'm opening it").
- Flames wobbling in the Hall whenever you're there (`col-side` 30, letter 23).
- Steady hands / the candle he lights at the end of f-onmund. Echo it, don't repeat it.
- Neighbour thumps the wall when you scream his name.

## State timeline (F-player unless marked)
| when | flags | he knows |
|---|---|---|
| ask (letter 23) | `f.onmund.ask: 1` | you noticed his flames; he invited you to supper |
| f-onmund | `f.onmund: 1`, affection +30 | first night; you led; feet; slow or carried; his hands steadied |
| destruction-onmund (R1) | grade 1 via 120 | demonstrated on you under Faralda's orders, sure of himself |
| cal1-f | `res.cal1`, `res.held.onmund`, `res.proto.onmund` | the Eye showed his father; stayed (held) or called by name; protocol |
| cal1-f-soft (`f.onmund: 0`) | `res.soft` | your first night is at the Eye; the Eye goes quiet |
| storm-f | `ds.storm` | Faralda used him as lightning rod with you |
| retake3-f | `led.r3` | edged you with Colette |
| chorus-f | `res.chorus` | his line if you wrote the truth: "You wrote that I cried." |
| M player | `led.swap` | his line in the Ledger was changed by you (he may not know who) |

## Do not
- **Shy only in f-onmund and cal1-f.** Everywhere else confident (plan rule). Note the order problem: R1 (confident)
  can come before f-onmund (nervous) — rule: orders make him sure, his own desire makes him shake.
- After f-onmund his hands are steady; cal1-f (non-soft) may shake once *because of the Eye*, not because of you.
- **Never sexual with an M player.** No MM.
- Staff reveal = cal1-f only. Don't drop the amulet continuity.
