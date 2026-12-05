# Guild Overhaul

An adult (18+) guild quest overhaul for Skyrim SE. The quests are OStim VN stories that play over OStim NG scenes,
with a small Papyrus helper for the parts a story can't do on its own: exams and grades, rewards, moving and
summoning NPCs, delayed letters, invisibility.

So far: the College of Winterhold and the Companions.

Status: in development. Not on Nexus yet, expect things to change and break.

## Requirements

- Skyrim SE / AE with SKSE and Address Library
- OStim NG (OStim Standalone)
- OStim VN (API 2 or newer)
- The animation packs the stories use (see Credits). A missing scene falls back to a base OStim one where the story
  gives a fallback.
- Optional: OBody NG, for the body changes some College scenes make

The helper plugin `GuildOverhaul.esp` is an ESL-flagged esp with Skyrim.esm and Update.esm as masters. The College
pack's plugin `OSVGuildCollege.esp` needs only Skyrim.esm.

## Layout

```
src/papyrus/     the helper scripts (GO_HelperScript, GO_ControlScript, GO_PlayerAliasScript)
plugin/          GuildOverhaul.esp and its records as JSON specs
build-stubs/     compile-only stubs for scripts OStim NG imports
packs/           the OStim VN story packs: guild-college, guild-companions
tools/           build.ps1, link-packs.ps1, mod_metrics.py (story metrics) and its word lists and tags
docs/helper.md   technical reference: the helper's commands, flags, globals and form ids
docs/design/     design notes, quest plans, characters, balance rules
docs/build/      build reports, reviews and playtest notes
docs/ideas/      the early guild ideas (all four guilds)
```

Some design notes are in Russian.

## Building the helper

1. Copy `local.config.example.json` to `local.config.json` and fill in your paths: the Skyrim folder (with the
   Creation Kit's Papyrus compiler and script sources), your MO2 mods folder, OStim VN's `dll/papyrus` and
   OStim NG's `data/Scripts/Source`.
2. Run `powershell -ExecutionPolicy Bypass -File tools\build.ps1`. It compiles the scripts into `build\Scripts` and
   copies the scripts, their sources and the plugin into the mod folder named by `modName`. `-NoDeploy` only
   compiles.

The plugin records are in `plugin/*.json`. See `docs/helper.md` for how they map to the esp.

## Editing the story packs

The packs are plain OStim VN packs (story JSON files, `quests.json`, `pack.json`). Edit them in the OStim VN Studio.
The Studio reads packs from `out/studio` in the OStim VN repo, so link them there:
`powershell -ExecutionPolicy Bypass -File tools\link-packs.ps1` replaces those folders with junctions to `packs/`
(it backs up the old folders first). Export the pack plugin from the Studio as usual.

`tools/mod_metrics.py` gives a report over the packs (scene use, pacing, balance rules):
`python tools/mod_metrics.py packs/guild-college packs/guild-companions -o report.md`.

## Licence

CC0 1.0. See `LICENSE`. Do what you want with it.

## Credits

- OStim NG and its team, for the scene framework
- OStim VN, which the stories run on
- The animation packs the stories use: OStim Standalone's own scenes, Open Animations RE for OStim Standalone
  (`OARE_`), Billyy's animations (and the Billyy chair, bench and wall packs), Anub's animations, Leito's animations,
  Night-blooming Violets (`MNBV`), Lovemaking Compendium (`MLC`), Nibbles' animations and the OStim Community Resource
  (`OCR`). Thanks to their animators and the people who converted them for OStim.
- OBody NG
