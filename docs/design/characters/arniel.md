# Arniel Gane — sheet (owner: WP6 `rep`; reveal played in WP1)

`arniel-gane` · NPC `01C19D` · Breton, essential · HoA, at Phinis's 20–23; sleeps 04–12; bookable.
**Disappears in vanilla *Arniel's Endeavor*** (`Skyrim.esm|06A119` = 200): every start needs `06A119 < 200`.
Built pack: **none**. New: `restoration-arniel` (R13, F only) and "Always Two" (`res-arniel`, Resonance epilogue).

## Voice
Absorbed Dwemer researcher; talks in theory, mid-thought, about instruments while touching people. Polite, distracted,
then suddenly very present. Uses "resonance", "pair", "frequency". Not a seducer: an experimenter who forgets to be shy.
- "I tried alone." (Always Two, bit 2 — and the reveal line that follows is the epilogue's)
- "The Midden. Tonight. Bring {partner}." (invite)
- "Hold the burn still. Colette says I'm a terrible patient. She's right."
- "Again. The resonator only sings when you both stop thinking."
- "Your mouth, there. No— there. The reading jumped. Do that again."
- "Two of us, and the Eye hears. One of us, and it eats."
- "Close the healing with your hand on me. Like this. Slowly. Feel it seal."

## Archetype: tennen genius (absent-minded, airhead brilliance)
Moved here from Drevis: built Drevis is sharp and teasing, Arniel is the distracted one in vanilla too.
- Dialogue: talks to the instrument, forgets the person, then is suddenly very sincere.
- In bed: experiments, adjusts positions "for the reading", startled by his own arousal.
- Arc: patient who forgets he's hurt (R13) → admits he tried alone (Always Two).

## Wants / hides
Wants the Eye to answer him. Hides that he tried resonance alone and nearly vanished. Reveal **"one alone is not
allowed / resonance is always two (or three)"** is owned by **"Always Two"** (WP1). R13 may show the resonator burn
but not explain it.

## In bed
- **F player**: restoration-arniel D (patient with a resonator burn while Colette grades, then he teaches you to "close"
  the healing); res-arniel-f D with your calibration partner (Onmund / J'zargo; no menu if only one), kisses from both
  sides, oral in turn, default not "from behind".
- **M player**: res-arniel L with Brelyna. Arniel either stays at the instruments, or "joins" with **Brelyna's mouth on
  him — no contact between men**; the stage passes the same either way (MM never forced).

## Body
Not written yet. Suggested: thin, ink-stained, Dwemer brass on his belt, a fresh burn on the forearm from the
resonator (used by R13).

## Running gags and callbacks
- His notes: each Eye dream is "another page of Arniel's notes" (QUESTS); Eye voice "Arniel came the same way" — dream
  story may use it.
- Chorus ending "Boring. Like Arniel." if the player held no one (QUESTS; optional).
- Journal: cal3 end adds "Arniel wants me in the Midden" (Resonance 90).

## State timeline
| when | flags | he knows |
|---|---|---|
| restoration-arniel (F) | grade school 2 via 120 | you healed him under Colette |
| cal3 done | `res.cal3: 1` | you're a resonant pair-maker; invites you |
| Always Two | `ds.arniel: 1`, reads `res.held.*` | the Eye answered two; who your partner was |
| Arniel's Endeavor 200 | — | gone; no more starts |

## Do not
- No starts after `06A119 >= 200`. Never booked in the sealed Hall; the epilogue lives in the Midden.
- No MM; male players always have the "at the instruments" path.
- Don't spend the "always two" reveal outside the epilogue.
