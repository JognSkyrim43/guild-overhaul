# Mod metrics

Packs: guild-companions. Scripts: 11 (8 main stories, 3 versions). Scene data: 9869 installed scenes (23 mods scanned).

## 1. Structure

| pack | stories | versions | beats | choice beats | choices | forks/story | paths | avg beats/path | shortest | longest | optional continuations | ending beats | noBack beats | `then` links |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| guild-companions | 8 | 3 | 210 | 34 | 70 | 4.2 | 118 | 10.9 | 8 | 13 | 0 | 13 | 58 | 0 |

_Counts beats, choices and paths over all scripts incl. versions (the M/F/FF/MM rewrites of a main story); stories = main scripts. Forks = beats with 2+ choices. Optional continuation = a choice within 3 beats of the end where one option runs 2+ beats longer than the shortest one._

### Per story

| script | quest | pairing | player | beats | forks | choices | paths | avg | min | max | contin. | ends | noBack | lines | words |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| osvg-cmp-caught | prey | MF | M | 20 | 2 | 5 | 30 | 11.8 | 11 | 13 | 0 | 1 | 7 | 84 | 1425 |
| ↳ osvg-cmp-caught-ff | prey | FF | ? | 20 | 2 | 5 | 30 | 11.8 | 11 | 13 | 0 | 1 | 7 | 85 | 1352 |
| osvg-cmp-dice | whelp | MFF | M | 18 | 3 | 6 | 8 | 12.5 | 12 | 13 | 0 | 1 | 5 | 83 | 1417 |
| osvg-cmp-dice-mmf | whelp | MMF | F | 17 | 3 | 6 | 8 | 11.5 | 11 | 12 | 0 | 1 | 5 | 72 | 1107 |
| osvg-cmp-farkas | whelp | MF | F | 14 | 2 | 4 | 4 | 10.5 | 10 | 11 | 0 | 2 | 3 | 63 | 1059 |
| ↳ osvg-cmp-farkas-mm | whelp | MM | ? | 12 | 2 | 4 | 4 | 9 | 9 | 9 | 0 | 2 | 3 | 55 | 949 |
| osvg-cmp-spar | whelp | MF | M | 22 | 4 | 8 | 6 | 10.8 | 9 | 12 | 0 | 1 | 6 | 109 | 1656 |
| osvg-cmp-spar-athis | whelp | MF | ? | 22 | 4 | 8 | 6 | 11 | 10 | 12 | 0 | 1 | 6 | 98 | 1416 |
| ↳ osvg-cmp-spar-athis-mm | whelp | MM | M | 20 | 4 | 8 | 6 | 10.5 | 8 | 12 | 0 | 1 | 6 | 91 | 1360 |
| osvg-cmp-yard | whelp | MF | M | 23 | 4 | 8 | 8 | 10.5 | 10 | 11 | 0 | 1 | 5 | 120 | 2066 |
| osvg-cmp-yard-vilkas | whelp | MF | ? | 22 | 4 | 8 | 8 | 10.2 | 10 | 11 | 0 | 1 | 5 | 111 | 1759 |

Main stories without an optional continuation: osvg-cmp-caught, osvg-cmp-dice, osvg-cmp-dice-mmf, osvg-cmp-farkas, osvg-cmp-spar, osvg-cmp-spar-athis, osvg-cmp-yard, osvg-cmp-yard-vilkas.

### Quests

| pack | quest | type | stages | starts | stories |
|---|---|---|---|---|---|
| guild-companions | whelp | side | 4 | 11 | osvg-cmp-dice, osvg-cmp-dice-mmf, osvg-cmp-farkas, osvg-cmp-spar, osvg-cmp-spar-athis, osvg-cmp-yard, osvg-cmp-yard-vilkas |
| guild-companions | prey | side | 3 | 4 | osvg-cmp-caught |

## 2. Pacing

| script | lines | lines/beat | words/line | beats w/o lines | first explicit beat (avg % into path) | first choice (avg % into path) | beats after last explicit (longest path) | explicit scene beats |
|---|---|---|---|---|---|---|---|---|
| osvg-cmp-caught | 84 | 4.2 | 17.0 | 0 | 28% | 47% | 1 | 15 |
| osvg-cmp-caught-ff | 85 | 4.2 | 15.9 | 0 | 28% | 47% | 1 | 15 |
| osvg-cmp-dice | 83 | 4.6 | 17.1 | 0 | 26% | 9% | 1 | 12 |
| osvg-cmp-dice-mmf | 72 | 4.2 | 15.4 | 0 | 29% | 10% | 1 | 10 |
| osvg-cmp-farkas | 63 | 4.5 | 16.8 | 0 | 21% | 21% | 3 | 8 |
| osvg-cmp-farkas-mm | 55 | 4.6 | 17.3 | 0 | 38% | 25% | 2 | 6 |
| osvg-cmp-spar | 109 | 5.0 | 15.2 | 0 | 41% | 21% | 1 | 15 |
| osvg-cmp-spar-athis | 98 | 4.5 | 14.4 | 0 | 40% | 20% | 1 | 15 |
| osvg-cmp-spar-athis-mm | 91 | 4.5 | 14.9 | 0 | 43% | 22% | 1 | 13 |
| osvg-cmp-yard | 120 | 5.2 | 17.2 | 0 | 32% | 11% | 1 | 17 |
| osvg-cmp-yard-vilkas | 111 | 5.0 | 15.8 | 0 | 32% | 11% | 1 | 15 |

Mod: 4.6 lines per beat, 16.0 words per line.

## 3. Scenes

Distinct scenes used: **130** over 185 scene-beats.

### Usage per scene id

explicit = the scene has a sexual act; neutral = standing / kissing / holding / idle.

