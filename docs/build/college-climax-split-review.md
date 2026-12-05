# College climax split: light review (Opus, 2026-12-05)

Input: `pt4-pack-fixes.md` (Bug 3) and the current `guild-college` scripts.

**What I read.** 26 split points in full, in conj-he-lead, destruction-hard, restoration, soft-night and all five
female-player stories, including the Drevis double. For the whole pack I scripted two checks on every `-c` beat:
lines per beat, and exact repeats between a beat and its parent. No script in the pack uses `onClimax`, so only
`next` and choice routing could break.

**Verdict: the split is sound.** Every `now` is now on a beat whose first line shows that climax, and later actors are
held until their own beat. `next`, choices and conditional routing moved over intact:
- conj `finish-c` keeps its three choices.
- destruction-hard `d-finish-c2` keeps its two.
- Urag `finish-c` keeps the `quiet` routing.

The new beats have no `scene` of their own. They inherit the parent's scene, which is the right call because the
pose doesn't change at a climax, so the scene-to-text match is the parent's. There are no exact repeated lines
anywhere. Most climaxes kept 2-3 lines of heat. Four must-fixes, all small.

## Must-fix

1. **Restoration `release` (MF and FF) is a stub.** The build-up beat is a single line ("Book's shut. Now. Give it to
   me."). It is the only parent in the pack with one line. Before Colette's line, add a narrator line showing what
   she does: "She plants both hands on your knees and arches back, grinding you deep, faster, until your thighs
   shake under her." The FF version needs its own line in FF terms.
2. **Drevis double: near-repeat across the split.** `both` has "Oh gods. Both. Both of you. Don't stop." and `both-c`
   has "Both of you... gods, both of you...". Change the `both-c` player line to: "I can feel you both. I can feel
   you twitch."
3. **The player's climax got thin in two J'zargo/Drevis beats.**
   - J'zargo `his-peak-c`: one narrator line plus "(Oh gods. Oh gods, cat.)", a filler thought. Replace the thought
     with a body line: "Your cunt spasms on nothing while your ass milks him, and your fingers on your clit go
     clumsy and wet."
   - Drevis `peak-c`: one narrator line plus a thought. Add, between them: "You clench on him so hard he stops
     moving, and the stacks go white at the edges."

   R4 п.6 asks for 2-3 lines of showing. Each of these now has one line of showing.
4. **Urag `finish`: new text invents a hold.** "A broad hand between your shoulders settles you face down over the
   ledger" doesn't match `AnubsAfARoundtable-1`. In that scene she is bent at the waist with one hand braced on the
   table and the other on her own ass, rolling her hips back at him, and **he is masturbating** (no hold). Change it
   to: "He pulls out. You stay bent over the ledger, one hand braced on the wood, the other spreading your own ass for
   him, rolling your hips back. Your name is just below your hip. Behind you, you hear him stroking his wet cock."

## Low (optional)

5. Drevis `peak` (the build-up) is now 2 short lines, and the climax runs over 3 beats (`peak`, `peak-c`, `peak-c2`).
   That's acceptable, but merging `peak`'s two lines into the end of `right` / `wrong` would make it read less
   stop-start. Keep `peak` as the hold beat if the engine needs it.
6. J'zargo `ride-peak` → `ride-peak-c`: "That's me taking it." is followed by "Take it." This is a close echo
   across the split. Change one of them, e.g. "Feel that? That's me deciding."
7. Destruction-hard `d-finish-c`: Faralda's climax is 1 narrator line plus "Don't… you… stop…". It's thin, and "don't
   you … stop" is a pack tic. Add "Her fingers scrabble at the floorboards and a spark cracks off her palm into the
   wood", and change her line to "Yours… gods… yours…".
8. Onmund `peak` / `peak-slow` and conj `finish` keep `now` on the original beat. Their first line already shows the
   climax, so this follows the stated rule. Fine.

## Spot-checked and fine

conj-he-lead `again2`/`-c`, destruction-hard `s-hold`, `s-beg` and `d-beg`, restoration `a-release`, `coda-fuck`,
`broke-face` and `broke-penalty`, soft-night `close` (with `-c2`), `close-lesson`, `on-her` and `again-slow`, Enthir
`haggle` and `finish`, Urag `bite` and `moan`, J'zargo `ride-peak-c2`, Onmund both peaks, and double `both-c2` and
`-c3`. The 3-actor order in the double (player, double cool, Drevis hot) reads well, and "First. Told you." pays off
its earlier line.
