# Playtest 8: Drevis double climax count, Aela's torch (helper f3d77e5)

Date: 2026-12-05, 11:43-12:10. Windowed, one game process (the first game_start timed out in the handshake; nothing
was left running, the second start worked).
- Backup first: `backups/20261205-1143-pt8` (profiles + ModOrganizer.ini).
- SkyrimNet off through playtest-mode (`backups/20261205-114307-playtest-mode`). After the run `playtest-mode status`
  = OFF, `globalAIEnabled: true` (the skyrim-use host had already turned it back; my `off` said "already OFF").
- Installed `GO_HelperScript.psc` in `mods/Guild Overhaul (Claude)/Scripts/Source` is identical to
  `projects/guild-overhaul/src/papyrus` (the `UnequipItem(lightItem, true, true)` build); pex 11:41.
- OStim MCM and other mods' settings not changed. OStimNet's Configure Scene never appeared (`ostimnet:ignore`).
- SkyrimNet "older save" box: Keep History (1x). "Jev Decision Request Failed / Global AI disabled" came up 2x (shot
  00); closed with Ignore by real keys (SetForegroundWindow + keybd_event Right, Enter). The first one held up
  Papyrus: the double was summoned only after it was closed (40 s gap after GO_Control 330).
- Profile files after exit: plugins.txt, loadorder.txt, modlist.txt and ModOrganizer.ini identical to the backup
  (`diff -rq` clean). MO2 did not reorder `True Light.esp` this time; nothing restored.
- No saves made, no new .ess anywhere. All stages, globals, the hour and the torch equip were console-only, unsaved.
- Evidence: `playtest-8-shots/`, log copy `playtest-8-OStimVN.log`, OStim orgasm events (from `3DCumFX.log`) in
  `playtest-8-shots/orgasm-events.txt`.

## Results

| # | Check | Result |
|---|-------|--------|
| 1 | Drevis double group climax: one each, all within `both-c`; double removed after | **PASS** (1 / 1 / 1) |
| 2a | Aela's torch stays stowed during the creek wait | **FAIL** (back in her hand, lit, after nightfall) |
| 2b | Torch stays stowed during Caught | **FAIL** (stowed 6x, in her hand at every check) |
| 2c | Torch restored after the story | not reached (her hand was never free; she still has it, count 1) |

### 1. Drevis double (female save `nspdev_female`)
- Setup as pt7: `setstage OSVGuildCollege_Practicals 40`, 11:00, `coc WinterholdCollegeArcanaeum`. Drevis greeting
  "Of course I can.", then "Teach me to vanish properly." -> osvg-col-f-drevis, OStimChair2PSittingStandingMF.
- Route: Muffle me too, fingers ... urag, lap: Let it drop, double: Grab the double -> handoff, end. GO_Control 330,
  Papyrus `summoned Drevis (double) (FF000A25)`, `osvg-col-f-drevis-double` in AnubsAfFmmThrone-2, 3 actors.
- `both` (12:02:58.669): excitement double 60, Drevis 60, Prisoner 95; stall all three. No orgasm during the 20 s on
  `both` (A01).
- Climax:

| time | event |
|---|---|
| 12:03:19.408 | `both-c`: permit Drevis (double), permit Drevis Neloren, climax Prisoner |
| 12:03:21.027 | orgasm Prisoner |
| 12:03:21.027 | orgasm Drevis Neloren |
| 12:03:22.269 | orgasm Drevis (double) |
| 12:03:57.413 | `fade` (tt_fmm_chair_regular_anubs) |

- Counters 1 / 1 / 1 (A02), still 1 / 1 / 1 30 s later (A03); no second orgasm through `fade` and the end (3
  events in total). All three land 1.6-2.9 s into `both-c`. PASS.
- Double: `removed Drevis (double)` after the end, `GetDisabled` FF000A25 = 1. PASS.

### 2. Aela's torch (male save `nspdev_ostimvn_cinecam`)
- Setup as pt7: `stopquest C00GiantAttack`, `setstage C00 30`, `setstage OSVGuildCompanions_Prey 5`, 19:00,
  `player.moveto 0001A697` (Jorrvaskr).
- Aela had 1 torch (0001D4EC) in her inventory, bow in her left hand (type 7). Before the deal I equipped the torch
  by console (`equipitem 0001D4EC`, left = 11) so the hunt-start stow and the wait are both exercised.
- deal-water: Papyrus `Aela hunt: stowed light [Light < (0001D4EC)>]`, then `moved to marker 1`. Left hand right
  after = 0.
- Creek (`player.moveto FE48482E`, player 4 units from the marker, Aela 138, `GO_CmpAtCreek` = 1):
  - 19:15-19:25: bow in her left hand (7), torch in inventory (1). Dusk, so this proves little (B01).
  - `set GameHour to 21`; about 40 s later her left hand = 11 and the torch is lit in her hand (B02). The wait
    re-equipped it. **FAIL**.
- Caught ("Well? Here I am."): route creek, tell-water, stood, kneel, kneel2, bank: Beg, water: Ask her to let you
  come, answer, fin-yes, fin-yes-c, fin-yes-c2, dress.
  - No stow on the `creek` beat (its OSV_Beat came before the helper saw her in the thread?); the first Caught stow
    is on `tell-water` (12:07:47). Then 5 more: 6 `stowed light` lines in all, one per beat.
  - Left hand = 11 at every check: creek (B03), tell-water (sparks, B04), kneel (lit torch at her side, B05),
    water (torch between the bodies, B06), fin-yes-c2 (B07). **FAIL**, same as pt7.
- Climaxes for the record: Aela 12:08:34.650 (`fin-yes-c`), Prisoner 12:08:35.070 (right after `fin-yes-c2`
  began): 1 / 1.
- End: `command 300`, `moved to marker 2`, Aela `getdistance 000A3ECF` = 0, left hand = 11 (holding the torch at
  Jorrvaskr), count 1. No `restored light` line, because her hand was never free, so the restore path is still
  untested. The torch is not lost.

#### Cause and fix idea
`UnequipItem(light, abPreventEquip=true, abSilent=true)` does not stop an NPC re-equipping a torch at night: the
engine's light-at-night behaviour equips any torch in her inventory anyway (she did within seconds of each stow, and
within ~40 s of nightfall at the creek). The flag only blocks the normal "best gear" re-equip.
Fix: take the torch out of her inventory for the hunt. In StowAelaHuntLight, `aela.RemoveItem(light,
aela.GetItemCount(light), true, <helper holding container>)` (all torches: LIGH type 31 in her inventory, not just
the equipped one), and in RestoreAelaHuntLight move them back (`holding.RemoveItem(light, n, true, aela)`), then
EquipItem if her hand is free. Keep the on-load stale-state restore. Retest at 21:00 at the creek and in Caught.

## New bugs, ranked
1. **MEDIUM: Aela's torch (pt7 bug 2) is not fixed by abPreventEquip.** See above; move the torch to a holding
   container instead.
2. **Test-only:** the Jev "Global AI disabled" window paused Papyrus until it was closed (the double appeared 40 s
   late). game_start timed out once in the handshake.

## Untested
- Torch restore after the story (her hand was never free) and the call-off restore.
- Everything on the pt7 untested list stays open.
