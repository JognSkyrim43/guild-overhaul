# Playtest 2: College slice (changes since playtest 1)

Date: 2026-12-05. Windowed. SkyrimNet off through playtest-mode (status OFF again after the run). Saves loaded:
`nspdev_ostimvn_cinecam` (male Nord, Riverwood), several loads in one game process. No new saves were made.
OStim settings were not changed. Backup taken first: `backups/20261205-0704-pt2`.
Evidence: screenshots in `playtest-2-shots/`, OStimVN log copy in `playtest-2-OStimVN.log`.

## Results per check

| # | Check | Result |
|---|-------|--------|
| 1 | B1 climax guard | PASS (gate `taken` route not run itself) |
| 2 | B2 vow sequence | PASS |
| 3 | B3 invisibility 350/360 | PASS for ability on/off; NPC detection INCONCLUSIVE |
| 4 | Summon shader, no 3D error | PASS |
| 5 | B4 dremora topics, onEnd, dismiss | PASS (female dremora); male dremora: look only |
| 6 | B5 she-taken roles | PASS (partial visual evidence) |
| 7 | Restoration start only in 01EB7A, camera | PASS when Colette is there, but see bug 3: she is never there at those hours |

### 1. B1 climax guard
- Log at startup: `climax guard: enabled for OStim 7.5.2a`.
- A natural climax under `allow` kept the scene going.
- Forced "now" climaxes did not end the scene; it was still running 16 to 20 s after each one:
  - restoration broke-penalty, 07:11:56
  - a-release, 07:13:34
  - conj peak, 07:18:50 and 07:22:14
- The story END stops the scene (`stop requested`, then `scene end`) and onEnd is applied.
- The End key (numpad `.`, after LAlt releases the cursor) ended the scene at 07:24:11: `scene end`, `OSV_ScriptEnd 0`,
  `end effects wait for another try`, and onEnd was not applied. That is correct.