| scene | kind | beats | stories | used in |  |  |
|---|---|---|---|---|---|---|
| OCR_MF_StandingConversationLoop | neutral | 16 | 6 | osvg-cmp-caught, osvg-cmp-farkas, osvg-cmp-spar, osvg-cmp-spar-athis, osvg-cmp-yard, osvg-cmp-yard-vilkas | **shared** |  |
| OCR_MF_BasicIdle | neutral | 6 | 2 | osvg-cmp-spar, osvg-cmp-spar-athis | **shared** |  |
| OARE_MaleLyingHJ | explicit | 5 | 3 | osvg-cmp-farkas, osvg-cmp-spar, osvg-cmp-spar-athis | **shared** |  |
| BillyyCg2squatt-4 | explicit | 4 | 1 | osvg-cmp-caught |  |  |
| OARE_SittingFellatio | explicit | 4 | 2 | osvg-cmp-farkas, osvg-cmp-spar-athis | **shared** |  |
| OARE_ThighfuckFromBehind | explicit | 4 | 1 | osvg-cmp-spar-athis |  |  |
| tt_fmm_regular | neutral | 3 | 1 | osvg-cmp-dice-mmf |  |  |
| AnubsAfBedP-1 | neutral | 3 | 1 | osvg-cmp-farkas |  |  |
| OARE_StandingTwoHandsHoldingKiss | neutral | 3 | 3 | osvg-cmp-farkas, osvg-cmp-yard, osvg-cmp-yard-vilkas | **shared** |  |
| OARE_MountedGrind | explicit | 3 | 2 | osvg-cmp-farkas, osvg-cmp-spar-athis | **shared** |  |
| OARE_GentleEmbrace | neutral | 3 | 2 | osvg-cmp-farkas, osvg-cmp-yard-vilkas | **shared** |  |
| BillyyCgfemdom2-1 | explicit | 2 | 2 | osvg-cmp-caught, osvg-cmp-yard | **shared** |  |
| BillyySide2-3 | explicit | 2 | 1 | osvg-cmp-caught |  |  |
| OCR_FM_StandingConversationLoop | neutral | 2 | 1 | osvg-cmp-caught |  |  |
| LeitoLesbian1-4 | explicit | 2 | 1 | osvg-cmp-caught |  |  |
| BillyyLcfingmiss-4 | explicit | 2 | 1 | osvg-cmp-caught |  |  |
| BillyyLcunn3-2 | explicit | 2 | 1 | osvg-cmp-caught |  |  |
| tt_ffm_regular | neutral | 2 | 1 | osvg-cmp-dice |  |  |
| OARE_FKneeling_FellatioHoldingLegs | explicit | 2 | 2 | osvg-cmp-farkas, osvg-cmp-spar-athis | **shared** |  |
| BillyySpoona-3 | explicit | 2 | 1 | osvg-cmp-spar-athis |  |  |
| OARE_HoldingGropingButt | neutral | 2 | 2 | osvg-cmp-yard, osvg-cmp-yard-vilkas | **shared** |  |
| BillyyYokecowgirl-1 | explicit | 2 | 1 | osvg-cmp-yard-vilkas |  |  |
| BillyyYokecowgirl-2 | explicit | 2 | 1 | osvg-cmp-yard-vilkas |  |  |
| BillyyStandcunn-1 | explicit | 1 | 1 | osvg-cmp-caught |  |  |
| BillyyStandcunn-3 | explicit | 1 | 1 | osvg-cmp-caught |  |  |
| BillyyCgfemdom2-3 | explicit | 1 | 1 | osvg-cmp-caught |  |  |
| BillyyCg2squatt2-1 | explicit | 1 | 1 | osvg-cmp-caught |  |  |
| BillyyAcg-1 | explicit | 1 | 1 | osvg-cmp-caught |  |  |
| BillyyAcg-2 | explicit | 1 | 1 | osvg-cmp-caught |  |  |
| BillyyCg2squatt-3 | explicit | 1 | 1 | osvg-cmp-caught |  |  |
| BillyySide2-1 | explicit | 1 | 1 | osvg-cmp-caught |  |  |
| BillyyLccunnknl-1 | explicit | 1 | 1 | osvg-cmp-caught |  |  |
| BillyyLccunnknl-3 | explicit | 1 | 1 | osvg-cmp-caught |  |  |
| LeitoLesbian1-3 | explicit | 1 | 1 | osvg-cmp-caught |  |  |
| BillyyLtrib2-3 | explicit | 1 | 1 | osvg-cmp-caught |  |  |
| BillyyLtrib2-4 | explicit | 1 | 1 | osvg-cmp-caught |  |  |
| BillyyLcfingmiss-1 | explicit | 1 | 1 | osvg-cmp-caught |  |  |
| BillyyLcfingmiss-3 | explicit | 1 | 1 | osvg-cmp-caught |  |  |
| BillyyLtrib2-2 | explicit | 1 | 1 | osvg-cmp-caught |  |  |
| BillyyLcunn3-1 | explicit | 1 | 1 | osvg-cmp-caught |  |  |
| Billyy3pffmkdb-1 | explicit | 1 | 1 | osvg-cmp-dice |  |  |
| Billyy3pffmkdb-5 | explicit | 1 | 1 | osvg-cmp-dice |  |  |
| Billyy3pffmkdb-6 | explicit | 1 | 1 | osvg-cmp-dice |  |  |
| Billyy3pffmdogside-2 | explicit | 1 | 1 | osvg-cmp-dice |  |  |
| Billyy3pffmdogside-4 | explicit | 1 | 1 | osvg-cmp-dice |  |  |
| Billyy3pffmdogside-5 | explicit | 1 | 1 | osvg-cmp-dice |  |  |
| Billyy3pffmmisf-2 | explicit | 1 | 1 | osvg-cmp-dice |  |  |
| Billyy3pffmmisf-3 | explicit | 1 | 1 | osvg-cmp-dice |  |  |
| Billyy3pffmdogmiss-2 | explicit | 1 | 1 | osvg-cmp-dice |  |  |
| Billyy3pffmkdb-2 | explicit | 1 | 1 | osvg-cmp-dice |  |  |
| Billyy3pffmkdb-3 | explicit | 1 | 1 | osvg-cmp-dice |  |  |
| Billyy3pffmfacefuck-2 | explicit | 1 | 1 | osvg-cmp-dice |  |  |
| LeitoMmf2-1 | explicit | 1 | 1 | osvg-cmp-dice-mmf |  |  |
| Billyy3pdoublebj-3 | explicit | 1 | 1 | osvg-cmp-dice-mmf |  |  |
| Billyy3pydoggydp-1 | explicit | 1 | 1 | osvg-cmp-dice-mmf |  |  |
| Billyy3pydoggydp-3 | explicit | 1 | 1 | osvg-cmp-dice-mmf |  |  |
| Billyy3pydoggydp-4 | explicit | 1 | 1 | osvg-cmp-dice-mmf |  |  |
| Billyy3pydogspit-1 | explicit | 1 | 1 | osvg-cmp-dice-mmf |  |  |
| Billyy3pacowspit-2 | explicit | 1 | 1 | osvg-cmp-dice-mmf |  |  |
| Billyy3pacowspit-4 | explicit | 1 | 1 | osvg-cmp-dice-mmf |  |  |
| Billyy3p69a-3 | explicit | 1 | 1 | osvg-cmp-dice-mmf |  |  |
| Billyy3p69a-4 | explicit | 1 | 1 | osvg-cmp-dice-mmf |  |  |
| BillyyBlaysidebj-1 | explicit | 1 | 1 | osvg-cmp-farkas |  |  |
| BillyyBlaysidebj-2 | explicit | 1 | 1 | osvg-cmp-farkas |  |  |
| BillyyBlaysidebj-3 | explicit | 1 | 1 | osvg-cmp-farkas |  |  |
| AnubsBed69-2 | explicit | 1 | 1 | osvg-cmp-farkas |  |  |
| AnubsABedBoobjob-2 | explicit | 1 | 1 | osvg-cmp-farkas |  |  |
| AnubsBedEdge-5 | explicit | 1 | 1 | osvg-cmp-farkas |  |  |
| AnubsAfBedP-5 | explicit | 1 | 1 | osvg-cmp-farkas |  |  |
| AnubsAfBedP-6 | explicit | 1 | 1 | osvg-cmp-farkas |  |  |
| tt_fm_bed | neutral | 1 | 1 | osvg-cmp-farkas |  |  |
| tt_fm_bed_regular | neutral | 1 | 1 | osvg-cmp-farkas |  |  |
| OARE_HandjobKiss | explicit | 1 | 1 | osvg-cmp-farkas |  |  |
| OARE_CuddleFromBehind | neutral | 1 | 1 | osvg-cmp-farkas |  |  |
| BillyyDogbj-2 | explicit | 1 | 1 | osvg-cmp-spar |  |  |
| BillyyDogbj-3 | explicit | 1 | 1 | osvg-cmp-spar |  |  |
| BillyyDoganal2-1 | explicit | 1 | 1 | osvg-cmp-spar |  |  |
| BillyyDoganal2-2 | explicit | 1 | 1 | osvg-cmp-spar |  |  |
| BillyyDoganal2-3 | explicit | 1 | 1 | osvg-cmp-spar |  |  |
| BillyyDoganal2-4 | explicit | 1 | 1 | osvg-cmp-spar |  |  |
| BillyyLayanal-2 | explicit | 1 | 1 | osvg-cmp-spar |  |  |
| BillyyLayanal-4 | explicit | 1 | 1 | osvg-cmp-spar |  |  |
| BillyyFacesitcunn2-1 | explicit | 1 | 1 | osvg-cmp-spar |  |  |
| BillyyFacesitcunn2-2 | explicit | 1 | 1 | osvg-cmp-spar |  |  |
| BillyyFacesitcunn2-4 | explicit | 1 | 1 | osvg-cmp-spar |  |  |
| BillyyFacesitcunn2-3 | explicit | 1 | 1 | osvg-cmp-spar |  |  |
| BillyyCrabunder-2 | explicit | 1 | 1 | osvg-cmp-spar |  |  |
| BillyyCrabunder-4 | explicit | 1 | 1 | osvg-cmp-spar |  |  |
| BillyyStandcunn-2 | explicit | 1 | 1 | osvg-cmp-spar-athis |  |  |
| BillyyStandcunn-4 | explicit | 1 | 1 | osvg-cmp-spar-athis |  |  |
| BillyyCcg-1 | explicit | 1 | 1 | osvg-cmp-spar-athis |  |  |
| BillyyCcg-2 | explicit | 1 | 1 | osvg-cmp-spar-athis |  |  |
| BillyyYcg-1 | explicit | 1 | 1 | osvg-cmp-spar-athis |  |  |
| BillyyCg2squatt2-3 | explicit | 1 | 1 | osvg-cmp-spar-athis |  |  |
| BillyyRevlotus2-2 | explicit | 1 | 1 | osvg-cmp-spar-athis |  |  |
| BillyyRevlotus2-3 | explicit | 1 | 1 | osvg-cmp-spar-athis |  |  |
| BillyyCkneelbj-2 | explicit | 1 | 1 | osvg-cmp-spar-athis |  |  |
| BillyyCkneelbj-3 | explicit | 1 | 1 | osvg-cmp-spar-athis |  |  |
| BillyySpoona-1 | explicit | 1 | 1 | osvg-cmp-spar-athis |  |  |
| BillyySpoona-2 | explicit | 1 | 1 | osvg-cmp-spar-athis |  |  |
| BillyySpoona-4 | explicit | 1 | 1 | osvg-cmp-spar-athis |  |  |
| OARE_KneelingTongueFellatio | explicit | 1 | 1 | osvg-cmp-spar-athis |  |  |
| OARE_HoldingChinKiss | neutral | 1 | 1 | osvg-cmp-yard |  |  |
| BillyyAkneelbj-2 | explicit | 1 | 1 | osvg-cmp-yard |  |  |
| BillyyAkneelbj-3 | explicit | 1 | 1 | osvg-cmp-yard |  |  |
| BillyyAside-2 | explicit | 1 | 1 | osvg-cmp-yard |  |  |
| BillyyAside-3 | explicit | 1 | 1 | osvg-cmp-yard |  |  |
| BillyySpooningfacing-3 | explicit | 1 | 1 | osvg-cmp-yard |  |  |
| BillyyAside-4 | explicit | 1 | 1 | osvg-cmp-yard |  |  |
| BillyyDoggy1-3 | explicit | 1 | 1 | osvg-cmp-yard |  |  |
| BillyyDoggy1-4 | explicit | 1 | 1 | osvg-cmp-yard |  |  |
| BillyyStandcunn2-1 | explicit | 1 | 1 | osvg-cmp-yard |  |  |
| BillyyStandcunn2-5 | explicit | 1 | 1 | osvg-cmp-yard |  |  |
| BillyyAmazon-1 | explicit | 1 | 1 | osvg-cmp-yard |  |  |
| BillyyAmazon-3 | explicit | 1 | 1 | osvg-cmp-yard |  |  |
| BillyyAmazon-4 | explicit | 1 | 1 | osvg-cmp-yard |  |  |
| BillyyAmazon2-2 | explicit | 1 | 1 | osvg-cmp-yard |  |  |
| BillyyCgfemdom2-2 | explicit | 1 | 1 | osvg-cmp-yard |  |  |
| BillyyAmazon2-1 | explicit | 1 | 1 | osvg-cmp-yard |  |  |
| OStim2PLyingCunnilingusLegLockMF | explicit | 1 | 1 | osvg-cmp-yard-vilkas |  |  |
| OStim2PLyingCunnilingusMF | explicit | 1 | 1 | osvg-cmp-yard-vilkas |  |  |
| BillyyLotuscrab-1 | explicit | 1 | 1 | osvg-cmp-yard-vilkas |  |  |
| BillyyLotuscrab-2 | explicit | 1 | 1 | osvg-cmp-yard-vilkas |  |  |
| BillyyKneelbj4-2 | explicit | 1 | 1 | osvg-cmp-yard-vilkas |  |  |
| BillyyKneelbj4-4 | explicit | 1 | 1 | osvg-cmp-yard-vilkas |  |  |
| BillyySide-1 | explicit | 1 | 1 | osvg-cmp-yard-vilkas |  |  |
| BillyySide-3 | explicit | 1 | 1 | osvg-cmp-yard-vilkas |  |  |
| BillyySide-4 | explicit | 1 | 1 | osvg-cmp-yard-vilkas |  |  |
| BillyySide-2 | explicit | 1 | 1 | osvg-cmp-yard-vilkas |  |  |
| AnubsAfASide-2 | explicit | 1 | 1 | osvg-cmp-yard-vilkas |  |  |

