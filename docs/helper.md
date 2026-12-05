# Guild Overhaul helper: technical reference

The Papyrus helper and the helper plugin of the guild overhaul, built on OStim VN. College of Winterhold first.

This part is the **technical scaffold**: a Papyrus helper and a light plugin that OStim VN stories drive. The stories,
quests and their own plugin come from the OStim VN Studio / MCP in a separate pack and plugin.

Design: `docs/design/DESIGN-v2.md` (sections 2, 3.1, 3.5-3.7, 4.1, 4.2) and
`docs/design/COLLEGE-TECH.md`. The story packs are in `packs/`.

## Names: design vs. here

The design docs say `OSVG_*` and `osvg.*`. Everything here uses the `GO_` prefix (Guild Overhaul):

| design | here |
|---|---|
| quest `OSVG_Helper` | quests `GO_Helper` (the script and its state) + `GO_Control` (the stage commands) |
| `OSVGuilds.esp`, `OSVG_Helper.esp` | `GuildOverhaul.esp` (this helper). The story pack's exported plugin stays separate |
| flags `osvg.*` | the same: **flags keep the `osvg.*` namespace** (they are OStim VN's, shared with the story packs); only Papyrus, quest and global names use `GO_` |
| `OSVG_ColCredits`, `OSVG_Difficulty`, `OSVG_Rand` | `GO_ColCredits`, `GO_Difficulty`, `GO_Rand` |
| `OSVG_PayAmount`, `OSVG_ItemId` | `GO_ArgGold`, `GO_ArgIndex` |
| `OSVG_RaceSeconds`, `OSVG_RaceMult` | `GO_RaceSeconds`, `GO_RaceMult` |

## Layout

```
src/papyrus/GO_HelperScript.psc       the helper (on GO_Helper): race tracking, exams, rewards, commands, mail queue
src/papyrus/GO_ControlScript.psc      stage fragments on GO_Control: each queues one command on the helper
src/papyrus/GO_PlayerAliasScript.psc  GO_Helper's player alias: registers the events again after a load
plugin/records.json                   the records of GuildOverhaul.esp, as houseCARL housecarl_create specs
plugin/invis.json                     GO_InvisEffect + GO_InvisSpell (also at the end of records.json)
plugin/control.json                   GO_Control alone (re-created with into=, same form id)
plugin/GuildOverhaul.esp              the built plugin (copy of the one in the mod folder)
build-stubs/                          compile-only stubs for OStim NG's own imports (SkyUI widget, NiOverride)
tools/build.ps1                       compile with PapyrusCompiler.exe and deploy to the mod folder
```

MO2: one mod folder (`modName` in `local.config.json`, default `Guild Overhaul`) with the plugin, `Scripts\*.pex`
and `Scripts\Source\*.psc`.

## Build

- Paths: copy `local.config.example.json` to `local.config.json` (git-ignored) and fill in the game folder, the MO2
  mods folder, OStim VN's `dll\papyrus` and OStim NG's `data\Scripts\Source`.
- Scripts: `powershell -ExecutionPolicy Bypass -File tools\build.ps1` (or houseCARL `housecarl_compile_script` with
  `import_set=guild-overhaul`). Import order matters: OStim VN's `dll\papyrus\stubs` must **not** be on the path (its
  `OActor` / `StringUtil` stubs hide functions the helper uses).
- Plugin: houseCARL. Create records with `housecarl_create` and `into="GuildOverhaul.esp"`; a spec whose editorid exists
  is re-created at the same form id. Never `in_place=`. Then copy the plugin to `plugin/` and run `housecarl_check`
  with `plugins=["GuildOverhaul.esp"]`, `findings=["errors","scripts"]` (expected: 0 errors; `LastPartner` and
  `LastSummon` unbound on purpose, they are set at runtime).
- OBody NG source imports come from its installed mod. To compile against RaceMenu's original `NiOverride.psc`,
  extract `scripts/source/NiOverride.psc` from `RaceMenu.bsa` into `build/RaceMenu/` or pass the source folder
  with `-RaceMenuSource`. The existing compile-only stub covers the required signatures on a fresh checkout.
