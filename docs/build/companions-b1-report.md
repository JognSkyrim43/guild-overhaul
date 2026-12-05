# Companions, batch 1: build report

Pack: `packs/guild-companions`.

Files: `pack.json`, `quests.json` (plugin `OSVGuildCompanions.esp`), `osvg-cmp-yard.json`, `osvg-cmp-spar.json`, `osvg-cmp-dice.json`, `osvg-cmp-farkas.json` and `osvg-cmp-caught.json`.

Builder scripts (scratch, rebuildable): `scratchpad\cmp\*.py`. Run `lib.py` first, then each story script and `quests.py`.

Not done: no ESP export and no install.

## Checks

- **`node tools/check-scripts.js out/studio/guild-companions`:** 11 scripts, 1106 texts, **0 errors**, 22 warnings. All warnings were reviewed and are accepted:
  - **Big step from talk to foreplay** at the start of sex (9 of them). Each one is a narrated jump: a fall in the yard, or kneeling on command.
  - **"Plays sex before its choices"** (2): the climax beat comes before the coda choice. This is intended.
  - **Similar lines** (3): `dice` bench, `dice-mmf` dp and `spar-mm` after.
  - **Versions missing branches** of the main story (2): `farkas-mm` and `spar-athis-mm`. These are rewritten MM routes, so the gap is on purpose.
  - The animation-pack fallbacks are filled in automatically: base OStim by pose, and single-bed base scenes for Farkas.
- **`would_play` walks:** every route of every story and version (118 paths in the metrics; 74 different walks with flags). All of them **play and reach an end**. The walks used the flag sets each story reads: trick 1/2, mark 1/3/0, mm, dice.ready and yard.
- **`list_quests`:** **0 errors, 0 warnings**. There are 2 quests and 15 starts.
- **Metrics:** `docs/design/build/metrics-companions-b1.md`. 130 different scenes, **0 shared with the College list** (215 ids).

## Per story

Words and beats are per playthrough, counted from the `would_play` walks. P% is the share of lines spoken by the player.

### W1 Двор `osvg-cmp-yard` (M + Aela, MF) / `osvg-cmp-yard-vilkas` (F + Vilkas, MF)

**M with Aela:** 885–1067 words, 10–11 beats, P% 16–26.
- **Forks:**
  - Run for real (player leads) or Let her catch you (Aela leads).
  - Answer Torvar, or Don't give them a word.
  - Again or Let her go, on the won branch. On the caught branch, Aela offers the coda only if the player was loud.
- **Kinks:**
  - The chase and the bet.
  - Oral to the loser.
  - Being overheard from the porch.
  - The bite mark (mark 1/2).
  - Tilma's salve in the morning.
- **Endings:** got away, coda with her, let her go, caught, caught-loud plus coda. The morning reflects mark, chase and loud.

**F with Vilkas:** 829–979 words, 10–11 beats, P% 29–32.
- **Forks:**
  - Lead or Be taken.
  - Say my name or Quiet.
  - More or Let him go.
- **Kinks:**
  - His secret condition.
  - Leg-lock cunnilingus.
  - Yoke cowgirl and lotus.
  - Mark 3/4.
- **Endings:** four variants. Vilkas pretends in the morning that he smells nothing.

### W3 Спарринг `osvg-cmp-spar` (M + Njada) / `osvg-cmp-spar-athis` (F + Athis, MF) / `-mm` version (M + Athis, needs `mm=1`)

All three got a shared "bout" beat before the rule choice.

**M with Njada:** 714–902 words, 9–12 beats, P% 23–28.
- **Fork 1:** Dirty or Fair.
  - Dirty is a win: blowjob on all fours, then anal doggy.
  - Fair is a loss: facesit, spit (`njada.spit=1`), and she picks the pace.
- **Fork 2:** Mention Athis or Keep the name out. This sets `spar.rival`.
  - On a loss with Athis named: reverse cowgirl, and she is satisfied.
  - On a loss kept quiet: a bored handjob.
- **Fork 3 (win only):** Again (lying anal coda) or Let her go.
- **Leads:** the player on a win, Njada on a loss.
- **After beat:** Athis sees the dirt on both pairs of knees.

**F with Athis:** 685–778 words, 10–12 beats, P% 30–38.
- **Win:** he licks her from behind, then she rides him; the coda is reverse lotus.
- **Loss:** kneeling blowjob, then spoon anal. Naming Njada gives a hard, satisfied end; staying quiet leaves him bored and settling a bill.
- Njada appears as narrated lines, because she isn't cast here.

**M with Athis (MM):** 662–767 words, 8–12 beats, P% 31–35.
- **Win:** kneeling oral, then thigh fuck from behind; the coda is a sitting blowjob.
- **Loss:** a teasing handjob with edging. Naming Njada leads to a mounted grind; staying quiet gives a brisk handjob and he walks off still hard.

### W2 Кости Торвара `osvg-cmp-dice` (M + Ria + Njada, MFF) / `osvg-cmp-dice-mmf` (F + Athis + Torvar, MMF)

`dice-mmf` is now its own story, not a version. The F start is at Torvar, and a start's actor must be in the story's cast.

**MFF:** 905–1060 words, 12–13 beats, P% 23–28.
- **Forks:**
  - Show the table or Whisper to Torvar (`dice 1/2`).
  - Together or Turns.
  - Another roll or Debt paid.
- **Leads:** the player.
- **Kinks:**
  - Catching the loaded die.
  - Ria's first order.
  - Njada stealing the pace.
  - Kneeling doggy on the bench.
  - Cum over both of them.
  - The die given back in the morning.
