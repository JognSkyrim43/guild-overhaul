# College of Winterhold prototype: technical groundwork (2026-12-05)

Reference for building **Practicals** (and later **Resonance Thesis**) from `DESIGN-v1.md` §4.1–4.2 on OStim VN.
Research only: nothing in the MO2 instance was changed. Naming follows DESIGN-v1: prefix `osvg`, flags `osvg.col.*`,
Papyrus quest `OSVG_Helper`.

Sources: houseCARL `housecarl_records` (load-order winners, epoch `e2-ec8346f8e1a85a74`), OStim VN MCP
(`list_characters`, `find_places`, `find_scenes`, `find_quests`), `out/public/docs/{reference,api,quests}.md`,
`out/public/dll/src/{Dispatcher,Scripts,Quests}.cpp`, `dll/papyrus/OStimVN.psc`, OStim NG source in
`tools/ostim-src/OStimNG` (`OActor.psc`, `OThread.psc`, `GameEvents.cpp`, `ThreadActorExcitement.cpp`, `furniture types/`).

---

## 1. Cast

Ids are the form OStim VN wants (`Plugin|6 hex`, base NPC). Use only the `Skyrim.esm` ids. The duplicates that
`list_characters` also shows (`Karura's Ordinary People Refined.esp|000AEx` "KWA_*", `Children of the Ash/Green/Pariah`
"awg_*", `SexLab-AmorousAdventures.esp|21ADE3` Mirabelle) are not placed in the College. KWA_/awg_ have no references
at all; the AA Mirabelle sits in AA's holding cell for its own quest.

