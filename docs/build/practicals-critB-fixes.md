# Practicals: critique B fixes

Source: `practicals-v2-critique-B.md`. I edited the JSON in `out/studio/guild-college` directly, not through MCP.
Backup: `backups/20261205-practicals-pre-critB`. Checker: 0 errors. Metrics: `design/build/metrics-college-v3.md`.

## retake (MF + FF)
- **MF-T1 length:** words per path were 402/458/612 over 7.8 beats. They are now 674/798/949 over 11 beats, and the
  main route has 13 beats. Every route has 3 pegging beats instead of 1: an entry beat for the chosen tone, then
  `peg-deep` (the arms held back, speed 2, climax held; she makes him hold while she fucks him), then `control` (she
  bends him lower by the neck, speed 3, and asks Q3 mid-thrust). The credit route gets `wipe`: she wipes the strap on
  his thigh, with "Next time I'll bring a bigger cock."
- **MF-T3 tone menu:** Q2 is gone. `tease` and `tease-marked` now ask "How do you take it?", with the answers
  *Push back onto her* / *Hold still and take it* / *Beg for it*. That sets `osvg.col.retake.tone` 1/2/3, and each
  answer plays its own entry beat (`push`, `still`, `beg`, each a different pose). The tone steers the rest:
  - beg leads to the ruined ending (`answered-marked` → `marked-end`) even with every answer right ("Pity I'm going
    to make you wait");
  - push or still with every answer right leads to `answered` → `called` or `credit`;
  - a wrong Q1 leads to the ruined ending;
  - a wrong Q3 leads to `dismissed`, and with Q1 also wrong it goes through `two-wrong` first. `dismissed` has a
    line for each tone: the obedient one keeps "You do exactly what I say and still can't think".
  Faralda also reacts to the tone with one line in `peg-deep` and one in `answer`. The checker accepts the
  conditional routes (`answer.next` is a flag-routed array).
- **MF-T2 player dirty talk:** now 3 to 5 lines per path, for example "Just put it in me…", "Fuck me like you mean
  it, Professor", "Please put it in me. I want your cock in my ass…", "I can't think with your cock in my ass",
  "Gods, deeper… I can't come like this", "I'll lick you till your knees go", "put it back in me, please…".
- **MF-T4:** the `called` line is fixed in both versions: "my spit still drying on her thighs… sit through supper on
  her welts".
- **Should-fix:**
  - `summons` gets a hidden line when restoration `broke` set `osvg.col.retake.colette`=1: "Colette tells me you went
    off like a first-year's firebolt…". `present` resets the flag.
  - "Acceptable" is now used once (q1-right).
  - The MF `kneel` desk slip is now "hands on her knees". OStim2PKneelingBehindCunnilingusMF wants a male in slot 0,
    and with OStim's intended-sex setting that seats the player as the licker.
  - The `answered` prompt is now "oil-slick and dripping".
  - The horse and dog similes are cut.
  - All the new pegging scenes are `any/any` OARE standing scenes. The doggy scenes were rejected because they need a
    male in slot 0.

## after-class (MF + FF)
- **MF-A1:** a new MF beat, `lick` (OARE_SittingCunnilingusLegsLocked, her climax held for the lotus), sits between
  `breast` and `lotus`. The lotus keeps both orgasms over 2 lines each.
- **MF-A2:** the player now talks dirty. In `breast`: "Which lecture. I want to picture you sitting there wet". In
  `lick`: "…dripping down my chin. Then I'm fucking you". In `lotus`: "I want to watch you come on my cock". FF gets
  the `breast` and `lick` lines and "I want to come on your hand, Colette" in `her-hand`.
- **MF-A3:** the "do it again some time" and "come to laugh" repeats are cut: `stroke` is now "You're the first in
  years who just... sat.", and `beside` is "That was very... no. Stay. Don't move."
- **Should-fix:** the `lotus` tic is now "I had a word. I've lost the word…" in place of "Don't move, move", and
  `late` gets the chair/rug thought.
- **Still RED in metrics:** the player and partner dirty-line counts are 0 on the worst path, and the first sex beat
  is 73% of the way into the path. Both come from the `goodnight` route, which has no sex by design. The sex routes
  have dirty talk in every sex beat. I did not move the sex earlier: the critic said not to.

## restoration (MF + FF)
- **MF-R1:** `broke` now has no `scene`, so it stays in the pose where the Vow sequence was cut off and he comes inside
  her. It shows the early climax, her "sweetheart", and the quill thought. A new beat, `broke-face` (MF
  OStim2PFaceSittingMF, FF AnubsLesbian-4, `climax colette now`), has her clinical, rattling dirty talk and her orgasm
  over 2 narrator lines. The mechanics are unchanged: `test`/`assisted-test` still have `onClimax player→broke` and the
  sequence, and the `broke` sets are the same plus `osvg.col.retake.colette`=1. noBack is on both beats. I walked
  both the MF and FF broke routes with a forced climax.
- **MF-R2:** the player gets new spoken lines in `warmup`, `test`, `assisted-test` and `broke-penalty`, each with a
  plain dirty word.
- **MF-R3:** her `count` line is now "Clever, clever boy (girl). Now fill me up (come all over me). I want it
  noted…". MF `coda-fuck` is now "fuck the clinical term, fuck me…", and FF is "clever girl… I'm going to lose the
  word".
- **Should-fix:**
  - Colette's countdown is dropped on every route, so only the player counts. `release` is now "Book's shut. Now.
    Give it to me." in place of "Shh. Done.".
  - MF `u-eyes` puts her tits in his hands.
  - MF `a-eyes` has her hands flat on his chest.
  - "very forward" is now "Bossy isn't in the syllabus".
  - "stopped talking in sentences" is now "every word she starts comes out as a moan".
  - The "frightened horse" line is cut.
  - `briefing` gets a hidden line on `osvg.col.colette.told`=1.

## soft-night (MF + FF)
- **SF-S1:** on the MF worship route, `close-lesson` (she comes riding him; his climax held, and the onClimax jump is
  removed) is followed by a new beat, `on-her` (BillyyBboobj-5, a bed titjob that ends with cum on her chest). In it:
  "Not inside. I want to see it", he comes across her tits, she tastes it, "Salt. Confirmed." The FF finishes don't
  use the inside formula, so FF is unchanged there.
- **Should-fix:**
  - The repeats are swapped: "pink to the collarbones", "stopped talking in sentences" and "best thing she's ever
    read".
  - The player gets a `mouth` line: "Deeper. I want to feel your throat round me." (FF: "Curl it. I want to come on
    your tongue").
  - The `morning` kettle line is now "Keep the leaves. I'll bring more. And another chair."
  - `door` gets a hidden line, "Faralda again? … I'll look at them first", on `osvg.col.retake.welts`=1. Retake
    `dismissed` sets that flag and a pass clears it.

## Checks
- `node tools/check-scripts.js out/studio/guild-college`: OK, 0 errors.
  - The warnings left on these stories are the same kinds as before: "sex before choices" at `control`/`answered`,
    the "big step" warnings, and the FF versions that are shorter on purpose.
- Walked with `osv-studio.js would_play` (walk + choices):
  - retake MF: all 6 endings and tone combinations;
  - retake FF: 2 routes;
  - restoration MF and FF `broke` (climax at `test` and at `assisted-test`) and the coda;
  - after-class MF and FF sex routes;
  - soft-night worship and touch routes.
  Every route ends, and the conditional lines show on the right flags. With Colette's id, the stories play.
- No pose repeats on any path (I checked every path by DFS). All the new scene ids are installed, and their
  intended sexes fit the slots.
- **Metrics v3:**
  - retake words per path 674/798/949 (was 402/458/612), 11 beats (was 7.8): the RED on length and beats is gone.
  - Player dirty lines on the worst path: retake 0 → ≥3 (no flag); restoration 0 → 2 (YELLOW).
  - Restoration explicit words in sex beats: 94%.

## Open
- The `close` and `again-slow` beats on soft-night's touch route still use the "she comes, pulls you over, inside"
  formula. The critic asked for one change, and this pass makes one.
- In other beats, `climax colette now` combined with an `onClimax` for her jumps away as soon as the climax fires
  (docs 9d). Her climax lines in soft-night `close` (MF + FF) and in FF `close-lesson` may be skipped in game. This is
  worth one playtest.
