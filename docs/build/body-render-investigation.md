# Playtest 2, bug 2: the undressed player's body isn't rendered

Read-only investigation, 2026-12-05. No game run, no instance changes.

Symptom: in undressed OStim beats the male player's body is invisible. His shadow is still cast and the TNG genitals
still show. Shots 02, 08, 12, 16 in `playtest-2-shots/`. Playtest 1 showed the shirtless player normally (pt1 shots
04 and 17; 17 was taken after the pt1 alpha-only 350/360).

## The key fact: the timeline in playtest-2.md is wrong

playtest-2.md says shot 02 was taken "before any 350 command ran". The logs show the opposite:

| time | event (source) |
|---|---|
| 07:06:49 | load `nspdev_ostimvn_cinecam` (Papyrus.0.log). This is the only load before the vow. |
| 07:08:05 | `[GO_Helper] command 350`, `invisible [Actor <(00000014)>] alpha 0.15`, with `osvg.arg.fx 1`, so `GO_InvisSpell` (Invisibility-archetype ability) was added |
| 07:08:38 | `command 360`, `visible`: RemoveSpell + SetAlpha(1.0) |
| 07:10:50 | first undress in the session: `clothes: undress Prisoner slots 01C80000` (OStimVN log) |
| 07:11:01 | vow sequence, shot 02: the body is already missing |
| 07:14:48 to 07:20:31 | five more loads of the same save, all in the same game process. The body is still missing in shots 12 and 16. |

- The save file hasn't changed since 2026-12-03 13:05, and no saves were made. So the state doesn't come from the save.
  It lives in the running process: the player's 3D or a shared, cached body mesh/material survives a load.
- In playtest 1 the plugin was stale, so the fx ability never ran. Only SetAlpha ran, and the body was fine afterwards.
- Every undressed beat in playtest 2 came **after** the first-ever use of the real Invisibility effect on the player.

## Ranked suspects

### 1. Most likely: the Invisibility-archetype ability (GO_InvisSpell / GO_InvisEffect) leaves the naked-body geometry invisible

Evidence:
- Timing (table above). This is the only new runtime action on the player between the playtests, and it happened
  before the first broken frame.
- The pattern fits an engine invisibility leftover:
  - The geometry that was attached when the effect ran is fine. Armour showed normally afterwards ("normal when dressed").
  - Geometry attached later stays invisible: the naked body, the race skin `SkinNaked` 000D64 (NordRace winner
    `USMP - Aetherius patch.esp`; no new plugin touches it).
  - TNG genitals are a separate addon with their own fresh geometry, so they render.
  - Shadows from alpha/refraction-flagged geometry are still drawn by the shadow pass.
- It survives a load in the same process. A load reuses the PlayerCharacter and the cached models. A fresh process
  has never been tested.

The records (houseCARL, winner = GuildOverhaul.esp; 0 overrides):
- `GO_InvisEffect` FE48482C: archetype Invisibility, ConstantEffect/Self, `HideInUI, NoRecast`. It has no hit shader,
  no enchant shader, no art and no keywords.
- **`Archetype.ActorValue = None`.** The CK sets `Invisibility` for this archetype in vanilla effects. This is
  unusual, and it may change how the engine removes the effect.
- `GO_InvisSpell` FE48482D: Ability with one effect, magnitude 0. Nothing auto-applies it: no quest alias, SPID or
  race uses it. The only path is `SetInvisible(..., withEffect=true)` from 350 with `osvg.arg.fx 1`.

The helper (`projects/guild-overhaul/src/papyrus/GO_HelperScript.psc` 826-870):
- 350 calls `SetAlpha(a, true)` and then `AddSpell`.
- 360, a load (`OnGameLoad` → `RestoreAllInvisible`) and the thread end all call `SetAlpha(1.0, true)` and
  `RemoveSpell`.
- Nothing refreshes the 3D afterwards. There is no `QueueNiNodeUpdate`.
- SetAlpha does persist on the actor, but every load resets it to 1.0, and pt1 proves alpha-only is harmless. So
  SetAlpha on its own is not the cause.

### 2. Unlikely: the interaction of SetAlpha with the effect

The 350 call fades the actor (SetAlpha 0.15, fade) and adds the Invisibility effect in the same frame. 360 removes
both in the same frame. A race between the fade restore and the effect's own alpha restore could leave a stale value
on detached geometry. This is a variant of suspect 1, and the A/B steps below separate the two.