Schedule = the vanilla package names (`Sleep22x7` = sleeps 22:00 for 7 h). No mod in the order changes these
packages, except `College Of Winterhold - Quest Expansion.esp` (Onmund's room sandbox only). Bed = owned
`NobleBedSingle01` ref (HoA = Hall of Attainment, HoC = Hall of Countenance).

| NPC | id | sex / race | role | sleeps (h) / bed ref | rest of the day (packages) | winning override (what it changes) | flags / notes |
|---|---|---|---|---|---|---|---|
| Faralda | `Skyrim.esm\|01C197` | F, High Elf | Destruction master | 22–05, HoC `0175EC` | sandbox own room | Anuketh NPCs Replacer AIO (looks; Women of Skyrim under it) | **Essential**. Gatekeeper on the bridge during MG01 |
| Colette Marence | `Skyrim.esm\|01C19A` | F, Breton | Restoration expert | 20–06, HoC `01C1AD` | 07–12 Arcanaeum, 13–15 practice (heal/ward/circle), room | Anuketh AIO | **Essential**, Summonable |
| Mirabelle Ervine | `Skyrim.esm\|01C1A0` | F, Breton | Master Wizard (head) | 03–08 (bed not owner-tagged; HoC `086E94` is the unowned one) | 08 breakfast, 09–11 Great Hall, 11–16 outside, 12 lunch, 13–15 dorms, 18 dinner | Anuketh AIO | **Essential**. **Dies in MG08** (vanilla). Amorous Adventures has her own quest "Strange Magic" (`SexLabAmorousAdventuresMirabelle`) |
| Nirya | `Skyrim.esm\|01C19B` | F, High Elf | senior student | 02–09, HoA `0CC81A` | 11–17 Arcanaeum, **23–02 visits Sergius** | Anuketh AIO | Protected (killable by player only) |
| Brelyna Maryon | `Skyrim.esm\|01C196` | F, Dark Elf | apprentice | 22–06, HoA `083184` | room; MG01 class marker | Anuketh AIO | none (mortal). Marriageable / follower in vanilla |
| Tolfdir | `Skyrim.esm\|01C19E` | M, **Old People Race** (ElderRace) | Alteration master | 01–06, **HoA** `083181` | sandbox Hall of the Elements classroom | TSOSRefined (looks) | **Essential**. DESIGN-v1: observer only |
| Phinis Gestor | `Skyrim.esm\|01C199` | M, Breton | Conjuration expert | 00–07, HoC `01C1AE` | 12–22 Arcanaeum, room; Arniel visits 20–23 | MOSRefined (looks) | **Essential** |
| Drevis Neloren | `Skyrim.esm\|01C198` | M, Dark Elf | Illusion master | 23–07, HoC `01C1AF` | 10–15 Arcanaeum, room | MOSRefined | **Essential** |
| Sergius Turrianus | `Skyrim.esm\|01C23E` | M, Imperial | Enchanting expert | 03–11, HoC `01C1B0` | 11 lunch, 12–24 Great Hall, Arcanaeum 12–15, 18 dinner; Nirya visits 23–02 | MOSRefined | Protected |
| Urag gro-Shub | `Skyrim.esm\|01C193` | M, Orc | librarian | 00–06, HoC `01C1AC` | holds at Arcanaeum desk all day | CotP-USSEP Patch (Children of the Pariah look) | **Essential** |
| Enthir | `Skyrim.esm\|01C19C` | M, Wood Elf | fence | 03–09, HoA `0CC816` | 15–17 Hall of Elements, 22–24 visits Birna | MOSRefined | **Essential** |
| Onmund | `Skyrim.esm\|01C194` | M, Nord | apprentice | 22–06, HoA `083182` | 12–16 spell practice outside | TSOSRefined | Protected |
| J'zargo | `Skyrim.esm\|01C195` | M, **custom race** `Project ja-Kha'jay- Khajiit Diversity.esp\|000809` (Dagi-Raht) | apprentice | 22–06, HoA `083183` | 10–14 practice | Project ja-Kha'jay USMP patch (race swap) | none. **Check OStim/SOS on the JKJ race in a playtest** |
| Arniel Gane | `Skyrim.esm\|01C19D` | M, Breton | researcher | 04–12, HoA `0CC817` | room, 20–23 visits Phinis | MOSRefined | **Essential**; **vanishes** at end of Arniel's Endeavor (`Skyrim.esm\|06A119` stage 200) |
| Ancano | `Skyrim.esm\|01E7D7` | M, High Elf | Thalmor adviser | own sleep pkg, HoA `08317F` | default sandbox | MOSRefined | **Essential until MG08**, killed there |
| Savos Aren | `Skyrim.esm\|01C19F` | M, Dark Elf | Arch-Mage | 01–07, Arch-Mage's double bed `0CB1B3` | 07 breakfast, 08–11 Great Hall, 12 lunch, 14–18 exterior tour | MOSRefined | **Essential**; **dies in MG05** (ghost `Skyrim.esm\|0D07DB` later) |

Player's own bed: HoA `083180` (owner Player): the natural spot for "the teacher visits you".

Consequences:
- **Essential** blocks `Kill()`; the helper must `GetActorBase().SetEssential(false)` first (or kill a non-essential
  stand-in). Don't kill teachers in Practicals anyway.
- Lifetime gates: Savos (MG05 `Skyrim.esm|01F255`), Mirabelle and Ancano (MG08 `Skyrim.esm|01F258`), Arniel
  (`MGRArniel04`). Quest stories with these need `requires.quest` / `when.quests` against those stages.
- Night slots that fit "after hours" with no edits: Faralda 20–22, Colette 15–20, Phinis 22–24, Drevis 15–23,
  Sergius 23–03 (busy with Nirya, a hook), Mirabelle 18–03.
- Women for a **male player**: Faralda, Colette, Mirabelle, Nirya, Brelyna. Men for a **female player**: Tolfdir,
  Phinis, Drevis, Sergius, Urag, Enthir, Onmund, J'zargo, Arniel, Ancano, Savos. Male player plus a male teacher is
  MM (out of scope here). A male teacher's exam for a male player needs a demonstrator woman (Brelyna, Nirya) or a
  summoned partner.
- Other College mods in the order: `College Of Winterhold - Quest Expansion.esp` (537 records: 11 quests, dialogue,
  2 NPCs, MG01 edits), `College of Winterhold Quest Start Fixes.esp` (MG05/07/08, Arniel03),
  `Spaghetti's Faction Halls - AIO.esp` (Hall of the Elements layout), `Sorcerer.esp` (workbenches), Amorous
  Adventures (Mirabelle). Read their dialogue (`find_dialogue`) before writing lines for these NPCs.

## 2. Places

`find_places` ids (LCTN) for `when.where.places` / `requires.where.places`. **Trap:** both College halls are named
"Dormitory" and the editor ids are swapped against the cells:

| place | location id (for `where`) | cell | furniture (OStim types) |
|---|---|---|---|
| College (whole) | `Skyrim.esm\|076F3A` WinterholdCollegeLocation | exterior `008E62` | courtyard: none |
| Hall of the Elements | `Skyrim.esm\|01EB7A` | `01380E` (public) | 14 benches (bench), 5 noble chairs (chair), **alchemy + enchanting table** (table) |
| **Hall of Countenance** (masters' rooms) | `Skyrim.esm\|01EB74` "Dormitory" | `01380F` | 7 single beds, 11 chairs, 3 benches, **alchemy + enchanting table + tabletop alchemy** (table) |
| **Hall of Attainment** (students, player) | `Skyrim.esm\|0D16E5` "Dormitory" | `0CAB91` | 10 single beds, 16 chairs, 4 benches; no table |
| The Arcanaeum | `Skyrim.esm\|01EB79` | `013810` (public) | 22 chairs, 1 bench, **CounterLeanMarker** (OStim "tableleanmarker" = table), Sorcerer staff/scroll benches |
| Arch-Mage's Quarters | `Skyrim.esm\|0D16E6` | `0CAB92` (public) | **double bed** (Savos), 9 chairs, 3 benches, alchemy + enchanting table |
| The Midden | `Skyrim.esm\|02BCEB` | `02BCD7` / Midden Dark `0AE783` | 1 bedroll, 3 common chairs; Midden Dark: alchemy table |

OStim furniture types (from `furniture types/*.json`): `table` = enchanting table, alchemy table and
`CounterLeanMarker` (keyword checks); `chair` = one sit marker; `bench` = several; `singlebed` / `doublebed` under
`bed`. Plain tables are statics and don't count. The College's beds are **single beds**, and only 20 MF scenes (all
base OStim) take a single bed. Use tables, chairs or standing scenes, the Arch-Mage's double bed, or a bedroll.
`setup.furniture: {"type": "table", "radius": 1500, "required": true}` with `requires.furniture: "table"` finds the
enchanting table.

## 3. Scenes

Installed: 10,511 scenes. Human packs: OStim Standalone (base), Anub's, Leito's, Nibbles', Open Animations RE,
Lovemaking Compendium, Night-blooming Violets (FF), Bloo's BDG for OStim (Claude), OStim Community Resource.
Creature packs: Billyy/Anub/Baka/FlufyFox/MNC via OCreatures Reforged. **Billyy's human pack isn't installed yet**
(only BillyyCreatures). Re-run `find_scenes {"pack": "Billyy"}` after tonight's install.

Pool sizes (MF unless noted): table 86, chair+bench 150, single bed 20, bed (all) 122, wall 70 (wall needs a
furniture marker the College lacks), handjob/no furniture 85, oral 105, tag `femdom` 91, tag `magic` 16
(all Anub's: levitation and "held by an unseen force"), spanking 9 (all Nibbles', man spanks woman), FF total 259
(FF oral/fingering/tribbing 81).

| school, teacher | flavour | male player (MF, teacher F) | female player | count / note |
|---|---|---|---|---|
| Destruction, Faralda (F) | heat, edging, she controls | `AnubsMbf-1` (he's held by a force, handjob), `AnubsRune-1` (teasing), `AnubsRune-2` (levitating, handjob), `AnubsKnife-1` (standing handjob), `OStim2PKneelingHandjobMF` (base fallback) | FF: `AnubsLesbiandomination-1` (standing, clit rub), `MNBVHoldingHandsFingering`, `MNBVDevourStandingNeckKissFingering` | femdom + oral/hand 33; all standing, no furniture |
| Alteration, Tolfdir (M) / Brelyna (F) | levitation, paralysis | Brelyna: `AnubsMf-1`..`-4` (both levitating), `AnubsRune-6` | Tolfdir MF: `AnubsMf-2`, `AnubsMf-3`, `AnubsMf-4` (player in the F slot); paralysis as `AnubsTiedGentle-4` | magic tag 16 |
| Conjuration, Phinis (M) + summoned partner | summoned partner | M + flame atronach 45: `FlufyFlameAtronachBlowjob-1`..`-4` (FlufyFox), MNC atronach scenes | flame atronach + F 81: `BillyyAtronachFlameFutaMagicDildo2-1` (standing), `-2`, `BillyyAtronachFlameFutaMagicDildo1-2`; frost/storm atronach (Baka) | a dremora (DESIGN-v1) is a human-race NPC: any MF scene; must be spawned by the helper before the story starts |
| Illusion, Drevis (M) | hypnosis, compulsion | Brelyna/Nirya under illusion, player in the M slot: `AnubsHypno-1`, `-2`, `-4` | Drevis MF: `AnubsAfChairHypno-1`..`-6` (chair), `AnubsHypno-1`..`-7` (standing) | 13 hypno scenes, Anub's |
| Restoration, Colette (F) | endurance ("hold on"), praise | slow, controllable: `AnubsKnife-2` (lies back, fingertip), `BDG_Lay_Idle_Hand`, `OARE_MaleLyingHJ`, `AnubsAfMilkingMassage-1` (massage), `NibblesCowgirlfemdom-2` | FF: `MNBVKneelingLyingKissFingering`, `LeitoLesbian1-2`, `MNBVKneelingLyingLeanGrind` | the race: pick scenes with a climax ceiling of 100 (sex actions; not idle/"foreplay" nodes) |
| Enchanting, Sergius (M) / Nirya (F) | desk, the enchanting table | Nirya at the table: `AnubsAfArcanea-1` (groping at the table), `-2`, `-4`, `NibblesAfWorkbench-2` (teasing), `AnubsATable-4` (alchemy table) | Sergius MF: `OStimTable2PStandingLeaningMF` (base), `AnubsAInvTable-2` (on the table, oral), `AnubsAfArcanea-3`, `AnubsAfARoundtableMissionary-2` | table MF 86 (Anub's 46, LC 14, Nibbles' 13, OARE 10, base 3) |
| Mirabelle (F), board / punishment | femdom at the desk chair | `AnubsAfThroneFemdom-1`, `-2`, `AnubsAfChairfemdom-3`, `-5` | FF chair/bench: `MNBVBenchBothSittingFingering` | chair femdom 4 |
| Urag (M), library fines | spanking | (MM: no) | `NibblesAfSpanking-1`..`-5`, `NibblesAfSpankingchair-1`..`-3` (chair) | spanking 9 |

All ids above were returned by `find_scenes` on this load order. Before building, run `scene_info` and
`next_scenes` on the chosen ones.

## 4. Mechanic check: the climax-control race

### What OStim VN does today (`reference.md` §9, §9d, §13; `api.md` §7)
| need | field / API | exact behaviour |
|---|---|---|
| start excitement | beat `excitement`: `{ "faralda": 70, "player": 30 }` | `OActor.SetExcitement` when the beat shows going forward; **Back restores** it |
| hold / allow / force | beat `climax`: `"hold"` / `"allow"` / `"now"` | `StallClimax` (total: no failure possible) / `PermitClimax` / `Climax` (also while held) |
| react to a climax | beat or story `onClimax`: `{ "faralda": "too-soon", "everyone": "done" }` | when that actor's OStim climax count rises, the story steps to that beat (beat entries first, then the story's) |
| "now!" button | `choices[]` with `next` (+ `sets`) | choices have **no conditions** and **no timer**; hidden in OStim auto mode |
| speed | beat `speed` | sets OStim speed once; the player can change it with OStim's keys |
| result | end beats + quest start `endings: { "<end beat>": { onEnd } }` | `onEnd`: `stage`, `quests` (any plugin's quest, set **after** the actors leave OStim), `globals` (`+1`, number, `days+N`), `flags`, `affection` |
| events | ModEvents `OSV_Beat` (`script:beat`), `OSV_Choice` (`script:beat:i`, numArg i), `OSV_Back`, `OSV_ScriptEnd` (1 / 0 / -1) | `sets` apply **before** the event |

**The race today, without Papyrus:** beat `race` sets `excitement {partner: 70}`, `climax {partner: "allow"}`,
`onClimax {partner: "late"}`, and offers choices "Now" (→ `ontime` end) and "Not yet" (→ `race2`, higher start).
Excitement rises on its own (`baseInc × MCM multiplier × speed`, `ThreadActorExcitement.cpp`) until 100, then a
climax. Player abstinence (Colette): `climax {player: "allow"}` + `onClimax {player: "broke"}`, never `hold`.

**Gaps:**
1. **No timer.** The race is only "press Now before she climaxes".
2. **No reading of excitement.** "Now" at 71 or at 99 grades the same; a choice can't branch on a flag or a number.
3. **Balance depends on the player's OStim MCM** (excitement multipliers).
4. **Foreplay nodes cap excitement below 100** (`maxExcitement`), so no climax there and the window never closes.
5. **Back** restores excitement and undoes flags: the player can rewind a failed race (DESIGN-v1 wants F4 `noBack`).
6. **Mid-story branching** on a grade isn't possible. Ways around it: `requires.flags` on the next story's versions,
   or the helper forcing a climax so `onClimax` takes the branch.

### What the helper adds (OStim NG Papyrus API, `tools/ostim-src/OStimNG/data/Scripts/Source`)
| need | API |
|---|---|
| read excitement | `float OActor.GetExcitement(Actor)`; also faction ranks `OStim.esp|000D93` OStimExcitementFaction and `OStim.esp|000E4A` OStimTimeUntilClimaxFaction (seconds; 101 = >100 s, -1 = can't climax here), usable in **conditions** |
| normalise balance | `OActor.SetExcitementMultiplier(Actor, float)` / `GetExcitementMultiplier` on the race beat, reset on end |
| nudge | `OActor.ModifyExcitement(Actor, float, bool RespectMultiplier = false)` |
| force the branch / timer | `OActor.Climax(Actor, bool IgnoreStall = false)`: triggers the story's `onClimax` → the fail beat |
| state | `OActor.IsClimaxStalled`, `OActor.GetTimesClimaxed(Actor)`, `OActor.IsInOStim`, `OActor.GetThreadID`, `OThread.GetActors(0)` (thread 0 = the player's), `OThread.GetScene`, `OThread.GetSpeed` |
| events | `ostim_actor_orgasm` (strArg sceneId, numArg threadId, sender = the actor), `ostim_thread_end` (numArg threadId), `ostim_thread_scenechanged` |
| flags | `OStimVN.GetFlag(key)` / `OStimVN.SetFlag(key, int)`, `OStimVN.GetPlayingScript()`, `OStimVN.GetLastChoice(scriptId)` |

**Timer:** on `OSV_Beat` for a beat whose id starts with `race`, `RegisterForSingleUpdate(RaceSeconds)`. On
`OnUpdate`, if the story and beat are unchanged, call `OActor.Climax(partner)`; the story's `onClimax` goes to
`late`.
**Grade:** on `OSV_Choice` for the "Now" choice, read `GetExcitement(partner)` (and the player's), compute 0/1/2,
`SetFlag("osvg.col.grade.<school>", g)`, and add it to `OSVG_ColCredits`.

### Helper API sketch: `OSVG_HelperScript extends Quest` (one quest, `OSVG_Helper`)
```papyrus
Scriptname OSVG_HelperScript extends Quest
; properties (filled in the helper plugin)
Actor        Property PlayerRef auto
GlobalVariable Property OSVG_ColCredits auto      ; sum of grades
GlobalVariable Property OSVG_PayAmount auto       ; gold for stage 100
GlobalVariable Property OSVG_Rand auto            ; stage 400
GlobalVariable Property OSVG_RaceSeconds auto     ; default 25
GlobalVariable Property OSVG_RaceMult auto        ; excitement multiplier during a race, default 1.0
MiscObject   Property Gold001 auto
Spell[]      Property SchoolGifts auto            ; 0 Destruction .. 5 Enchanting
ReferenceAlias Property TargetAlias auto          ; filled from the last thread's actors
ReferenceAlias Property SpawnAlias auto           ; summoned partner (dremora / atronach)
ObjectReference[] Property Markers auto           ; teacher MoveTo spots (exam rooms)
ActorBase    Property SummonBase auto             ; non-hostile dremora / atronach base (own plugin)

; registration (also from a player alias OnPlayerLoadGame: registrations are lost on load)
Function Register()                ; OSV_Beat, OSV_Choice, OSV_Back, OSV_ScriptEnd, ostim_actor_orgasm, ostim_thread_end

; grading
int  Function Grade(string school, Actor partner, int lo = 70, int hi = 95)  ; 0 fail, 1 pass, 2 excellent; SetFlag + credits
     Function SetGrade(string school, int g)
; rewards (after the scene: wait for ostim_thread_end / not IsInOStim(PlayerRef))
     Function Reward(string school, int grade)        ; Game.AdvanceSkill(skill, xp), AddItem(Gold001, n), AddSpell(gift) at 2nd "excellent"
     Function Pay(int gold)
; world
     Function MoveActorTo(Actor a, ObjectReference marker)   ; a.MoveTo(marker); a.EvaluatePackage()
     Function EnableRef(ObjectReference r, bool fade = true) ; r.Enable(fade)
Actor Function Summon(ObjectReference at)                     ; at.PlaceAtMe(SummonBase) as Actor; SpawnAlias.ForceRefTo
     Function Dismiss()                                       ; SpawnAlias ref: Disable + Delete
     Function KillActor(Actor a, Actor killer = None)         ; SetEssential(false) only for a quest target; Kill(killer); never during a scene
     Function SetStageOf(Quest q, int stage)                  ; q.SetCurrentStageID(stage) / SetStage
; race
     Function BeginRace(string scriptId, string beat, Actor partner)  ; multiplier, timer
     Function EndRace()                                       ; reset multiplier, UnregisterForUpdate
; events
Event OnOSVBeat(string e, string scriptBeat, float n, Form s)
Event OnOSVChoice(string e, string scriptBeatChoice, float idx, Form s)
Event OnOSVBack(string e, string scriptBeat, float n, Form s)       ; cancel race timer, undo a grade set on this step
Event OnOSVScriptEnd(string e, string scriptId, float finished, Form s)
Event OnActorOrgasm(string e, string sceneId, float threadId, Form actorForm)
Event OnUpdate()                                                    ; race timeout -> OActor.Climax(partner)
```
Stage commands (DESIGN-v1 §3.6, called from `onEnd.quests`): 100 pay, 110 item, 200 kill, 300 pull,
**310 enable/summon**, 400 random, 500 gift. Stage fragments just call the functions above with values from globals.

## 5. Packaging

```
repo (Studio / MCP writes only here)
  out/studio/osvg-college/                     pack: pack.json ("api": 2, "language": "en"), stories *.json, quests.json
  out/studio-mods/osvg-college/                export_esp output: OSVGuilds.esp (ESL, no scripts) + SEQ/OSVGuilds.seq

MO2 (new mod folders, own separator; nothing in existing mods)
  OSVG College (Claude)/                       copy of the pack + exported plugin
    OStimVN/scripts/osvg-college/...           pack.json, stories, quests.json
    OSVGuilds.esp, SEQ/OSVGuilds.seq
  OSVG Helper (Claude)/                        houseCARL-made
    OSVG_Helper.esp (ESL: quest OSVG_Helper + player alias, globals, gift spells, summon base, markers)
    Scripts/OSVG_HelperScript.pex, OSVG_PlayerAliasScript.pex, QF_OSVG_Helper_*.pex
    Scripts/Source/*.psc
```

- **How the Studio exports** (`quests.md`, "The plugin"): QUST/DIAL/INFO/PERK/SPEL/MGEF/GLOB/FACT records,
  ESL 0x800–0xFFF, form ids kept in `quests.json` `fids` across exports. The plugin has **no scripts**: OStimVN.dll
  runs it. It is rebuilt on every export, so never add records to it by hand. Hence the helper is a separate plugin.
- **OStim VN → Papyrus (no direct call exists).** Three ways, all supported today:
  1. `onEnd.quests: { "OSVG_Helper.esp|000800": 310 }` (also per end beat via the start's `endings`). The DLL calls
     `SetStage` **after the actors leave OStim**, so it is safe for kill, spawn, MoveTo and rewards. Best for one-off
     progression.
  2. `onEnd.globals` / `sets` flags, which the helper reads (`GetGlobalValue`, `OStimVN.GetFlag`) when
     `OSV_ScriptEnd` arrives.
  3. ModEvents (`Dispatcher.cpp` → `Scripts::SendEvent`): `OSV_Beat`, `OSV_Choice`, `OSV_Back`, `OSV_ScriptEnd` (sent
     via `SKSE::ModCallbackEvent`; `Quests::OnScriptEnd` applies `onEnd` in the same call). Use a beat id convention
     (`race*`, `fx_*`, `grade_*`) for in-scene effects (non-hostile only).
  Papyrus → OStim VN: `OStimVN.StartScriptWith(id, a1, a2)` (start after a summon), `CheckScript`, `SetFlag`. There is
  no native to jump to a beat; `OSVCall next/choose` is a dev console command.
- **Repeatable rewards:** a stage that was already set doesn't reliably run its fragment again. So repeatable
  payouts go through flags/globals + `OSV_ScriptEnd` (way 2), and stages are used for one-way progression only.
  Alternatively, reset with `SetStage` of a lower "idle" stage first. Test it.
- **Masters:** the exported plugin gets `Skyrim.esm` plus the plugins its actor ids point into. If a start's `when`
  reads a helper quest or global, `OSVG_Helper.esp` becomes a condition target, so it must load **before**
  `OSVGuilds.esp`. Check `export_esp` `dry_run` output for the master list.
- **Build:** `housecarl_compile_script` with `auto_imports: true`, `import_dirs`:
  `<repo>/dll/papyrus;<repo>/dll/papyrus/stubs;<OStim NG source>\data\Scripts\Source`.
  Run `node tools/pex-scrub.js` on shipped `.pex`. Plugin: `housecarl_create_plugin`, `dry_run` first. API needs
  OStim VN API 2 (quests).
- **Starts:** enrolment = Talk at Mirabelle, `startsAfter` MG01 `Skyrim.esm|01F251` ≥ 200. Lessons = Talk at each
  teacher with `when.hour` (§1 night slots) + `cooldown: 72`. An evening visit = event start `on: "hour"`, `at: 22`,
  `places: ["Skyrim.esm|0D16E5"]` (Hall of Attainment).

## 6. Risks and open questions

| risk | why | what to do |
|---|---|---|
| Race balance varies per player | the OStim MCM excitement multipliers | helper `SetExcitementMultiplier` during race beats; wide windows (lo 65 / hi 95) |
| Window never closes | nodes with `maxExcitement` < 100 | race beats use sex-action scenes; check `OStimTimeUntilClimaxFaction` ≠ -1 in a playtest |
| Back cheats a fail | Back restores excitement and flags | OStim VN feature F4 `noBack`, or the helper re-applies the grade on `OSV_Back` |
| Grading can't branch mid-story | choices have no conditions | the grade shows in the next story (`requires.flags` versions) or via a forced `Climax` → `onClimax` |
| Single beds | 20 MF single-bed scenes, all base | tables, chairs, standing; Arch-Mage double bed; spawn a bedroll (helper) for floor scenes |
| J'zargo's JKJ race | custom race: OStim actor type / schlong unknown | playtest one scene before writing him |
| Tolfdir's ElderRace | OStim may treat it like other humans; unverified | DESIGN-v1 keeps him out of scenes anyway |
| Essential teachers | `Kill` no-ops | no kills in Practicals; Petite Mort targets only |
| Vanilla deaths / exits | Savos (MG05), Mirabelle and Ancano (MG08), Arniel | gate stories on those quest stages |
| Other College mods | Quest Expansion, Amorous Adventures (Mirabelle "Strange Magic"), Faction Halls | read their dialogue first; avoid AA's Mirabelle scenes; check conflicting INFO conditions in game |
| "Dormitory" name trap | LCTN names vs cells swapped | use ids from §2, not names |
| Summoned partner | conjured actors are hostile-capable and timed; OStim may refuse summoned/commanded actors | spawn a plain non-hostile NPC base (own plugin) with `PlaceAtMe`, `StartScriptWith`, then `Dismiss` after `ostim_thread_end` |
| Hostile FX in scene | combat ends OStim | only `PlayEffectShader`, lights, `ShakeCamera` on `fx_*` beats |
| Billyy human pack pending | tonight's install | rerun the §3 queries; Billyy has many standing/table/magic scenes |
| SkyrimNet tokens in playtests | memory rule | `playtest-mode.ps1` on/off around game runs |

Open questions:
1. Re-runnable stages vs flag-driven rewards: confirm in game whether a repeated `SetStage` from `onEnd.quests` runs
   the fragment again.
2. Does `when.where.places` with the College location (`076F3A`) match inside its child halls (`GetInCurrentLoc`
   semantics)? If not, list each hall id.
3. One combined `OSVGuilds.esp` for all four guilds vs one pack and plugin per guild (save safety: plugin names must
   not change after release).
4. Who grades in FF/MM versions (slot order and `setup.dominant` per version).
5. Should the OStim VN core get a native `JumpToBeat(script, beat)` and choice conditions (`requires` on a choice)?
   That would remove the forced-climax workaround.
