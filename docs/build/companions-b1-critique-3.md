# Companions batch 1, critique 3 (Opus, 2026-12-05)

Pack: `out/studio/guild-companions` after the round-2 fixes and pose sweep (`companions-crit1-fixes.md`, "Round 2").
I diffed every script against the round-2 state, re-mapped each changed beat's scene to its description (OStimNet
text, plus `scene_info` for the new `OARE_ButtjobFromBehind` / `OStim2PStandingButtjobMF`), and recounted the
dirty lines per path with the R5 M5 word list. My count matches metrics v3: spar 0 / 1, yard 0 / 2, yard-vilkas 0 / 2.
Gate 4.5.

**Verdict:** all six round-2 must-fixes and both polish items landed, and the pose sweep caught 9 more beats correctly.
No beat now has a hold, prop or furniture that the text contradicts. **8 of 11 scripts pass.** The 3 that don't (spar,
yard, yard-vilkas) fail only on the user's rule R4 п.3/п.6, "dirty talk from both sides". Each needs 3-5 line edits,
listed below.

## Round-2 fixes: verified

| fix | check |
|---|---|
| yard caught: Amazon hold | ✓ `Amazon-1`: knees folded up, her hands on his shoulders. `Amazon-3/4` and `Amazon2-2`: her fists on his ankles. The legs fall before the bite. The text matches all 4 beats. |
| yard-vilkas v-take-more | ✓ `OStim2PLyingCunnilingusHoldingHeadMF` is a ground scene. She's up on one elbow with her fist in his hair, which is the text exactly. No floating chair. |
| dice-mmf another / debt | ✓ The "still slick" line is gated `how: 1`, and `how: 2` has its own line. The dice cup fix is in. |
| caught bank | ✓ Feet on his chest, leaning back on her hands. The `dress` callback (a heel print on his chest) is a nice payoff. |
| spar win-again2 | ✓ The forearm under her chin matches `Layanal-4`. |
| farkas-mm repeat | ✓ The thought is new, so no line repeats on the Slower route. |
| polish 7-8 | ✓ All of them. spar-athis win-come / win-again / win-again2 / loss-quiet2 / Spoona-4 thigh lift; spar loss-quiet; vilkas v-lead-more-2; caught-ff fin-bored ("Touch. Don't finish." is better than the original). |
| sweep extras | ✓ caught fin-yes (shoulders); dice together (arm round Njada, her fist on the root), turns2 (Ria's arms pinned), turns3 (arm + hair, head yanked back); dice-mmf another2 (Athis's hands on her shoulders); farkas-mm hard2 (on all fours, he bucks up); spar loss-ride / ride-come. I checked each against its scene, and all match. |
| 9a spar-mm split | ✓ thighfuck → buttjob (`OARE_ButtjobFromBehind`: hips gripped) → `OStim2PStandingButtjobMF`. The text follows the change ("grab his hips… between his arse cheeks"). No scene now runs more than 2 beats. |
| 9b spar-mm oral | ✓ `loss-rival-mouth` fits `HJAndLicking`. **One small new seam (see polish).** |
| 11 dirty lines | ✓ Ria's "Fuck me harder than her. Make her watch." Aela's lines are in won-loud, caught-loud and caught-quiet. Njada's "Fuck me hard". These moved dice and the yard partner counts, but the yard player count is still 0 (see below). |

`check`: 0 errors and 21 warnings, the same accepted set as before.

## Scores

| story / script | scene = text | dirty both (worst path, player / partner) | **score** | Δ vs r2 |
|---|---|---|---|---|
| W1 yard (M + Aela) | 5 | **0** / 2 | **4.4** | 0 (scenes fixed; dirty RED holds it) |
| W1 yard-vilkas | 5 | **0** / 2 | **4.4** | 0 (same) |
| W3 spar (M + Njada) | 5 | **0** / **1** | **4.4** | 0 (same) |
| W3 spar-athis (F) | 5 | 2 / 2 | **4.6 ✓** | +0.1 |
| W3 spar-athis-mm | 4.5 | 0 / 1 (no REDs in metrics; the version is not rated) | **4.5 ✓** | +0.2 |
| W2 dice (MFF) | 5 | 2 / 3 | **4.6 ✓** | +0.1 |
| W2 dice-mmf (MMF) | 5 | — / 2 | **4.6 ✓** | +0.2 |
| W4 farkas (F) | 5 | 2 / 2 (soft story) | **4.6 ✓** | 0 |
| W4 farkas-mm | 5 | soft | **4.6 ✓** | +0.1 |
| P1 caught (M) | 5 | 1 / ok | **4.6 ✓** | +0.2 |
| P1 caught-ff | 5 | ok | **4.6 ✓** | 0 |

With the dirty-line edits below, I expect yard, yard-vilkas and spar to score 4.6. Nothing else stands between the
batch and the gate.

---

## Remaining must-fixes: dirty talk (R4 п.3 / п.6)

These are the M5 worst paths. The player gets 0 on the NPC-led and "stay quiet" routes, because the player's lines
there are only thoughts or plain speech. Silence as the choice is fine, so put the player's filth **in the shared beats
before the choice, and where the silence breaks**. Each line below contains an M5 word and stays in voice.

