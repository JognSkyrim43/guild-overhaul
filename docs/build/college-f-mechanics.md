# College F mechanics

Guild Overhaul commit `140d5dd` introduced the Midden visit and Drevis double. The follow-up for playtest 4 was deployed with SkyrimSE closed. All three scripts compiled with zero errors and warnings, and houseCARL reported zero plugin errors. The console tests below are pending. [GuildOverhaul.esp](/<this repo>plugin/GuildOverhaul.esp)

Both wait quests had `AllowReserved` and the same stay-at-current-location package. The working Aela alias forced in Aela’s placed reference. The Midden quest required its marker to fill Guest before `Start()` could succeed. Guest now uses an optional empty specific reference. After the quest starts, the helper calls `ForceRefTo` with the booked actor and confirms the binding before moving them. The marker still supplies the destination.

Both `helper started` traces came from `GO_HelperScript.OnInit`. The start-game-enabled quest now has Run Once enabled. The player alias still refreshes event registrations on load. The temporary Drevis reference uses the display name `Drevis (double)` and writes a Papyrus trace on removal.

## Playtest 5 fix

Guild Overhaul commit `146258c` marks the double as used when OStim reports that the reference is in a thread. The helper waits for OStim to release it before deleting it. An accepted automatic handoff that never joins expires after 60 seconds. A rejected start cleans up immediately. A manually spawned double still has a one-game-hour timeout.

All three scripts compiled without errors or warnings and were deployed with SkyrimSE closed. HouseCARL found zero plugin integrity errors. The installed ESP matched its backup byte for byte. To roll back, close SkyrimSE and restore the ESP and Scripts from `backups/20261205-101623-go-double`.

HouseCARL traces J'zargo's default outfit to `CollegeNoviceConjurationOutfit` (`0010DD3E`). Its Novice Hood (`0010DD3A`, winning record in `Thaumaturgy.esp`) occupies armor slots **31 (Hair)** and **42 (Circlet)** for the story's unequip list. Playtest 5 already logged both slots in its undress masks while the hood stayed worn.

## Load-order verdicts