**Same scene in 2+ stories: 10** of 130 scenes.

### Act categories (beats whose scene has the act; one beat counts once per category)

| category | beats | of all beats |
|---|---|---|
| vaginal sex | 59 | 28% |
| blowjob / deepthroat | 29 | 14% |
| cunnilingus | 22 | 10% |
| anal sex | 16 | 8% |
| handjob | 11 | 5% |
| tribbing / grinding | 8 | 4% |
| fingering / toying / fisting | 6 | 3% |
| masturbation | 5 | 2% |
| boob / thigh / butt job | 5 | 2% |
| spanking / slapping | 1 | 0% |
| hair pulling | 1 | 0% |
| nipple / breast play | 1 | 0% |

Explicit-scene beats: 141.

### OStim action types (beats)

| action type | beats | category |
|---|---|---|
| vaginalsex | 59 | vaginal sex |
| mounting | 25 | vaginal sex |
| blowjob | 25 | blowjob / deepthroat |
| holdinghip | 21 | holding / hugging / cuddling |
| holdingthigh | 17 | holding / hugging / cuddling |
| analsex | 16 | anal sex |
| cunnilingus | 13 | cunnilingus |
| handjob | 11 | handjob |
| holdinghead | 10 | holding / hugging / cuddling |
| holdingleg | 10 | holding / hugging / cuddling |
| kissing | 9 | kissing |
| holdingbody | 9 | holding / hugging / cuddling |
| lickingvagina | 7 | cunnilingus |
| holdinghand | 6 | holding / hugging / cuddling |
| tribbing | 5 | tribbing / grinding |
| femalemasturbation | 5 | masturbation |
| hug | 5 | holding / hugging / cuddling |
| teasing | 5 | spectating / sleeping / idle |
| hugging | 4 | holding / hugging / cuddling |
| holdingarm | 4 | holding / hugging / cuddling |
| pattinghead | 4 | holding / hugging / cuddling |
| thighjob | 4 | boob / thigh / butt job |
| vaginalfingering | 3 | fingering / toying / fisting |
| gropingbutt | 3 | groping |
| grindingpenis | 3 | tribbing / grinding |
| kissingfoot | 2 | kissing |
| undress_head_minus_circlet_target | 2 | spectating / sleeping / idle |
| vulvallicking | 2 | cunnilingus |
| vulvalrubbing | 2 | fingering / toying / fisting |
| penilelicking | 2 | blowjob / deepthroat |
| spanking | 1 | spanking / slapping |
| gropingtesticles | 1 | groping |
| pullinghair | 1 | hair pulling |
| deepthroat | 1 | blowjob / deepthroat |
| deepthroating | 1 | blowjob / deepthroat |
| boobjob | 1 | boob / thigh / butt job |
| holdingneck | 1 | holding / hugging / cuddling |
| gropingbreast | 1 | nipple / breast play |
| lickingpenis | 1 | blowjob / deepthroat |
| leglock | 1 | spectating / sleeping / idle |

### Act mix per main story (beats)

| story | vaginal sex | blowjob / deepthroat | cunnilingus | anal sex | handjob | tribbing / grinding | fingering / toying / fisting | masturbation | boob / thigh / butt job | spanking / slapping |
|---|---|---|---|---|---|---|---|---|---|---|
| osvg-cmp-caught | 13 |  | 2 |  |  |  |  |  |  |  |
| osvg-cmp-dice | 6 | 4 | 1 |  | 3 |  | 1 | 1 |  |  |
| osvg-cmp-dice-mmf | 6 | 7 | 3 | 5 | 1 |  |  |  |  |  |
| osvg-cmp-farkas | 3 | 3 |  |  | 1 |  |  |  | 1 |  |
| osvg-cmp-spar | 2 | 2 | 4 | 6 | 1 |  |  |  |  |  |
| osvg-cmp-spar-athis | 6 | 2 | 2 | 5 |  |  |  |  |  |  |
| osvg-cmp-yard | 13 | 2 | 2 |  |  |  |  |  |  |  |
| osvg-cmp-yard-vilkas | 10 | 2 | 3 |  |  |  | 1 | 1 |  |  |

### Positions, poses, furniture

Actor positions (slot tags of the used scenes): standing 125, kneeling 89, lyingback 67, facingaway 33, sitting 33, squatting 30, lyingside 25, allfours 24, onbottom 12, ontop 12, spreadlegs 12, bendover 11, lyingfront 4

Pose tags: cowgirl 29, doggystyle 16, facesitting 6, prone 5, spitroast 5, spooning 5, missionary 2, sixtynine 2, reversecowgirl 2, piledriver 1

