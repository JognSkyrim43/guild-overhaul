# Mod metrics

Packs: guild-companions. Scripts: 11 (8 main stories, 3 versions). Scene data: 9869 installed scenes (23 mods scanned).

## 1. Structure

| pack | stories | versions | beats | choice beats | choices | forks/story | paths | avg beats/path | shortest | longest | optional continuations | ending beats | noBack beats | `then` links |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| guild-companions | 8 | 3 | 213 | 34 | 70 | 4.2 | 118 | 11.0 | 9 | 13 | 0 | 13 | 58 | 0 |

_Counts beats, choices and paths over all scripts incl. versions (the M/F/FF/MM rewrites of a main story); stories = main scripts. Forks = beats with 2+ choices. Optional continuation = a choice within 3 beats of the end where one option runs 2+ beats longer than the shortest one._

### Per story

| script | quest | pairing | player | beats | forks | choices | paths | avg | min | max | contin. | ends | noBack | lines | words |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| osvg-cmp-caught | prey | MF | M | 20 | 2 | 5 | 30 | 11.8 | 11 | 13 | 0 | 1 | 7 | 87 | 1518 |
| ↳ osvg-cmp-caught-ff | prey | FF | ? | 20 | 2 | 5 | 30 | 11.8 | 11 | 13 | 0 | 1 | 7 | 89 | 1440 |
| osvg-cmp-dice | whelp | MFF | M | 18 | 3 | 6 | 8 | 12.5 | 12 | 13 | 0 | 1 | 5 | 90 | 1605 |
| osvg-cmp-dice-mmf | whelp | MMF | F | 17 | 3 | 6 | 8 | 11.5 | 11 | 12 | 0 | 1 | 5 | 90 | 1504 |
| osvg-cmp-farkas | whelp | MF | F | 14 | 2 | 4 | 4 | 10.5 | 10 | 11 | 0 | 2 | 3 | 68 | 1184 |
| ↳ osvg-cmp-farkas-mm | whelp | MM | ? | 13 | 2 | 4 | 4 | 10 | 10 | 10 | 0 | 2 | 3 | 64 | 1128 |
| osvg-cmp-spar | whelp | MF | M | 22 | 4 | 8 | 6 | 10.8 | 9 | 12 | 0 | 1 | 6 | 110 | 1735 |
| osvg-cmp-spar-athis | whelp | MF | ? | 23 | 4 | 8 | 6 | 11.2 | 10 | 12 | 0 | 1 | 6 | 107 | 1688 |
| ↳ osvg-cmp-spar-athis-mm | whelp | MM | M | 21 | 4 | 8 | 6 | 10.7 | 9 | 12 | 0 | 1 | 6 | 99 | 1552 |
| osvg-cmp-yard | whelp | MF | M | 23 | 4 | 8 | 8 | 10.5 | 10 | 11 | 0 | 1 | 5 | 124 | 2188 |
| osvg-cmp-yard-vilkas | whelp | MF | ? | 22 | 4 | 8 | 8 | 10.2 | 10 | 11 | 0 | 1 | 5 | 111 | 1767 |

Main stories without an optional continuation: osvg-cmp-caught, osvg-cmp-dice, osvg-cmp-dice-mmf, osvg-cmp-farkas, osvg-cmp-spar, osvg-cmp-spar-athis, osvg-cmp-yard, osvg-cmp-yard-vilkas.

### Quests

| pack | quest | type | stages | starts | stories |
|---|---|---|---|---|---|
| guild-companions | whelp | side | 4 | 11 | osvg-cmp-dice, osvg-cmp-dice-mmf, osvg-cmp-farkas, osvg-cmp-spar, osvg-cmp-spar-athis, osvg-cmp-yard, osvg-cmp-yard-vilkas |
| guild-companions | prey | side | 3 | 4 | osvg-cmp-caught |

## 2. Pacing

| script | lines | lines/beat | words/line | beats w/o lines | first explicit beat (avg % into path) | first choice (avg % into path) | beats after last explicit (longest path) | explicit scene beats |
|---|---|---|---|---|---|---|---|---|
| osvg-cmp-caught | 87 | 4.3 | 17.4 | 0 | 28% | 47% | 1 | 15 |
| osvg-cmp-caught-ff | 89 | 4.5 | 16.2 | 0 | 28% | 47% | 1 | 15 |
| osvg-cmp-dice | 90 | 5.0 | 17.8 | 0 | 26% | 9% | 1 | 12 |
| osvg-cmp-dice-mmf | 90 | 5.3 | 16.7 | 0 | 29% | 10% | 1 | 10 |
| osvg-cmp-farkas | 68 | 4.9 | 17.4 | 0 | 21% | 21% | 3 | 8 |
| osvg-cmp-farkas-mm | 64 | 4.9 | 17.6 | 0 | 44% | 33% | 2 | 5 |
| osvg-cmp-spar | 110 | 5.0 | 15.8 | 0 | 41% | 21% | 1 | 15 |
| osvg-cmp-spar-athis | 107 | 4.7 | 15.8 | 0 | 40% | 20% | 1 | 16 |
| osvg-cmp-spar-athis-mm | 99 | 4.7 | 15.7 | 0 | 42% | 21% | 1 | 14 |
| osvg-cmp-yard | 124 | 5.4 | 17.6 | 0 | 32% | 11% | 1 | 17 |
| osvg-cmp-yard-vilkas | 111 | 5.0 | 15.9 | 0 | 32% | 11% | 1 | 15 |

Mod: 4.9 lines per beat, 16.7 words per line.

## 3. Scenes

Distinct scenes used: **134** over 188 scene-beats.

### Usage per scene id

explicit = the scene has a sexual act; neutral = standing / kissing / holding / idle.

