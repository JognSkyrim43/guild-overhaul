# College female-player batch: report (2026-12-05)

Pack: `projects/ostim-vn/out/public/out/studio/guild-college`, not exported or installed. Backup before the batch:
`backups/20261205-college-pre-f-batch/` (whole pack plus `guild-college.tags.json`).

## Stories (new files)

| file | story | furniture | NPC leads | routes, words | end beats |
|---|---|---|---|---|---|
| osvg-col-f-drevis.json | Unseen (Drevis, invisibility in the Arcanaeum) | chair | npc | 8 routes, about 1050-1190 (with the conditional lines filtered) | coda, handoff |
| (same file) osvg-col-f-drevis-double | MMF version, played by the helper after `handoff` | chair | npc | 4 beats, 432 | fade |
| osvg-col-f-urag.json | Overdue (Urag, table, ledger fine) | table | npc | 8 routes, 957-990 | bored, closing |
| osvg-col-f-jzargo.json | the Midden chase (J'zargo) | wall | shift | 8 routes, 719-873 | ticket, go |
| osvg-col-f-enthir.json | Certainty, Wholesale (Enthir, honey trap) | chair | player | 4 routes, 786-840 | bill |
| osvg-col-f-onmund.json | Steady Hands (Onmund, tender) | bed | player | 4 routes, 954-985 | morning |

Every story has `setup.positions [npc, player]` (the player takes the female slot). Scenes were checked with
scene_info: no unmentioned restraints. Enthir's femdom chair (his hands bound) is written as poisoned silk. Onmund's
LeitoAfBedFeet scenes have him holding her legs/foot, and the text says so. In AnubsAfFmmThrone-4 one man holds her
ankles, and the text says so.

## Checks

- `node tools/check-scripts.js out/studio/guild-college`: 0 errors. These warnings are accepted:
  - Big steps: Drevis `fingers`, Enthir `tie`, Onmund `feet`.
  - Enthir has only one penetrative position. He's tied to the chair; the scene is the femdom chair set.
  - Onmund's affection +30 is not read by anything yet.
- would_play with a female player: all six scripts play. Walking the Drevis choices crashes the Studio mock
  (`W.requirementsPass is not a function`, play/effects.js:145). The crash is on the choice `requires.global`. The
  checker accepts it, and the game reads `requires.global` per reference.md section 11. The bug is in the Studio
  tool and should be fixed separately.
- Forbidden repeat phrases: none (one "every time" in Onmund was rewritten).
- Beats per route: 9-12. J'zargo and Enthir have 9, one under the 10 minimum.
- Metrics: `docs/design/build/metrics-college-v4.md`. Tags were added for the six scripts in
  `guild-overhaul/tools/tags/guild-college.tags.json`.

## Starts (quests.json, quest `practicals`)

Five NPCs were added: drevis-neloren, urag-gro-shub, jzargo, enthir, onmund. Nine starts, all `pairing MF` (female
player), wired per `college-f-mechanics.md`:

- **f-drevis**: Arcanaeum, 10-15, stage >=30.
  - onEnd sets `osvg.col.f.drevis` 1.
  - The `handoff` ending sets GO_ArgIndex 3, GO_ArgMarker -1 and GO_Control stage 330. The helper then spawns the
    double and starts `osvg-col-f-drevis-double`.
- **f-urag / f-urag-retake**: Arcanaeum, 20-24.
  - Gated on `osvg.col.urag.heard` 1, or on heard 0 plus `osvg.col.retake.pending` 1.
  - The endings set `osvg.col.f.urag` 1 (bored) or 2 (closing). No onEnd flag, so the story's own value isn't
    overwritten.
- **f-jzargo-dare** (talk only): College courtyard, 10-14, stage >=40.
  - onEnd sets `osvg.col.f.jz.dare` 1 and `osvg.col.f.jz.midden` 1.
  - It also books the Midden visit (index 2, marker 3, stage 300).
- **f-jzargo**: Midden 02BCEB, 20-22.
  - Needs the global `GuildOverhaul.esp|000833` (GO_CollegeAtMidden) to be 1.
  - onEnd cancels/returns the guest (index 2, marker -1, stage 300).
  - The story itself sets `osvg.col.f.jz` 1 or 2 and `osvg.col.f.jz.ally`.
- **f-enthir-ask** (talk only): Hall of the Elements, 15-17. It sets `osvg.col.f.enthir.ask`.
- **f-enthir**: Hall of Attainment, 18-22. onEnd sets `osvg.col.cheat` 1 and `osvg.col.f.enthir` 1.
- **f-onmund-ask** (talk only): courtyard, 12-16.
- **f-onmund**: Hall of Attainment, 18-22. onEnd sets `osvg.col.f.onmund` 1 and Onmund's affection +30.

## Flags and hooks

- **Drevis double.** The text-only route is the default: the `double` beat's choice "Guess" goes to peak. "Grab the
  double" ends at `handoff`. That choice is shown only when `requires.global GuildOverhaul.esp|000833 >=0` passes,
  which needs a global that exists only in the new helper ESP. Until the helper is deployed, only the text route
  shows. Confirm in game that a missing global fails the requirement rather than passing. `osvg.col.f.drevis.double`
  is 1 when the double beat is reached and 2 when the handoff is taken.
- **J'zargo location.** The Midden lines are gated on `osvg.col.f.jz.midden` 1, which the dare sets. The HoA-room
  fallback text is still in the story for a hand-started run (flag 0).
- **J'zargo in OStim.** The vanilla Khajiit race fills the male slot according to the mechanics doc, and TNG covers
  Khajiit. Neither has been tested in a live scene yet.
- **Enthir and J'zargo.** If `osvg.col.f.jz.ally` is 1, Enthir has a J'zargo-floorboard thought line.
- **Onmund's amulet.** The amulet line requires Onmund's Request `Skyrim.esm|06BC33` >= 200.
- **Ledger.** The Urag ledger variants (ledger.swap / ledger.caught) are reserved until stage 75 exists. Morning
  mail (stage 600) for Urag and Enthir is not wired yet.

## Deviations from the plan

- The J'zargo player branch has no rimming.
- The dare and ask starts are one say plus one reply, with no story.
- Enthir's line "Enthir respects a thief" closes the leave branch.
- The Drevis handoff route is about 1150 words plus the 432-word MMF version. That puts the whole night over 1200
  words, on purpose.

## Risks

- **Furniture.** The chair starts need a free chair near Drevis and Enthir, and Urag needs a table. J'zargo needs a
  wall in the Midden near the marker. Onmund needs his bed; the HoA start is not restricted to his room.
- **Not tested in game.** The MMF chair scene's slot order puts the double standing and Drevis in the chair. The
  helper-spawned double binds to the `double` role.
- **Helper not deployed.** The Midden start never fires until the helper ESP (140d5dd) is deployed.

## Critique 1 fixes (college-f-critique-1.md), 2026-12-05

Backup before: `backups/20261205-college-f-pre-crit1/` (pack + tags).

- **Onmund, scene and text.**
  - `ride` is now on `AnubsAfBedP-5` (he lies on his back, she squats over him, his hands in the furs). The text
    matches the scene.
  - `peak` was split: `peak` (go route, carried) and `peak-slow` (her legs in his arms; he groans against her ankle).
  - `feet`: she sits and leans back on one hand.
  - The amulet came back from Birna.
- **Onmund vs soft-night.** The shared scenes were swapped:
  - kiss: `OStim2PStandingKissHoldingHipMF`
  - strip: `…SittingStandingMF`
  - fingers: `OStim2PStandingKissFingeringMF`, with his hand at the back of her head and the kiss in the text
  - bedtalk: `…BothSittingMF`
  - The morning coda is now a same-night `candle` ending (steady Flames). End beat is `candle`; the tags were
    updated.
  - Honey is now salmon plus his father's mead.
- **Drevis.**
  - "have you" is now "neither can they".
  - "Leave my voice" now also sets `osvg.col.urag.heard`. Urag opens with a separate line for heard + `loud 0`
    (the creaking chair).
  - The double beat now has two always-shown choices: "The one inside me" goes to `right`, "The one in front" goes
    to `wrong`, and both lead to peak. "Grab the double" (handoff) is the gated third choice, so the menu never has
    only one option.
  - Nirya's tells replace "turns a page", which is kept only in the coda.
  - "Good girl" is gone. The shoulder bite is gone.
- **Drevis's MMF version.** The anal is now illusion oil, not spit. A second orgasm line was added, and the double
  says "Guess which of us is coming first."
- **Dirty talk.**
  - Every in-voice line from the critique was added.
  - More were added until metrics v5 shows no RED or YELLOW dirty-talk rows for the five stories.
  - The only YELLOW left is Onmund's player-line share: 36% against a 35% target.
- **10th beats.**
  - J'zargo `scruff` (`AnubsAWallc-4`): doggy against the wall, teeth in her scruff, claws on her hips, before the
    anal.
  - J'zargo `clean` (`AnubsAWallc-3`): after her peak, he licks her clean while she counts the septims he owes.
  - Enthir `throne` (`AnubsAfChairfemdom-5`): the chair tipped over, his arms bound under it, facesitting. `haggle`
    rights the chair (femdom-4).
- **Enthir.**
  - The wine choice now matters later: wine-gated lines in `haggle` and in the `bill` postscript.
  - "I respect a thief" replaces his third-person line.
- **Urag.**
  - The bargain words ("Deeper. Harder. Fuck." / "Three words. Wasted well.") are in.
  - The book pays off: the "Four." slap on the welts, and the book as a pillow.
  - "watching your face" is now "his eyes on your mouth".
- **Tics.** "don't you dare" is kept once (J'zargo `tongue`). The rest are gone: "Fuck me harder", "inch by inch",
  "slow and deep", the extra shoulder bites, honey, and "every time".
- **J'zargo's `go`.** It has a HoA fallback line, and "Worth every bruise" replaces the old line.
- **Starts.**
  - `f-drevis` hour is now [11, 15].
  - `f-jzargo-dare` is gated on `osvg.col.f.jz.dare 0`.
  - The `f-jzargo` reply no longer gives away the fork.
- **Checks.**
  - check-scripts: 0 errors.
  - Every route ends.
  - Words per route:

    | story | words | beats |
    |---|---|---|
    | Drevis | about 1010-1195 | 11-13 |
    | Urag | 988-1047 | 12 |
    | J'zargo | 819-944 | 10 |
    | Enthir | 981-1029 | 10 |
    | Onmund | 1027-1070 | 11 |
    | MMF version | 464 | 4 |

  - Metrics: `docs/design/build/metrics-college-v5.md`.

## Critique 2 fixes (college-f-critique-2.md), 2026-12-05

- **R2-1, Urag's silence route.**
  - In `finish`, "Go on. Come on my name…" needs `osvg.col.f.urag.quiet 0`. On `quiet 1` it is replaced by a
    silent thought.
  - `bite` now says "Silent at the end. Hm."
- **R2-2, Onmund `ride`.** Kept `AnubsAfBedP-5`, where he drives from below, as no bed cowgirl scene has her setting
  the pace. The text now matches: his hips buck on their own, she pushes them down with both hands on his belly, and
  he says "Sorry. Sorry. I can't stop." She still rules the climax with "You don't get to come until I do".
- **R2-3, Urag.** "Write that down" is now "Put it in the ledger."
- **R2-4, the J'zargo dare.** It is re-bookable again. It is gated on `osvg.col.f.jz 0` plus the global
  `GuildOverhaul.esp|000833 == 0`. The helper keeps the current slot on a repeat booking.
- **Polish.**
  - The Onmund `strip` opening works from both the standing and the sitting route.
  - J'zargo `clean`: "bends down behind you".
  - Onmund `go`: a kiss instead of the neck.
  - Cut "Exactly like that. Keep going." from Onmund, so his player share is back in range.
  - Urag's "That's one, isn't it" is gated to `allow 0` (the as-is route).
- **Checks.** check-scripts: 0 errors. Every route ends. Metrics v5 was regenerated, and none of the five stories has
  a RED or YELLOW row.

## After the Astra final (college-f-astra.md), 2026-12-05

- **J'zargo, HoA fallback (`osvg.col.f.jz.midden 0`).** A gated narrator line in `midden` now moves the game from his
  doorway into the cold Hall of Attainment corridor, before the hunt choice. The later "corridor" and "stone" lines
  then read right in both versions.
- **J'zargo merge check.** I checked every merge: `ride`, `scruff`, `his-anal`, `clean`, both codas, `ticket` and `go`.
  For each, the last physical action on every incoming branch fits the shared first line, or the line is gated by
  `jz.lead`. No other changes were needed.
- **Length.** The Drevis MMF length exception was granted, so it is kept as is.
- **Checks.** check-scripts: 0 errors.