- **J’zargo can fill a male OStim slot.** The winner for `Skyrim.esm|01C195` is `Unofficial Skyrim Modders Patch.esp`. The winning NPC is male and uses playable `KhajiitRace` (`Skyrim.esm|013745`, winner `HighPolyInigo.esp`), which carries `ActorTypeNPC` (`Skyrim.esm|013794`). The installed OStim `OStimNPCCondition` perk (`OStim.esp|000E42`) requires that keyword, excludes ManikinRace and excludes children. Its actor-property table classifies matches as `npc`. J’zargo uses the humanoid animation path. [OStim actor registration and filtering](https://github.com/VersuchDrei/OStimNG/blob/main/skse/src/Papyrus/PapyrusActorUtil.h)
- **The New Gentleman supplies Khajiit support.** Active `TheNewGentleman.esp` includes Khajiit armor add-ons `000802`, `000808` and `00080E`, with vampire-race support on the same records. The profile has `soskeleton.esp` and TNG. The winning race already satisfies OStim, so this helper needs no race-compatibility patch. The patch and body assets were checked offline. Confirm TNG appearance in a live scene.
- **Quest Expansion adds no time-based dialogue lock for these starts.** Its winning override of Onmund’s room package `Skyrim.esm|036E96` leaves the schedule and the 512-unit sandbox around `Skyrim.esm|036E94` in the Hall of Attainment in place. houseCARL’s field diff found only interrupt bit 8 cleared, with no conditions and no interrupt override. His four practice packages still run from 12:00 to 16:00 when the College is safe. J’zargo’s practice package `Skyrim.esm|098B99` still runs from 10:00 to 14:00 when the College is safe. His fallback room package `Skyrim.esm|036E90` is vanilla. The full speaker lookups returned 58 Onmund lines and 131 J’zargo lines, with none attributed to Quest Expansion. Quest Expansion does override `MG01` (`Skyrim.esm|01F251`) and its ward post-scene. A running College scene, combat or the College-unsafe state can still make the actors unavailable. Test the courtyard starts during ordinary College activity, after admission.
- **Drevis’s double can be passed as an explicit third actor.** Start with both male refs and let OStim VN add the player. A running thread has a fixed cast. A Studio talk start gathers nearby actors by named cast ID and skips IDs equal to the speaker’s, so it cannot discover this same-base copy by itself. It has no `LastSummon` target syntax. The helper performs the handoff after the MF story stops.

## Forms and commands

| Purpose | Record |
| --- | --- |
| J’zargo | Base `Skyrim.esm\|01C195`, placed `Skyrim.esm\|01C1A3`, `GO_Refs`[2] |
| Onmund | Base `Skyrim.esm\|01C194`, placed `Skyrim.esm\|01C1A2` |
| Drevis | Base `Skyrim.esm\|01C198`, placed `Skyrim.esm\|01C1A6`, `GO_SummonBases`[3] holds the base |
| Midden | Location `Skyrim.esm\|02BCEB`, cell `Skyrim.esm\|02BCD7` (`WinterholdCollegeMidden01`) |
| Midden marker | `GuildOverhaul.esp\|000831` (`GO_CollegeMiddenMarker`), `GO_Markers`[3]. XMarkerHeading near the courtyard trapdoor, at (-2395.85, -2254.87, 565.42). The XY is on triangle 346 of the winning `Skyrim.esm\|0DE1B9` navmesh. |
| Hold quest and dialogue gate | `GuildOverhaul.esp\|000832` (`GO_CollegeMiddenWait`) uses Skyrim’s stay-at-current-location package `Skyrim.esm\|04D364` on the guest the helper binds. `GuildOverhaul.esp\|000833` (`GO_CollegeAtMidden`) is 1 while both actors are in the marker’s cell and within 500 units during the visit. |
| Command quest and args | `GO_Control` (`GuildOverhaul.esp\|000829`), `GuildOverhaul.esp\|000817` (`GO_ArgIndex`), `GuildOverhaul.esp\|000818` (`GO_ArgMarker`) |

| Stage | Index | Marker | Effect |
| --- | --- | --- | --- |
| 300 | 2 for J’zargo, or another actor’s `GO_Refs` index | 3 | Book the next 20:00–22:00 window. Before 22:00 this uses today’s window. A repeat booking for the same actor keeps the current slot. |
| 300 | Same actor | -1 | Cancel or return the guest to the position saved at departure and resume normal packages. |
| 330 | 3 | 0 | Spawn the Drevis double beside the player, at 15% alpha. `LastSummon` holds the new reference. |
| 330 | 3 | -1 | Spawn the double and immediately start `osvg-col-f-drevis-double` with the player and original Drevis. Drevis must be in the same cell and within 500 units. |
| 340 | Ignored | Ignored | Dismiss the last summon when it is out of OStim. |

The guest returns on completion or interruption of `osvg-col-f-jzargo`, at 22:00, or on cancellation. A return waits for the guest’s OStim thread to finish. A manually spawned spare double expires one game hour after spawning and can also be dismissed with stage 340. After an accepted automatic start, the helper gives the double 60 seconds to join. A double that joins a thread is removed once OStim releases it. Stage 130 is the helper’s school reward command.

## Studio wiring

Merge the fragments below into the named entries of `quests.json` → `quests.practicals.starts`. Add the writer’s `npc` definitions under `npcs` where needed, prompt, reply and story ID. The dare and the two invitations can be ordinary talk entries with `onEnd` and no story. A story-backed start applies `onEnd` when the story completes. All ranges end before the second hour. Use the actual authored ending beats where the examples use `seen`, `double`, `warm` and `ally`.

### Drevis and the double

~~~json
{
  "id": "f-drevis",
  "npc": "drevis-neloren",
  "story": "osvg-col-f-drevis",
  "when": {
    "stage": ">=30", "pairing": "MF", "hour": [10, 15],
    "where": {"places": ["Skyrim.esm|01EB79"], "indoors": true},
    "flags": {"osvg.col.f.drevis": 0}
  },
  "onEnd": {"flags": {"osvg.col.f.drevis": 1}},
  "endings": {
    "seen": {"flags": {"osvg.col.f.drevis": 1, "osvg.col.urag.heard": 1}},
    "double": {
      "globals": {"GuildOverhaul.esp|000817": 3, "GuildOverhaul.esp|000818": -1},
      "quests": {"GuildOverhaul.esp|000829": 330}
    }
  }
}
~~~

Use an MF text route for the normal ending and a separate ending beat for the handoff. The same handoff from a script’s `sets` is `{"osvg.do":330,"osvg.arg.index":3,"osvg.arg.marker":-1}`. The MMF story or version must have ID `osvg-col-f-drevis-double`, its own compatible starting scene and MMF beats, and a cast such as `{"drevis":{"id":"Skyrim.esm|01C198"},"double":{}}`. The unnamed role binds to the remaining actor after Drevis. Avoid `then` for this transition. For a custom Papyrus fragment, the equivalent call is:

~~~papyrus
GO_HelperScript helper = Game.GetFormFromFile(0x828, "GuildOverhaul.esp") as GO_HelperScript
helper.StartDrevisDoubleStory("osvg-col-f-drevis-double")
~~~

With a manually spawned double, pass `LastSummon` directly to `OStimVN.StartScriptWith("osvg-col-f-drevis-double", drevis, helper.LastSummon)`. The follow-up has its own `sets` for any flags it needs to write.

### J’zargo

~~~json
[
  {
    "id": "f-jzargo-dare",
    "npc": "jzargo",
    "when": {
      "stage": ">=40", "pairing": "MF", "hour": [10, 14],
      "where": {"places": ["Skyrim.esm|076F3A"], "indoors": false},
      "flags": {"osvg.col.f.jz": 0}
    },
    "onEnd": {
      "flags": {"osvg.col.f.jz.dare": 1},
      "globals": {"GuildOverhaul.esp|000817": 2, "GuildOverhaul.esp|000818": 3},
      "quests": {"GuildOverhaul.esp|000829": 300}
    }
  },
  {
    "id": "f-jzargo",
    "npc": "jzargo",
    "story": "osvg-col-f-jzargo",
    "when": {
      "stage": ">=40", "pairing": "MF", "hour": [20, 22],
      "where": {"places": ["Skyrim.esm|02BCEB"], "indoors": true},
      "flags": {"osvg.col.f.jz.dare": 1, "osvg.col.f.jz": 0},
      "globals": {"GuildOverhaul.esp|000833": 1}
    },
    "onEnd": {
      "flags": {"osvg.col.f.jz": 1},
      "globals": {"GuildOverhaul.esp|000817": 2, "GuildOverhaul.esp|000818": -1},
      "quests": {"GuildOverhaul.esp|000829": 300}
    },
    "endings": {
      "warm": {"flags": {"osvg.col.f.jz": 2}},
      "ally": {"flags": {"osvg.col.f.jz": 2, "osvg.col.f.jz.ally": 1}}
    }
  }
]
~~~

For a story-backed dare using the flag mailbox, set `{"osvg.do":300,"osvg.arg.index":2,"osvg.arg.marker":3}`. The corresponding story-backed cancel is `{"osvg.do":300,"osvg.arg.index":2,"osvg.arg.marker":-1}`. For plain dialogue with no story use the stage path above. If the player misses the appointment, the next eligible courtyard conversation can book it again.

### Urag, Enthir and Onmund

~~~json
[
  {
    "id": "f-urag",
    "npc": "urag-gro-shub",
    "story": "osvg-col-f-urag",
    "when": {
      "stage": ">=30", "pairing": "MF", "hour": [20, 24],
      "where": {"places": ["Skyrim.esm|01EB79"], "indoors": true},
      "flags": {"osvg.col.f.urag": 0, "osvg.col.urag.heard": 1}
    },
    "onEnd": {"flags": {"osvg.col.f.urag": 1}}
  },
  {
    "id": "f-urag-retake",
    "npc": "urag-gro-shub",
    "story": "osvg-col-f-urag",
    "when": {
      "stage": ">=30", "pairing": "MF", "hour": [20, 24],
      "where": {"places": ["Skyrim.esm|01EB79"], "indoors": true},
      "flags": {"osvg.col.f.urag": 0, "osvg.col.urag.heard": 0, "osvg.col.retake.pending": 1}
    },
    "onEnd": {"flags": {"osvg.col.f.urag": 1}}
  },
  {
    "id": "f-enthir-ask",
    "npc": "enthir",
    "when": {
      "stage": ">=40", "pairing": "MF", "hour": [15, 17],
      "where": {"places": ["Skyrim.esm|01EB7A"], "indoors": true},
      "flags": {"osvg.col.f.enthir.ask": 0}
    },
    "onEnd": {"flags": {"osvg.col.f.enthir.ask": 1}}
  },
  {
    "id": "f-enthir",
    "npc": "enthir",
    "story": "osvg-col-f-enthir",
    "when": {
      "stage": ">=40", "pairing": "MF", "hour": [18, 22],
      "where": {"places": ["Skyrim.esm|0D16E5"], "indoors": true},
      "flags": {"osvg.col.f.enthir.ask": 1, "osvg.col.cheat": 0}
    },
    "onEnd": {"flags": {"osvg.col.cheat": 1}}
  },
  {
    "id": "f-onmund-ask",
    "npc": "onmund",
    "when": {
      "stage": ">=40", "pairing": "MF", "hour": [12, 16],
      "where": {"places": ["Skyrim.esm|076F3A"], "indoors": false},
      "flags": {"osvg.col.f.onmund.ask": 0}
    },
    "onEnd": {"flags": {"osvg.col.f.onmund.ask": 1}}
  },
  {
    "id": "f-onmund",
    "npc": "onmund",
    "story": "osvg-col-f-onmund",
    "when": {
      "stage": ">=40", "pairing": "MF", "hour": [18, 22],
      "where": {"places": ["Skyrim.esm|0D16E5"], "indoors": true},
      "flags": {"osvg.col.f.onmund.ask": 1, "osvg.col.f.onmund": 0}
    },
    "onEnd": {"flags": {"osvg.col.f.onmund": 1}, "affection": {"onmund": "+30"}}
  }
]
~~~

Urag’s two starts implement the plan’s OR condition with mutually exclusive talk prompts. Set `osvg.col.f.urag` to 2 on the corresponding ending. Add the J’zargo ally line to Enthir’s story with `requires.flags: {"osvg.col.f.jz.ally":1}`. Reserve the ledger variants until stage 75 and its flags exist. For Urag and Enthir’s morning mail, pick free College mail IDs (1–19) alongside the writer’s wake stories. Merge `"globals": {"GuildOverhaul.esp|000817": N, "GuildOverhaul.esp|000819": 0}` into their `onEnd` with `"quests": {"GuildOverhaul.esp|000829": 600}`. The next sleep opens `osvg.mail.N`, which the wake story should clear on completion.

## Original deployment of 140d5dd

The original deploy used the following PowerShell block after SkyrimSE closed. The baseline hash belongs to that deployment. For the playtest 4 fix, the backup and rollback path is at the end of this note.

~~~powershell
Set-Location '<this repo>'
$ErrorActionPreference = 'Stop'
if (Get-Process SkyrimSE -ErrorAction SilentlyContinue) { throw 'Close SkyrimSE before deploying.' }
$mod = '<MO2 instance>\mods\Guild Overhaul (Claude)'
$installedEsp = Join-Path $mod 'GuildOverhaul.esp'
$stagedEsp = (Resolve-Path 'plugin\GuildOverhaul.esp').Path
$baselineHash = 'FEC38FB7F6014FB705DBB767C10439B0FB8246C4DAB9B5C9D7923C2CC8BF6500'
$stagedHash = (Get-FileHash -LiteralPath $stagedEsp).Hash
$installedHash = (Get-FileHash -LiteralPath $installedEsp).Hash
if ($installedHash -ne $baselineHash -and $installedHash -ne $stagedHash) {
    throw 'The installed helper changed since staging. Compare the two versions before deploying.'
}
$backup = Join-Path '<workspace>\backups' ('college-f-helper-' + (Get-Date -Format 'yyyyMMdd-HHmmss'))
New-Item -ItemType Directory -Path $backup | Out-Null
Copy-Item -LiteralPath $installedEsp, (Join-Path $mod 'Scripts') -Destination $backup -Recurse
if ($installedHash -ne $stagedHash) {
    [IO.File]::SetLastWriteTimeUtc($stagedEsp, [DateTime]::UtcNow)
}
powershell -ExecutionPolicy Bypass -File tools\build.ps1
if ($LASTEXITCODE -ne 0) { throw 'Guild Overhaul build failed.' }
if ((Get-FileHash -LiteralPath $installedEsp).Hash -ne $stagedHash) { throw 'The staged ESP did not deploy.' }
~~~

## Console smoke tests

On a disposable female-player save with the rebuilt helper installed, use the commands below. Let Papyrus run for several seconds when you close the console. `OSVCall` requires the OStim VN dev commands. Use the Wait menu to advance the schedule.

Before booking a visit, stand outside the Midden and run `startquest GO_CollegeMiddenWait`. Use `sqv GO_CollegeMiddenWait` to confirm Running = Yes and Guest is empty. Run `stopquest GO_CollegeMiddenWait` before the scheduled test. On a save from before the helper was installed, check `Papyrus.0.log` for one `[GO_Helper] helper started` entry when the quest initializes. Save and reload, then confirm the helper still handles story events.

1. Set `GameHour` to 19 and run `set GO_Debug to 1`, `set GO_ArgIndex to 2`, `set GO_ArgMarker to 3`, `setstage GO_Control 300`. Confirm J’zargo stays at his normal location before 20:00. Wait until 20:00 or shortly after. Resolve the light-plugin runtime ID of the marker with `help "GO_CollegeAtMidden" 4 GLOB` and replace the final `833` with `831`, then use `player.moveto` with that full ID. Check `sqv GO_CollegeMiddenWait` for Guest = J’zargo, `prid 0001C1A3` followed by `getdistance <MiddenMarker>`, and `getglobalvalue GO_CollegeAtMidden` for 1. Walk beyond 500 units and check for 0. Repeat the visit once, then let 22:00 pass without starting a story. Check the wait quest stopped and the guest returned. Use `set GO_ArgIndex to 2`, `set GO_ArgMarker to -1`, `setstage GO_Control 300` to test explicit cancellation before and during a visit. Save and reload during a visit to verify the return anchor survives.
2. For the full pack test, use a save with the Practicals quest (`OSVGuildCollege.esp|000800`) at stage 40 or higher. Try the courtyard invitations at 11:00 for J’zargo and 13:00 for Onmund, and Onmund’s Hall of Attainment start at 19:00. Test J’zargo normal completion and manual OStim End. In the Midden, use `prid 0001C1A3` and `OSVCall check osvg-col-f-jzargo` before starting, then verify he fills the male slot and TNG renders as expected.
3. In the Arcanaeum, stand near Drevis and run `set GO_ArgIndex to 3`, `set GO_ArgMarker to 0`, `setstage GO_Control 330`. Confirm the 15%-alpha copy displays as `Drevis (double)`. Check `setstage GO_Control 340` and the unused one-hour timeout. Once the MMF story is installed, run `set GO_ArgIndex to 3`, `set GO_ArgMarker to -1`, `setstage GO_Control 330` and check the actor names in `OStimVN.log`. Confirm the double stays enabled throughout the scene, including past the 60-second join deadline. Complete the story, then repeat and manually end it. Repeat the playtest 5 climax-order check with the double present. Each cleanup should remove the copy and write `[GO_Helper] removed Drevis (double)` in `Papyrus.0.log`. Also try the stage with the MMF story unavailable and verify the failed start removes the copy.

The rebuilt ESP keeps all existing FormIDs. To roll back the playtest 4 fix, close SkyrimSE, restore the ESP and Scripts from `backups/20261205-095019-go-midden`, and load a save from before testing the fix.