Furniture (scene's furniture, else setup.furniture.type): none 172, bed 13

Scene actor mixes (M/F by slot): MF 89, M? 42, FF 15, MFF 14, MMF 13, ?? 12

### Who leads

| script | leads | from | setup.dominant | explicit acts the player does | explicit acts an NPC does |
|---|---|---|---|---|---|
| osvg-cmp-caught | player | action doers |  | 15 | 8 |
| osvg-cmp-caught-ff | npc | action doers |  | 3 | 16 |
| osvg-cmp-dice | player | setup.dominant | player | 8 | 13 |
| osvg-cmp-dice-mmf | mixed | action doers |  | 13 | 14 |
| osvg-cmp-farkas | mixed | action doers |  | 5 | 3 |
| osvg-cmp-farkas-mm | player | action doers |  | 6 | 0 |
| osvg-cmp-spar | player | action doers |  | 12 | 5 |
| osvg-cmp-spar-athis | npc | action doers |  | 6 | 14 |
| osvg-cmp-spar-athis-mm | npc | action doers |  | 0 | 13 |
| osvg-cmp-yard | player | action doers |  | 15 | 3 |
| osvg-cmp-yard-vilkas | mixed | action doers |  | 8 | 13 |

Main stories by lead: player 4, mixed 3, npc 1.

### Pairing coverage

| pack | story | pairings | pairing:player sex |
|---|---|---|---|
| guild-companions | osvg-cmp-caught | FF, MF | FF:?, MF:M |
| guild-companions | osvg-cmp-dice | MFF | MFF:M |
| guild-companions | osvg-cmp-dice-mmf | MMF | MMF:F |
| guild-companions | osvg-cmp-farkas | MF, MM | MF:F, MM:? |
| guild-companions | osvg-cmp-spar | MF | MF:M |
| guild-companions | osvg-cmp-spar-athis | MF, MM | MF:?, MM:M |
| guild-companions | osvg-cmp-yard | MF | MF:M |
| guild-companions | osvg-cmp-yard-vilkas | MF | MF:? |

Scripts by pairing: MF 6, MM 2, FF 1, MFF 1, MMF 1.

Main stories by pairing: MF 6, MFF 1, MMF 1.

Player sex (the sex of the scene slot the player seats in on the start beat): M 5, ? 4, F 2.

Pairings the mod has but this story lacks: osvg-cmp-caught: ['MFF', 'MM', 'MMF']; osvg-cmp-dice: ['FF', 'MF', 'MM', 'MMF']; osvg-cmp-dice-mmf: ['FF', 'MF', 'MFF', 'MM']; osvg-cmp-farkas: ['FF', 'MFF', 'MMF']; osvg-cmp-spar: ['FF', 'MFF', 'MM', 'MMF']; osvg-cmp-spar-athis: ['FF', 'MFF', 'MMF']; osvg-cmp-yard: ['FF', 'MFF', 'MM', 'MMF']; osvg-cmp-yard-vilkas: ['FF', 'MFF', 'MM', 'MMF'].

## 4. Text

Lines: 971. Narrator 364 (37%), player 276 (28%), characters 331 (34%). Narrator : character ratio 0.60.

| story | lines | narrator | player | characters |
|---|---|---|---|---|
| osvg-cmp-caught | 84 | 37% | 27% | 36% |
| osvg-cmp-dice | 83 | 40% | 24% | 36% |
| osvg-cmp-dice-mmf | 72 | 33% | 29% | 38% |
| osvg-cmp-farkas | 63 | 32% | 35% | 33% |
| osvg-cmp-spar | 109 | 39% | 24% | 38% |
| osvg-cmp-spar-athis | 98 | 35% | 33% | 33% |
| osvg-cmp-yard | 120 | 47% | 22% | 31% |
| osvg-cmp-yard-vilkas | 111 | 40% | 31% | 30% |

### Repeated phrases (3-5 words, in 2+ main stories)

Counted over the distinct lines of each main story, so a version that repeats its main story's text does not count twice. Stopword-only phrases left out; a phrase inside a longer one with the same reach is dropped.

| phrase | stories | occurrences |
|---|---|---|
| round your cock | 4 | 7 |
| the training yard | 4 | 6 |
| slow and deep | 4 | 5 |
| the mead hall | 4 | 4 |
| her own fingers | 3 | 6 |
| set the pace | 3 | 5 |
| hard enough to | 3 | 5 |
| i want to feel | 3 | 4 |
| next time i'll | 3 | 4 |
| with two fingers | 3 | 4 |
| round his cock | 3 | 4 |
| you say nothing | 3 | 4 |
| say nothing you | 3 | 4 |
| a second time | 3 | 4 |
| without a word | 3 | 4 |
| an inch at a time | 3 | 3 |
| beside you and pushes | 3 | 3 |
| back on the furs | 3 | 3 |
| like a fist | 3 | 3 |
| comes first a | 3 | 3 |
| takes your cock | 3 | 3 |
| cock jerks inside | 3 | 3 |
| hand closes on | 3 | 3 |
| through her teeth | 3 | 3 |
| cunt clenching round | 3 | 3 |
| across the table | 3 | 3 |
| under your thumb | 3 | 3 |
| your cunt clenching | 3 | 3 |
| every time you | 2 | 4 |
| like a dog | 2 | 4 |
| what does the winner want | 2 | 3 |
| fingers on her clit | 2 | 3 |
| your cock like | 2 | 3 |
| against your mouth | 2 | 3 |
| her face goes | 2 | 3 |
| and every time | 2 | 3 |
| she grinds against | 2 | 3 |
| mug of mead | 2 | 3 |
| the loaded die | 2 | 3 |
| like a man | 2 | 3 |

### Signature lines (a sentence of 4+ words repeated in 2+ main stories)

| sentence (normalised) | stories | occurrences |
|---|---|---|
| what does the winner want | 2 | 3 |
| the night's not over unless i say so | 2 | 2 |
| upstairs someone drops a tray | 2 | 2 |
| you press it flat to the board six up and look at him | 2 | 2 |
| heavy on one face | 2 | 2 |
| i don't want to | 2 | 2 |

Sentences repeated inside one story: osvg-cmp-caught: "i set the pace" x2; osvg-cmp-caught: "the creek below the whiterun watchtower runs fast and grey with meltwater" x2; osvg-cmp-caught: "you're held right at the edge shaking" x2; osvg-cmp-caught: "her face goes flat" x2; osvg-cmp-caught: "cold makes it last" x2; osvg-cmp-caught: "you know what you want and you said it" x2; osvg-cmp-caught: "that's the rule next time too i pick" x2; osvg-cmp-caught: "you were looking for a woman" x2; osvg-cmp-caught: "you talk too much" x2; osvg-cmp-caught: "but you didn't break" x2; osvg-cmp-caught: "and you pick how" x2; osvg-cmp-caught: "i say you got lucky" x2

### Choice texts used in 2+ stories

| choice text (normalised) | stories | uses |
|---|---|---|
| show the table | 2 | 2 |
| whisper to torvar | 2 | 2 |
| another throw | 2 | 2 |
| the debt's paid | 2 | 2 |
| fight dirty | 2 | 2 |
| fight fair | 2 | 2 |
| let her go | 2 | 2 |
| let him go | 2 | 2 |

Most common line openers (first two words): "you come" 15, "you pull" 9, "you take" 9, "she comes" 8, "you push" 8, "i want" 5, "she shoves" 5, "next time" 5, "you kneel" 5, "he does" 5.

## 5. Climax handling

| script | hold | allow | now | onClimax beats | story onClimax | sequence | excitement | who climaxes (now) |
|---|---|---|---|---|---|---|---|---|
| osvg-cmp-caught | 7 | 1 | 8 | 0 | 0 | 0 | 9 | aela→now 6, player→now 2 |
| osvg-cmp-caught-ff | 7 | 1 | 8 | 0 | 0 | 0 | 9 | aela→now 6, player→now 2 |
| osvg-cmp-dice | 3 | 1 | 7 | 0 | 0 | 0 | 8 | njada→now 2, player→now 3, ria→now 2 |
| osvg-cmp-dice-mmf | 3 | 3 | 9 | 0 | 0 | 0 | 7 | athis→now 3, player→now 3, torvar→now 3 |
| osvg-cmp-farkas | 2 | 0 | 2 | 0 | 0 | 0 | 7 | farkas→now 1, player→now 1 |
| osvg-cmp-farkas-mm | 2 | 0 | 2 | 0 | 0 | 0 | 6 | farkas→now 1, player→now 1 |
| osvg-cmp-spar | 2 | 3 | 7 | 0 | 0 | 0 | 13 | njada→now 3, player→now 4 |
| osvg-cmp-spar-athis | 2 | 2 | 8 | 0 | 0 | 0 | 13 | athis→now 4, player→now 4 |
| osvg-cmp-spar-athis-mm | 2 | 2 | 6 | 0 | 0 | 0 | 11 | athis→now 2, player→now 4 |
| osvg-cmp-yard | 2 | 4 | 8 | 0 | 0 | 0 | 13 | aela→now 4, player→now 4 |
| osvg-cmp-yard-vilkas | 2 | 2 | 7 | 0 | 0 | 0 | 12 | player→now 4, vilkas→now 3 |

Mod totals: excitement 108, now 72, hold 34, allow 19.

Who is made to climax (`now`): NPC/other 40, player 32.

## 6. NPC usage

| character | lines | stories | distinct scenes they speak in |
|---|---|---|---|
| Aela the Huntress | 97 | 2 | 43 |
| Athis | 76 | 2 | 29 |
| Njada Stonearm | 58 | 2 | 28 |
| Farkas | 41 | 1 | 19 |
| Vilkas | 33 | 1 | 17 |
| ria | 13 | 1 | 9 |
| Torvar | 13 | 1 | 8 |

Cast appearances (main stories): Aela the Huntress 2, Njada Stonearm 2, Athis 2, ria 1, Torvar 1, Farkas 1, Vilkas 1.

## 7. Hard / soft

_No story is marked hard or soft (tags, notes, id or title): skipped._

## 8. Kinks

_No kink tags found (no `kinks` array on a story, no `kinks.json` sidecar in a pack folder, no --kinks-json): skipped. Format: `{"story-id": [1, 35, "fem"], "quests": {"quest-id": [..]}}`; numbers as in KINKS.md._

## 9. Rule check: the player gives up where an NPC leads

Design rule: the dominant ends it, not the player. Heuristic: player lines and player choices matching give-up / beg-to-stop phrases ("can't take it", "please stop", "no more", "I give up", "mercy" ...) in a beat where an NPC leads (by the beat's explicit acts, else setup.dominant / the story's lead). Review each: a match is a candidate, not a verdict.

| story | beat | kind | leads | text |
|---|---|---|---|---|
| osvg-cmp-spar-athis | fair | line | npc | Fine. I yield. |
| osvg-cmp-spar-athis | loss-quiet | line | npc | *His cock's stretching my arse and he's yawning. I could make him stop yawning with one word. I don't say it.* |

1 further give-up phrases appear where the player leads (not flagged).

## 10. Imbalance

### Over-used

Explicit scenes: OARE_MaleLyingHJ (5 beats, 3 stories), BillyyCg2squatt-4 (4 beats, 1 stories), OARE_SittingFellatio (4 beats, 2 stories), OARE_ThighfuckFromBehind (4 beats, 1 stories), OARE_MountedGrind (3 beats, 2 stories), BillyyCgfemdom2-1 (2 beats, 2 stories), BillyySide2-3 (2 beats, 1 stories), LeitoLesbian1-4 (2 beats, 1 stories).

Neutral scenes (hubs, openers and closers are expected to repeat): OCR_MF_StandingConversationLoop (16 beats, 6 stories), OCR_MF_BasicIdle (6 beats, 2 stories), tt_fmm_regular (3 beats, 1 stories), AnubsAfBedP-1 (3 beats, 1 stories).

Acts: vaginal sex 36%, blowjob / deepthroat 18%, cunnilingus 13%, anal sex 10%, handjob 7%, tribbing / grinding 5% (share of act-category hits).

Phrases: "round your cock" (4 stories), "the training yard" (4 stories), "slow and deep" (4 stories), "the mead hall" (4 stories), "her own fingers" (3 stories), "set the pace" (3 stories), "hard enough to" (3 stories), "i want to feel" (3 stories).

Poses: cowgirl 29, doggystyle 16, facesitting 6, prone 5, spitroast 5, spooning 5; positions: standing 125, kneeling 89, lyingback 67, facingaway 33, sitting 33.

### Under-used (installed human scenes, none or few used here)

| act category | installed scenes | MF | FF | MM | 3+ | beats used here | of all beats | examples not yet used |
|---|---|---|---|---|---|---|---|---|
| vaginal sex | 1990 | 1567 | 0 | 0 | 414 | 59 | 28% | BDG_Sit_Front_L0, BDG_Sit_Front_L0_01Mast, BDG_Sit_Front_L0_0Mast |
| blowjob / deepthroat | 702 | 422 | 0 | 0 | 264 | 29 | 14% | BDG_TB_Flr_TSB_BLF_R03, BDG_TB_Flr_TSB_BLF_R03_BJ, BDG_TB_Flr_TSB_BLF_R03_BJF |
| fingering / toying / fisting | 517 | 174 | 138 | 0 | 100 | 6 | 3% | BillyyLafingsit-1, BillyyLafingsit-2, BillyyLafingsit-3 |
| cunnilingus | 430 | 149 | 112 | 0 | 157 | 22 | 10% | BillyyLacunnknl-1, BillyyLacunnknl-2, BillyyLacunnknl-3 |
| masturbation | 420 | 169 | 21 | 0 | 134 | 5 | 2% | BDG_Sit_Front_Idle_01Mast, BDG_Sit_Front_Idle_0Mast, BDG_Sit_Front_Idle_1Mast |
| handjob | 386 | 224 | 0 | 0 | 153 | 11 | 5% | BDG_Lay_Idle_Hand, BDG_Lay_Idle_Hand_Kiss, BDG_TB_Flr_TLB_BSF_A0_1HJ |
| anal sex | 355 | 240 | 0 | 0 | 115 | 16 | 8% | BillyyAstanda-1, BillyyAstanda-2, BillyyAstanda-3 |
| boob / thigh / butt job | 136 | 120 | 0 | 0 | 12 | 5 | 2% | BillyyCstand-1, BillyyCpillBehind1-1, BillyyCxcrossFace-5 |
| nipple / breast play | 107 | 74 | 5 | 0 | 18 | 1 | 0% | BillyyLfing1-1, BillyyAcg-5, BillyyCcg-5 |
| cum on body | 88 | 53 | 0 | 0 | 34 | 0 | 0% | BDG_Lay_Idle_Hand, BDG_Lay_Idle_Hand_Kiss, BDG_Sit_Front_Idle_01Mast |
| tribbing / grinding | 77 | 39 | 24 | 0 | 4 | 8 | 4% | BDG_TB_Flr_TLB_BSF_A1, BDG_TB_Flr_TLB_BSF_A1_CL, BDG_TB_Flr_TLB_BSF_A1_SF |
| hair pulling | 59 | 40 | 9 | 0 | 10 | 1 | 0% | BDG_Sit_Rear_Back_L1_0Drv_Hair, BDG_Sit_Rear_Back_L1_0Drv_Hair_Clit, BDG_Sit_Rear_Back_L1_0Drv_Long_Hair |
| footjob | 58 | 51 | 0 | 0 | 4 | 0 | 0% | BillyyFjfacesit-2, BillyyFjfacesit-3, BillyyFjfacesit-4 |
| rimjob / anilingus | 40 | 13 | 2 | 0 | 25 | 0 | 0% | BillyyRjdog-2, BillyyRjdog-3, BillyyRjdog-4 |
| spanking / slapping | 24 | 17 | 6 | 0 | 1 | 1 | 0% | BillyyLacunnknl-3, BillyyLacunnknl-4, BillyyLccunnknl-4 |
| vampire bite | 16 | 11 | 2 | 0 | 0 | 0 | 0% | MLCReverseEmbraceBite, MLCStandingBite, MLCStandingEmbraceBite |

Explicit action types installed in 5+ human scenes but never used:

| action type | installed scenes | examples |
|---|---|---|
| malemasturbation | 231 | BDG_Sit_Front_Idle_01Mast, BDG_Sit_Front_Idle_0Mast, BDG_Sit_Front_L0_01Mast |
| vaginaltoying | 145 | BillyyFmaststaff-5, BillyyFmaststaff-6, BillyyAfFurotub1-1 |
| sex | 83 | BDG_Sit_Front_L0, BDG_Sit_Front_L0_01Mast, BDG_Sit_Front_L0_0Mast |
| facial | 70 | BDG_TB_Flr_TSB_BLF_R01_CL, Billyy3pffmkdb-7, Billyy3pffmkdb-7 |
| footjob | 58 | BillyyFjfacesit-2, BillyyFjfacesit-3, BillyyFjfacesit-4 |
| analtoying | 57 | BillyyAfFurotub1-2, BillyyAfFurotub1-3, BillyyAfFurotub1-4 |
| cumonchest | 39 | BDG_Sit_Front_Idle_01Mast, BDG_Sit_Front_Idle_0Mast, BDG_TB_Flr_TLB_BSF_A0_CL |
| rimjob | 38 | BillyyL3porgy3-2, BillyyL3porgy3-3, BillyyL3porgy3-4 |
| cumonbutt | 24 | BDG_Sit_Rear_Back_Idle_01Mast, BDG_Sit_Rear_Back_Idle_0Mast, BDG_TB_Flr_TLB_BSF_A2_CLE |
| buttjob | 23 | Billyy4pfffmcg-5, Billyy4pfffmcg-5, Billyy4pfffmcg-6 |
| analfingering | 22 | BillyyFmast1-3, BillyyFmast1-4, BillyyCstanda-1 |
| breastsmothering | 20 | Billyy3pffmdogmiss-7, BillyyCxcrossFace-5, BillyyFinger3-5 |
| lickingtesticles | 18 | Billyy4pfffmcg-2, Billyy3pffm69-1, BillyyFfmlaysrv-4 |
| vampirebite | 16 | MLCReverseEmbraceBite, MLCStandingBite, MLCStandingEmbraceBite |
| 3pp_vaginalfingering | 11 | OA3PP_3PBackAndFingering, OA3PP_3PBackAndFingeringF2, OA3PP_3PBackAndFingeringF2_Climax |
| grindingobject | 11 | BillyyFmaststaff-2, BillyyFmaststaff-3, BillyyFmaststaff-4 |
| vaginalfisting | 10 | BillyyLfing5-3, BillyyLfing5-4, BillyyLfing5-5 |
| oralfingering | 9 | BillyyLafingstand-2, BillyyLcfingstand-2, BillyyLyfingstand-2 |
| cumonvulva | 9 | Billyy5pffffmknorgy-8, Billyy5pffffmknorgy-8, MLCBedGoToMissionaryHoldClimax |
| lickingnipples | 9 | MLCBedFoMNippleLickingHandjob, AnubsAfAdultRbed2-1, AnubsAfAdultRbed2-4 |
| rubbingpenisagainstface | 8 | Billyy5pbukmiss-1, MLCWallBlowjobClimaxIdle, AnubsHypno-3 |
| cumonbelly | 7 | BDG_Lay_Idle_Hand, BDG_Lay_Idle_Hand_Kiss, BDG_Sit_Front_Idle_01Mast |
| oraltoying | 6 | BillyyAfFurotub2-3, BillyyAfFurotub2-4, BillyyAfFurotub2-5 |
| suckingnipples | 5 | MLCBedMoFLockNipple, MLCBedMoFNippleSucking, OARE_SittingBreastSucking |

Furniture installed but never used: chair (254 scenes), table (242 scenes), wall (234 scenes), bench (58 scenes), shelf (32 scenes), doublebed (10 scenes), singlebed (10 scenes), cookingpot (6 scenes).

### Suggestions

- Scene `OARE_MaleLyingHJ` carries 5 beats in 3 stories: give some of them another scene (find_scenes for the same act in another pose).
- Scene `BillyyCg2squatt-4` carries 4 beats in 1 stories: give some of them another scene (find_scenes for the same act in another pose).
- Scene `OARE_SittingFellatio` carries 4 beats in 2 stories: give some of them another scene (find_scenes for the same act in another pose).
- `vaginal sex` is 36% of all act-category hits: swap some beats to the under-used acts below.
- Phrase "round your cock" recurs in 4 stories (7 times): rephrase it in all but one.
- Phrase "the training yard" recurs in 4 stories (6 times): rephrase it in all but one.
- Phrase "slow and deep" recurs in 4 stories (5 times): rephrase it in all but one.
- `cum on body` is never used (88 installed scenes, e.g. BDG_Lay_Idle_Hand, BDG_Lay_Idle_Hand_Kiss): a candidate for the next scene.
- `footjob` is never used (58 installed scenes, e.g. BillyyFjfacesit-2, BillyyFjfacesit-3): a candidate for the next scene.
- `rimjob / anilingus` is never used (40 installed scenes, e.g. BillyyRjdog-2, BillyyRjdog-3): a candidate for the next scene.
- `vampire bite` is never used (16 installed scenes, e.g. MLCReverseEmbraceBite, MLCStandingBite): a candidate for the next scene.
- `hair pulling` appears in only 1 beats; 59 scenes are installed.
- `nipple / breast play` appears in only 1 beats; 107 scenes are installed.
- Furniture never used: chair, table, wall, bench.
- No story has an optional continuation near the end: add a 'one more round' choice to some.

## 11. Balance rules

Rules and thresholds of `docs/design/R5-balance.md` (M1-M17, B1-B20). Scope: main stories (versions only in M12); a sex beat is a beat whose scene has an explicit act. Status GREEN / YELLOW / RED. Sex stories here: 8 of 8 main stories.

_No tags.json (pack folder or --tags): tone, afterglow, end types, intensity and the kinks rules use heuristics or are skipped._

Inner-thought convention (player lines): a line is a thought when it starts with `*` or `(` (wrapped in `*asterisks*` or `(parentheses)`), contains `(you think` / `(думаешь:`, or has `"thought": true`. Dirty and explicit word lists: `tools/explicit_words.json`.

**139 rules rated: 16 RED, 19 YELLOW, 104 GREEN** (plus 15 info rows).

### Findings (RED first)

RED guild, M player: M3 share where npc leads 0% of 8 (B5 target 35-45%)  
RED guild, M player: M3 share where shift leads 75% of 8 (B5 target 15-25%)  
RED guild, F player: M3 share where player leads 100% of 1 (B5 target 35-45%)  
RED guild, F player: M3 share where npc leads 0% of 1 (B5 target 35-45%)  
RED guild, F player: M3 share where shift leads 0% of 1 (B5 target 15-25%)  
RED guild: M3 'player leads' M vs F 75 pp (B5 target <= 10 pp)  
RED osvg-cmp-dice-mmf: M5 dirty lines by the partner (worst path) 1 (B7 target >= 4)  
RED osvg-cmp-farkas: M5 dirty lines by the partner (worst path) 1 (B7 target >= 4)  
RED osvg-cmp-spar: M5 dirty lines by the player (worst path, hard) 0 (B7 target >= 3 hard / >= 1 soft)  
RED osvg-cmp-spar: M5 dirty lines by the partner (worst path) 1 (B7 target >= 4)  
RED osvg-cmp-spar-athis: M5 dirty lines by the partner (worst path) 0 (B7 target >= 4)  
RED osvg-cmp-yard: M5 dirty lines by the player (worst path, hard) 0 (B7 target >= 3 hard / >= 1 soft)  
RED osvg-cmp-yard-vilkas: M5 dirty lines by the player (worst path, hard) 0 (B7 target >= 3 hard / >= 1 soft)  
RED guild: M10 most common act category vaginal sex 55% (B13 target <= 35%)  
RED quest whelp: M13 hard stories in a row 7 (hard > hard > hard > hard > hard > hard > hard) (B16 target <= 3)  
RED guild: M15 body phrase in several stories "round your cock" in 4 stories; "round his cock" in 3 stories; "takes your cock" in 3 stories; "cock jerks inside" in 3 stories; "cunt clenching round" in 3 stories (B18 target <= 2 stories)  
YELLOW guild, M player: M3 share where player leads 25% of 8 (B5 target 35-45%)  
YELLOW osvg-cmp-dice-mmf: M4 thoughts among player lines 38% (8 of 21) (B6 target >= 40%)  
YELLOW osvg-cmp-caught: M5 sex beats with a spoken dirty line 40% (6 of 15) (B7 target >= 50%)  
YELLOW osvg-cmp-caught: M5 dirty lines by the player (worst path, hard) 1 (B7 target >= 3 hard / >= 1 soft)  
YELLOW osvg-cmp-caught: M5 dirty lines by the partner (worst path) 3 (B7 target >= 4)  
YELLOW osvg-cmp-dice: M5 sex beats with a spoken dirty line 46% (6 of 13) (B7 target >= 50%)  
YELLOW osvg-cmp-dice: M5 dirty lines by the player (worst path, hard) 2 (B7 target >= 3 hard / >= 1 soft)  
YELLOW osvg-cmp-dice: M5 dirty lines by the partner (worst path) 3 (B7 target >= 4)  
YELLOW osvg-cmp-farkas: M5 sex beats with a spoken dirty line 38% (3 of 8) (B7 target >= 50%)  
YELLOW osvg-cmp-farkas: M5 dirty lines by the player (worst path, hard) 1 (B7 target >= 3 hard / >= 1 soft)  
YELLOW osvg-cmp-spar-athis: M5 dirty lines by the player (worst path, hard) 2 (B7 target >= 3 hard / >= 1 soft)  
YELLOW osvg-cmp-yard: M5 sex beats with a spoken dirty line 47% (8 of 17) (B7 target >= 50%)  
YELLOW osvg-cmp-yard: M5 dirty lines by the partner (worst path) 2 (B7 target >= 4)  
YELLOW osvg-cmp-yard-vilkas: M5 dirty lines by the partner (worst path) 2 (B7 target >= 4)  
YELLOW guild: M9 furniture beats 7% (8 of 110) (B12 target >= 15%)  
YELLOW osvg-cmp-spar: M9 pose classes on the longest path 2 (kneeling, lying) (B12 target >= 3)  
YELLOW guild: M10 act categories with >= 3% of sex beats 5 (vaginal sex 55%, blowjob / deepthroat 20%, cunnilingus 15%, anal sex 15%, handjob 6%, masturbation 2%, fingering / toying / fisting 2%, hair pulling 1%) (B13 target >= 6)  
YELLOW osvg-cmp-spar: M17 first sex beat, % into the path 41% (B20 target 15-40%)  
YELLOW osvg-cmp-spar-athis: M17 first sex beat, % into the path 40% (B20 target 15-40%)  

### All rules

| rule | metric | scope | value | target | status |
|---|---|---|---|---|---|
| B1 | M1 words per path (avg) | osvg-cmp-caught | 919 (min 849, max 1010) | 700-1200 | GREEN |
| B2 | M1 beats per path (avg) | osvg-cmp-caught | 11.8 (min 11, max 13) | 10-16 | GREEN |
| B1 | M1 words per path (avg) | osvg-cmp-dice | 1001 (min 926, max 1076) | 700-1200 | GREEN |
| B2 | M1 beats per path (avg) | osvg-cmp-dice | 12.5 (min 12, max 13) | 10-16 | GREEN |
| B1 | M1 words per path (avg) | osvg-cmp-dice-mmf | 784 (min 726, max 841) | 700-1200 | GREEN |
| B2 | M1 beats per path (avg) | osvg-cmp-dice-mmf | 11.5 (min 11, max 12) | 10-16 | GREEN |
| B1 | M1 words per path (avg) | osvg-cmp-farkas | 808 (min 797, max 818) | 700-1200 | GREEN |
| B2 | M1 beats per path (avg) | osvg-cmp-farkas | 10.5 (min 10, max 11) | 10-16 | GREEN |
| B1 | M1 words per path (avg) | osvg-cmp-spar | 907 (min 808, max 992) | 700-1200 | GREEN |
| B2 | M1 beats per path (avg) | osvg-cmp-spar | 10.8 (min 9, max 12) | 10-16 | GREEN |
| B1 | M1 words per path (avg) | osvg-cmp-spar-athis | 749 (min 716, max 806) | 700-1200 | GREEN |
| B2 | M1 beats per path (avg) | osvg-cmp-spar-athis | 11.0 (min 10, max 12) | 10-16 | GREEN |
| B1 | M1 words per path (avg) | osvg-cmp-yard | 1060 (min 969, max 1156) | 700-1200 | GREEN |
| B2 | M1 beats per path (avg) | osvg-cmp-yard | 10.5 (min 10, max 11) | 10-16 | GREEN |
| B1 | M1 words per path (avg) | osvg-cmp-yard-vilkas | 912 (min 852, max 1007) | 700-1200 | GREEN |
| B2 | M1 beats per path (avg) | osvg-cmp-yard-vilkas | 10.2 (min 10, max 11) | 10-16 | GREEN |
| B3 | M2 choice points per path | osvg-cmp-caught | 2-2 | 2-4 on every path | GREEN |
| B3 | M2 choice points per path | osvg-cmp-dice | 3-3 | 2-4 on every path | GREEN |
| B3 | M2 choice points per path | osvg-cmp-dice-mmf | 3-3 | 2-4 on every path | GREEN |
| B3 | M2 choice points per path | osvg-cmp-farkas | 2-2 | 2-4 on every path | GREEN |
| B3 | M2 choice points per path | osvg-cmp-spar | 2-3 | 2-4 on every path | GREEN |
| B3 | M2 choice points per path | osvg-cmp-spar-athis | 2-3 | 2-4 on every path | GREEN |
| B3 | M2 choice points per path | osvg-cmp-yard | 2-3 | 2-4 on every path | GREEN |
| B3 | M2 choice points per path | osvg-cmp-yard-vilkas | 2-3 | 2-4 on every path | GREEN |
| B3 | M2 two-option menus | guild | 96% (2-way: 25, 3-way: 1) | >= 60% | GREEN |
| B5 | M3 share where player leads | guild, M player | 25% of 8 | 35-45% | YELLOW |
| B5 | M3 share where npc leads | guild, M player | 0% of 8 | 35-45% | RED |
| B5 | M3 share where shift leads | guild, M player | 75% of 8 | 15-25% | RED |
| B5 | M3 share where player leads | guild, F player | 100% of 1 | 35-45% | RED |
| B5 | M3 share where npc leads | guild, F player | 0% of 1 | 35-45% | RED |
| B5 | M3 share where shift leads | guild, F player | 0% of 1 | 15-25% | RED |
| B5 | M3 'player leads' M vs F | guild | 75 pp | <= 10 pp | RED |
| B4 | M3 NPC leads in a row | quest whelp | 0 (osvg-cmp-farkas:shift > osvg-cmp-yard:shift > osvg-cmp-yard-vilkas:shift > osvg-cmp-dice:player > osvg-cmp-dice-mmf:shift > osvg-cmp-spar:shift > osvg-cmp-spar-athis:shift) | <= 2 | GREEN |
| B4 | M3 player leads in a row | quest whelp | 1 | <= 3 | GREEN |
| B4 | M3 NPC leads in a row | quest prey | 0 (osvg-cmp-caught:player) | <= 2 | GREEN |
| B4 | M3 player leads in a row | quest prey | 1 | <= 3 | GREEN |
| B6 | M4 player lines | osvg-cmp-caught | 27% | 20-35% | GREEN |
| B6 | M4 thoughts among player lines | osvg-cmp-caught | 57% (13 of 23) | >= 40% | GREEN |
| B6 | M4 thoughts per beat (worst path) | osvg-cmp-caught | 0.54 | >= 0.5 | GREEN |
| B6 | M4 player lines | osvg-cmp-dice | 24% | 20-35% | GREEN |
| B6 | M4 thoughts among player lines | osvg-cmp-dice | 45% (9 of 20) | >= 40% | GREEN |
| B6 | M4 thoughts per beat (worst path) | osvg-cmp-dice | 0.54 | >= 0.5 | GREEN |
| B6 | M4 player lines | osvg-cmp-dice-mmf | 29% | 20-35% | GREEN |
| B6 | M4 thoughts among player lines | osvg-cmp-dice-mmf | 38% (8 of 21) | >= 40% | YELLOW |
| B6 | M4 thoughts per beat (worst path) | osvg-cmp-dice-mmf | 0.50 | >= 0.5 | GREEN |
| B6 | M4 player lines | osvg-cmp-farkas | 35% | 20-35% | GREEN |
| B6 | M4 thoughts among player lines | osvg-cmp-farkas | 41% (9 of 22) | >= 40% | GREEN |
| B6 | M4 thoughts per beat (worst path) | osvg-cmp-farkas | 0.64 | >= 0.5 | GREEN |
| B6 | M4 player lines | osvg-cmp-spar | 24% | 20-35% | GREEN |
| B6 | M4 thoughts among player lines | osvg-cmp-spar | 50% (13 of 26) | >= 40% | GREEN |
| B6 | M4 thoughts per beat (worst path) | osvg-cmp-spar | 0.60 | >= 0.5 | GREEN |
| B6 | M4 player lines | osvg-cmp-spar-athis | 33% | 20-35% | GREEN |
| B6 | M4 thoughts among player lines | osvg-cmp-spar-athis | 41% (13 of 32) | >= 40% | GREEN |
| B6 | M4 thoughts per beat (worst path) | osvg-cmp-spar-athis | 0.55 | >= 0.5 | GREEN |
| B6 | M4 player lines | osvg-cmp-yard | 22% | 20-35% | GREEN |
| B6 | M4 thoughts among player lines | osvg-cmp-yard | 56% (15 of 27) | >= 40% | GREEN |
| B6 | M4 thoughts per beat (worst path) | osvg-cmp-yard | 0.60 | >= 0.5 | GREEN |
| B6 | M4 player lines | osvg-cmp-yard-vilkas | 31% | 20-35% | GREEN |
| B6 | M4 thoughts among player lines | osvg-cmp-yard-vilkas | 41% (14 of 34) | >= 40% | GREEN |
| B6 | M4 thoughts per beat (worst path) | osvg-cmp-yard-vilkas | 0.64 | >= 0.5 | GREEN |
| B7 | M5 sex beats with a spoken dirty line | osvg-cmp-caught | 40% (6 of 15) | >= 50% | YELLOW |
| B7 | M5 dirty lines by the player (worst path, hard) | osvg-cmp-caught | 1 | >= 3 hard / >= 1 soft | YELLOW |
| B7 | M5 dirty lines by the partner (worst path) | osvg-cmp-caught | 3 | >= 4 | YELLOW |
| B7 | M5 sex beats with a spoken dirty line | osvg-cmp-dice | 46% (6 of 13) | >= 50% | YELLOW |
| B7 | M5 dirty lines by the player (worst path, hard) | osvg-cmp-dice | 2 | >= 3 hard / >= 1 soft | YELLOW |
| B7 | M5 dirty lines by the partner (worst path) | osvg-cmp-dice | 3 | >= 4 | YELLOW |
| B7 | M5 sex beats with a spoken dirty line | osvg-cmp-dice-mmf | 60% (6 of 10) | >= 50% | GREEN |
| B7 | M5 dirty lines by the player (worst path, hard) | osvg-cmp-dice-mmf | 5 | >= 3 hard / >= 1 soft | GREEN |
| B7 | M5 dirty lines by the partner (worst path) | osvg-cmp-dice-mmf | 1 | >= 4 | RED |
| B7 | M5 sex beats with a spoken dirty line | osvg-cmp-farkas | 38% (3 of 8) | >= 50% | YELLOW |
| B7 | M5 dirty lines by the player (worst path, hard) | osvg-cmp-farkas | 1 | >= 3 hard / >= 1 soft | YELLOW |
| B7 | M5 dirty lines by the partner (worst path) | osvg-cmp-farkas | 1 | >= 4 | RED |
| B7 | M5 sex beats with a spoken dirty line | osvg-cmp-spar | 62% (10 of 16) | >= 50% | GREEN |
| B7 | M5 dirty lines by the player (worst path, hard) | osvg-cmp-spar | 0 | >= 3 hard / >= 1 soft | RED |
| B7 | M5 dirty lines by the partner (worst path) | osvg-cmp-spar | 1 | >= 4 | RED |
| B7 | M5 sex beats with a spoken dirty line | osvg-cmp-spar-athis | 50% (8 of 16) | >= 50% | GREEN |
| B7 | M5 dirty lines by the player (worst path, hard) | osvg-cmp-spar-athis | 2 | >= 3 hard / >= 1 soft | YELLOW |
| B7 | M5 dirty lines by the partner (worst path) | osvg-cmp-spar-athis | 0 | >= 4 | RED |
| B7 | M5 sex beats with a spoken dirty line | osvg-cmp-yard | 47% (8 of 17) | >= 50% | YELLOW |
| B7 | M5 dirty lines by the player (worst path, hard) | osvg-cmp-yard | 0 | >= 3 hard / >= 1 soft | RED |
| B7 | M5 dirty lines by the partner (worst path) | osvg-cmp-yard | 2 | >= 4 | YELLOW |
| B7 | M5 sex beats with a spoken dirty line | osvg-cmp-yard-vilkas | 60% (9 of 15) | >= 50% | GREEN |
| B7 | M5 dirty lines by the player (worst path, hard) | osvg-cmp-yard-vilkas | 0 | >= 3 hard / >= 1 soft | RED |
| B7 | M5 dirty lines by the partner (worst path) | osvg-cmp-yard-vilkas | 2 | >= 4 | YELLOW |
| B8 | M6 stories that end on a grade | guild | 0% (none) | <= 33% | GREEN |
| B9 | M7 share of sex stories with this NPC | Aela the Huntress | 25% (2 of 8) | <= 35% | GREEN |
| B9 | M7 share of sex stories with this NPC | Njada Stonearm | 25% (2 of 8) | <= 35% | GREEN |
| B9 | M7 share of sex stories with this NPC | Athis | 25% (2 of 8) | <= 35% | GREEN |
| B9 | M7 share of sex stories with this NPC | ria | 12% (1 of 8) | <= 35% | GREEN |
| B9 | M7 share of sex stories with this NPC | Torvar | 12% (1 of 8) | <= 35% | GREEN |
| B9 | M7 share of sex stories with this NPC | Farkas | 12% (1 of 8) | <= 35% | GREEN |
| B9 | M7 share of sex stories with this NPC | Vilkas | 12% (1 of 8) | <= 35% | GREEN |
| B9 | M7 share of all lines (narrator and player lines included in the total) | Aela the Huntress | 9% (67) | <= 30% | GREEN |
| B9 | M7 share of all lines (narrator and player lines included in the total) | Njada Stonearm | 8% (58) | <= 30% | GREEN |
| B9 | M7 share of all lines (narrator and player lines included in the total) | Athis | 6% (46) | <= 30% | GREEN |
| B9 | M7 share of all lines (narrator and player lines included in the total) | Vilkas | 4% (33) | <= 30% | GREEN |
| B9 | M7 share of all lines (narrator and player lines included in the total) | Farkas | 3% (21) | <= 30% | GREEN |
| B9 | M7 share of all lines (narrator and player lines included in the total) | ria | 2% (13) | <= 30% | GREEN |
| B9 | M7 share of all lines (narrator and player lines included in the total) | Torvar | 2% (13) | <= 30% | GREEN |
| B10 | M7 voice overlap (Jaccard of top-30 own words) | Aela the Huntress / Njada Stonearm | 0.09 | <= 0.35 | GREEN |
| B10 | M7 voice overlap (Jaccard of top-30 own words) | Aela the Huntress / Athis | 0.00 | <= 0.35 | GREEN |
| B10 | M7 voice overlap (Jaccard of top-30 own words) | Aela the Huntress / Farkas | 0.00 | <= 0.35 | GREEN |
| B10 | M7 voice overlap (Jaccard of top-30 own words) | Aela the Huntress / Vilkas | 0.00 | <= 0.35 | GREEN |
| B10 | M7 voice overlap (Jaccard of top-30 own words) | Njada Stonearm / Athis | 0.05 | <= 0.35 | GREEN |
| B10 | M7 voice overlap (Jaccard of top-30 own words) | Njada Stonearm / Farkas | 0.00 | <= 0.35 | GREEN |
| B10 | M7 voice overlap (Jaccard of top-30 own words) | Njada Stonearm / Vilkas | 0.00 | <= 0.35 | GREEN |
| B10 | M7 voice overlap (Jaccard of top-30 own words) | Athis / Farkas | 0.00 | <= 0.35 | GREEN |
| B10 | M7 voice overlap (Jaccard of top-30 own words) | Athis / Vilkas | 0.00 | <= 0.35 | GREEN |
| B10 | M7 voice overlap (Jaccard of top-30 own words) | Farkas / Vilkas | 0.00 | <= 0.35 | GREEN |
| B11 | M8 stories with a beat after the last sex beat | guild | 100% (8 of 8) | >= 60% | GREEN |
| B12 | M9 standing beats | guild | 3% (3 of 110) | <= 45% | GREEN |
| B12 | M9 furniture beats | guild | 7% (8 of 110) | >= 15% | YELLOW |
| B12 | M9 lying beats | guild | 64% (70 of 110) | >= 20% | GREEN |
| B12 | M9 pose classes over the guild | guild | lying 70, kneeling 58, sitting 17, bendover 10, furniture 8, standing 3 | report | INFO |
| B12 | M9 most used scene | guild | BillyyCg2squatt-4 4% | <= 10% | GREEN |
| B12 | M9 pose classes on the longest path | osvg-cmp-caught | 4 (bendover, kneeling, lying, sitting) | >= 3 | GREEN |
| B12 | M9 pose classes on the longest path | osvg-cmp-dice | 4 (bendover, kneeling, lying, sitting) | >= 3 | GREEN |
| B12 | M9 pose classes on the longest path | osvg-cmp-dice-mmf | 5 (bendover, kneeling, lying, sitting, standing) | >= 3 | GREEN |
| B12 | M9 pose classes on the longest path | osvg-cmp-farkas | 4 (furniture, kneeling, lying, sitting) | >= 3 | GREEN |
| B12 | M9 pose classes on the longest path | osvg-cmp-spar | 2 (kneeling, lying) | >= 3 | YELLOW |
| B12 | M9 pose classes on the longest path | osvg-cmp-spar-athis | 3 (bendover, kneeling, lying) | >= 3 | GREEN |
| B12 | M9 pose classes on the longest path | osvg-cmp-yard | 3 (lying, sitting, standing) | >= 3 | GREEN |
| B12 | M9 pose classes on the longest path | osvg-cmp-yard-vilkas | 3 (kneeling, lying, sitting) | >= 3 | GREEN |
| B13 | M10 act categories with >= 3% of sex beats | guild | 5 (vaginal sex 55%, blowjob / deepthroat 20%, cunnilingus 15%, anal sex 15%, handjob 6%, masturbation 2%, fingering / toying / fisting 2%, hair pulling 1%) | >= 6 | YELLOW |
| B13 | M10 most common act category | guild | vaginal sex 55% | <= 35% | RED |
| B13 | M10 oral beats where the player gives | guild | 61% of 36 oral beats | >= 25% | GREEN |
| B13 | M10 oral beats where the player receives | guild | 44% of 36 oral beats | >= 25% | GREEN |
| B14 | M11 tones | guild | no `tone` tags | needs tags.json | INFO |
| B15 | M12 F version text similarity to its main | osvg-cmp-caught-ff | 0.52 | < 0.85 | INFO |
| B15 | M12 F stories that are not clones of the MF text | guild | 100% (1 of 1) | >= 33% | GREEN |
| B15 | M12 F stories with a male NPC | guild | 0 | >= 1 (if 3+ stories) | INFO |
| B15 | M12 M-player stories where the lead can shift | guild | osvg-cmp-dice-mmf, osvg-cmp-farkas, osvg-cmp-spar, osvg-cmp-spar-athis, osvg-cmp-yard, osvg-cmp-yard-vilkas | >= 1 | INFO |
| B16 | M13 hard stories in a row | quest whelp | 7 (hard > hard > hard > hard > hard > hard > hard) | <= 3 | RED |
| B16 | M13 intensity of the last story vs the peak before | quest whelp | 3 vs 3 (3, 3, 3, 3, 3, 3, 3) | last >= peak | GREEN |
| B16 | M13 hard stories in a row | quest prey | 1 (hard) | <= 3 | GREEN |
| B18 | M15 body phrase in several stories | guild | "round your cock" in 4 stories; "round his cock" in 3 stories; "takes your cock" in 3 stories; "cock jerks inside" in 3 stories; "cunt clenching round" in 3 stories | <= 2 stories | RED |
| B19 | M16 kinks | pack stories | no kink tags (tags.json `kinks`) and no --quests-md | needs tags | INFO |
| B20 | M17 first sex beat, % into the path | osvg-cmp-caught | 28% | 15-40% | GREEN |
| B20 | M17 first sex beat, % into the path | osvg-cmp-dice | 26% | 15-40% | GREEN |
| B20 | M17 first sex beat, % into the path | osvg-cmp-dice-mmf | 29% | 15-40% | GREEN |
| B20 | M17 first sex beat, % into the path | osvg-cmp-farkas | 21% | 15-40% | GREEN |
| B20 | M17 first sex beat, % into the path | osvg-cmp-spar | 41% | 15-40% | YELLOW |
| B20 | M17 first sex beat, % into the path | osvg-cmp-spar-athis | 40% | 15-40% | YELLOW |
| B20 | M17 first sex beat, % into the path | osvg-cmp-yard | 32% | 15-40% | GREEN |
| B20 | M17 first sex beat, % into the path | osvg-cmp-yard-vilkas | 32% | 15-40% | GREEN |
| - | X1 sex beats with an explicit word | osvg-cmp-caught | 93% (14 of 15) | no threshold | INFO |
| - | X1 sex beats with an explicit word | osvg-cmp-dice | 85% (11 of 13) | no threshold | INFO |
| - | X1 sex beats with an explicit word | osvg-cmp-dice-mmf | 100% (10 of 10) | no threshold | INFO |
| - | X1 sex beats with an explicit word | osvg-cmp-farkas | 100% (8 of 8) | no threshold | INFO |
| - | X1 sex beats with an explicit word | osvg-cmp-spar | 94% (15 of 16) | no threshold | INFO |
| - | X1 sex beats with an explicit word | osvg-cmp-spar-athis | 100% (16 of 16) | no threshold | INFO |
| - | X1 sex beats with an explicit word | osvg-cmp-yard | 94% (16 of 17) | no threshold | INFO |
| - | X1 sex beats with an explicit word | osvg-cmp-yard-vilkas | 100% (15 of 15) | no threshold | INFO |
| - | X1 sex beats with an explicit word | guild | 95% (105 of 110) | no threshold | INFO |

### Per story numbers

| story | sex | words per path min / avg / max | beats per path avg | choice points per path | player lines | thoughts of player lines | thoughts per beat (worst path) | sex beats with dirty talk | sex beats with explicit word | leads | hard/soft |
|---|---|---|---|---|---|---|---|---|---|---|---|
| osvg-cmp-caught | sex | 849 / 919 / 1010 | 11.8 | 2-2 | 27% | 57% | 0.54 | 40% | 93% | player | hard |
| osvg-cmp-dice | sex | 926 / 1001 / 1076 | 12.5 | 3-3 | 24% | 45% | 0.54 | 46% | 85% | player | hard |
| osvg-cmp-dice-mmf | sex | 726 / 784 / 841 | 11.5 | 3-3 | 29% | 38% | 0.50 | 60% | 100% | shift | hard |
| osvg-cmp-farkas | sex | 797 / 808 / 818 | 10.5 | 2-2 | 35% | 41% | 0.64 | 38% | 100% | shift | hard |
| osvg-cmp-spar | sex | 808 / 907 / 992 | 10.8 | 2-3 | 24% | 50% | 0.60 | 62% | 94% | shift | hard |
| osvg-cmp-spar-athis | sex | 716 / 749 / 806 | 11.0 | 2-3 | 33% | 41% | 0.55 | 50% | 100% | shift | hard |
| osvg-cmp-yard | sex | 969 / 1060 / 1156 | 10.5 | 2-3 | 22% | 56% | 0.60 | 47% | 94% | shift | hard |
| osvg-cmp-yard-vilkas | sex | 852 / 912 / 1007 | 10.2 | 2-3 | 31% | 41% | 0.64 | 60% | 100% | shift | hard |