- Deploy and the plugin: `build.ps1` copies `plugin\GuildOverhaul.esp` into the mod folder only when it is newer than
  the mod's copy. If the mod's copy is newer (houseCARL wrote it there), it is copied back into `plugin\` instead and a
  note is printed, so a newer plugin is never overwritten.
- Requires: SKSE, OStim Standalone (OActor / OThread natives), OStim VN (OStimVN.psc natives, API 2 for quest starts).
  No PapyrusUtil or JContainers: the state lives in globals, OStim VN flags and script variables.

## Plugin: GuildOverhaul.esp (ESL, masters Skyrim.esm + Update.esm)

Form ids for stories: `"GuildOverhaul.esp|<6 hex>"`.

| id | editor id | what |
|---|---|---|
| 000828 | `GO_Helper` | quest, start game enabled and Run Once; script `GO_HelperScript`; alias 0 `Player` (forced PlayerRef) with `GO_PlayerAliasScript` |
| 000829 | `GO_Control` | quest, start game enabled, **Allow repeated stages**; fragments `GO_ControlScript.Fragment_<stage>` |
| 000824 | `GO_Items` | form list for stage 110 (empty: fill as quests need letters, notes, evidence) |
| 000825 | `GO_Refs` | form list for stages 300-320: 1 = Aela (`Skyrim.esm\|01A697`), 2 = J'zargo (`Skyrim.esm\|01C1A3`) |
| 000826 | `GO_Markers` | form list for stages 300-330: 1 = creek, 2 = `C00AelaWaitMarker` (`Skyrim.esm\|0A3ECF`) in Jorrvaskr Living Quarters, 3 = Midden |
| 000827 | `GO_SummonBases` | form list for stage 330: 1 = `GO_DremoraF`, 2 = `GO_DremoraM`, 3 = Drevis (`Skyrim.esm\|01C198`), 4 = `GO_FlameAtronach` |
| 00082A | `GO_DremoraF` | ActorBase, female dremora (DremoraRace), level 30, essential + protected, unaggressive, in PlayerFaction (a friend), no packages (stands) |
| 00082B | `GO_DremoraM` | same, male |
| 00082C | `GO_InvisEffect` | MGEF, Invisibility archetype, constant effect, self (stage 350 with `osvg.arg.fx`) |
| 00082D | `GO_InvisSpell` | ability using it; the helper finds it by `Game.GetFormFromFile(0x82D, "GuildOverhaul.esp")`, no property needed |
| 00082E | `GO_CmpCreekMarker` | persistent XMarkerHeading on the White River bank southeast of Whiterun, Tamriel cell (6, -4), XYZ (25962.7, -13376, -4576) |
| 00082F | `GO_CmpAtCreek` | global set to 1 while the wait quest runs and both actors are within 500 units of the creek marker |
| 000830 | `GO_CmpAelaWait` | quest started by the move command, with a forced Aela alias that uses Skyrim's stay-at-current-location package |
| 000831 | `GO_CollegeMiddenMarker` | persistent XMarkerHeading near the courtyard trapdoor in `WinterholdCollegeMidden01` (`Skyrim.esm\|02BCD7`) |
| 000832 | `GO_CollegeMiddenWait` | optional Guest alias filled by the helper after quest start, using the stay-at-current-location package |
| 000833 | `GO_CollegeAtMidden` | 1 during a booked visit while both the player and the guest are within 500 units of the marker |

Stories reference the dremora as `"GuildOverhaul.esp|00082A"` (F) and `"GuildOverhaul.esp|00082B"` (M): they are the actor bases, usable as the actor in a talk/interact start of OStim VN. Stage 330 places the actor at the player with a summon shader (`HowlSummonWolfFXS`); stage 340 plays an unsummon shader, then disables and deletes it (not while it is in an OStim scene). One summon at a time: a new 330 dismisses the old one. Example, summon the female: `onEnd.globals { "GuildOverhaul.esp|000817": 1, "GuildOverhaul.esp|000818": 0 }` and `onEnd.quests { "GuildOverhaul.esp|000829": 330 }`; or flags `osvg.do: 330, osvg.arg.index: 1`.

Globals (all float):

| id | global | default | meaning |
|---|---|---|---|
| 000800 | `GO_ColGradeDestruction` | 0 | best grade in the school: 0 fail, 1 pass, 2 excellent |
| 000801 | `GO_ColGradeRestoration` | 0 | |
| 000802 | `GO_ColGradeConjuration` | 0 | |
| 000803 | `GO_ColGradeAlteration` | 0 | |
| 000804 | `GO_ColGradeIllusion` | 0 | |
| 000805 | `GO_ColGradeEnchanting` | 0 | |
| 000806 | `GO_ColCredits` | 0 | total grade points ("зачётка"); the specialization counts x2 |
| 000807 | `GO_ColExamNights` | 0 | graded exams |
| 000808 | `GO_ColRep` | 0 | College reputation: fail -1, pass +1, excellent +2 |
| 000809 | `GO_ColSpecialization` | 0 | 0 none, else the school number |
| 00080A | `GO_ColEyeHeat` | 0 | Resonance Thesis: heat of the Eye (stories change it with `onEnd.globals`) |
| 00080B | `GO_ColResonance` | 0 | Resonance Thesis: charge (stories) |
| 00080C | `GO_RaceResult` | 0 | last race: 0 none, 1 fail, 2 pass, 3 excellent |
| 00080D | `GO_RaceHow` | 0 | 1 the player came first, 2 the partner came, 3 timeout, 4 the story left the beat |
| 00080E | `GO_RacePeak` | 0 | partner's highest excitement in the last race |
| 00080F | `GO_RacePlayerPeak` | 0 | player's highest excitement in the last race |
| 000810 | `GO_RaceSeconds` | 0 | timeout of race beats (0 = none; flag `osvg.race.seconds` overrides per beat) |
| 000811 | `GO_RaceMult` | 1.0 | excitement multiplier for both actors while racing (flag `osvg.race.mult`, percent, overrides) |
| 000812 | `GO_RaceEdge` | 80 | a pass becomes "excellent" when the player's own peak reached this |
| 000813 | `GO_RaceForceOnTimeout` | 1 | on timeout of a `race`/`window` beat the partner climaxes (`OActor.Climax`), so `onClimax` branches |
| 000814 | `GO_ArgGold` | 0 | stage 100: gold (0 = 100) |
| 000815 | `GO_ArgSchool` | 0 | school number for 120/130/140/500 |
| 000816 | `GO_ArgGrade` | 0 | 1 fail, 2 pass, 3 excellent; 0 = unset |
| 000817 | `GO_ArgIndex` | 0 | 1-based list index (110, 300-330), or the mail id (600/610) |
| 000818 | `GO_ArgMarker` | 0 | 1-based `GO_Markers` index; 0 = next to the player |
| 000819 | `GO_ArgDays` | 0 | mail delay in game days (0 = the next sleep) |
| 00081A | `GO_Rand` | 0 | stage 400 result |
| 00081B | `GO_RandMax` | 2 | stage 400 range 1..max |
| 00081C | `GO_Difficulty` | 2 | 1..3, for story versions (`requires.global`) |
| 00081D | `GO_AutoReward` | 1 | a graded exam pays XP and gold by itself |
| 00081E | `GO_XpPass` | 300 | skill usage for a pass (`Game.AdvanceSkill`) |
| 00081F | `GO_XpExcellent` | 800 | |
| 000820 | `GO_GoldPass` | 50 | |
| 000821 | `GO_GoldExcellent` | 150 | |
| 000822 | `GO_MailPending` | 0 | delayed consequences waiting |
| 000823 | `GO_Debug` | 0 | 1: every helper step as a notification (always in Papyrus.0.log as `[GO_Helper]`) |

Schools: **1 Destruction, 2 Restoration, 3 Conjuration, 4 Alteration, 5 Illusion, 6 Enchanting** (flags use the
lower case name: `osvg.col.grade.destruction`; OStim VN flag names are case sensitive as written here).

## Contract: how a story talks to the helper

OStim VN can't call Papyrus. What its real code offers (checked in `out/public/dll/src`):

- `onEnd` exists only on **quest starts** (`quests.json`). `onEnd.globals` is applied, then `onEnd.quests`; a quest of
  another plugin (this one) gets its stage **after the player and the actor are out of OStim** (`SetTheirStageSoon`,
  up to 15 s, then 1 s more) through Papyrus `Quest.SetStage`.
- `sets` (flags) work in **every** story: on a beat (going forward), a choice, or the story (at its end, before
  `OSV_ScriptEnd`). Back undoes the flags of the step it leaves.
- ModEvents `OSV_Beat` (`script:beat`), `OSV_Choice`, `OSV_Back`, `OSV_ScriptEnd` (1 end, 0 scene ended first, -1
  never started). The sender is None. Flags are global; `requires.flags`, `requires.global`, `when.flags`,
  `when.globals` read them.

### 1. Stage commands (quest starts): `onEnd.quests` on GO_Control

```json
"onEnd": { "globals": { "GuildOverhaul.esp|000814": 200 }, "quests": { "GuildOverhaul.esp|000829": 100 } }
```

`onEnd.globals` sets the arguments first; the stage's fragment queues the command; the helper runs it once the player
is out of OStim. GO_Control has "Allow repeated stages", so the same stage runs again next time. Arguments are not
reset: set every one a command reads in the same `onEnd` (or per end beat in the start's `endings`).

| stage | command | arguments |
|---|---|---|
| 100 | pay gold | `GO_ArgGold` (0 = 100) |
| 110 | give an item | `GO_Items[GO_ArgIndex]` |
| 120 | grade an exam by hand | `GO_ArgSchool`, `GO_ArgGrade` (both consumed once) |
| 130 | reward (XP + gold) | `GO_ArgSchool`, `GO_ArgGrade` (0 = the school's last grade) |
| 140 | choose the specialization (x2 credits) | `GO_ArgSchool` |
| 200 | kill (hook, Brotherhood: not built, logs only) | |
| 210 | witness (hook, Brotherhood: not built) | |
| 300 | move a ref | `GO_Refs[GO_ArgIndex]` to `GO_Markers[GO_ArgMarker]` (0: next to the player); `EvaluatePackage` |
| 310 | enable + move (Arniel, a demonstrator) | as 300 |
| 320 | disable a ref | `GO_Refs[GO_ArgIndex]` |
| 330 | summon (1/2 dremora F/M, 3 Drevis double, 4 Flame Atronach) | `GO_SummonBases[GO_ArgIndex]` placed at `GO_Markers[GO_ArgMarker]` / the player |
| 340 | dismiss the summon | |
| 350 | invisibility ON | target and look by flags (below): `osvg.arg.actor`, `osvg.arg.alpha`, `osvg.arg.fx` |
| 360 | invisibility OFF | `osvg.arg.actor` (the same actor) |
| 400 | random | `GO_Rand` = 1..`GO_RandMax`; also flag `osvg.rand` |
| 500 | school gift | `GO_ArgSchool`: Ice Storm / Close Wounds / Conjure Storm Atronach / Paralyze / Invisibility (placeholders); Enchanting or a known spell: a perk point |
| 510 | a perk point | |
| 520 / 530 / 540 / 550 | College gifts | Storm Mark / Incorrigible / Contract Summon / Resonance |
| 700 | story weather (ending mailbox) | `osvg.arg.weather` and packed `osvg.arg.weather.story.N` name the effect and its owner |
| 600 | queue a morning mail | `GO_ArgIndex` = mail id, `GO_ArgDays` |
| 610 | cancel a mail | `GO_ArgIndex` |
| 900 | report (notification: credits, exams, reputation, last race) | |

**Companions hunt (300, index 1).** Marker 1 sends Aela to the creek and starts her wait quest. Marker 2 ends
the wait quest, sends her back to Jorrvaskr and reevaluates her packages. The wait quest has priority 81,
just above the giant encounter's 80. The helper stows a torch from Aela's left hand at the move and checks
it again on Caught beats. The helper returns the stored torch after OStim releases her or the hunt is
called off, if she still has it and her left hand is free. The pack checks `GO_CmpAtCreek` and its pending
flags in the creek dialogue. The gate puts the player within 150 units of the waterline marker because
OStim centers the story on the player's position. The pack invokes marker 2 on completion or call-off.

To recreate the creek record from a helper plugin that predates it, first forward the existing winners for
Tamriel (`00003C:Skyrim.esm`) and its persistent cell (`000D74:Skyrim.esm`) into the helper. In the current list
these are `FWMF for Fantasy Paper Maps.esp` and `Claude - City Markers.esp`. Then create the three `GO_Cmp*`
records and the two updated lists from `plugin/records.json` with `housecarl_create` into the helper. Edit the
placed marker in place within the houseCARL patch using `housecarl_apply` on subsequent builds, since creating
a nested placement again would allocate a second marker.

**College bookings (300).** Set `osvg.arg.window` to 1 for day, 2 for night, or -1 to cancel the current booking.
Use `osvg.arg.index`, `osvg.arg.index2`, and `osvg.arg.index3` for one to three guests, and marker 3–12 for the
rendezvous. Include the expected story ID in numbered `osvg.arg.story.N` flags. Encode up to three ASCII bytes
per flag, low byte first, starting at 0. A story-authored College objective can use `osvg.arg.journal` with the
local quest form ID multiplied by 65536, plus the objective index. The helper checks the active College quest
stages before moving guests and uses `GO_CollegeBookingWait` (`00083D`, priority 81) to hold them. The scene
checks `osvg.at.<marker>` for readiness. Refusal sets `osvg.book.fail` and hides the supplied objective so the
invitation can be offered again. The expected story or one of its versions can claim the booking and release
it at story end. When rebuilding the plugin, forward the winning interiors for markers 5–12 before creating
the placements in `plugin/records.json`. The courtyard marker is in Tamriel's persistent cell.

**Midden visit (300).** Use marker 3 to book any actor in `GO_Refs` for the next 20:00–22:00 window. The
helper holds one booking, saves the actor's position when the visit begins, then moves them to the Midden and
assigns the wait package. Marker −1 cancels the selected actor's booking or returns them to the saved position
after OStim releases them. The window closing or the `osvg-col-f-jzargo` story ending also returns the guest.
Forward the winning Midden cell when recreating the marker, and edit the existing placement on subsequent builds.

**Drevis double (330, index 3).** Marker 0 summons the temporary double at the player at 15% alpha. Marker −1
summons it and starts `osvg-col-f-drevis-double` with the player and the original Drevis, who must be nearby.
Papyrus callers can use `GO_HelperScript.StartDrevisDoubleStory(storyId)` to supply another MMF story ID.
The helper keeps the double until OStim releases it. If an automatic start accepts the request but the double
never joins, the helper removes it after 60 seconds. A rejected start cleans up immediately. A manually spawned
double that never joins expires after one game hour and can also be dismissed with command 340.

**Invisibility (350 / 360).** The helper reads and clears the target and look flags as it queues the command.
`GO_ArgIndex` is reserved for the commands that use the reference and item lists.

| flag | meaning |
|---|---|
| `osvg.arg.actor` | 0 / absent: the player; -1 the last partner; -2 the last summon (stage 330); N > 0 `GO_Refs[N]` (must be an actor) |
| `osvg.arg.alpha` | visibility in percent while invisible, 1..100 (absent: 15). `Actor.SetAlpha(alpha, true)`: OStim NG never touches alpha, so it holds through scenes |
| `osvg.arg.fx` | 1: also add the real effect `GO_InvisSpell` (Invisibility archetype, constant-effect **ability**: NPCs lose track of the actor, and it is not dispelled by activating or a scene). 0 / absent: alpha only |

OFF sets alpha 1.0 and removes the ability. Safety: every invisible actor is restored when an OStim scene ends
(`ostim_thread_end`, so ON set after a scene lasts until the next scene ends) and on every game load (the player is
always restored). Like all commands, 350 / 360 wait until the player is out of OStim. Example, the player goes ghost
with the real effect, from a quest start: `onEnd.quests { "GuildOverhaul.esp|000829": 350 }` plus flags
`osvg.arg.fx: 1`; for an OStim VN beat or end: `"sets": { "osvg.do": 350, "osvg.arg.alpha": 10, "osvg.arg.fx": 1 }`,
later `"sets": { "osvg.do": 360 }`. Summoned dremora, alpha only: `"sets": { "osvg.do": 350, "osvg.arg.actor": -2 }`.

### 2. Flag mailbox (any story, also ones the helper or a Play button starts)

In `sets` (best on the end beat or the story): `osvg.do`, `osvg.do2`, `osvg.do3` = a command number from the table, plus
the relevant arguments. Stage fragments snapshot their own arguments, and the mailbox consumes the flags for its
commands after the story's ending effects. For mailbox command 120, `osvg.arg.school` and `osvg.arg.grade`
are one-shot flags. An omitted grade uses the race result from the ending that sent 120. An omitted school
uses that race's tracked exam school if one exists. For example, `"sets": { "osvg.do": 600, "osvg.arg.index": 3, "osvg.arg.days": 1 }`.

### 3. Beat ids (in-scene, no edits in OStim VN)

| beat id starts with | mode | pass | fail |
|---|---|---|---|
| `race` | hold race: who comes first | the partner comes first, or the timeout passes (then the partner is made to come) | the player comes first |
| `vow` | the player must not come (Colette's vow, Tithe) | the story leaves the beat (1.5 s grace) or the timeout passes | the player comes |
| `window` | the partner must come in it (Destruction, dremora, Petite Mort) | the partner comes while it lasts | the player comes first; the story leaves it, or the timeout ends it ("late"; with `GO_RaceForceOnTimeout` the partner is then made to come so `onClimax` goes to `late`) |
| `fx_` | story effects for camera, invisibility, OBody and weather. Every `fx_*` sends `GO_Fx` | | |

- `race1` -> `race2` is one race; `vow1` -> choice beat -> `vow2` are rounds: the exam keeps the **worst** round.
- Excellent = a pass while the player's own peak excitement reached `GO_RaceEdge` (held at the edge).
- The partner is the first non-player actor of the player's thread. The timing comes from OStim's climax counts as
  well as `ostim_actor_orgasm`, so a late event still counts.
- Per beat (with `sets` on that beat): `osvg.race.seconds` (timeout), `osvg.race.mult` (multiplier, percent),
  `osvg.exam.school` (1..6, when the beat id doesn't name the school).
- Results: globals `GO_RaceResult`, `GO_RaceHow`, `GO_RacePeak`, `GO_RacePlayerPeak`; flags `osvg.race.result`,
  `osvg.race.how`, `osvg.race.peak`, `osvg.race.mypeak`; ModEvent `GO_RaceResult` (strArg school name, numArg result).
  `osvg.me.hold` (-10..10): +1 per pass, -1 per fail (DESIGN-v2 3.5).
- Branching in the scene stays OStim VN's: `climax` / `onClimax` on the beats (the helper never jumps beats).

### Exams (College)

New exam endings send command 120 with `osvg.arg.school` (1–6) and `osvg.arg.grade` (1 fail, 2 pass,
3 excellent). Each command records an attempt, updates `osvg.col.fails` on failure, and sets or clears
`osvg.col.debt.<school>`. `osvg.col.debts` counts open debts, and `osvg.col.debt.first` holds the first open
school number or 0. The explicit command takes precedence over the automatic race result.

A legacy race whose school is known (beat id `race_destruction`, `vow_restoration_1`, `window_conjuration`, or flag
`osvg.exam.school`) is graded when its story ends:

- Story overrides at the end: `osvg.exam.grade` (1..3) replaces the result; `osvg.exam.cap` (2) allows at most a pass
  ("Heal me" in Colette's vow). Both are cleared.
- Globals: the school's best grade, `GO_ColCredits` (+grade, x2 in the specialization), `GO_ColExamNights` +1,
  `GO_ColRep`.
- Flags: `osvg.col.grade.<school>` (last, 0..2), `osvg.col.best.<School>`, `osvg.col.credits`, `osvg.col.exams`,
  `osvg.col.excellent.<School>` (count), `osvg.col.ticket.<School>` (a fail resets to 1, a pass goes +1 up to 3: the
  "three tickets" of 4.1), `osvg.col.retake.<School>` (fails in a row: the retake ladder), `osvg.col.gap` -1 per
  excellent (J'zargo), `osvg.col.spec` (stage 140).
- After the scene: `GO_AutoReward` pays XP + gold; the second "excellent" in a school gives its gift (stage 500).
- ModEvent `GO_ExamGraded` (strArg school, numArg 0..2) for later quests.

### Morning mail (DESIGN-v2 3.6)

Stage 600 (or `osvg.do` 600) queues mail id N for in D days (32 at most). At actual wake, all due College letters
set their `osvg.mail.<N>` flag to 1. The College pack's single `wake` start uses `pick: first` and orders its
stories by mail number, then the Eye dream, then Resonance closure. Each letter requires `osvg.mail.<N>: 1` and
clears that flag on completion. The helper also owns the College dawn counters, using a shared day check at 06:00
and on wake. Other guilds keep the earliest due letter at sleep start, one per sleep.
Ids 1–19 are College, 20–39 Companions, 40–59 Thieves, 60–79 Brotherhood, and 80–99 shared.

### Reading it back

- In a story: `"requires": { "global": { "GuildOverhaul.esp|000806": ">=4" } }` (credits 4+) or
  `"requires": { "flags": { "osvg.col.ticket.Destruction": 2 } }` (ticket 2 version).
- In a quest start: `"when": { "globals": { "GuildOverhaul.esp|000806": ">=4" } }`. The story plugin then gets
  `GuildOverhaul.esp` as a master and must load after it.

### Hooks for the other guilds (not built)

Stages 200/210 (kill, witness), `GO_Fx` / `GO_RaceResult` / `GO_ExamGraded` ModEvents, the `window` mode (Petite Mort,
Badger), mail ids 20-99, the form lists. Add guild globals to `plugin/records.json` with the same prefix
(`GO_Cmp*`, `GO_Tg*`, `GO_Db*`).

## Needs a playtest (nothing here has run in game yet)

1. GO_Helper and GO_Control start in an existing save (start game enabled, ESL added mid-game); `OnInit` runs and
   the player alias re-registers after a load (`[GO_Helper]` lines in Papyrus.0.log).
2. A repeated stage on GO_Control runs its fragment again ("Allow repeated stages"; the fragments hang on an empty
   log entry per stage).
3. `ostim_actor_orgasm` reaches the quest with the actor as sender; `OActor.GetTimesClimaxed` rises as expected.
4. Event order: the vow / window grace (1.5 s) is enough between the climax and the `OSV_Beat` it causes.
5. `osvg.do` flags set by a story's end `sets` are readable when the helper drains them (it waits until out of OStim).
6. `OActor.SetExcitementMultiplier` during a race and its reset; `OActor.Climax(partner, true)` on timeout triggers
   the story's `onClimax`.
7. `OnSleepStart` releases mail before OStim VN's `wake` start checks (3 s after waking).
8. Reward sizes (`AdvanceSkill` usage units; the list's skill-rate mods change them) and the placeholder gifts.
9. Papyrus `SetFlag` changes inside a story are not undone by Back (the helper relies on that).
10. Invisibility (350 / 360): alpha 0.15 on the player holds during an OStim scene; `osvg.arg.fx` 1 makes a guard
    stop noticing the player; 360 and a scene's end and a load all restore alpha 1.0 and remove `GO_InvisSpell`;
    `osvg.arg.actor` -2 on a summoned dremora. Also check the form ids 00082C / 00082D after the plugin is rebuilt.

## Story metrics (`tools/mod_metrics.py`)

Metrics over OStim VN story packs, so writers can keep scenes, acts, poses, phrases and pacing evenly spread over the
whole mod. Python 3, standard library only. Read-only: it never writes into a pack or into the MO2 instance.

```
python tools\mod_metrics.py PACK_DIR [PACK_DIR ...] -o report.md [--json report.json]
```

`PACK_DIR` is a pack folder (story `*.json` files, `quests.json`, `pack.json`), for example
`packs/guild-college`. Pass several for one report over all
guild packs (per pack rows and a total). Options:

| option | meaning |
|---|---|
| `-o FILE` / `--json FILE` | markdown report (default: stdout) / the numbers as JSON |
| `--mo2`, `--profile`, `--mods` | MO2 instance and profile (defaults: `mo2` / `profile` in `local.config.json`), mods folder (env `MO2_MODS`) |
| `--scenes-dir` | base OStim scenes folder (env `OSTIM_SCENES`) |
| `--scene-cache FILE` | cache of the parsed scenes (delete to refresh) |
| `--no-scenes` | skip the installed scenes (scene sections shrink to declared ids) |
| `--kinks-md`, `--kinks-json` | `KINKS.md` for the kink names; a sidecar with kink tags |
| `--tags FILE` | `tags.json` sidecar (also read from `tags.json` in each pack folder): kinks, tone, hardSoft, lead, intensity, endTypes, afterglow, quest order. Format: `docs/design/R5-balance.md` section 5; a draft for the College pack: `tools/tags/guild-college.tags.json` |
| `--quests-md QUESTS.md` | also rate the design: kinks per quest from the `**Кинки...**` lines (M16: dubcon share, body kinks, kinks with no home, `*` kinks with one home) |
| `--vocab FILE` | word lists (default `tools/explicit_words.json`: `explicit` for the explicitness proxy, `dirty` for dirty talk) |

Scenes are read like `ostim-vn/tools/studio-mcp/data.js` does: the enabled mods of the profile's `modlist.txt` (top
wins), `SKSE/Plugins/OStim/scenes`, plus OStim Standalone.

Sections: structure (stories, beats, choices, forks, paths, optional continuations, endings, `noBack`, quests),
pacing, scenes (usage per scene id, shared scenes, act categories and action types, positions, furniture, who leads,
pairing and player-sex coverage), text (narrator ratio, repeated 3-5 word phrases, signature lines, choice texts),
climax handling (`hold`, `allow`, `now`, `onClimax`, `sequence`), NPC usage, hard/soft, kinks, a rule check (the
player gives up or begs to stop where an NPC leads: the dominant ends it, not the player) and an imbalance section
with suggestions (over-used scenes, acts and phrases; installed act types the mod never uses).

- A version (`versionOf`) counts as a script of its main story: totals count main stories and versions separately;
  phrases and shared scenes are counted per main story.
- Hard/soft: from a `tags` / `notes` field of a story if there is one, else a `hard` / `soft` word in the id or title
  (the report says which).
- Kinks (optional): an array `"kinks": [1, 35]` on a story, or a sidecar `kinks.json` in the pack folder (or
  `--kinks-json`): `{"story-id": [1, 35], "quests": {"quest-id": [3]}}`. Numbers as in `docs/ideas/KINKS.md`
  (a name part also works). Versions inherit the main story's tags. Without tags the kink section says so.
- Rule check and "who leads" are heuristics (regexes over player lines and choices; the doer of each explicit act in
  the scene file, seated by `setup.positions`): read each hit, it is a candidate.

Section 11, **Balance rules**, implements M1-M17 of `docs/design/R5-balance.md` with its GREEN / YELLOW / RED
thresholds: words and beats per path (min / avg / max), choice points per path, who leads and lead runs, player-line share
and inner thoughts, dirty talk, end types, cast load and voice overlap, afterglow, poses and furniture, acts and oral
direction, tone, M/F parity, intensity curve, release, body-motif phrases, kinks, ramp-up. It ends with a findings list
(`RED <story>: <metric> <value> (B6 target ...)`, RED first), the full rule table and a per-story table. `--json` has the
same rows under `balance`. Also reported, without a threshold: **explicitness** (share of sex beats with at least one line
containing a word of the `explicit` list, narrator lines included).

- Reachability: `onClimax` targets and conditional `next` (`[{"requires": ..., "beat": "x"}, "default"]`, plain strings
  mixed in) count as edges, so beats reached only by a climax are reachable and their paths are counted.
- Inner thoughts (player lines): a line is a thought when it starts with `*` or `(` (wrapped in `*asterisks*` or
  `(parentheses)`), contains `(you think` / `(думаешь:`, or has `"thought": true`.
- Choice point = a beat with 2+ choices; per path, target 2-4. Words are counted over every line of the beats on a path
  (narrator included). A sex beat is a beat whose scene (own or inherited) has an explicit act.
- Without a `tags.json` the tone, end type, afterglow, intensity and kinks rules fall back to heuristics or are skipped.
  A tags file with `"_draft": true` is marked as best guesses in the report.

The college report: `docs/design/build/metrics-college.md`, made with
`python tools/mod_metrics.py <guild-college pack> --tags tools/tags/guild-college.tags.json -o docs/design/build/metrics-college.md`.