- Gap: the log has no line per story saying the guard is on or off (PR #68 review finding 2 is still open).

### 2. B2 vow
- Assisted run: the sequence ran 23.4 s (07:13:10.565 to 07:13:33.983). Shot 05.
- Unassisted run, excitement 75 with `allow`: the player climaxed naturally at 15.4 s into the sequence. The log shows
  `stop sequence -> OStim2PCowgirlHoldingHipMF`, then the story moved to `broke` with its flags
  (`retake.pending 1`, ...). Shot 03.
- noBack: the Back arrow is disabled on `a-release` (shot 06).
- Stage 40 was reached on both routes (broke-end and settle). Shot 07.

### 3. B3
- `setstage GO_Control 350` with `osvg.arg.fx 1` gives:
  - log lines `command 350` and `invisible ... alpha 0.15`
  - `player.hasspell FE48482D` = 1 and `hasmagiceffect FE48482C` = 1 ("Guild Overhaul Invisibility")
- `setstage GO_Control 360` gives the log line `visible`, and hasspell and hasmagiceffect are both 0 again.
- Detection is inconclusive. `getdetected` on Faendal gave noisy values (-8 / 194 / 1 / -2 / -7). `getlos` said he
  can't see the player both with and without the ability. This needs a real stealth test with an NPC facing the player.

### 4. Summon shader
- Female 330 summon: no 3D error in Papyrus.
- Male 330 summon: the blue shader visibly plays (shot 14) and there is no error.

### 5. B4
- `osvg.col.conj.dawn 1`: only "The terms are signed. Let us begin." is offered. It started `term-she` (obey 0).
  onEnd set stage 30, GO_Control 340 and `osvg.do 120`. Shot 09.
- `osvg.col.conj.dawn 0`: only "Let us begin." is offered. It ran `noterm-she`, then she-taken by the hook ending,
  then stage 20 and the overtime flag. Shot 16.
- At stage 20, "Enough. I dismiss you." is shown and starts `osvg-col-conj-she-overtime`. Run to the end
  (`face` choose bite, `float` choose after, `notes`): onEnd set `osvg.do 120`, overtime 0, stage 30 and GO_Control 340.
- Male dremora (000 82B, GO_DremoraM): he looks right, a male face with red paint (shot 15).
- The `he` topics are not offered to a male player. That is by design: the pairing is MF with the dremora male, so
  the player must be female. The `he` beats are therefore untested.

### 6. B5 she-taken roles
- `kneel`: the dremora stands and the player is low (shot 10).
- `strap`: low squatting POV (shot 11).
- `bend`: tfc shows the dremora standing behind (shots 12 and 13).
- The roles match the text.
- The strap-on is equipped only at `bend`, but the `strap` text already describes it.

### 7. Restoration
- With Colette moved into WinterholdCollegeHallOfTheElements by console, "May I try the Restoration practical?" is
  offered and the start plays.
- The camera is not inside a wall (shot 01).

## New bugs (ranked)

1. **High: GO helper runs each queued command 3 times.**
   - Repro: finish any conjuration story whose onEnd sets GO_Control 340 + `osvg.do 120` (term-she or overtime-she).
   - Papyrus shows `command 120` / `command 340` three times about 1.2 s apart, then `command 130` three times, and
     `Cannot call Delete() on a None object` (DismissSummon line 1090 < RunCommand 740 < DrainCommands 612 <
     OnUpdate 459).
   - GO_ColCredits went up by 3 per exam (3 after term-she, 6 after the overtime run). GO_ColExamNights was also 3
     after one exam.
   - Reproduced twice in the same session.
   - Suspected cause: `DrainCommands` is not reentrant. `RunCommand` has latent calls (Wait / shader / SetAlpha), and
     each `RegisterForSingleUpdate` (from QueueCommand, OnOSVScriptEnd, OnOStimThreadEnd) starts another OnUpdate.
     That OnUpdate drains again from index 0 before `cmdCount = 0` is reached.
   - Fix: copy the queue and set `cmdCount = 0` before the loop, or add a busy flag that makes OnUpdate re-register
     and return. Also guard DismissSummon against None.
   - It may be worse after many loads in one process, but it reproduced on the second run too.
2. **High: the player body isn't rendered in undressed sex beats.**
   - The shadow is still cast and the TNG genitals stay visible. The player shows normally in dressed beats.
   - Seen in first and third person, after more than one load (shots 02, 08, 16).
   - Shot 02 (vow, 07:11) came after the 350/360 commands (07:08), so the Invisibility effect is the prime suspect (see body-render-investigation.md).
   - Playtest 1 shots showed the shirtless player.
   - Cause unknown. Suspects: the body mesh or skin texture swap on undress, the PR #68 build, or OBody.
   - Next step: compare against the playtest-1 build on a fresh load.
3. **High: the Restoration start can't be reached naturally.**
   - The start's hours are 15 to 20. Colette's packages (Skyrim.esm 01C19A, winner AnukethNPCsReplacerAIO.esp) are:
     - practice 13:00 to 15:00
     - Arcanaeum 07:00 to 12:00
     - sleep 20:00 to 06:00
     - otherwise her quarters (Hall of Countenance)
   - So she is never in the Hall of the Elements while the start is open.
   - Fix: hours [13,15], or allow her quarters. The briefing also says "her desk", which isn't in the Hall.
   - Also, she has a vanilla blocking greeting the first time she is talked to.
4. **Medium: the unassisted vow is almost unwinnable.**
   - With excitement 75 under `allow`, the natural climax came at 15.4 s of the 23 s sequence.
   - If failing is not meant to be the default, lower the start excitement or slow the sequence.
5. **Low:**
   - `settle` (OARE_StandingEmbraceCute) showed Colette lying on the floor.
   - The dremora's nude skin has grey patches.
   - The follower (Lydia) stands inside scenes.
   - The overtime script logs `0 of 2 actors sit in a slot that matches their dom / sub`, and the refuse2 text says
     "on his back" while both stand. This may be a B5-style role issue in overtime (MF).
   - `OSVCall flag` prints "Syntax Error. Reference not allowed" but still sets the flag. This is cosmetic, console
     only.

## Untested
- The gate `taken` route itself. Beats with the same climax-guard behaviour passed.
- All `he` stories (overtime-he, term-he, noterm-he) need a female player save. Same for the male dremora's beats.
- B3: whether NPCs really fail to detect the player.
- FF versions; invisibility on actor -2 (non-player).
- Restoration reached through the natural schedule (blocked by bug 3).
