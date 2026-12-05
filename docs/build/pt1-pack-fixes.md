# Playtest 1: pack fixes (guild-college)

2026-12-05. JSON edits only, no Studio MCP. Backup: `backups/20261205-college-pre-pt1-fixes/` (`pack/` = source, `modfolder/` = installed mod).
Check: `node tools/check-scripts.js out/studio/guild-college` gives 0 errors and 120 warnings. Before the edits it gave 96.
- 23 of the new warnings are "from an animation pack, add a fallback" on retake / she-taken. Both stories are OARE-only now.
- 2 are retake `kneel` / `kneel-2`: a Faralda climax on a scene with no sex action.

The pack is exported and copied to `Guild College (Claude)`. **quests.json didn't change, so OSVGuildCollege.esp and the .seq didn't either** (byte-identical).

## B2: vow sequence ends at once
OStim's `playSequence(navigateTo)` gives the sequence's first scene the route step's duration. Only entries 2 and later keep their own duration (`ThreadNavigation.cpp`). Each sequence now has two entries:
- MF: `OStim2PCowgirlMF` 4 s, then `OStim2PCowgirlHoldingHipMF` 19 s.
- FF: `MNBVKneelingLyingLeanScissoring2` 4 s, then `MNBVKneelingLyingLeanScissoring2Kiss` 19 s.

Each lead-in is a direct OStim navigation into its hold scene. They have the same furniture and actor types, as the sequence loader requires.

The window is about 20-23 s now. The beats still fit the scenes:
- The `test` / `assisted-test` beats come from cowgirl variants (MF) and MNBV lying scenes (FF), and their text is riding / grinding.
- `count` follows the sequence.

Still to retest: onClimax during the sequence.

Note: the Studio export does not refresh `SKSE/`. studio-mods had the old 1-entry files, so I copied the new ones from the pack source before deploying.

## B5: roles
Cause: all the OARE scenes are any/any. With pairing `"MF"`, the DLL's Arrange step only accepts orders that fit the pairing slot by slot, so the male player is always in slot 0. `positions` and `dominant` can't override that. The log says so: "0 of 2 actors sit in a slot that matches their dom / sub".
- **she-taken**: pairing `"FM"`. All its scenes are OARE any/any, so the dremora now gets slot 0. Every beat then matches its text:
  - kneel: the player squats.
  - bend, command, carry, again: she is behind / carrying, with the strap-on.
  - after: she bites, the player is drained.
- **retake (MF) had the same latent bug**: Faralda was in slot 1, so the player would be behind her. Fixes:
  - Pairing `"FM"`.
  - Removed the `OStim2PStandingApartMF` fallbacks, because a sexed MF scene forces the M slot first.
  - `called` / `marked-end` / `dismissed` now use `OARE_Standing`.
  - `kneel` / `kneel-2`: no installed any/any scene has slot 1 licking slot 0. Both now use `OARE_MaleStandingFemaleSquatting` (Faralda standing, the player squatting at her), and I rewrote the first narrator line of each (standing face-grind).
- Checked and fine as they are:
  - she-lead, she-overtime(-word), he-*, contract: their scenes are sexed MF or male/any, so the natural seat matches the text.
  - retake-ff and destruction-hard-ff: FF, seated by `positions`.

Possible DLL follow-up: Arrange could rank `dominant` / `positions` above the pairing's written order when the start scene is any/any. Then "MF" would work, and the docs' "pairing order doesn't matter" would hold.

## Polish (DECISIONS 39-40)
- destruction-hard-ff `d-ride`: now `MNBVKneelingLyingLeanScissoring3` (both on their backs, scissoring). The obedient route keeps `AnubsLesbiandomination-4`. I rewrote 2 lines to fit.
- retake and retake-ff, `q1-right` / `q1-wrong`: one line where the six-inch chip bites (a notch in the stripe / welt).
- after-class and after-class-ff:
  - `margin` choices set `osvg.col.colette.note`: 1 = read aloud, 2 = tease. They set it on every run, so a replay is never stale.
  - `goodnight` has the essay line (==1) and a new Tuesday-lecture line (==2).

## Camera inside the wall in Colette's room (B6): suggestion, not applied
The restoration story sets no marker or position (`furniture: false`), so OStim plays wherever the player stands.

The start's `where.places` lists `Skyrim.esm|01EB74` (WinterholdCollegeDormitoryLocation, which includes the Hall of Countenance and her quarters) and `01EB7A` (Hall of the Elements).

Fix: drop `01EB74` from the `restoration` start in quests.json, so it only fires in the Hall of the Elements. This is a quest change, so the ESP has to be re-exported.
