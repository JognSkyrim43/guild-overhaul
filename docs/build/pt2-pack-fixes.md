# Playtest-2 pack fixes (Guild College)

Date: 2026-12-05. Pack: `out/studio/guild-college` (public clone). Backup first: `backups/20261205-college-pre-pt2-fixes/`
(all pack JSON). `node tools/check-scripts.js out/studio/guild-college`: OK, 0 errors (124 warnings, 2 new: the
order-come "big step" in the two she-overtime stories, accepted).

## Status: NOT exported, NOT installed

`ostimvn list_quests` still showed the restoration start at **15:00-20:00**, while `quests.json` on disk has
`"hour": [13,15]` (07:28). Per the instructions I stopped: no Studio export, no `export_esp`, no copy into
`Guild College (Claude)`. The MCP (it runs in the Studio page, served by `tools/ui-serve.py 8850`) seems to hold a
cached copy of quests.json. Reload the Studio page (or restart ui-serve), re-check `list_quests`, then run:
1. POST `/api/studio/export` `{"dir":"out/studio/guild-college","name":"guild-college"}`
2. ostimvn `export_esp {"pack":"guild-college"}`
3. copy `out/studio-mods/guild-college/{OStimVN,SEQ,SKSE}` and `OSVGuildCollege.esp` over `Guild College (Claude)`
   (SkyrimSE closed). Last time the export didn't refresh SKSE/sequences: copy those from the pack source first.

`would_play` also failed with a tool bug (`W.requirementsPass is not a function`), so the walks below are by reading.

## 1. Restoration setting (osvg-col-restoration, -ff)
- `briefing`: "Practice hour in the Hall of the Elements. Colette tilts your chin up with one finger. On the practice
  table beside her: a quill, a fresh page, a pot of healing salve. A training mat lies unrolled on the stone."
- "rug" -> "mat" in every line (prepare-touch, count, release, FF coda / broke lines). No other room words left.

## 2. Vow difficulty
Data: under `allow`, 75 -> climax at 15.4 s, so about 1.6 excitement/s; the sequence is about 23.4 s (+38).
- `test` (Count her strokes): excitement 56 -> about 94 at the end. Hard but holds.
- new `test-eyes` (Hold her eyes, `u-eyes` goes there): 60 -> about 98. The risky technique, a near coin flip.
  Same content as `test` (grade 2, onClimax -> broke, the sequence, next count).
- `assisted-test`: 40 (was 55) -> about 78. Clearly easier.
- onClimax player -> broke kept on all three. The rate depends on the user's OStim excitement settings, so the
  next playtest should time the unassisted count route once.

## 3. settle
OARE_StandingEmbraceCute has no OStim path from the lying spooning scene (only from OARE_StandingHolding), and
Colette stayed lying. `settle` is now OARE_LapPillowHeadStroke (player's head in her lap, she strokes it; path
SpooningCuddling1 -> SpooningIdle -> Sitting -> LapPillow), fallback OARE_SpooningIdle. New first line: "She sits
up, pulls your head into her lap and strokes your hair until your breathing slows." The dress line now starts "When
you can sit up she helps you dress".
- Same risk, not changed: `notes` (after the lying `afterglow`) and `coda-end` (after missionary) also jump to
  OARE_StandingEmbraceCute. Check them in the next playtest.

## 4. Conjuration overtime
- she-overtime and she-overtime-word (MF, female dremora, male player): the Anubs femdom scenes are tagged with
  the man in slot 0 (dominant by default), so `dominant: ["dremora"]` could never fit ("0 of 2 actors..."). Removed
  `dominant`; the femdom is in the animations themselves. Pairing and positions unchanged.
- The tester saw both standing in AnubsSwordCg-1 (its file says lyingback, so the tag is unreliable). The text now
  matches standing:
  - refuse: "Stand still." / "Your body obeys before you decide anything. Your feet won't lift from the boards..."
  - order-come: scene OStim2PStandingApartHandjobMF (player bottom undressed), "She yanks your trousers open...",
    "spurting onto the boards between her feet". This also gives the `climax now` a real sex scene.
  - order-slow: "She opens your trousers and drags one fingernail..."
  - refuse2: scene AnubsSwordCg-1 again (fallback OStim2PStandingApartMF), "A little mage who can't even take a
    step back, mouth hanging open."
  - watch / watch-dare: "Sit. Watch." plus "Your knees give and you sit down hard on the boards." (AnubsSwordCg-2
    has him sitting).
- he-overtime and he-overtime-word (male dremora in slot 0, dominant): the roles fit the scenes and the opening
  text (both kneeling, her wrists bound) matches AnubsTiedGentle-1/-2. No change. Leftover warning: order-come's
  `climax now` is on a non-sex scene (the fingering is only in the text).
- FF: there are no FF overtime stories (the overtime starts are "a man and a woman" only). Nothing to fix.

## Next playtest
- Restoration via the natural schedule (13-15 h) once the ESP is re-exported; the briefing in the Hall.
- Vow count route unassisted: does it hold to the end? Eyes route: close call?
- settle: lap pillow plays (and notes / coda-end positions).
- she-overtime: no dom/sub log line; refuse/refuse2 standing, watch sitting.