### W3 spar (player 0 on fair → loss-quiet; Njada 1 on the dirty → win routes)
1. `loss-face` (shared, before the choice), new player line, muffled: *"Gods, you're soaked. Grind it on my tongue."*
2. `loss-spit` (shared): after "Earn the rest", player: *"Then sit on my cock and let me earn it."*
3. `loss-bored`, where the silence breaks ("the noise you finally make"): turn it into a line. Player: *"Fuck… Njada,
   please, let me come."* Her "Oh, now there's a voice" then answers it.
4. `loss-ride` (rival route): change "Njada, you're squeezing me like..." to *"Njada, your cunt's squeezing me like a
   fist."*
5. Njada on the win routes: in `win-mouth2` change "Bastard. ...Do it again." to *"Bastard. ...Again. Deeper. Choke me
   on it."* In `win-private` add after "I hate nice…": *"Fuck my arse like you mean it."* In `win-come` change "Not yet"
   to *"Not yet. Stay in my arse."* That makes 4 on the worst path.

### W1 yard (player 0 on all caught routes; Aela 2 on won-quiet)
6. `caught-kneel`: change "You're dripping, huntress. All this for a whelp who didn't even try?" to *"You're dripping,
   huntress. Sit on my mouth and use it. All this for a whelp who didn't even try?"*
7. `caught-ride`: change "Gods, you're tight. Slow down or I'll spill." to *"Gods, your cunt's tight. Ride me slower or
   I'll spill."*
8. `caught-loud`: change the Torvar line to *"She won, Torvar! She's riding your septim right off my cock!"*
9. `caught-come` (quiet route, silence ends at the climax): before her "Now. Give it to me", player: *"Fuck… Aela…"*
10. Aela on `won-quiet` (no line now): through his fingers, *"Mm… harder. Fuck me like I can't stop you."* In
    `won-throat`, after "He thinks it's you making that noise", add: *"So fuck my mouth louder."* That makes 4.

### W1 yard-vilkas (player 0 on v-take → hush; Vilkas 2 on v-lead → quiet)
11. `v-take-mouth2`: change "You've wanted to do that since my first day." to *"You've wanted my mouth on your cock
    since my first day."* Vilkas's "Since your first hour. Mouth." still answers it.
12. `v-take-side` (shared, before the choice), new player line after his "There. I've said it.": *"Then fuck me like
    you mean it. Deeper."*
13. `v-take-quiet`: change "Shh. Someone will hear you." to *"Shh. Someone will hear you fucking me."*
14. Vilkas on the v-lead quiet route: in `v-lead-quiet` change "You're cruel." to *"You're cruel. Your cunt's milking me
    and I can't make a sound."* In `v-lead-more` change "Again? You'll ruin me." to *"Again? Then ride me. Ruin me."*
    That makes 4.

## Polish (not gate items)

15. spar-mm: `loss-rival-mouth` ends with "Not in my mouth. I want to watch you spill", then `loss-rival-come`
    goes back to `OARE_MountedGrind` (Athis astride again). Open `loss-rival-come` with *"He swings a knee back over
    you and grinds down."* so the change back is in the text.
16. spar-mm: the player has 0 dirty lines on both loss routes (submissive throughout). The metrics don't rate versions,
    but one line in `loss-hand2` helps, e.g. "You bastard. You absolute grey bastard. Stroke it properly."
17. Known batch-level REDs, unchanged and outside this pass: lead balance (part of it is the M3 misread of P1 as not
    NPC-led, a tool gap), vaginal 54%, seven hard stories in a row in whelp.

## The dice (M) walk and Ria

- **The pack is complete.** `osvg-cmp-dice.cast` has `ria: Skyrim.esm|01A6D7` and `njada: Skyrim.esm|01A6D9`.
  `requires.nearby.ria: 2000` refers to the cast key. The start (`dice`, npc njada, `when.flags dice.ready`) is
  consistent.
- **The walk resolves Ria by name now.** `would_play` with `{"name":"Ria"}` or `{"name":"Ria","sex":"F"}` plus Njada →
  `plays: true`, and the actors resolve to "Ria (F)" and "Njada Stonearm (F)". So the fixer's failure was a name-lookup
  issue in the tool or the call, not a missing id in the pack.
- **Optional:** `quests.json.npcs` lists aela, farkas, vilkas, njada, torvar and athis, but not Ria. She isn't a start
  speaker, so nothing needs her there. Adding `"ria": {"id": "Skyrim.esm|01A6D7", "name": "Ria", "female": true,
  "unique": true}` makes the quest data self-describing and covers any future start or objective on her.
- **Tool bug:** `preview_quest` currently fails on every call to this pack, even a single `yard` talk, with
  `W.requirementsPass is not a function` (`studio/js/mcp/tools.js:1256` → `play/effects.js:145`). This is the Studio's
  quest-preview code, not the pack. Fix it before anyone relies on quest walks.

## Mechanical (still open from round 1, unchanged)

`dice-invite` uses `pairing: "MM"` as the male-player test (it locks if MM pairings are filtered). The F journal goes
10 → 30 with no stage 20. The interrupted-P1 `onEnd` behaviour and the `GO_CmpAtCreek` gate need an in-game test.
