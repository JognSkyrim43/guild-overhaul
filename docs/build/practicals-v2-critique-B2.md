# Practicals v2: critique B, round 2 (retake, after-class, restoration `broke`, soft-night)

Critic: Opus, read-only on the pack. Read in full: retake MF+FF, after-class MF+FF. Spot-checked: restoration
(`briefing`, `warmup`, `u-eyes`, `a-eyes`, `test`, `assisted-test`, `count`, `release`, `coda-fuck`, the whole `broke`
route, MF+FF) and soft-night (`door`, `together`, `close`, `mouth`, `lesson`, `close-lesson`, `on-her`, `again*`,
`morning`, MF+FF). Checked against round 1 (`practicals-v2-critique-B.md`), the fix report, R4 + "Поправка
пользователя" 1-7, R5, docs/reference.md §9d, `check-scripts.js` (OK, 0 errors) and metrics-college-v3.

## Summary

| story | r1 | r2 | verdict | in one line |
|---|---|---|---|---|
| retake | 3.0 | **4.2 / 5** | **PASS** | The rewrite is real. Three pegging beats, a tone menu that changes Faralda's lines and the ending, and the player talks dirty on every path. Only small polish left |
| after-class | 3.5 | **4.0 / 5** | **PASS** | The MF `lick` beat fixes the "one beat, two orgasms" problem. The player has a dirty voice now. One FF line contradicts the scene |
| restoration | 4.0 | **4.3 / 5** | **PASS** | `broke` is now its own scene with a 2-line orgasm for her, and Colette's peak lines sound like her. All three must-fixes are done |
| soft-night | 4.2 | **4.3 / 5** | **REVISE (mechanical, 3 lines of JSON)** | The `on-her` titjob finish is the best new beat in the pass. But the fixer's suspicion is right: the climax lines in `close` (MF+FF) and FF `close-lesson` get skipped in game |

---

## Round-1 must-fixes: verified

