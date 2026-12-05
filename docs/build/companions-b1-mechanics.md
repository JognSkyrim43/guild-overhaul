# Companions batch 1 mechanics

Playtest 6 verified the Companions quest starts, the Caught route and call-off, and the Farkas bed route. The follow-up rebuilt and deployed Guild Overhaul with SkyrimSE closed. The [playtest report](playtest-6.md) records the observed behavior before this helper update.

## Caught

| Purpose | Record and placement |
| --- | --- |
| Aela | `GO_Refs[1]` = `Skyrim.esm` `0001A697`, persistent `AelaTheHuntressREF` |
| Creek | `GO_Markers[1]` = `GuildOverhaul.esp` local form `00082E`, `GO_CmpCreekMarker`. White River waterline southeast of Whiterun, Tamriel grid **(6, -4)**, exterior cell `00009638`, position **(25776, -13568, -4694)**, rotation **(0, 0, 0)**. The persistent XMarkerHeading is stored under Tamriel's persistent cell `00000D74`. |
| Return | `GO_Markers[2]` = vanilla `000A3ECF`, `C00AelaWaitMarker`, Jorrvaskr Living Quarters cell `0007947A`, position **(1311.56, 125.64, 0.00)**. Reusing this marker avoids a Jorrvaskr cell override. |

The creek point is on triangle 84 of the USSEP-winning navmesh `00079BC2`. It has roughly 48 units of horizontal clearance to the closest triangle edge. The winning landscape `0000A638` interpolates to Z −4699 at the point, one unit above the winning cell's water plane at Z −4700. The navmesh interpolates to Z −4694.33. Nearby samples reach below the water plane. The helper plugin forwards the active Tamriel worldspace and persistent-cell settings.

The two deals call `GO_Control` stage 300 with index 1 and marker 1. The helper stows Aela's equipped left-hand light, moves her, and starts `GO_CmpAelaWait`. The forced alias uses the vanilla stay-at-current-location package at quest priority 81, one above `C00GiantAttack`. The change is confined to the wait quest so higher-priority quests and combat can still take over. The “Meet Aela at the creek” objective uses her placed reference. The creek dialogue requires the pending and route flags and `GO_CmpAtCreek` at 1. The helper checks that both actors are outdoors in the marker's worldspace, the player is within 150 units of the marker, and Aela is within 500. The player needs to stand at the bank because OStim centers a furniture-free player thread on the player's position.

The helper checks Aela's left hand again on Caught beats and restores the stowed form after OStim releases her, if she still has it and her hand is free. Completion and call-off clear the pending, route and trick flags and call stage 300 with marker 2. The helper stops the wait quest, returns Aela and reevaluates her normal AI packages. Retest the move and gate on a repeated hunt, with a torch equipped before the move, after interrupting Caught, and after reloading at the creek. [Equipment investigation](undress-investigation.md)

### Helper-only console check

Use a disposable save outside any OStim scene, with Aela out of combat. Find the light-plugin prefix with `help "GO_CmpAtCreek" 4 GLOB`. In the console commands below, `<CreekRef>` means that result's eight-digit form ID with the last three digits changed from `82F` to `82E`.

```text
set GO_Debug to 1
set GO_ArgIndex to 1
set GO_ArgMarker to 1
setstage GO_Control 300
```

Close the console for several seconds so Papyrus can run. Then use the following commands.

```text
sqv GO_CmpAelaWait
player.moveto <CreekRef>
prid 0001A697
getdistance <CreekRef>
```

The wait quest should be running and Aela should be near the marker at the water's edge. Close the console briefly, then use `getglobalvalue GO_CmpAtCreek` to check for 1. Walk beyond 150 units and recheck for 0. Save and reload at the creek to check that the package and gate resume.

```text
set GO_ArgIndex to 1
set GO_ArgMarker to 2
setstage GO_Control 300
```