### 3. Very unlikely: the PR #68 DLL (climax guard)

`git diff d7a3ca5..77559e1` touches only Climax.cpp/.h, Scene.cpp, Dispatcher.cpp, OSV.h, docs, tests and director.js.
- The patch replaces two 17-byte `mov [thread+0x124], 4000` stop-timer writes in OStim.dll with a jump stub.
- Nothing in it touches equipment, 3D, shaders or alpha.
- The VN undress path (`clothes: undress ... slots`) is the same as in pt1.

### 4. Very unlikely: OSVGuildCollege.esp, other GuildOverhaul.esp records, or the body chain

- The two plugins hold only GLOB, DIAL/INFO/DLBR/DLVW, QUST, FLST, FACT, 2 NPC_ (dremoras), 3 MGEF and 1 SPEL.
  There is no ARMO, ARMA, RACE or TXST.
- The profile diff between the backups made before pt1 and before pt2 adds only `Guild College (Claude)`. The
  Ja-Kha'jay plugins were already off at 04:23, before pt1.
- OBody, OStim and EngineFixes logs: nothing about the player. The OBody MCM bind error was also present in pt1
  (Papyrus.1.log).

## Minimal A/B checklist for the next playtest

Windowed, `nspdev_ostimvn_cinecam`. Use `player.unequipall` as the undress test (no OStim needed). After each step,
look in third person (F) and check that the body is there or missing. **Restart the game process** where it says so.
A plain load is not enough.

1. **Baseline**, in a fresh process, with no 350:
   - Load the save, then run `player.unequipall`.
   - Expected: the body is visible. This rules out PR #68 and the load order.
   - Reload the save to dress again.
2. **Alpha only**, in the same process:
   - Run `OSVCall flag osvg.arg.fx 0`, `setstage GO_Control 350`, wait 2 s, `setstage GO_Control 360`, then
     `player.unequipall`.
   - Expected: the body is visible, as in pt1.
3. **The effect alone**, in a fresh process:
   - Load, then run `player.addspell FE48482D`, wait 2 s, `player.removespell FE48482D`, then `player.unequipall`.
   - If the body is missing, suspect 1 is confirmed.
   - Also note `player.hasmagiceffect FE48482C` (expect 0) and `player.getav invisibility`.
4. **Vanilla control**, in a fresh process:
   - Run the same as step 3 with a vanilla Invisibility effect (find its id with `help invisibility 4`; the
     spell is probably 00027EB6), then `player.unequipall`.
   - If it reproduces too, this is an engine bug with any Invisibility effect. If it doesn't, the cause is our MGEF.
     The most likely difference is `ActorValue = None`.
5. **Scope**, right after a reproduction:
   - Run `prid` on a male NPC (for example Alvor) and `unequipall`.
   - If his body is invisible too, the shared cached SkinNaked material is affected for everyone, not only the
     player's 3D.
6. **Recovery**, after a reproduction. Try these one at a time and note the first that brings the body back:
   - `player.setav invisibility 0` (then `player.forceav invisibility 0`)
   - equip and unequip a cuirass
   - `player.setactoralpha 1` / `player.saa 1` (if the console has it)
   - `player.setrace NordRace` (rebuilds the 3D; it may reset the face, so use a throwaway session)
   - a plain load
   - restarting the game (expected to fix it)
7. Finally, step 3 again with the undress **while** the ability is on (`addspell`, then `unequipall`, then
   `removespell`). This tells whether only geometry attached after the removal is affected.

## Fix options (pick after the A/B)

- Set `GO_InvisEffect` Archetype.ActorValue to `Invisibility` (as vanilla does), rebuild, and repeat step 3.
- In `SetInvisible(off)`, call `a.QueueNiNodeUpdate()` (SKSE) after `RemoveSpell`, so the body 3D is rebuilt.
- If the engine bug holds even for vanilla, drop the real effect for actors who will undress, and make `fx` stealth
  another way (for example a detection perk or `SetNotShowOnStealthMeter` plus AI tricks). Keep alpha-only, which
  works.
- Correct playtest-2.md bug 2: shot 02 came **after** 350/360 (07:08 vs 07:11).