| id | status | note |
|---|---|---|
| MF-R1 restoration `broke` split | **fixed** | `broke` (no scene, so it stays in the Vow pose: the early climax, "sweetheart", the quill thought) → `broke-face` (FaceSitting / AnubsLesbian-4, `climax colette now`): clinical rattling talk ("You've made a mess in my patient, you can tidy my... oh"), then her orgasm over 2 narrator lines plus a thought. FF mirrors it. noBack on both. The flags match (`retake.colette = 1`, which retake `summons` reads and `present` resets) |
| MF-R2 restoration player dirty talk | **fixed** | `warmup` "fail your test in your mouth", `test` "Keep squeezing my cock like that...", `assisted-test` "Ride my cock harder", `broke-penalty` "gods, don't stop". The `broke` route now has 3 spoken player lines, 2 of them with a plain dirty word |
| MF-R3 Colette's peak voice | **fixed** | `count` "Clever, clever boy. Now fill me up. I want it noted", `coda-fuck` "fuck the clinical term, fuck me". FF "clever girl... lose the word" |
| MF-T1 retake length | **fixed** | 674/798/949 words over 11-13 beats. `peg-deep` and `control` turn the exam into the fuck (the 07:00 rule): she makes him hold back while she fucks him, then asks Q3 mid-thrust |
| MF-T2 retake player dirty talk | **fixed** | 3-5 lines on every path, in voice and getting worse as it goes: "Fuck me like you mean it, Professor", "I want your cock in my ass, all of it", "I can't think with your cock in my ass", "put it back in me, please" |
| MF-T3 retake tone menu | **fixed, well** | Push / Hold still / Beg each has its own entry pose and its own lines in `peg-deep`, `answer` and `dismissed`, and Beg routes to the ruined ending even with every answer right. The player picks *how* he submits, and Faralda still picks how it ends. That's R4 pattern 2 done properly |
| MF-T4 `called` contradiction | **fixed** | MF+FF |
| MF-A1 after-class MF `lick` | **fixed** | 2 Colette lines + 2 player lines + 1 narrator line, climax held for `lotus` |
| MF-A2 after-class player voice | **fixed** | `breast` "picture you sitting there wet", `lick` "dripping down my chin. Then I'm fucking you", `lotus` "watch you come on my cock" |
| MF-A3 repeats | **fixed** | `stroke` and `beside` are rewritten (`tease` keeps "Do it again some time", and it's now the only one) |
| SF-S1 soft-night formula | **fixed (one route)** | MF worship: `close-lesson` (she comes, he's held, "Me first, and then I want...") → `on-her` (titjob, "Squeeze them round me. Harder. I'm going to cover you.", cum to her throat, "Salt. Confirmed."). That's 2 lines for the build and 2 for the climax, dirty both ways, and the first finish outside her in Colette's three stories |

Should-fixes from round 1 are also done (condition lines in `summons` / `briefing` / `door`, "Acceptable" once,
the `kneel` desk slip, the similes, the kettle line, the countdown dropped). Only "sick puppy" is left of the
animal similes, which was the target.

---

## The `onClimax` question (soft-night `close` MF+FF, `close-lesson` FF): real

docs/reference.md §9d is explicit: a beat's fields run when it shows, `climax "now"` runs **last**, and *"A climax
`"now"` with an `onClimax` for that person goes to that beat."* All three beats have:

```json
"climax": {"player": "now", "colette": "now"}, "onClimax": {"colette": "afterglow"}, "next": "afterglow"
```

So the beat shows, Colette's climax fires at once, her count goes up, and the runtime jumps to `afterglow`. The
reader gets one frame of "Don't stop, don't you dare stop, I'm..." at best, and never sees the two climax lines or
the player's orgasm (in MF the "yes, yes, all of it" line is lost). The `onClimax` is useless here anyway: `next` is
already `afterglow`. The checker doesn't flag this.

**Fix (must, 3 beats):** delete the `onClimax` key from MF `close`, FF `close` and FF `close-lesson`. Then the
climax fires when the beat shows, the lines stay readable, and Next goes to `afterglow`. MF `close-lesson` is already
fine: `colette now, player hold`, no onClimax, `next: on-her`.

**Better (optional):** in all three, the climax fires *before* the "I'm... I'm..." build line is read. The
restoration pattern (`count` hold → `release` now) fixes the order. Put the build line(s) in a beat with
`climax hold` on the same scene, then a beat with no `scene` and `climax now` carrying the 2 climax lines. Worth it
for `close` because it's the touch route's only finish.

A pack-wide note for the checker: `climax "now"` + `onClimax` for the same person on the same beat should be a warning
("the beat's lines are skipped"). Restoration `test` / `assisted-test` use `allow` + `onClimax` + `sequence`, which
is correct and should not trigger it.

---

## 1. retake: 4.2 / 5, PASS

**Now great:** the pegging has a shape (entry by tone → held arms, slow and long → bent double, fast, the quiz on the
edge → the ending). Every tone line lands: "You wanted it like I meant it. This is me meaning it.", "Still begging?
Good. Don't stop on my account." The ruined ending reads as earned on the Beg route ("You begged so prettily. Pity
I'm going to make you wait for it."). `wipe` ("Next time I'll bring a bigger cock.") is a good dom closer. Faralda
ends all four endings, and the player never backs out. The FF version is fully re-written (cunt, slick, squirting),
not just pronoun swaps.

**Should-fix (no blockers):**
- Repeat on the Hold-still path: `still` "You're taking your examiner's cock very nicely" and then `peg-deep` tone 2
  "That's how a good student takes his examiner's cock". Change the second one to *"Still and quiet. Good students
  don't squirm on the cock that's grading them."*
- Double pull-out on the credit route: the `answered` prompt says "She pulls out slowly, oil-slick and dripping",
  then `wipe` opens "She pulls out and wipes the strap...". Make `wipe` start *"She wipes the strap clean on the back
  of your thigh..."*.
- `kneel-2` (MF+FF): Faralda's orgasm is one narrator sentence, and then the bell rings. Add one line between them so
  it runs over two (rule: climax over 2-3 lines): *"She rides your tongue through it, slow and grinding, and only then
  lets her breath out, as if she's marking the last line of an essay."*
- Q1 (Frost/Stamina) is still trivia. It's acceptable now: it's the ruler round, and the real menu is the tone menu.
  Leave it.
- Cross-story poses: 4 of the explicit OARE scenes (ForwardBend, HoldingArmsStandingBack, RearCarrying,
  RearSexMasturbation) also play in conj-she-taken. That's fine for now. Note it if a third story wants them.

## 2. after-class: 4.0 / 5, PASS

**Now great:** MF goes kiss → breast → `lick` → `lotus`. The sex is 4 beats and climbs. "She makes a noise like a
dropped tray" and "she keeps apologising and doing it again" are in her voice and they're hot. "I had a word. I've
lost the word. Keep going till I find it." is a better tic than the old one. The `late` thought (her rug) closes the
loop with soft-night.

**Should-fix:**
- **FF `her-hand` contradicts the scene (the nearest thing to a must here).** The player asks "Inside me. Two fingers."
  and the narrator then has Colette rubbing her clit in circles. Either the narrator follows the ask (*"She slides two
  fingers into you and works your clit with her thumb in quick, precise circles..."*, which suits BillyyLfing),
  or the player's line changes to *"Rub me. Right there. I want to come on your hand, Colette."*
- FF `stay`: "a very considerable..." is a callback to his cock in MF and makes no sense in FF. Use *"That's... you're
  very... I'm going to stop describing things."*
- MF `lotus`: both climaxes are 1 narrator line each, and it's the inside formula again ("comes first → drags you over
  → deep inside → rocks through every throb"). That's OK for the tender story. If anyone touches it, give her climax a
  second line in her voice: *[colette] "Found it. The word. It's your name."*
- The checker warns "lotus: only one sex position". Accepted: the soft story is short on purpose.

## 3. restoration: 4.3 / 5, PASS

Spot-check only. Everything round 1 asked for is in place, and `broke` is now a real alternate scene, not a
footnote: she comes on his face, then the oversensitive handjob ("Patients should feel their treatment"), then
"diligent". The dom (Colette) ends it, and the player's "gods, don't stop" is begging, not backing out. MF and FF are
both clean. No new problems in the beats I read. One small one: `broke` keeps `climax: {player: allow}`, which does
nothing after the onClimax jump. It's harmless, so you can drop it.

## 4. soft-night: 4.3 / 5, REVISE (mechanical only)

The writing passes. `on-her` is the payoff the titjob setup needed. "Deeper. I want to feel your throat round me." plus
"gagging once, eyes watering" puts real heat on the worship route. The `door` welts line is a good hidden branch.
**Must-fix:** the `onClimax` deletion above (MF `close`, FF `close`, FF `close-lesson`). After that it's a PASS
without another read.

Should-fix (carried over, optional): the touch route's `close` and `again-slow` still both use the inside formula on
one path. The FF `close` and `close-lesson` are similar (she comes first → you follow → "rocks you through it"). One
of them could end differently (FF `close-lesson`: she finishes the player with her mouth instead of the trib).

---

## Remaining must-fixes (all stories)
1. **soft-night:** delete `onClimax` from MF `close`, FF `close`, FF `close-lesson` (the climax lines are skipped in game).

## Recommended (quick, one line each)
2. after-class FF `her-hand`: the ask and the act disagree (fingers inside vs. clit circles).
3. retake: the "examiner's cock" repeat on the Hold-still path, the double "pulls out", and a second climax line in
   `kneel-2`.
4. after-class FF `stay`: "considerable".
5. Checker: warn on `climax now` + `onClimax` for the same person on one beat.