Close the console again. Then use `sqv GO_CmpAelaWait` to confirm it stopped and `player.moveto 0001A697` to check that she is back in Jorrvaskr. Repeat marker 1 to verify a second start. On the full pack test, use a save with `getstage C03` at 200 or higher, `set GameHour to 18`, and try each deal, the map objective, normal story completion and call-off.

## Farkas

Farkas owns `JorrvaskrFarkasBedREF` (`000794AB`) at **(2035.62, -1324.14, 0)** in Jorrvaskr Living Quarters. Its base, `UpperBedSingle01R` (`0003B430`), has one enabled lay marker and qualifies for OStim's `singlebed` subtype of `bed` while available. OStim VN centers its 800-unit search on Farkas. The bed is **233 units** from his placed reference and **335 / 422 units** from the two chairs he owns. The C00 tour end marker in the same cell is **1,503 units** from the bed. His live position depends on his schedule. The female-player start now requires the living quarters (`Skyrim.esm|023E5D`) indoors, with the original 19:00–23:00 window and 800-unit bed search.

Playtest 6 used Vilkas's bed (`000794AA`). OStim VN's dialogue start from `quests.json` uses `StartScript`, and `setup.furniture` selects the nearest free reference of the requested type, with no ownership preference. OStim excludes beds that are occupied or reserved and those used by another thread. Farkas's 21:00 sleep reservation is plausible, with the live reason still unverified.

- To prefer his bed using the story pack, start with a brief standing story and put `"then": {"story": "osvg-cmp-farkas", "furniture": "bed", "ref": "Skyrim.esm|0794AB", "radius": 800}` on its end beat. `then.ref` is an end-beat field. The placed bed must be loaded, enabled, free and within range of the player to win. The chain searches for another bed if the preferred one is unavailable. [Chain API](../../../projects/ostim-vn/out/public/docs/api.md) · [ChainMove](../../../projects/ostim-vn/out/public/dll/papyrus/OStimVN.psc)
- For a direct start that requires his bed, use a custom dialogue fragment. Resolve and validate `000794AB`, pass it to `OThreadBuilder.SetFurniture`, set the intended opening scene and call `OStimVN.Start(builder, "osvg-cmp-farkas")`. This builder takes its positions and settings from the fragment. [Builder API](../../../projects/ostim-vn/out/public/docs/api.md)

On a disposable female-player save with the pack installed for testing, use `getstage C00` and `getstage C01` to check for at least 30 and 200, respectively. Set `GameHour` to 22 and look for Farkas in his room as he heads to bed. Use these commands to measure his live distance and check the story on a dev install.

```text
prid 0001A693
getdistance 000794AB
OSVCall flag osvg.cmp.farkas.night 0
OSVCall check osvg-cmp-farkas
```

Try the dialogue when the bed is free. For a controlled check on the disposable save, `coc WhiterunJorrvaskrBasement`, select Farkas with `prid 0001A693` and use `moveto 0007954B` to place him by his owned chair. Close the console briefly before checking dialogue. Confirm the start is absent upstairs.

## Verification and rollback

- The playtest 6 follow-up compiled all three helper scripts with zero warnings and errors. houseCARL read back the installed marker and wait quest with zero integrity errors. A byte comparison found only the coordinates and priority changed in the ESP. The installed ESP and PEX files matched the built copies. The follow-up needs an in-game retest.
- To undo the follow-up, restore the helper ESP and Scripts tree from `backups/20261205-104841-go-pt6` with SkyrimSE closed. If undoing after a playtest, load a save from before the hunt.

## Aela's torch (updated 2026-12-05)
- The helper stows it with `UnequipItem(torch, abPreventEquip=true, abSilent=true)` at hunt start (marker 1) and at the Caught scene start, so she cannot re-equip it (with `false` she did within seconds, five times in playtest 7). `RestoreAelaHuntLight` gives it back (EquipItem) when the story ends or is called off, and on load via `UpdateCreekGate` if the state is stale. Needs a retest.
