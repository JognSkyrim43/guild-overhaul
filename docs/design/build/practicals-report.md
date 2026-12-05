# Practicals build report

Guild College contains eight English stories with a male-player MF entry and a female-player FF version of each. Faralda's three scenes (Destruction, the remedial Destruction, the makeup exam) grade the player's decisions through story choices. Colette's scored vow is the only live OStim challenge. All scenes use the floor, stand or OARE chairs, so the slice does not need a College bed or a Papyrus helper.

Revision 2 (2026-12-05) answers `practicals-critique-1.md`: all six must-fix items and S1-S13. See "Changes in revision 2" at the end.

## Story beats

All story IDs use the prefix `osvg-col-`. The female-player versions add `-ff`.

| Story | Beats and outcome |
|---|---|
| `gate` | `bridge` forks at who leads into `step-in → bold → bold-finish` (Faralda comes on the player's fingers, guard lantern 20 paces off) or `her-step → let-her-lead → lead-finish` (player made to come against the parapet). Both reach `release`, where the guard walks off; owning the choice earns `passed`, shifting blame earns `failed`. |
| `enrolment` | `register` offers `destruction` or `restoration`. Mirabelle records the choice and hands off. The Conjuration choice is removed until it has a lesson. |
| `destruction` | Door locked, Tolfdir gone until morning. `elements` offers frost (`frost-prep → frost`: frost on her nipples, `ice-demand`) or spark (`spark-prep → spark-touch → lightning → spark-demand`, fire rune and steam). Keeping her pace goes to `ice-release → pass` (1) or `spark-release → excellent` (2, she writes a word that isn't "acceptable", then says "Acceptable"). Adding force goes `rushed → early` (0). Giving her the lead goes `takeover → takeover-finish → late` (0). |
| `destruction-hard` | "Remedial: The Bridge, Revisited". Faralda takes the lesson from the first line. `elements → pinned` (MF facesitting and footjob, frost palm on the nipple; FF Billyy cunnilingus with spanking) `→ ride` (hand on the throat) `→ door` (Tolfdir knocks; she keeps going). At the door: "Let him hear you" → `heard → excellent`, "Bite it back" → `quiet → pass` (her climax, the player denied), "Beg her to let you come" → `begged → early` (makeup pending). |
| `restoration` | `briefing → prepare → prepare-touch → warmup`. Heal me: `assisted-ready` (rune-light fingernail cut, healed under her palm) `→ assisted-test → release-assisted → held-assisted` (1). I'm fine: `unassisted-ready → test → release → held` (2). Winning the vow gives a release on her count of three, then afterglow. A player climax during either test jumps to `broke → broke-penalty` (0): Colette rides through it (FF: domination), then overstimulation and her own finish. |
| `retake` | The makeup exam in her quarters. `summons → bend` (bent over, bottom bared, ruler on the ass) asks Q1 (frost drains Stamina). Right: `q1-right → strap` (she straps on and takes the player from behind). Wrong: `q1-wrong → q1-again → strap-marked`. Q2 (shock drains Magicka): right `q2-right → q3`; wrong `q2-wrong` (edged, arms held) `→ q3-marked`; a second wrong answer `two-wrong → dismissed`. Q3 (proving control): "I can stop it myself" → `answered` (climax allowed) or, marked, `answered-marked` (ruined). Anything else → `dismissed` (sent out unfinished). |
| `after-class` | `sit` (OARE chairs) `→ margin`, then "Read her reply aloud" → `read` or "Tell her the coffin was earned" → `tease`, then `chairs`. 30 Colette affection; sets `osvg.col.colette.visited=1`. |
| `soft-night` | `door → kiss`, then "Kiss her quiet" (`touch → together → close`, night=1) or "Let her talk you through it" (`lesson`, then `praised` or `lecture`, `close-lesson`, night=2). Both end at `afterglow → morning`. |

## Actor effects

- Bridge: `bold` / `let-her-lead` hold both climaxes; `bold-finish` makes Faralda climax, `lead-finish` the player. `release` sets no climax.
- Destruction: `frost` and `lightning` hold both. `ice-release` and `spark-release` make Faralda (MF) or the player (FF ice) climax. `rushed` makes the player climax early. `takeover-finish` makes Faralda climax with the player held. FF lightning, spark and rushed equip a strapon on the player.
- Destruction-hard: Faralda leads in every beat. `heard` both climax, `quiet` only Faralda (player held), `begged` only the player.
- Restoration: unchanged scored vow (warmup 35/15 excitement, test 75 unassisted / 55 healed, 19-second `OSVG_Col_Vow_MF` / `_FF` sequences, onClimax → `broke`). New: `release` / `release-assisted` make the player climax on her count; `broke-penalty` makes Colette climax.
- Retake: Faralda equips a strapon at `strap`/`strap-marked`; the player's climax is held through the questions, allowed in `answered`, forced as a ruined climax on the idle spank scene in `answered-marked`, held in `dismissed`.
- Soft night: `kiss` holds both, the closing beats allow them.

## Quest stages and starts

| Stage | Journal and starts |
|---|---|
| 5 | Rumor. `bridge` (Faralda, outdoors at 018A51 / 076F3A while MG01 < 30, gate unset). |
| 10 | Bridge tried. `vouched` (gate 1) or `enrol` (gate not 1) with Mirabelle once MG01 ≥ 200. |
| 20 | Specialty entered. In 01EB74 / 01EB7A indoors: `destruction-hard` (gate 2), `destruction` (< 8 Faralda affection), `destruction-vouched` (≥ 8; reply "I did. My name is on you now. Embarrass me and I'll take it back in front of Mirabelle."). |
| 30 | `restoration` with Colette; `retake-dawn` counts dawns while a makeup is pending. |
| 40 | `retake` (01EB74, pending, 4 dawns) moves the quest to 50. `after-class` once. `colette-dawn` (06:00 after the after-class visit) sets visited=2; `soft-night` needs visited 2 and 30 affection, so it is a later day. |
| 50 | "Faralda locked the door for my makeup examination. She brought a silvered ruler, three questions and a strap." `retake` stays available at 40-59. |
| 60 | Colette's night. `retake-late` (same topic, stage ≥ 60, no stage change) keeps a pending makeup reachable after the night. |

## Flags and ending locks

- `osvg.col.gate` 1 pass / 2 fail; `gate.credit`; `osvg.col.spec` 1 Destruction / 2 Restoration (3 is no longer offered); `osvg.col.grade.destruction` / `.restoration` 0/1/2; `osvg.me.lead`, `osvg.me.hold` as before.
- `osvg.col.retake.pending`, `.dawns`, `.result` as before; new `osvg.col.retake.wrong` counts wrong answers in the makeup.
- New `osvg.col.colette.visited` (1 after the chairs, 2 after the next dawn) and `osvg.col.colette.night` (1 kissed quiet, 2 talked through).

`noBack: true` is set (the runtime accepts it) on these endings in both pairings:

| Story | Ending IDs |
|---|---|
| Bridge | `passed`, `failed` |
| Destruction | `pass`, `excellent`, `early`, `late` |
| Destruction-hard | `pass`, `excellent`, `early` |
| Restoration | `held`, `held-assisted`, `broke` |
| Makeup | `answered`, `answered-marked`, `dismissed` |

## Verification and export (revision 2)

- `node tools/check-scripts.js out/studio/guild-college`: 16 scripts, 624 texts, 0 errors, 42 warnings. 30 are the retake's missing base fallbacks (a base scene can't seat Faralda in slot 0; see requirements). The rest: "sex before choices" on retake q3 / q3-marked, the intended ruined climax on an idle scene, a big step into `lesson` and into hard `pinned` (both intended).
- `would_play` passed for M and F on all eight stories (retake wrong/right/marked/dismissed, destruction frost/takeover and lightning/keep-pace, hard heard and begged, restoration both heal choices, bridge both leads and both results, soft night both forks, after-class both margin choices, enrolment). The `broke` route can't be walked: would_play can't fire a climax during a sequence beat. Its onClimax wiring is unchanged from revision 1.
- `preview_quest`: (1) M fail route at 01EB74: enrol → hard (begged) → restoration → after-class → soft-night refused → colette-dawn → four retake dawns → soft-night (60) → retake-late (answered, no stage change, pending 0 / result 1). (2) F bridge outdoors at 018A51, MG01 10: bold → passed, stage 10. (3) F pass route at 01EB74: vouched → destruction (frost, pass) → retake refused at 30 and 40 → restoration (I'm fine, held) → after-class (affection 30, visited 1) → soft-night refused before the dawn. The simulator's `wait` does not fire 06:00 events; run 1 fired `colette-dawn` directly.
- `export_esp`: light `OSVGuildCollege.esp` + `SEQ/OSVGuildCollege.seq`, 56 records, master Skyrim.esm, lint clean. Earlier form ids kept; new: soft-night gate 00082F, retake-late 000830-000834, colette-dawn 000835-000837.

## Requirements

- The makeup exam needs Open Animations RE: every retake scene is OARE `* + *` (StandingHolding, StandingSpankIdle / StandingSpank, StandingRearSex, StandingRearSexHoldingArms). No installed scene has a woman spanking a man, so MF uses the gender-free OARE spank with Faralda in slot 0 and strap-on pegging for the sex.
- FF destruction-hard and destruction takeover use Billyy 4.1.0 (Lacunnknl, Lcunn1, Lesdilpile). MF rough scenes use Nibbles and Anub's Femfoot. FF restoration uses Night-blooming Violets and Anub's.
- In-game checks still open: bridge location and vanilla dialogue, camera placement, strapon equip on Faralda and on the FF player, the OARE spank and peg transitions, sequence balance.

## Changes in revision 3 (critique 2)

- MF1: no furniture words on the bent-over OARE scenes. The retake has "hands on your knees" and finishes "onto her floor" or "bent double". Destruction MF ice-release and FF lightning, rushed and spark-release have "bends forward" instead of the desk. The ledger stays on her desk as a prop only.
- MF2: `destruction-hard` starts only in 01EB74 (her quarters).
- MF3: retake `dismissed` sets pending 1, dawns 0 and result 0. The makeup comes back after four new dawns, and the line now says so ("Come back in four days… With the ruler first."). Checked in preview_quest: the retake is refused right after `dismissed` and the dawn counter restarts.
- MF4: q1-wrong says "Stamina. Frost takes stamina." Q2's answer is no longer given away.
- MF5: restoration `test → count → release` and `assisted-test → count-assisted → release-assisted`. The count beats hold the climax, the release beats fire it, and both have noBack (SHOULD 9). The same split is applied to retake `answered → answered-finish` and hard `heard → heard-finish` (MF and FF).
- MF6: hard MF `heard` has "her hands pinning your wrists". In after-class, Colette pats "the rug across from her" and puts her forehead on her knees.
- SHOULD 1: retake `summons` uses OARE_Standing. SHOULD 2: Colette's `broke` is now sad, keeps praising, and ends with "I'll write 'diligent'… Everyone gets diligent." SHOULD 3: start hours are Faralda 20-23 (destruction, destruction-vouched, destruction-hard, retake, retake-late), Colette's restoration 15-20 and soft-night 19-23. The bridge has a guard's torch instead of a lantern and no hour limit. SHOULD 4 (S14): frost demand "Well? Don't make me ask twice.", lightning "Faster. ...No. Don't you dare listen to me." SHOULD 6: q3-marked opens with "Magicka. Acceptable. You're still marked.", and the stroke rule is stated correctly. SHOULD 7: q1-right has a palm spank ("The ruler is for theory. This is for you."). SHOULD 8: FF bridge stone is "wet with snowmelt", and destruction `late` says "Get dressed. You'll keep."
- Not done: SHOULD 5 (specialty-gated lines) and SHOULD 10 (missed-bridge nod). Both need per-line conditions.
- Verification: check 0 errors, 46 warnings (the 4 new ones are OARE fallback warnings and story-ends-on-climax warnings for the new split beats). would_play M and F on all 8 stories, covering the retake marked, answered and dismissed routes, hard `heard`, both restoration routes, destruction frost and rushed, the bridge, after-class, soft-night and enrolment. Two preview_quest runs: M fail route with hours (restoration refused at 20:00 and played at 15:00; retake refused at 15:00 and open at 20:00; soft-night), and F dismissed → re-count loop. export_esp: 56 records, lint clean, form ids unchanged. Pre-edit backup: `backups\20261205-guild-college-pre-critique2`.

## Changes in revision 2

- M1 retake rebuilt as a real punishment: spanking with a ruler, then the strap, three questions with wrong-answer paths, ruined or denied finishes. Faralda stays cold; "acceptable" is her only praise.
- M2 FF soft-night touch line fixed. M3 FF broke has no player speech in a domination scene. M4 destruction opens on the locked door, no "that evening". M5 bridge release no longer re-triggers climax. M6 FF bold line fixed.
- Destruction-hard is a separate, rougher story where Faralda takes over (facesitting, footjob, throat, Tolfdir at the door) with three real outcomes.
- FF destruction has facesitting and strap-on routes instead of fingering only.
- Colette's vow: winning gives a release on her count; breaking it continues into overstimulation.
- Colette choices: after-class margin choice, soft-night fork (flags set), praise lines.
- Promised kinks happen in beats: frost on nipples (destruction frost), cut-and-heal (restoration assisted), being heard (bridge guard, hard door).
- Quest: retake runs at 40-59 and moves to 50, plus `retake-late` after 60 (S13); next-day Colette night via `colette-dawn` (S10); vouched reply (S12); Conjuration removed (S11).
- S15 in part: `held` / `held-assisted` now have distinct release beats and `excellent` has its own payoff; `pass` / `early` / `late` still share a closing shape.
- Not done: S14 (the destruction pace choice is still telegraphed by "Faster"); specialty weighting and aggregate credit are still future work.

## Conjuration ticket 1 (contract with a dremora)

- **Entry:**
  - Mirabelle's enrolment `school` beat has a third choice, "Conjuration" (sets `osvg.col.spec` 3), in both MF and FF.
  - Phinis Gestor starts the practical.
    - `practicals/conjuration-spec`: stage >=20, spec 3.
    - `practicals/conjuration`: stage >=40, any other spec.
  - Both starts run 20:00-23:00 at 01EB74/01EB79, indoors, with contract 0.
  - The ticket is its own quest, `conjuration` (10 summoned / 20 overtime / 30 done), so the practicals stage gates are untouched.
- **Contract** (`osvg-col-conj-contract`, MF + MM versions): three pages, and you sign one clause on each:
  - dawn / harm
  - obey / silent
  - leave / touch
  
  The story's end sets `osvg.do` 330 and `osvg.arg.index` (1 = F dremora for an M player, 2 = M dremora for an F player).
- **Dremora** (interact "Face", GuildOverhaul.esp 00082A / 00082B, pairing MF): the start picks the first story that can play.
  - `*-taken`: obey unsigned → silent is signed, so the dremora is muted and leads. The F dremora pegs (OARE `* + *`, strap-on equip). The M dremora is rough, with hair pulling.
  - `*-lead`: the player leads and the dremora is bored aloud and bites. A fork to take over.
  - When dawn is signed, the end sets stage 30, dismisses (340) and grades (`osvg.do` 120, school 3).
  - When dawn is unsigned, the end sets stage 20 and `osvg.col.conj.overtime` 1 instead. A "Dismiss" prompt then plays overtime:
    - `*-overtime-word` (leave signed): the word sends the dremora from Phinis, not from you.
    - `*-overtime`: the coda decides the grade.
    
    Both run rough until dawn, with "livestock"/"scrap" nicknames and Phinis's quill.
- **Shape:**
  - Each story has 14-16 beats, 2-3 forks and an optional coda ("again" / "more" vs "stay down").
  - noBack is set after the climax.
  - The dom ends the scene ("Enough. I've had my use of you.").
  - The afterglow is the dremora's contempt or curiosity and Phinis's notes.
- **Grade:** grade flags are set on the fork choices (`osvg.col.grade.conjuration` 0/1/2 + `osvg.arg.grade` 1/2/3). They are applied by the helper on the final dismissal only, so there is no double grade.
- **Intensity pass (user feedback):**
  - Explicit, sensory lines in every sex beat.
  - Each climax runs over 2-3 lines.
  - Mid-scene clause arguments are replaced with dirty talk. The setup talk stays in the contract scene.
- **Text:**
  - Each story is 900-1300 words over all branches; one playthrough is about 700-1000.
  - The player has 29-40% of the lines.
  - In the mute `taken` routes the narrator has 57% of the lines, because the dremora can't speak.
- **Verification:**
  - check: 0 errors.
  - Remaining warnings: OARE/Anub's scenes without fallbacks, "big step" jumps, "sex before its choices" on the climax forks.
  - preview_quest:
    - M: Mirabelle (Conjuration) → Phinis → noterm-she (taken) → overtime-she (word), stage 30, grade 2.
    - F: Phinis → term-he (lead), stage 30.
  - would_play: M on she-lead, F on he-overtime.
  - export_esp: 85 records, light, masters Skyrim.esm + GuildOverhaul.esp, lint clean.
- **Requirements:** Open Animations RE (pegging, holding), Anub's (SwordCg, Rune, Mbf, Amazon, Anubfemdom, Facesit, TiedGentle, Anubdoggystyle), Billyy Layarmg, Leito anal, MLC.
- **Not tested in game:**
  - The 330 summon and the interact prompt on the summoned dremora.
  - The strap-on on the F dremora, and mute.
  - That the dremora stays between part one and the overtime part.
  - The 340 dismiss timing.

### Conjuration revision 2 (critique 1)

The text now uses the new in-story conditions: `requires` on lines, on choices and on conditional `next`.

**Must-fixes:**

- **M1:** the lead bite only plays with harm 0. With harm 1 she bares her teeth and the clause holds ("such a bitable little wrist"). Phinis's notes follow the same flag.
- **M2:** on the no-dawn path, part 1 ends at a new `hook` beat in all four part-1 stories: no dressing, no report, and "You never wrote a dawn... try to dismiss me". In the mute routes the hook is a lip-read *Dawn?*. The overtime is now the only ending.
- **M3:** in the overtime-word opening, the dismissal fails because "your word has to mean it", and the player's thought admits it doesn't.
- **M4:** Phinis gets a page-2 plant ("Will and voice bind the act. Time, temper and touch bind the stay"). The overtime opening has lines for each case:
  - obey 1: she obeys to the letter ("Stop what? Be precise.").
  - silent 1: "Did you miss my mouth?"
  - obey 0: "you never asked me to obey".
- **M5:** the `look` branch sets `osvg.col.conj.quill` 1. The ending then has the broken quill and "I'll grade you from memory".
- **M6:** `pace` is now "Make her/him wait", 2 beats (`pace`, `pace2`): the player edges the dremora until she or he says please. Grade 2.
- **M7:** "had my use of you" appears once per route. The taken exits, `more` and `more2` have their own images.
- **M8:** in `*-overtime` the grade is on beg (1) / bite (2), and the coda gives no grade.

**Should-fixes done:**

- **S1:**
  - Endings differ by route: lead ends with the player's last word, taken ends with Phinis, overtime-word ends with the quill or the hour count.
  - he-overtime has no Phinis and ends on "Curiosity... Don't tell your mage."
  - The "I'm not telling him" lines are gone.
- **S2:** he-lead rewritten in its own words: taunt, lay, hard, hard2, over2, again, again2, after, notes.
- **S3:** the player has the last word in pin2, again2 and after ("Kneel. Kiss my hand. Then go.").
- **S4:** hair pulling cut to about 4 beats on the F-player routes. Replaced with a knee between the shoulder blades, a hand on the back, a forearm and a pinned arm.
- **S5:** lip-read dirty talk in command2, carry2 and offer2.
- **S7, S8 (in part), S9:** "bought me until dawn" / "for how long, you didn't write".
- **S10:** taken grades are now Command 1, Push back / Offer 2.
- **S11:** finish has an over-branch line.
- **S12:** the enrolment thought is fixed.
- **S13:** "Hall of Countenance" removed.

**Not done:** S6 (furniture: the stories have no furniture setup) and S5.2 (Phinis has no cast slot in the sex stories).

**Verification:**

- check: 0 errors. The new warnings are false-positive "near duplicates" on the alternative conditional lines.
- MCP `would_play`/`preview_quest` with choices crash on in-story `requires` (`W.requirementsPass is not a function`): the running Studio server has stale JS. Routes were walked instead with the Studio's own `effects.js` walk in Node, using a flag evaluator. Ten paths were walked, covering she/he × lead/taken × dawn 0/1, both overtimes, beg/bite, word/look and harm 0/1. All paths end; one playthrough is 590-960 words.
- export_esp: 85 records, lint clean.

**Backup:** `backups\20261205-guild-college-pre-conj-critique1`.

### Conjuration revision 3 (critique 2)

- **N1:** he-lead sets `osvg.col.conj.begged` 0 at `arrive` and 1 at `beg` / `pace2`. "That you said please" and "reduced to pleading" now require `begged` 1. With `begged` 0 the lines are "folded you in half and you came when she told you to" and "Subject finished on command".
- **N2:** he-lead's `lay` choices now set `osvg.col.conj.over`. In both lead stories, "Summoner led throughout" requires `over` 0, and `over` 1 has its own Phinis line. The bite / clause note is now a separate line gated on harm.
- **Verified:**
  - `tools/check-scripts.js`: OK, 0 errors.
  - The Node walk covers 6 lead routes: tease+hard, beg+hard, tease+wait, beg+over, she over and she pin, with harm 0 and 1. Every line is right on each.
- **Not run:**
  - MCP `would_play`/`check`: the Studio tab still holds a stale pack. It lists only the two contract stories and no page-2 plant, so I made no MCP calls that write.
  - The plugin wasn't re-exported: `quests.json` is unchanged since the last export, and story text is not in the ESP.

### Conjuration revision 4 (Astra)

Astra's 16 line polishes are kept.

- **Obedience consequence:** in all four overtimes, `refuse` goes to a new `order` beat when obey is 1 (conditional `next`). The player gives one order, and the dremora follows its exact wording ("Make me come." / "Go slow.", flag `osvg.col.conj.order` 1/2, reset to 0 in `refuse`).
  - "Make me come" gets a fast, merciless climax: "You said come. You didn't say enjoy it, and you didn't say once."
  - "Go slow" gets slow torment "every time you get close".
  - The `after` line pays it off: "Now I decide that order is finished / that's enough."
  - With obey 0 the beat is skipped.
- **Journal:** the stage 20 and 30 entries no longer have anyone speak or take notes, so they fit the silent and snapped-quill branches.
- **Verified:** check-scripts OK (0 errors). The Node walk covered 6 overtime routes (obey 1 with both orders, obey 0, she/he, word/look). CLI export_esp: 85 records, lint clean.
- **Backup:** `backups\20261205-guild-college-pre-conj-astra`.
- **Brothers coda:** deferred.