- **Requires:** Ria nearby (2000).

**MMF:** 704–825 words, 11–12 beats, P% 27–33.
- **Path:** double blowjob, then DP doggy or turns (spit-roast), then a 69 coda where Torvar earns the last one.
- **Requires:** Athis nearby.

### W4 Фаркас не умеет врать `osvg-cmp-farkas` (F + Farkas, MF, on a bed) / `-mm` version (on the floor, needs `mm=1`)

**F:** 797–818 words, 10–11 beats, P% 35–36.
- **Forks:**
  - Slower (sideways blowjob) or Don't spare me (deepthroat, then titfuck).
  - Stay (Tilma's bread cut for two) or Leave before Tilma (half a bread heel at the door).
- **Leads:** the player. He asks out loud: "I want you to come on me."
- **Bed:** `setup.furniture` bed with `required`, and the bed scenes are the Anubs ones.

**MM:** 689–726 words, 9 beats, P% 32–34.
- **Path:** kiss, then handjob and sitting oral, or the throat route. Then grinding, a double handjob climax, and a cuddle.

### P1 Поймана `osvg-cmp-caught` (M + Aela, MF) / `-ff` version (F + Aela, FF)

**M:** 759–925 words, 11–13 beats, P% 25–28.
- **Leads:** Aela. The player kneels in the creek to give her oral, then she rides him on the bank.
- **Opening:** the creek beat, then the trick (water or stones) chosen at the deal, which sets `trick.*` +1. There is one Skjor line if `skjor=1`.
- **Fork 1:** Mouth off, Beg or Laugh (`prey.rule 1/2/3`).
- **Fork 2:** Ask to come or Stay silent (`prey.ask`).
- **Endings:**
  - Beg + ask: both come ("satisfied").
  - Beg + silent: she comes and he is denied.
  - Laugh: she finishes herself and leaves ("bored").
  - Mouth off: one more round where the player sets the rule and leads (sideways). He comes in it only if he asked.
- **Dress beat:** she presses her thumb on the W1 bite (mark 1), or else squeezes his wrist in the shade.
- **Kinks:** her rule, orgasm control, cold water, feet in his face on the mouthy branch.

**FF:** 699–843 words, 11–13 beats, P% 28–31. Same structure, with new content:
- Cunnilingus from her knees (cuffed-style anim, with a slap).
- Tribbing in three variants.
- Fingering in the water.
- Licking from behind on the coda.
- In the bored ending, Aela masturbates while ignoring the player.
- With mark 3 she sees Vilkas's bite: "My brother's teeth. Sloppy."

## Quests (`quests.json`)

### whelp

- **Start condition:** C00 `>=30`.
- **Journal stages:** 5, 10, 20, 30.
- **Starts:**
  - **yard (Aela):** M player, 18–23, Jorrvaskr or Whiterun, outdoors, `yard=0`.
  - **yard-vilkas:** the same for an F player.
  - **dice-invite (Torvar, M):** storyless, sets `dice.ready=1`. It is gated with `pairing: "MM"` so only a male player sees it.
  - **dice (Njada, M):** 20–02.
  - **dice-f (Torvar, F):** MMF story.
  - **spar (Njada, M), spar-athis (F) and spar-athis-mm (M, `mm=1`):** 8–18, `yard=1`.
  - **mm-on (Athis, storyless):** the MM opt-in, sets `osvg.cmp.mm=1`.
  - **farkas (F) and farkas-mm (M, `mm=1`):** C01 `>=200`, 19–23, living quarters.

### prey

- **Start condition:** C03 `>=200`.
- **Starts:**
  - **deal-water / deal-stones (Aela, storyless, once a day):** 17–21. They set route, trick and pending. Then `GO_ArgIndex=1`, `GO_ArgMarker=1` and **300** move Aela to the creek.
  - **creek (talk on site):** Whiterun Hold, outdoors, `pending=1`. It plays the MF or FF story. On the end it clears pending, route and trick; adds +1 to runs and losses; sets trophy 1 and `osvg.me.lead -1`; and calls 300 with marker 2 (back to Jorrvaskr).
  - **call-off:** storyless. It clears the run and calls 300 with marker 2.

## Open items

1. **Plugin records still needed for the creek run:**
   - Aela's ref in `GO_Refs[1]`.
   - The creek anchor in `GO_Markers[1]` and the Jorrvaskr return anchor in `GO_Markers[2]`.
   - A stage alias or objective target at the creek, and a wait package for Aela while a run is active.

   Without these, command 300 has nothing to move. The creek start is gated only on Whiterun Hold, outdoors; a distance check against the anchor needs the alias.
2. **Interrupted story:** retrying works, because pending stays 1 and the creek Talk stays open; call-off is also available. Whether `onEnd` runs on an interrupted thread was not checked in game.
3. **Farkas F needs a bed within 800 units** of the start. It is not checked whether his room's bed is picked as a "bed". The fallbacks are base `OStimSingleBedLeft2P*`.
4. **Word counts:** a few MM and FF paths are just under 700 words (662–699). Spar-athis F peaks at 38% player lines.
5. **Repeated poses inside the pack:** `BillyyCgfemdom2-1` appears in both yard and caught, and Standcunn appears in yard, spar-athis and caught (different stages of the anim). There is no overlap with College.
6. **Not playtested in game:** M MF yard and spar are first in line per plan §8. The F, FF, MM and MMF versions were checked only through `would_play`.
