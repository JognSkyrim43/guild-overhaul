# Practicals (guild-college) — critique 3 (verification)

Scope: only MF1–MF6 from critique 2 and the beats revision 3 touched. Tools: `read_story` (retake, restoration,
destruction, destruction-hard, after-class; MF + FF), `scene_info` (OARE_Standing, OARE_StandingRearSex, OARE_Sitting,
NibblesCowgirlfemdom-3, OStim2PCowgirlHoldingBodyMF, OStim2PCowgirlMF, MNBVKneelingLyingLeanScissoring2Kiss / -3,
BillyyLesdilpile-4), `list_quests`, `check`, `would_play`.

**Verdict: PASS.** All six must-fixes are done. No new must-fix bugs turned up in the touched beats.

## MF status

| MF | Status | Evidence |
|---|---|---|
| MF1 desk/ledger | Fixed | No body touches a desk on any OARE bent-over beat (retake `summons` `bend` `q1-wrong` `strap` `strap-marked` `q2-right` `two-wrong` `answered-finish` `answered-marked`; destruction MF `ice-release`; FF `lightning` `rushed` `spark-release`). The ledger is now only a prop on her desk. |
| MF2 hard start place | Fixed | `destruction-hard` start: `Skyrim.esm|01EB74` only, indoors, 20:00–23:00. |
| MF3 dead retake promise | Fixed | `dismissed` sets pending 1, dawns 0, result 0. Line: "Come back in four days". The `retake-dawn` (dawns <4) → `retake` (dawns ≥4, stage 40–59) and `retake-late` (≥60) path is intact. Walked F: q1-wrong → two-wrong → dismissed, flags as expected. |
| MF4 Q1 spoils Q2 | Fixed | `q1-wrong`: "Stamina. Frost takes stamina. That's one. Count it." |
| MF5 count after climax | Fixed | restoration `test → count (hold) → release (now)` and `assisted-test → count-assisted (hold) → release-assisted (now)` in MF and FF. Also retake `answered → answered-finish` and hard `heard → heard-finish` (MF and FF). The count lines sit on the hold beat and "Two. Three. Go on" sits on the now beat, so the order is hold → count → release. The count and release beats have noBack. |
| MF6 pose slips | Fixed | Hard MF `heard-finish`: "her hands pinning your wrists" matches Nibbles-3 (holdingarm, slot 1 = Faralda). after-class `sit`: "the rug across from her", and `tease`: "forehead on her knees. Then she leans across…" match OARE_Sitting (facing each other with a gap). |

## Touched beats: role and order checks

- retake (faralda slot 0, player slot 1): OARE_StandingRearSex slot 0 penetrates slot 1, who bends over. The lines match in MF (pegging) and FF.
- restoration MF `count` / `release` on CowgirlHoldingBody (her hands flat on his body): "both hands flat on your chest" ✓. FF `count` / `release` on LeanScissoring3 (slot 0 = Colette, holdingleg): "holds your legs" ✓. The assisted beats on Scissoring2Kiss and CowgirlMF are neutral ✓.
- Hard FF `heard` / `heard-finish` on Lesdilpile-4 (slot 1 = Faralda: 69 and anal toy): "drag your mouth off her", "the toy fills your ass" ✓.
- Destruction MF `ice-release` and FF `lightning` (player in slot 0, behind) ✓.
- Hours vs text: Faralda's starts are 20–23 (fits "until morning"), restoration 15–20, soft-night 19–23 ✓.
- noBack is on all graded endings and on the count/release beats. `heard` / `heard-finish` have none, and that's harmless because those beats set no grade (the grade is set on `excellent`, which has noBack).

## check / would_play

- `check`: 0 errors, 46 warnings (OARE fallbacks, ends-on-climax, choice-before-sex, big steps, all known). `list_quests` check: 0 / 0.
- `would_play` all play: restoration M "I'm fine" (→ count → release → held), M "Heal me" + climax, F "Heal me"; retake M right route (→ answered-finish), F two-wrong → dismissed; hard M and F "Let him hear you" (→ heard-finish → excellent); destruction M frost / own pace, F lightning / rushed; after-class F tease.

## Remaining (SHOULD, not blocking)

1. retake `answered-finish` "You'll wipe my ledger before you go" and `answered-marked` "Wipe the ledger." The player now comes on the floor, so this reads as a leftover from the desk version (it can only work as an idiom for a clean record). Suggest *"You'll wipe my floor before you go."* and *"Wipe the floor."*
2. retake `q2-right` "your hands stay flat" now sits next to "hands on your knees". Suggest *"your hands stay on your knees"*.
3. retake `answered-marked`: `climax now` on OARE_StandingSpankIdle fires after the sex stops (check warning; this predates rev 3). The text ("She pulls out the moment you start to come") covers it, so it's acceptable as a ruined finish.
4. Still open from critique 2: SHOULD 5 (specialty lines) and SHOULD 10 (missed-bridge nod).