| scene | kind | beats | stories | used in |  |  |
|---|---|---|---|---|---|---|
| OCR_MF_StandingConversationLoop | neutral | 16 | 6 | osvg-cmp-caught, osvg-cmp-farkas, osvg-cmp-spar, osvg-cmp-spar-athis, osvg-cmp-yard, osvg-cmp-yard-vilkas | **shared** |  |
| OCR_MF_BasicIdle | neutral | 6 | 2 | osvg-cmp-spar, osvg-cmp-spar-athis | **shared** |  |
| BillyyCg2squatt-4 | explicit | 4 | 1 | osvg-cmp-caught |  |  |
| OARE_ThighfuckFromBehind | explicit | 4 | 1 | osvg-cmp-spar-athis |  |  |
| BillyyCg2squatt-2 | explicit | 3 | 2 | osvg-cmp-caught, osvg-cmp-yard-vilkas | **shared** |  |
| tt_fmm_regular | neutral | 3 | 1 | osvg-cmp-dice-mmf |  |  |
| AnubsAfBedP-1 | neutral | 3 | 1 | osvg-cmp-farkas |  |  |
| OARE_StandingTwoHandsHoldingKiss | neutral | 3 | 3 | osvg-cmp-farkas, osvg-cmp-yard, osvg-cmp-yard-vilkas | **shared** |  |
| OARE_HJAndLicking | explicit | 3 | 2 | osvg-cmp-farkas, osvg-cmp-spar-athis | **shared** |  |
| OARE_GentleEmbrace | neutral | 3 | 2 | osvg-cmp-farkas, osvg-cmp-yard-vilkas | **shared** |  |
| OARE_MaleLyingHJ | explicit | 3 | 2 | osvg-cmp-spar, osvg-cmp-spar-athis | **shared** |  |
| BillyyCggrind-3 | explicit | 2 | 2 | osvg-cmp-caught, osvg-cmp-spar-athis | **shared** |  |
| BillyyCg2squatt-3 | explicit | 2 | 2 | osvg-cmp-caught, osvg-cmp-yard-vilkas | **shared** |  |
| BillyySide2-3 | explicit | 2 | 1 | osvg-cmp-caught |  |  |
| OCR_FM_StandingConversationLoop | neutral | 2 | 1 | osvg-cmp-caught |  |  |
| LeitoLesbian1-4 | explicit | 2 | 1 | osvg-cmp-caught |  |  |
| BillyyLcfingmiss-4 | explicit | 2 | 1 | osvg-cmp-caught |  |  |
| BillyyLcunn3-2 | explicit | 2 | 1 | osvg-cmp-caught |  |  |
| tt_ffm_regular | neutral | 2 | 1 | osvg-cmp-dice |  |  |
| BillyySpoona-2 | explicit | 2 | 1 | osvg-cmp-spar-athis |  |  |
| BillyySpoona-4 | explicit | 2 | 1 | osvg-cmp-spar-athis |  |  |
| OARE_SittingFellatio | explicit | 2 | 1 | osvg-cmp-spar-athis |  |  |
| OARE_MountedGrind | explicit | 2 | 1 | osvg-cmp-spar-athis |  |  |
| OARE_HoldingGropingButt | neutral | 2 | 2 | osvg-cmp-yard, osvg-cmp-yard-vilkas | **shared** |  |
| BillyyAside-3 | explicit | 2 | 1 | osvg-cmp-yard |  |  |
| BillyyStandcunn-1 | explicit | 1 | 1 | osvg-cmp-caught |  |  |
| BillyyStandcunn-3 | explicit | 1 | 1 | osvg-cmp-caught |  |  |
| BillyyCgfemdom2-1 | explicit | 1 | 1 | osvg-cmp-caught |  |  |
| BillyyCgfemdom2-3 | explicit | 1 | 1 | osvg-cmp-caught |  |  |
| BillyyCg2squatt2-1 | explicit | 1 | 1 | osvg-cmp-caught |  |  |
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
| Billyy3pdp3-2 | explicit | 1 | 1 | osvg-cmp-dice-mmf |  |  |
| Billyy3pdp3-3 | explicit | 1 | 1 | osvg-cmp-dice-mmf |  |  |
| Billyy3pdp3-4 | explicit | 1 | 1 | osvg-cmp-dice-mmf |  |  |
| Billyy3pspit1-3 | explicit | 1 | 1 | osvg-cmp-dice-mmf |  |  |
| LeitoMmf1-2 | explicit | 1 | 1 | osvg-cmp-dice-mmf |  |  |
| Billyy3prcgspit-4 | explicit | 1 | 1 | osvg-cmp-dice-mmf |  |  |
| Billyy3p69a-3 | explicit | 1 | 1 | osvg-cmp-dice-mmf |  |  |
| Billyy3p69a-4 | explicit | 1 | 1 | osvg-cmp-dice-mmf |  |  |
| BillyyBlaysidebj-1 | explicit | 1 | 1 | osvg-cmp-farkas |  |  |
| BillyyBlaysidebj-2 | explicit | 1 | 1 | osvg-cmp-farkas |  |  |
| BillyyBlaysidebj-3 | explicit | 1 | 1 | osvg-cmp-farkas |  |  |
| AnubsBed69-2 | explicit | 1 | 1 | osvg-cmp-farkas |  |  |
| AnubsABedBoobjob-2 | explicit | 1 | 1 | osvg-cmp-farkas |  |  |
| AnubsBedEdge-5 | explicit | 1 | 1 | osvg-cmp-farkas |  |  |
| AnubsAfBedP-5 | explicit | 1 | 1 | osvg-cmp-farkas |  |  |
| BillyyBmissedge-4 | explicit | 1 | 1 | osvg-cmp-farkas |  |  |
| tt_fm_bed | neutral | 1 | 1 | osvg-cmp-farkas |  |  |
| tt_fm_bed_regular | neutral | 1 | 1 | osvg-cmp-farkas |  |  |
| OARE_HoldingChin | neutral | 1 | 1 | osvg-cmp-farkas |  |  |
| OARE_HandjobKiss | explicit | 1 | 1 | osvg-cmp-farkas |  |  |
| OARE_SittingFellatioHandOnHead | explicit | 1 | 1 | osvg-cmp-farkas |  |  |
| OARE_FSquatting_FellatioHoldHead | explicit | 1 | 1 | osvg-cmp-farkas |  |  |
| OARE_SittingFellatioForwardBend | explicit | 1 | 1 | osvg-cmp-farkas |  |  |
| OARE_MaleLyingKiss | neutral | 1 | 1 | osvg-cmp-farkas |  |  |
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
| BillyyCowgirl1-1 | explicit | 1 | 1 | osvg-cmp-spar-athis |  |  |
| BillyyCowgirl1-4 | explicit | 1 | 1 | osvg-cmp-spar-athis |  |  |
| BillyyCg2squatt2-3 | explicit | 1 | 1 | osvg-cmp-spar-athis |  |  |
| BillyyRevlotus2-2 | explicit | 1 | 1 | osvg-cmp-spar-athis |  |  |
| BillyyRevlotus2-3 | explicit | 1 | 1 | osvg-cmp-spar-athis |  |  |
| BillyyCkneelbj-2 | explicit | 1 | 1 | osvg-cmp-spar-athis |  |  |
| BillyyCkneelbj-3 | explicit | 1 | 1 | osvg-cmp-spar-athis |  |  |
| BillyySpoona-1 | explicit | 1 | 1 | osvg-cmp-spar-athis |  |  |
| BillyySpoona-3 | explicit | 1 | 1 | osvg-cmp-spar-athis |  |  |
| OARE_FKneeling_FellatioHoldingLegs | explicit | 1 | 1 | osvg-cmp-spar-athis |  |  |
| OARE_KneelingTongueFellatio | explicit | 1 | 1 | osvg-cmp-spar-athis |  |  |
| OARE_HoldingChinKiss | neutral | 1 | 1 | osvg-cmp-yard |  |  |
| BillyyAkneelbj-2 | explicit | 1 | 1 | osvg-cmp-yard |  |  |
| BillyyAkneelbj-3 | explicit | 1 | 1 | osvg-cmp-yard |  |  |
| BillyyAside-2 | explicit | 1 | 1 | osvg-cmp-yard |  |  |
| BillyyAside-4 | explicit | 1 | 1 | osvg-cmp-yard |  |  |
| BillyyDoggy1-3 | explicit | 1 | 1 | osvg-cmp-yard |  |  |
| BillyyDoggy1-4 | explicit | 1 | 1 | osvg-cmp-yard |  |  |
| BillyyStandcunn2-1 | explicit | 1 | 1 | osvg-cmp-yard |  |  |
| BillyyStandcunn2-5 | explicit | 1 | 1 | osvg-cmp-yard |  |  |
| BillyyAmazon-1 | explicit | 1 | 1 | osvg-cmp-yard |  |  |
| BillyyAmazon-3 | explicit | 1 | 1 | osvg-cmp-yard |  |  |
| BillyyAmazon-4 | explicit | 1 | 1 | osvg-cmp-yard |  |  |
| BillyyAmazon2-2 | explicit | 1 | 1 | osvg-cmp-yard |  |  |
| BillyyRcgsquatup-1 | explicit | 1 | 1 | osvg-cmp-yard |  |  |
| BillyyRcgsquatup-3 | explicit | 1 | 1 | osvg-cmp-yard |  |  |
| BillyyAmazon2-1 | explicit | 1 | 1 | osvg-cmp-yard |  |  |
| OStim2PLyingCunnilingusLegLockMF | explicit | 1 | 1 | osvg-cmp-yard-vilkas |  |  |
| OStim2PLyingCunnilingusMF | explicit | 1 | 1 | osvg-cmp-yard-vilkas |  |  |
| BillyyCg2squatt-1 | explicit | 1 | 1 | osvg-cmp-yard-vilkas |  |  |
| BillyyLotuscrab-1 | explicit | 1 | 1 | osvg-cmp-yard-vilkas |  |  |
| BillyyLotuscrab-2 | explicit | 1 | 1 | osvg-cmp-yard-vilkas |  |  |
| BillyyKneelbj4-2 | explicit | 1 | 1 | osvg-cmp-yard-vilkas |  |  |
| BillyyKneelbj4-4 | explicit | 1 | 1 | osvg-cmp-yard-vilkas |  |  |
| BillyySide-1 | explicit | 1 | 1 | osvg-cmp-yard-vilkas |  |  |
| BillyySide-3 | explicit | 1 | 1 | osvg-cmp-yard-vilkas |  |  |
| BillyySide-4 | explicit | 1 | 1 | osvg-cmp-yard-vilkas |  |  |
| BillyySide-2 | explicit | 1 | 1 | osvg-cmp-yard-vilkas |  |  |
| AnubsAfASide-2 | explicit | 1 | 1 | osvg-cmp-yard-vilkas |  |  |

**Same scene in 2+ stories: 10** of 134 scenes.

### Act categories (beats whose scene has the act; one beat counts once per category)

| category | beats | of all beats |
|---|---|---|
| vaginal sex | 59 | 28% |
| blowjob / deepthroat | 32 | 15% |
| cunnilingus | 22 | 10% |
| anal sex | 17 | 8% |
| handjob | 12 | 6% |
| tribbing / grinding | 7 | 3% |
| fingering / toying / fisting | 6 | 3% |
| masturbation | 5 | 2% |
| boob / thigh / butt job | 5 | 2% |
| spanking / slapping | 1 | 0% |
| hair pulling | 1 | 0% |
| nipple / breast play | 1 | 0% |

Explicit-scene beats: 142.

### OStim action types (beats)

| action type | beats | category |
|---|---|---|
| vaginalsex | 59 | vaginal sex |
| mounting | 27 | vaginal sex |
| blowjob | 26 | blowjob / deepthroat |
| holdingthigh | 21 | holding / hugging / cuddling |
| holdinghip | 21 | holding / hugging / cuddling |
| analsex | 17 | anal sex |
| cunnilingus | 13 | cunnilingus |
| handjob | 12 | handjob |
| holdinghead | 11 | holding / hugging / cuddling |
| holdingleg | 10 | holding / hugging / cuddling |
| kissing | 10 | kissing |
| lickingvagina | 7 | cunnilingus |
| holdinghand | 7 | holding / hugging / cuddling |
| holdingbody | 7 | holding / hugging / cuddling |
| hug | 6 | holding / hugging / cuddling |
| holdingarm | 6 | holding / hugging / cuddling |
| tribbing | 5 | tribbing / grinding |
| femalemasturbation | 5 | masturbation |
| lickingpenis | 4 | blowjob / deepthroat |
| thighjob | 4 | boob / thigh / butt job |
| vaginalfingering | 3 | fingering / toying / fisting |
| gropingbutt | 3 | groping |
| pattinghead | 3 | holding / hugging / cuddling |
| teasing | 3 | spectating / sleeping / idle |
| undress_head_minus_circlet_target | 2 | spectating / sleeping / idle |
| vulvallicking | 2 | cunnilingus |
| vulvalrubbing | 2 | fingering / toying / fisting |
| hugging | 2 | holding / hugging / cuddling |
| penilelicking | 2 | blowjob / deepthroat |
| grindingpenis | 2 | tribbing / grinding |
| kissingfoot | 1 | kissing |
| spanking | 1 | spanking / slapping |
| gropingtesticles | 1 | groping |
| pullinghair | 1 | hair pulling |
| deepthroat | 1 | blowjob / deepthroat |
| boobjob | 1 | boob / thigh / butt job |
| leglocking | 1 | spectating / sleeping / idle |
| holdingneck | 1 | holding / hugging / cuddling |
| gropingbreast | 1 | nipple / breast play |
| leglock | 1 | spectating / sleeping / idle |

### Act mix per main story (beats)

| story | vaginal sex | blowjob / deepthroat | cunnilingus | anal sex | handjob | tribbing / grinding | fingering / toying / fisting | masturbation | boob / thigh / butt job | spanking / slapping |
|---|---|---|---|---|---|---|---|---|---|---|
| osvg-cmp-caught | 13 |  | 2 |  |  |  |  |  |  |  |
| osvg-cmp-dice | 6 | 4 | 1 |  | 3 |  | 1 | 1 |  |  |
| osvg-cmp-dice-mmf | 6 | 7 | 3 | 5 | 1 |  |  |  |  |  |
| osvg-cmp-farkas | 3 | 3 |  |  | 1 |  |  |  | 1 |  |
| osvg-cmp-spar | 2 | 2 | 4 | 6 | 1 |  |  |  |  |  |
| osvg-cmp-spar-athis | 6 | 2 | 2 | 6 |  |  |  |  |  |  |
| osvg-cmp-yard | 13 | 2 | 2 |  |  |  |  |  |  |  |
| osvg-cmp-yard-vilkas | 10 | 2 | 3 |  |  |  | 1 | 1 |  |  |

### Positions, poses, furniture

Actor positions (slot tags of the used scenes): standing 127, kneeling 92, lyingback 68, facingaway 36, lyingside 30, sitting 29, squatting 27, allfours 25, onbottom 15, ontop 15, spreadlegs 14, bendover 9, lyingfront 5

Pose tags: cowgirl 26, doggystyle 15, facesitting 6, spooning 6, prone 5, spitroast 5, reversecowgirl 5, missionary 2, sixtynine 2

Furniture (scene's furniture, else setup.furniture.type): none 175, bed 13

Scene actor mixes (M/F by slot): MF 90, M? 42, FF 15, ?? 14, MFF 14, MMF 13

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
| osvg-cmp-spar-athis | npc | action doers |  | 6 | 15 |
| osvg-cmp-spar-athis-mm | npc | action doers |  | 0 | 16 |
| osvg-cmp-yard | player | action doers |  | 15 | 5 |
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

Lines: 1039. Narrator 394 (38%), player 293 (28%), characters 352 (34%). Narrator : character ratio 0.61.

| story | lines | narrator | player | characters |
|---|---|---|---|---|
| osvg-cmp-caught | 87 | 38% | 26% | 36% |
| osvg-cmp-dice | 90 | 42% | 23% | 34% |
| osvg-cmp-dice-mmf | 90 | 34% | 30% | 36% |
| osvg-cmp-farkas | 68 | 32% | 35% | 32% |
| osvg-cmp-spar | 110 | 38% | 24% | 38% |
| osvg-cmp-spar-athis | 107 | 35% | 32% | 34% |
| osvg-cmp-yard | 124 | 47% | 23% | 31% |
| osvg-cmp-yard-vilkas | 111 | 40% | 31% | 30% |

### Repeated phrases (3-5 words, in 2+ main stories)

Counted over the distinct lines of each main story, so a version that repeats its main story's text does not count twice. Stopword-only phrases left out; a phrase inside a longer one with the same reach is dropped.

| phrase | stories | occurrences |
|---|---|---|
| the training yard | 4 | 6 |
| slow and deep | 4 | 5 |
| hand flat on | 4 | 5 |
| like a fist | 4 | 4 |
| the mead hall | 4 | 4 |
| her own fingers | 3 | 6 |
| round your cock | 3 | 6 |
| set the pace | 3 | 5 |
| hard enough to | 3 | 5 |
| like a dog | 3 | 5 |
| i want to feel | 3 | 4 |
| hand flat on his | 3 | 4 |
| with two fingers | 3 | 4 |
| against your belly | 3 | 4 |
| and every time | 3 | 4 |
| every inch of | 3 | 4 |
| you say nothing | 3 | 4 |
| say nothing you | 3 | 4 |
| a second time | 3 | 4 |
| without a word | 3 | 4 |
| beside you and pushes | 3 | 3 |
| back on the furs | 3 | 3 |
| takes your cock | 3 | 3 |
| comes first a | 3 | 3 |
| through her teeth | 3 | 3 |
| cock hard and | 3 | 3 |
| in long hard | 3 | 3 |
| cock jerks inside | 3 | 3 |
| across the table | 3 | 3 |
| under your thumb | 3 | 3 |
| hands braced on | 3 | 3 |
| you lean down | 3 | 3 |
| round his cock | 3 | 3 |
| your cunt clenching | 3 | 3 |
| next time i'll | 2 | 4 |
| her cunt pulsing | 2 | 4 |
| every time you | 2 | 4 |
| what does the winner want | 2 | 3 |
| he tastes of salt | 2 | 3 |
| tastes of salt and | 2 | 3 |

### Signature lines (a sentence of 4+ words repeated in 2+ main stories)

| sentence (normalised) | stories | occurrences |
|---|---|---|
| what does the winner want | 2 | 3 |
| the night's not over unless i say so | 2 | 2 |
| upstairs someone drops a tray | 2 | 2 |
| heavy on one face | 2 | 2 |
| you press it flat to the board six up and look at him | 2 | 2 |
| i don't want to | 2 | 2 |

Sentences repeated inside one story: osvg-cmp-caught: "the creek has crept up the bank" x2; osvg-cmp-caught: "i set the pace" x2; osvg-cmp-caught: "she likes it when i bite back" x2; osvg-cmp-caught: "i say you got lucky" x2; osvg-cmp-caught: "you think it's funny" x2; osvg-cmp-caught: "that's the rule next time too i pick" x2; osvg-cmp-caught: "next time i'll ask" x2; osvg-cmp-caught: "you know what you want and you said it" x2; osvg-cmp-caught: "you're held right at the edge shaking" x2; osvg-cmp-caught: "her face goes flat" x2; osvg-cmp-caught: "the creek below the whiterun watchtower runs fast and grey with meltwater" x2; osvg-cmp-caught: "you gave them to me" x2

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

Most common line openers (first two words): "you come" 16, "she comes" 9, "you pull" 9, "you take" 9, "you push" 8, "from the" 6, "she shoves" 5, "you kneel" 5, "i want" 5, "you lean" 5.

## 5. Climax handling

| script | hold | allow | now | onClimax beats | story onClimax | sequence | excitement | who climaxes (now) |
|---|---|---|---|---|---|---|---|---|
| osvg-cmp-caught | 7 | 1 | 8 | 0 | 0 | 0 | 9 | aela→now 6, player→now 2 |
| osvg-cmp-caught-ff | 7 | 1 | 8 | 0 | 0 | 0 | 9 | aela→now 6, player→now 2 |
| osvg-cmp-dice | 3 | 1 | 7 | 0 | 0 | 0 | 8 | njada→now 2, player→now 3, ria→now 2 |
| osvg-cmp-dice-mmf | 3 | 3 | 9 | 0 | 0 | 0 | 7 | athis→now 3, player→now 3, torvar→now 3 |
| osvg-cmp-farkas | 2 | 0 | 2 | 0 | 0 | 0 | 7 | farkas→now 1, player→now 1 |
| osvg-cmp-farkas-mm | 2 | 0 | 2 | 0 | 0 | 0 | 7 | farkas→now 1, player→now 1 |
| osvg-cmp-spar | 4 | 2 | 6 | 0 | 0 | 0 | 13 | njada→now 3, player→now 3 |
| osvg-cmp-spar-athis | 2 | 2 | 8 | 0 | 0 | 0 | 14 | athis→now 4, player→now 4 |
| osvg-cmp-spar-athis-mm | 5 | 1 | 6 | 0 | 0 | 0 | 12 | athis→now 2, player→now 4 |
| osvg-cmp-yard | 2 | 4 | 8 | 0 | 0 | 0 | 13 | aela→now 4, player→now 4 |
| osvg-cmp-yard-vilkas | 2 | 2 | 7 | 0 | 0 | 0 | 12 | player→now 4, vilkas→now 3 |

Mod totals: excitement 111, now 71, hold 39, allow 17.

Who is made to climax (`now`): NPC/other 40, player 31.

## 6. NPC usage

| character | lines | stories | distinct scenes they speak in |
|---|---|---|---|
| Aela the Huntress | 99 | 2 | 44 |
| Athis | 88 | 2 | 34 |
| Njada Stonearm | 60 | 2 | 28 |
| Farkas | 45 | 1 | 21 |
| Vilkas | 33 | 1 | 18 |
| Torvar | 14 | 1 | 9 |
| ria | 13 | 1 | 9 |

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

1 further give-up phrases appear where the player leads (not flagged).

## 10. Imbalance

### Over-used

Explicit scenes: BillyyCg2squatt-4 (4 beats, 1 stories), OARE_ThighfuckFromBehind (4 beats, 1 stories), BillyyCg2squatt-2 (3 beats, 2 stories), OARE_HJAndLicking (3 beats, 2 stories), OARE_MaleLyingHJ (3 beats, 2 stories), BillyyCggrind-3 (2 beats, 2 stories), BillyyCg2squatt-3 (2 beats, 2 stories), BillyySide2-3 (2 beats, 1 stories).

Neutral scenes (hubs, openers and closers are expected to repeat): OCR_MF_StandingConversationLoop (16 beats, 6 stories), OCR_MF_BasicIdle (6 beats, 2 stories), tt_fmm_regular (3 beats, 1 stories), AnubsAfBedP-1 (3 beats, 1 stories).

Acts: vaginal sex 35%, blowjob / deepthroat 19%, cunnilingus 13%, anal sex 10%, handjob 7%, tribbing / grinding 4% (share of act-category hits).

Phrases: "the training yard" (4 stories), "slow and deep" (4 stories), "hand flat on" (4 stories), "like a fist" (4 stories), "the mead hall" (4 stories), "her own fingers" (3 stories), "round your cock" (3 stories), "set the pace" (3 stories).

Poses: cowgirl 26, doggystyle 15, facesitting 6, spooning 6, prone 5, spitroast 5; positions: standing 127, kneeling 92, lyingback 68, facingaway 36, lyingside 30.

### Under-used (installed human scenes, none or few used here)

| act category | installed scenes | MF | FF | MM | 3+ | beats used here | of all beats | examples not yet used |
|---|---|---|---|---|---|---|---|---|
| vaginal sex | 1990 | 1567 | 0 | 0 | 414 | 59 | 28% | BDG_Sit_Front_L0, BDG_Sit_Front_L0_01Mast, BDG_Sit_Front_L0_0Mast |
| blowjob / deepthroat | 702 | 422 | 0 | 0 | 264 | 32 | 15% | BDG_TB_Flr_TSB_BLF_R03, BDG_TB_Flr_TSB_BLF_R03_BJ, BDG_TB_Flr_TSB_BLF_R03_BJF |
| fingering / toying / fisting | 517 | 174 | 138 | 0 | 100 | 6 | 3% | BillyyLafingsit-1, BillyyLafingsit-2, BillyyLafingsit-3 |
| cunnilingus | 430 | 149 | 112 | 0 | 157 | 22 | 10% | BillyyLacunnknl-1, BillyyLacunnknl-2, BillyyLacunnknl-3 |
| masturbation | 420 | 169 | 21 | 0 | 134 | 5 | 2% | BDG_Sit_Front_Idle_01Mast, BDG_Sit_Front_Idle_0Mast, BDG_Sit_Front_Idle_1Mast |
| handjob | 386 | 224 | 0 | 0 | 153 | 12 | 6% | BDG_Lay_Idle_Hand, BDG_Lay_Idle_Hand_Kiss, BDG_TB_Flr_TLB_BSF_A0_1HJ |
| anal sex | 355 | 240 | 0 | 0 | 115 | 17 | 8% | BillyyAstanda-1, BillyyAstanda-2, BillyyAstanda-3 |
| boob / thigh / butt job | 136 | 120 | 0 | 0 | 12 | 5 | 2% | BillyyCstand-1, BillyyCpillBehind1-1, BillyyCxcrossFace-5 |
| nipple / breast play | 107 | 74 | 5 | 0 | 18 | 1 | 0% | BillyyLfing1-1, BillyyAcg-5, BillyyCcg-5 |
| cum on body | 88 | 53 | 0 | 0 | 34 | 0 | 0% | BDG_Lay_Idle_Hand, BDG_Lay_Idle_Hand_Kiss, BDG_Sit_Front_Idle_01Mast |
| tribbing / grinding | 77 | 39 | 24 | 0 | 4 | 7 | 3% | BDG_TB_Flr_TLB_BSF_A1, BDG_TB_Flr_TLB_BSF_A1_CL, BDG_TB_Flr_TLB_BSF_A1_SF |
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
| deepthroating | 44 | Billyy4pffmmbjswing-6, Billyy4pffmmbjswing-6, Billyy4pffmmbjswing-7 |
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

- Scene `BillyyCg2squatt-4` carries 4 beats in 1 stories: give some of them another scene (find_scenes for the same act in another pose).
- Scene `OARE_ThighfuckFromBehind` carries 4 beats in 1 stories: give some of them another scene (find_scenes for the same act in another pose).
- Scene `BillyyCg2squatt-2` carries 3 beats in 2 stories: give some of them another scene (find_scenes for the same act in another pose).
- `vaginal sex` is 35% of all act-category hits: swap some beats to the under-used acts below.
- Phrase "the training yard" recurs in 4 stories (6 times): rephrase it in all but one.
- Phrase "slow and deep" recurs in 4 stories (5 times): rephrase it in all but one.
- Phrase "hand flat on" recurs in 4 stories (5 times): rephrase it in all but one.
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

**139 rules rated: 12 RED, 20 YELLOW, 107 GREEN** (plus 15 info rows).

### Findings (RED first)

RED guild, M player: M3 share where npc leads 0% of 8 (B5 target 35-45%)  
RED guild, M player: M3 share where shift leads 75% of 8 (B5 target 15-25%)  
RED guild, F player: M3 share where player leads 100% of 1 (B5 target 35-45%)  
RED guild, F player: M3 share where npc leads 0% of 1 (B5 target 35-45%)  
RED guild, F player: M3 share where shift leads 0% of 1 (B5 target 15-25%)  
RED guild: M3 'player leads' M vs F 75 pp (B5 target <= 10 pp)  
RED osvg-cmp-spar: M5 dirty lines by the player (worst path, hard) 0 (B7 target >= 3 hard / >= 1 soft)  
RED osvg-cmp-spar: M5 dirty lines by the partner (worst path) 1 (B7 target >= 4)  
RED osvg-cmp-yard: M5 dirty lines by the player (worst path, hard) 0 (B7 target >= 3 hard / >= 1 soft)  
RED osvg-cmp-yard-vilkas: M5 dirty lines by the player (worst path, hard) 0 (B7 target >= 3 hard / >= 1 soft)  
RED guild: M10 most common act category vaginal sex 54% (B13 target <= 35%)  
RED quest whelp: M13 hard stories in a row 7 (hard > hard > hard > hard > hard > hard > hard) (B16 target <= 3)  
YELLOW guild, M player: M3 share where player leads 25% of 8 (B5 target 35-45%)  
YELLOW osvg-cmp-farkas: M4 player lines 35% (B6 target 20-35%)  
YELLOW osvg-cmp-caught: M5 sex beats with a spoken dirty line 47% (7 of 15) (B7 target >= 50%)  
YELLOW osvg-cmp-caught: M5 dirty lines by the player (worst path, hard) 1 (B7 target >= 3 hard / >= 1 soft)  
YELLOW osvg-cmp-dice: M5 sex beats with a spoken dirty line 38% (5 of 13) (B7 target >= 50%)  
YELLOW osvg-cmp-dice: M5 dirty lines by the player (worst path, hard) 2 (B7 target >= 3 hard / >= 1 soft)  
YELLOW osvg-cmp-dice: M5 dirty lines by the partner (worst path) 3 (B7 target >= 4)  
YELLOW osvg-cmp-dice-mmf: M5 dirty lines by the partner (worst path) 2 (B7 target >= 4)  
YELLOW osvg-cmp-farkas: M5 dirty lines by the player (worst path, hard) 2 (B7 target >= 3 hard / >= 1 soft)  
YELLOW osvg-cmp-farkas: M5 dirty lines by the partner (worst path) 2 (B7 target >= 4)  
YELLOW osvg-cmp-spar-athis: M5 dirty lines by the player (worst path, hard) 2 (B7 target >= 3 hard / >= 1 soft)  
YELLOW osvg-cmp-spar-athis: M5 dirty lines by the partner (worst path) 2 (B7 target >= 4)  
YELLOW osvg-cmp-yard: M5 sex beats with a spoken dirty line 41% (7 of 17) (B7 target >= 50%)  
YELLOW osvg-cmp-yard: M5 dirty lines by the partner (worst path) 2 (B7 target >= 4)  
YELLOW osvg-cmp-yard-vilkas: M5 dirty lines by the partner (worst path) 2 (B7 target >= 4)  
YELLOW guild: M9 furniture beats 7% (8 of 111) (B12 target >= 15%)  
YELLOW osvg-cmp-spar: M9 pose classes on the longest path 2 (kneeling, lying) (B12 target >= 3)  
YELLOW guild: M10 act categories with >= 3% of sex beats 5 (vaginal sex 54%, blowjob / deepthroat 20%, anal sex 16%, cunnilingus 15%, handjob 6%, masturbation 2%, fingering / toying / fisting 2%, hair pulling 1%) (B13 target >= 6)  
YELLOW guild: M15 body phrase in several stories "round your cock" in 3 stories; "takes your cock" in 3 stories; "cock hard and" in 3 stories; "cock jerks inside" in 3 stories; "round his cock" in 3 stories (B18 target <= 2 stories)  
YELLOW osvg-cmp-spar: M17 first sex beat, % into the path 41% (B20 target 15-40%)  

### All rules

| rule | metric | scope | value | target | status |
|---|---|---|---|---|---|
| B1 | M1 words per path (avg) | osvg-cmp-caught | 972 (min 891, max 1101) | 700-1200 | GREEN |
| B2 | M1 beats per path (avg) | osvg-cmp-caught | 11.8 (min 11, max 13) | 10-16 | GREEN |
| B1 | M1 words per path (avg) | osvg-cmp-dice | 1143 (min 1043, max 1243) | 700-1200 | GREEN |
| B2 | M1 beats per path (avg) | osvg-cmp-dice | 12.5 (min 12, max 13) | 10-16 | GREEN |
| B1 | M1 words per path (avg) | osvg-cmp-dice-mmf | 982 (min 889, max 1075) | 700-1200 | GREEN |
| B2 | M1 beats per path (avg) | osvg-cmp-dice-mmf | 11.5 (min 11, max 12) | 10-16 | GREEN |
| B1 | M1 words per path (avg) | osvg-cmp-farkas | 926 (min 922, max 931) | 700-1200 | GREEN |
| B2 | M1 beats per path (avg) | osvg-cmp-farkas | 10.5 (min 10, max 11) | 10-16 | GREEN |
| B1 | M1 words per path (avg) | osvg-cmp-spar | 924 (min 841, max 996) | 700-1200 | GREEN |
| B2 | M1 beats per path (avg) | osvg-cmp-spar | 10.8 (min 9, max 12) | 10-16 | GREEN |
| B1 | M1 words per path (avg) | osvg-cmp-spar-athis | 829 (min 760, max 912) | 700-1200 | GREEN |
| B2 | M1 beats per path (avg) | osvg-cmp-spar-athis | 11.2 (min 10, max 12) | 10-16 | GREEN |
| B1 | M1 words per path (avg) | osvg-cmp-yard | 1113 (min 969, max 1250) | 700-1200 | GREEN |
| B2 | M1 beats per path (avg) | osvg-cmp-yard | 10.5 (min 10, max 11) | 10-16 | GREEN |
| B1 | M1 words per path (avg) | osvg-cmp-yard-vilkas | 916 (min 852, max 1015) | 700-1200 | GREEN |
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
| B6 | M4 player lines | osvg-cmp-caught | 26% | 20-35% | GREEN |
| B6 | M4 thoughts among player lines | osvg-cmp-caught | 57% (13 of 23) | >= 40% | GREEN |
| B6 | M4 thoughts per beat (worst path) | osvg-cmp-caught | 0.54 | >= 0.5 | GREEN |
| B6 | M4 player lines | osvg-cmp-dice | 23% | 20-35% | GREEN |
| B6 | M4 thoughts among player lines | osvg-cmp-dice | 48% (10 of 21) | >= 40% | GREEN |
| B6 | M4 thoughts per beat (worst path) | osvg-cmp-dice | 0.58 | >= 0.5 | GREEN |
| B6 | M4 player lines | osvg-cmp-dice-mmf | 30% | 20-35% | GREEN |
| B6 | M4 thoughts among player lines | osvg-cmp-dice-mmf | 48% (13 of 27) | >= 40% | GREEN |
| B6 | M4 thoughts per beat (worst path) | osvg-cmp-dice-mmf | 0.75 | >= 0.5 | GREEN |
| B6 | M4 player lines | osvg-cmp-farkas | 35% | 20-35% | YELLOW |
| B6 | M4 thoughts among player lines | osvg-cmp-farkas | 42% (10 of 24) | >= 40% | GREEN |
| B6 | M4 thoughts per beat (worst path) | osvg-cmp-farkas | 0.73 | >= 0.5 | GREEN |
| B6 | M4 player lines | osvg-cmp-spar | 24% | 20-35% | GREEN |
| B6 | M4 thoughts among player lines | osvg-cmp-spar | 50% (13 of 26) | >= 40% | GREEN |
| B6 | M4 thoughts per beat (worst path) | osvg-cmp-spar | 0.60 | >= 0.5 | GREEN |
| B6 | M4 player lines | osvg-cmp-spar-athis | 32% | 20-35% | GREEN |
| B6 | M4 thoughts among player lines | osvg-cmp-spar-athis | 44% (15 of 34) | >= 40% | GREEN |
| B6 | M4 thoughts per beat (worst path) | osvg-cmp-spar-athis | 0.64 | >= 0.5 | GREEN |
| B6 | M4 player lines | osvg-cmp-yard | 23% | 20-35% | GREEN |
| B6 | M4 thoughts among player lines | osvg-cmp-yard | 54% (15 of 28) | >= 40% | GREEN |
| B6 | M4 thoughts per beat (worst path) | osvg-cmp-yard | 0.60 | >= 0.5 | GREEN |
| B6 | M4 player lines | osvg-cmp-yard-vilkas | 31% | 20-35% | GREEN |
| B6 | M4 thoughts among player lines | osvg-cmp-yard-vilkas | 41% (14 of 34) | >= 40% | GREEN |
| B6 | M4 thoughts per beat (worst path) | osvg-cmp-yard-vilkas | 0.64 | >= 0.5 | GREEN |
| B7 | M5 sex beats with a spoken dirty line | osvg-cmp-caught | 47% (7 of 15) | >= 50% | YELLOW |
| B7 | M5 dirty lines by the player (worst path, hard) | osvg-cmp-caught | 1 | >= 3 hard / >= 1 soft | YELLOW |
| B7 | M5 dirty lines by the partner (worst path) | osvg-cmp-caught | 4 | >= 4 | GREEN |
| B7 | M5 sex beats with a spoken dirty line | osvg-cmp-dice | 38% (5 of 13) | >= 50% | YELLOW |
| B7 | M5 dirty lines by the player (worst path, hard) | osvg-cmp-dice | 2 | >= 3 hard / >= 1 soft | YELLOW |
| B7 | M5 dirty lines by the partner (worst path) | osvg-cmp-dice | 3 | >= 4 | YELLOW |
| B7 | M5 sex beats with a spoken dirty line | osvg-cmp-dice-mmf | 90% (9 of 10) | >= 50% | GREEN |
| B7 | M5 dirty lines by the player (worst path, hard) | osvg-cmp-dice-mmf | 6 | >= 3 hard / >= 1 soft | GREEN |
| B7 | M5 dirty lines by the partner (worst path) | osvg-cmp-dice-mmf | 2 | >= 4 | YELLOW |
| B7 | M5 sex beats with a spoken dirty line | osvg-cmp-farkas | 50% (4 of 8) | >= 50% | GREEN |
| B7 | M5 dirty lines by the player (worst path, hard) | osvg-cmp-farkas | 2 | >= 3 hard / >= 1 soft | YELLOW |
| B7 | M5 dirty lines by the partner (worst path) | osvg-cmp-farkas | 2 | >= 4 | YELLOW |
| B7 | M5 sex beats with a spoken dirty line | osvg-cmp-spar | 69% (11 of 16) | >= 50% | GREEN |
| B7 | M5 dirty lines by the player (worst path, hard) | osvg-cmp-spar | 0 | >= 3 hard / >= 1 soft | RED |
| B7 | M5 dirty lines by the partner (worst path) | osvg-cmp-spar | 1 | >= 4 | RED |
| B7 | M5 sex beats with a spoken dirty line | osvg-cmp-spar-athis | 65% (11 of 17) | >= 50% | GREEN |
| B7 | M5 dirty lines by the player (worst path, hard) | osvg-cmp-spar-athis | 2 | >= 3 hard / >= 1 soft | YELLOW |
| B7 | M5 dirty lines by the partner (worst path) | osvg-cmp-spar-athis | 2 | >= 4 | YELLOW |
| B7 | M5 sex beats with a spoken dirty line | osvg-cmp-yard | 41% (7 of 17) | >= 50% | YELLOW |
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
| B9 | M7 share of all lines (narrator and player lines included in the total) | Aela the Huntress | 9% (69) | <= 30% | GREEN |
| B9 | M7 share of all lines (narrator and player lines included in the total) | Njada Stonearm | 8% (60) | <= 30% | GREEN |
| B9 | M7 share of all lines (narrator and player lines included in the total) | Athis | 7% (54) | <= 30% | GREEN |
| B9 | M7 share of all lines (narrator and player lines included in the total) | Vilkas | 4% (33) | <= 30% | GREEN |
| B9 | M7 share of all lines (narrator and player lines included in the total) | Farkas | 3% (22) | <= 30% | GREEN |
| B9 | M7 share of all lines (narrator and player lines included in the total) | Torvar | 2% (14) | <= 30% | GREEN |
| B9 | M7 share of all lines (narrator and player lines included in the total) | ria | 2% (13) | <= 30% | GREEN |
| B10 | M7 voice overlap (Jaccard of top-30 own words) | Aela the Huntress / Njada Stonearm | 0.07 | <= 0.35 | GREEN |
| B10 | M7 voice overlap (Jaccard of top-30 own words) | Aela the Huntress / Athis | 0.00 | <= 0.35 | GREEN |
| B10 | M7 voice overlap (Jaccard of top-30 own words) | Aela the Huntress / Farkas | 0.00 | <= 0.35 | GREEN |
| B10 | M7 voice overlap (Jaccard of top-30 own words) | Aela the Huntress / Vilkas | 0.00 | <= 0.35 | GREEN |
| B10 | M7 voice overlap (Jaccard of top-30 own words) | Njada Stonearm / Athis | 0.03 | <= 0.35 | GREEN |
| B10 | M7 voice overlap (Jaccard of top-30 own words) | Njada Stonearm / Farkas | 0.00 | <= 0.35 | GREEN |
| B10 | M7 voice overlap (Jaccard of top-30 own words) | Njada Stonearm / Vilkas | 0.00 | <= 0.35 | GREEN |
| B10 | M7 voice overlap (Jaccard of top-30 own words) | Athis / Farkas | 0.00 | <= 0.35 | GREEN |
| B10 | M7 voice overlap (Jaccard of top-30 own words) | Athis / Vilkas | 0.02 | <= 0.35 | GREEN |
| B10 | M7 voice overlap (Jaccard of top-30 own words) | Farkas / Vilkas | 0.00 | <= 0.35 | GREEN |
| B11 | M8 stories with a beat after the last sex beat | guild | 100% (8 of 8) | >= 60% | GREEN |
| B12 | M9 standing beats | guild | 3% (3 of 111) | <= 45% | GREEN |
| B12 | M9 furniture beats | guild | 7% (8 of 111) | >= 15% | YELLOW |
| B12 | M9 lying beats | guild | 64% (71 of 111) | >= 20% | GREEN |
| B12 | M9 pose classes over the guild | guild | lying 71, kneeling 64, sitting 15, bendover 8, furniture 8, standing 3 | report | INFO |
| B12 | M9 most used scene | guild | BillyyCg2squatt-4 4% | <= 10% | GREEN |
| B12 | M9 pose classes on the longest path | osvg-cmp-caught | 4 (bendover, kneeling, lying, sitting) | >= 3 | GREEN |
| B12 | M9 pose classes on the longest path | osvg-cmp-dice | 4 (bendover, kneeling, lying, sitting) | >= 3 | GREEN |
| B12 | M9 pose classes on the longest path | osvg-cmp-dice-mmf | 4 (kneeling, lying, sitting, standing) | >= 3 | GREEN |
| B12 | M9 pose classes on the longest path | osvg-cmp-farkas | 4 (furniture, kneeling, lying, sitting) | >= 3 | GREEN |
| B12 | M9 pose classes on the longest path | osvg-cmp-spar | 2 (kneeling, lying) | >= 3 | YELLOW |
| B12 | M9 pose classes on the longest path | osvg-cmp-spar-athis | 3 (bendover, kneeling, lying) | >= 3 | GREEN |
| B12 | M9 pose classes on the longest path | osvg-cmp-yard | 3 (lying, sitting, standing) | >= 3 | GREEN |
| B12 | M9 pose classes on the longest path | osvg-cmp-yard-vilkas | 3 (kneeling, lying, sitting) | >= 3 | GREEN |
| B13 | M10 act categories with >= 3% of sex beats | guild | 5 (vaginal sex 54%, blowjob / deepthroat 20%, anal sex 16%, cunnilingus 15%, handjob 6%, masturbation 2%, fingering / toying / fisting 2%, hair pulling 1%) | >= 6 | YELLOW |
| B13 | M10 most common act category | guild | vaginal sex 54% | <= 35% | RED |
| B13 | M10 oral beats where the player gives | guild | 61% of 36 oral beats | >= 25% | GREEN |
| B13 | M10 oral beats where the player receives | guild | 44% of 36 oral beats | >= 25% | GREEN |
| B14 | M11 tones | guild | no `tone` tags | needs tags.json | INFO |
| B15 | M12 F version text similarity to its main | osvg-cmp-caught-ff | 0.48 | < 0.85 | INFO |
| B15 | M12 F stories that are not clones of the MF text | guild | 100% (1 of 1) | >= 33% | GREEN |
| B15 | M12 F stories with a male NPC | guild | 0 | >= 1 (if 3+ stories) | INFO |
| B15 | M12 M-player stories where the lead can shift | guild | osvg-cmp-dice-mmf, osvg-cmp-farkas, osvg-cmp-spar, osvg-cmp-spar-athis, osvg-cmp-yard, osvg-cmp-yard-vilkas | >= 1 | INFO |
| B16 | M13 hard stories in a row | quest whelp | 7 (hard > hard > hard > hard > hard > hard > hard) | <= 3 | RED |
| B16 | M13 intensity of the last story vs the peak before | quest whelp | 3 vs 3 (3, 3, 3, 3, 3, 3, 3) | last >= peak | GREEN |
| B16 | M13 hard stories in a row | quest prey | 1 (hard) | <= 3 | GREEN |
| B18 | M15 body phrase in several stories | guild | "round your cock" in 3 stories; "takes your cock" in 3 stories; "cock hard and" in 3 stories; "cock jerks inside" in 3 stories; "round his cock" in 3 stories | <= 2 stories | YELLOW |
| B19 | M16 kinks | pack stories | no kink tags (tags.json `kinks`) and no --quests-md | needs tags | INFO |
| B20 | M17 first sex beat, % into the path | osvg-cmp-caught | 28% | 15-40% | GREEN |
| B20 | M17 first sex beat, % into the path | osvg-cmp-dice | 26% | 15-40% | GREEN |
| B20 | M17 first sex beat, % into the path | osvg-cmp-dice-mmf | 29% | 15-40% | GREEN |
| B20 | M17 first sex beat, % into the path | osvg-cmp-farkas | 21% | 15-40% | GREEN |
| B20 | M17 first sex beat, % into the path | osvg-cmp-spar | 41% | 15-40% | YELLOW |
| B20 | M17 first sex beat, % into the path | osvg-cmp-spar-athis | 40% | 15-40% | GREEN |
| B20 | M17 first sex beat, % into the path | osvg-cmp-yard | 32% | 15-40% | GREEN |
| B20 | M17 first sex beat, % into the path | osvg-cmp-yard-vilkas | 32% | 15-40% | GREEN |
| - | X1 sex beats with an explicit word | osvg-cmp-caught | 93% (14 of 15) | no threshold | INFO |
| - | X1 sex beats with an explicit word | osvg-cmp-dice | 85% (11 of 13) | no threshold | INFO |
| - | X1 sex beats with an explicit word | osvg-cmp-dice-mmf | 100% (10 of 10) | no threshold | INFO |
| - | X1 sex beats with an explicit word | osvg-cmp-farkas | 100% (8 of 8) | no threshold | INFO |
| - | X1 sex beats with an explicit word | osvg-cmp-spar | 94% (15 of 16) | no threshold | INFO |
| - | X1 sex beats with an explicit word | osvg-cmp-spar-athis | 100% (17 of 17) | no threshold | INFO |
| - | X1 sex beats with an explicit word | osvg-cmp-yard | 94% (16 of 17) | no threshold | INFO |
| - | X1 sex beats with an explicit word | osvg-cmp-yard-vilkas | 100% (15 of 15) | no threshold | INFO |
| - | X1 sex beats with an explicit word | guild | 95% (106 of 111) | no threshold | INFO |

### Per story numbers

| story | sex | words per path min / avg / max | beats per path avg | choice points per path | player lines | thoughts of player lines | thoughts per beat (worst path) | sex beats with dirty talk | sex beats with explicit word | leads | hard/soft |
|---|---|---|---|---|---|---|---|---|---|---|---|
| osvg-cmp-caught | sex | 891 / 972 / 1101 | 11.8 | 2-2 | 26% | 57% | 0.54 | 47% | 93% | player | hard |
| osvg-cmp-dice | sex | 1043 / 1143 / 1243 | 12.5 | 3-3 | 23% | 48% | 0.58 | 38% | 85% | player | hard |
| osvg-cmp-dice-mmf | sex | 889 / 982 / 1075 | 11.5 | 3-3 | 30% | 48% | 0.75 | 90% | 100% | shift | hard |
| osvg-cmp-farkas | sex | 922 / 926 / 931 | 10.5 | 2-2 | 35% | 42% | 0.73 | 50% | 100% | shift | hard |
| osvg-cmp-spar | sex | 841 / 924 / 996 | 10.8 | 2-3 | 24% | 50% | 0.60 | 69% | 94% | shift | hard |
| osvg-cmp-spar-athis | sex | 760 / 829 / 912 | 11.2 | 2-3 | 32% | 44% | 0.64 | 65% | 100% | shift | hard |
| osvg-cmp-yard | sex | 969 / 1113 / 1250 | 10.5 | 2-3 | 23% | 54% | 0.60 | 41% | 94% | shift | hard |
| osvg-cmp-yard-vilkas | sex | 852 / 916 / 1015 | 10.2 | 2-3 | 31% | 41% | 0.64 | 60% | 100% | shift | hard |

