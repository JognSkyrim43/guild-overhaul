# Review: COLLEGE-B2-PLAN.md (independent, 2026-12-05)

Read against R4 amendments 1–11, R5, R6 1–24, `build/version-logic-audit.md`, `design/build/stats-review-1.md`, the
`guild-college` pack (`quests.json` + story files) and the helper README (`projects\guild-overhaul\README.md`).
Vanilla quest ids and stages were checked with houseCARL (`housecarl_records`, live load order). Nothing was edited.

**Verdict: go with fixes.** The structure is sound: premise parity is mostly fixed, the sex-specific pair is fine, no
Babette, Tolfdir has no scenes, vanilla quests are only read. But several gates and counters don't work as written.
Some stories can't be reached, and some stages break each other. These are contract fixes. They must be in the plan
before six writers start in parallel, because each writer codes against these flags and stages. Most fixes are small.

---

## Vanilla facts checked (houseCARL)

| id | editor id | name | notes |
|---|---|---|---|
| 01F251 | MG01 | First Lessons | winner: College Of Winterhold - Quest Expansion.esp |
| 01F252 | MG02 | Under Saarthal | stages 0–70, 200; `MG02 >= 50` is a real stage |
| 01F253 | MG03 | Hitting the Books | 200 = done |
| 01F254 | MG04 | Good Intentions | 200 = done |
| 01F255 | MG05 | **Containment** | 20: the Eye "releases incredible energy"; **30: the Arch-Mage is killed**; 200: "the Eye of Magnus cannot be reached" |
| 01F256 | mg06 | Revealing the Unseen | played **between MG04 and MG05** (the editor ids are out of order) |
| 01F257 | MG07 | The Staff of Magnus | 200 = done |
| 01F258 | MG08 | The Eye of Magnus | 10: the assault on the College starts (Mirabelle dies in this quest); 40: Ancano defeated; 200: the Psijics take the Eye |
| 06A119 | MGRArniel04 | Arniel's Endeavor | ok |
| 02BCE8 | MG04Augur (NPC) | Augur of Dunlain | ok |

The plan's ids are correct and "MG05 = Savos dies" is right. The plan's model of **when the Eye and the Hall of the
Elements are reachable** is wrong (issue 1).

---

## Issues, ranked

### 1. HIGH. The Resonance window and every Hall-of-the-Elements story run into the Containment barrier
§0.1 p.8 says "full version: MG02 = 200 and MG07 < 200 (Ancano and Mirabelle alive, Hall open, Eye in place)". That's
false. From MG05 stage 20 the Eye is sealed, and MG05 200's journal says "the Eye of Magnus cannot be reached". The
sealing lasts until MG08. Mirabelle dies early in MG08 (the assault starts at stage 10), not at MG08 200.
§6 lists this as a risk to check in a playtest, but the vanilla stages already answer it.
Affected starts:
- cal1–3 and Chorus (`MG07 < 200`), Arniel's epilogue (no MG gate at all) and Ancano (no MG gate).
- Enchanting (Sergius's table in the Hall), retake II and the tribunal (in the Hall).
- Every `MG08 < 200` "Mirabelle alive" gate: retake II, Dunce, tribunal.

**Fix.** Use these defaults:
- At the Eye or in the Hall: `MG05 < 20`.
- Mirabelle alive: `MG08 < 10`.
- Echo opens on `MG05 >= 20` (the Eye unreachable), not on `MG07 = 200`. Give it its journal reason: Urag says the
  Eye is sealed and the Augur asked for you. Then Resonance has no dead zone between MG05 and MG07.
- Chorus window: MG04 = 200 … MG05 < 20. That is roughly the length of Revealing the Unseen. It's narrow but real, so
  the Chorus journal should say "before whatever is wrong with the Eye gets worse".
- The Dunce gate `MG05 >= 200` is lore-correct (Savos is dead, Mirabelle is acting head). Only change
  `MG08 < 200` → `< 10`. Enchanting and retake II need a non-Hall place, or a start that is blocked during the seal.

### 2. HIGH. The retake ladder can't be climbed: there aren't enough failable exams
Retake II needs `osvg.col.fails >= 2`, retake III `>= 3`, and Dunce `>= 4`. Only these exams can produce a fail:
- Destruction I (grade 0).
- Restoration (grade 0).
- The Onmund-demonstrator version (it replaces Destruction I and doesn't add a fail).

Conjuration I grades 1/2 in every path (audit 1.2). Every new exam grades only pass or excellent: fire 2|3, storm 3,
ench 2|3, conj3 3, Drevis 2|3. The retakes themselves set grade 2, and "dismissed" sets no grade (R5). So the maximum
is 2 fails: retake III and the Dunce are unreachable, and with them the Dunce gift (530).
**Fix (choose one, write it into §0.2).**
- (a) Give fire, ench and conj3 a fail ending through a story choice (no race). Fire: "pull the rune off" → grade 1
  plus a `retake.pending`. Ench: "the gem cracks" → grade 1.
- (b) Count a retake "dismissed" as a fail (H5).
- (c) Gate the ladder on the helper's existing `osvg.col.retake.<School>` streaks plus "dismissed".

(a)+(b) is best: the ladder exists for players who keep choosing to fail, so give them choices that fail.

### 3. HIGH. The counters behind the Ledger and the retakes never see the early exams
Destruction I and Restoration set `osvg.col.grade.*` straight from `sets`. Neither has a `race_*` / `vow_*` beat (no
race beat ids in the pack), and neither calls `osvg.do: 120`. Only Conjuration calls 120. The helper increments
`osvg.col.exams` (and H5's `fails` / `lastfail`) **only on a graded exam**. So:
- after the whole early phase `osvg.col.exams` is 0–1, and the Ledger (`exams >= 2`, placed in "Early" in §5)
  doesn't open;
- Destruction I or Restoration fails don't count in `fails`.

`lastfail` is also the wrong key. Retake I already closes one school (R5), so "the school of the last fail" can point
at a debt that is already paid.
**Fix.**
- Add to WP6: Destruction I, Restoration, Onmund-demo and retake endings call `osvg.do: 120` (school, grade) besides,
  or instead of, the raw flag.
- H5: replace `lastfail` with per-school debt flags (`osvg.col.debt.<school>` = 1 on a fail, 0 when a retake passes).
  Each retake picks the first open debt.
- Optionally gate the Ledger on `practicals >= 40` as well.

### 4. HIGH. Resonance (and the Ledger) use stage numbers as progress while side stages fire out of order
Resonance stages run 5–50 (core), 60 Ancano, 70 the first dream, 80 Chorus, 90 Arniel and 110–130 Echo.
- The dream (70) can come right after cal1 (stage 30). In Skyrim `SetStage` changes the current stage, and `GetStage`
  conditions read the current one. So the quest jumps to 70, and Ancano (`resonance >= 40`, "two protocols") opens
  after one protocol.
- cal2 then sets 40 and pulls the quest back.
- Ancano (60) played after the Chorus (80) drops the stage to 60, so Arniel's `resonance >= 80` closes again.

`col-ledger` has the same pattern: the tribunal (60) can come before retake II (20).
**Fix.** Stages are for the journal only. Every start gates on owner flags: `res.cal2: 1` for "two protocols",
`res.chorus >= 1` for Arniel, `led.r2` and so on. Side beats (Ancano, the dream, the tribunal) become objectives or
flags, or get stages that are never compared with `>=`. Add this to §0.2 as a rule.

### 5. HIGH. Event starts starve each other: only one event start of a kind plays per event
quests.md: "The first event start of that kind whose conditions pass plays."
- **Wake** starts in the plan: the mail list, the dream, `ds.dawn` (refused → tomorrow), `ds.stormok`, the `funny`
  journal and Resonance stage 100.
- **Hour-6** starts in the plan: `ds-open`, `alt.wait`, `alt.coldays`, plus the existing `retake-dawn` and
  `colette-dawn`, which already collide.

A mail on the same morning blocks `ds.stormok`, and a day counter can skip days. "A jump of a whole day skips that
morning", so Colette's 5-day timer and the 1-day deadline also drift.
**Fix.**
- Add H9 to the helper, a "dawn tick": one Papyrus handler at sleep end or 6:00 that updates every day counter and
  dawn flag (`ds.dawn`, `ds.stormok`, `alt.wait`, `alt.coldays`, `retake.dawns`) in one pass, using
  `GameDaysPassed` deltas.
- Keep the single `wake` start for mail, the dream and stage 100 only, in one ordered `stories` list.
- The integrator owns that list. Writers don't add their own wake or hour-6 starts.

### 6. MED. The refused stub is a dead end
`ds-refused` ("Not ready. Tomorrow.") sets `ds.dawn: 1 → 2`, but fire still needs `grade.destruction >= 1`. Tomorrow
changes nothing until a retake. §0.1 p.10 counts this as "a day's wait" when it is really "do the retake first".
**Fix.** Have the stub say so and point the journal and marker at the retake. Or let `ds.dawn: 2` open fire with
`osvg.exam.cap` (pass at most). Also cut "Dress": the stub has no sex.

### 7. MED. Premise parity: three gaps the plan doesn't name
Stage × player-sex matrix for new and changed quests:

| quest / stage | M | F | premise M / F |
|---|---|---|---|
| practicals 20→30 Destruction I | Faralda MF | Faralda FF **or** Onmund-demo graded by Faralda (R1) | yes / yes |
| practicals 30→40 Restoration | Colette MF | Colette FF only | yes / yes, FF only (audit P1.3 not covered) |
| practicals 35 (Drevis Illusion, R2) | **none** | Drevis MF | **— / yes**: F-only stage in a shared quest (R6 24) |
| practicals 65 (f-onmund, R3) | none | Onmund | F-only stage (romance; acceptable as a pair to 60, say so) |
| col-destruction 10 / 30 fire / 50 storm / funny | Faralda MF | Faralda FF | yes / yes, FF only |
| col-enchanting | Nirya, graded by Sergius | Sergius | yes / yes |
| col-alteration 10–40 | Brelyna MF | Brelyna FF | yes / yes (not graded for either: school 4 is never graded) |
| col-colette | Colette | Colette FF | yes / yes |
| col-ledger 10–60 | Mirabelle, Colette + Brelyna | Mirabelle FF, Colette + Onmund | yes / yes |
| col-rival (M) / col-wager (F) | J'zargo rival | J'zargo debt | pair on one theme: ok |
| col-conj-final | dremora F | Phinis | yes / yes |
| resonance 5–130 | Mirabelle, Brelyna, Nirya | Onmund, J'zargo, Nirya FF | yes / yes |

- **Illusion is graded for the female player only.** A male player has no Illusion exam (school 5), and stage 35
  breaks R6 24. Fix: move the Drevis mark out of `practicals` into an objective, or into an F-side quest
  `col-illusion`. Then add a male Illusion practical to the backlog (Drevis grades, an invisible female demonstrator
  such as Nirya or Brelyna). At least list it as a known asymmetry in DECISIONS.
- **Restoration stays FF-only for the female player.** The audit's P1.3 asked for a male option at every
  stage-advancing slot, and Restoration III "Two patients" is deferred. Either un-defer a short Onmund-patient version
  or record the deviation in DECISIONS.
- **`col-wager` has no lose path.** It needs `GO_ColRep >= 2`. A female player below that gets stage 10 (the bet in
  the Ledger) and the quest never ends. Fix: a short "J'zargo collects" ending (D, choice to refuse), or close stage 20
  with a journal line.
- Mail 14 ("5 septims he won't last") reaches both sexes: the text needs a version per sex.
- R1 doesn't say how Onmund gets to the Destruction I start. Faralda's start is at night, and Onmund sleeps 22–06.
  Book him (H1) when the player takes the menu.

### 8. MED. The lead splits miss the male target once the labels match the pitches
The plan's arithmetic is correct; see the recount at the end. Several M labels contradict their own cards:
- **ench M "L"**: "the end is hers: satisfied, leaves without looking". The plan's own checklist and amendment 5 say
  that when the player leads, he decides the end. → S, or give the player the end.
- **ds-fire M "L"**: she leads beats 1–4 ("leads still she") and you take over at ◆B. By the audit's definition
  (lead changes mid-story) that's S. If you want L, start with the player leading and make her mouth "the check"
  his order.
- **lepka2 M "L"**: the pitch is "she discovers she loves deciding". → S, or rewrite the pitch.
- **res-ancano** and **res-chorus** are weighted 0.5/0.5. Blackmail needs `res.proof`, and the "held nobody" Chorus
  needs zero holds, so most players get the deal (D) and the "held" S. Realistic weights are 0.75 / 0.25.
- **cal2-f "D"**: the player makes J'zargo say "I" and holds his orgasm with a word. → S.

With these changes the male side lands at ~47 / 28 / 24 (target 60 / 25 / 15). Fix: convert ench M and fire M to
real L (the player decides the end and leads from beat 1). Alternatively, make two of storm, conj3, cal1–3 stronger L
and cut S-weight in the Chorus.
**Scope.** The total mixes College + Companions batch 1 but leaves out Companions batch 2 (21 planned stories). Adding
batch 2's planned leads (stats-review §2) gives F about 33 / 51 / 16 mod-wide. Agree on one scope for amendment 9
(per guild or per mod) and recount there.

### 9. MED. Story-quality repeats inside the batch and against the pack
- **Conj III M repeats Conj I.** Both are "Phinis's contract, pick clauses, the dremora obeys", and both use the same
  female dremora (her 4th M story). The pack already ends on "Next time I'll write the contract longer". Fix: keep the
  callback but change the mechanic and partner. For example, an atronach (29*) bound by a clause, or the same dremora
  coming back to collect on the clause you let go in Conj I (she leads, so it's an S/D story).
- **The Storm repeats the gate**: Faralda, the bridge, exhibitionism (14/16). Keep the bridge but drop "Let them see",
  or replace the balconies with "nobody can see in the storm, only the lightning". Watchers or voyeurs already appear
  in storm, retake2, tribunal, midden, ench (Sergius), ancano, chorus (Ancano at the door) and echo (Augur): 8 of 21.
- **Paperwork motif overload**: the Ledger, protocols, Urag reading protocols (tribunal and Echo), Arniel's notes,
  Sergius's quill, Tolfdir's "especially notes", "don't write this down", "acceptable — disputed", "pronounced
  reaction". Funny once or twice, but it now runs through about 12 stories. Cut it from ench (no quill) and Echo
  (Urag doesn't read the last protocol).
- **The same binary menu four times**: "Hold / Let go" is ◆B in cal1, cal2, cal3 and Echo. Keep it as the Resonance
  mechanic in cal1–3. Echo gets a different choice, for example "answer the Augur / answer her".
- **Duplicate character reveals by different writers**:
  - Brelyna's "I don't like my face" is the lepka3 coda (WP2) and cal2's premise (WP5). Whichever plays first steals
    the other.
  - J'zargo dropping the third person is wager's core (WP4) and cal2-f's core (WP5).
  - Fix: give each reveal one owner. The other story plays the aftermath through a flag
    (`alt.face`, a new `jz.said.i`).
- **Shy Onmund** appears four times for F (f-onmund, cal1-f "doesn't know where to put his hands", retake3
  "apologises", destruction-onmund). Make him confident in at least retake3 and Destruction I. He is the demonstrator
  there, so he knows the spell.
- **"Thirty years"** is in fire M, fire F and the storm. Use it once.
- **Gameplay inside sex**: storm beat 9, "if you came first, another line", hangs a branch on OStim's climax order.
  That's the who-comes-first race the user dislikes. Make it a menu ("Wait for the sky" / "Now"), the way ◆C already
  almost does.
- **Thin female cards** (amendment 2: 10–16 beats). These F cards have 7–9 beats, and the M-skeleton cards are close
  to mirrors:
  - 7–9 beats: lepka1-f 7, cal3-f 7, ancano-f 7, tribunal-f 7, lepka2-f 8, cal1-f 8, cal2-f 8, echo-f 8, wager 8,
    funny-f 9.
  - Close to the M skeleton (mirror risk): dunce-f follows M beats 1–3; tribunal-f and echo-f follow it too.
  - Writers will pad or come in short. Give each F card its own turn and ≥ 10 beats before handing it out.

### 10. MED. Staging the engine can't guarantee (R6 1, 4)
- Storm ◆B "lift her onto the railing (a drop behind her)": there's no railing furniture, and the standing-carry clip
  (`OARE_RearCarryingSex`) is banned. Find a scene first, or make it "against the railing, standing".
- The tribunal's spanking is "text only" on a throne scene. That breaks R6 1. Use a spanking clip or cut it from the
  text.
- Lepka III M: the player is paralysed standing while she pushes back over a bench. Check with `scene_info` before
  handing it out, because the banned OARE rear-standing set is the obvious match.
- Echo M's "fire" partner (an atronach in text plus `fx_heat`): who is the actor? Either summon one (helper 330) or
  drop the option. The ◆A would otherwise be a fake choice.
- cal1: Tolfdir hands over the tuning fork in beat 1 and comes back in beat 9, but H3 moves him to the Arcanaeum.
  Either he's in the text only as a voice at the door, or the helper moves him after beat 1. That needs a mid-story
  `osvg.do`, so text-only is simpler.
- Fire: "HoC, her rooms". The teachers' rooms in the Hall of Countenance are tight (R6 10). Start at the HoC
  enchanting table in the common area, as the beats already say.

### 11. MED. Helper scope and the R6 helper rules
H1–H8 is one large Papyrus job: 3 concurrent bookings, nightly repeat bookings, 13 refs, 12 placed markers in College
cells and the Tamriel worldspace (the bridge), 3 fx (one with lightning and a quake), 4 rewards, 5 items and 2
counters. Missing from it:
- **R6 13**: the queue snapshot when several `osvg.do*` arrive at one end. H1 + H6 + 600 often come together.
- **R6 14**: booked actors are "busy" only while in an OStim thread, plus a timeout.
- **R6 17**: the wait-quest alias filled after start, with a priority. Also: **don't book an NPC who fills a vanilla
  MG alias.** Check that the NPC's alias isn't held by a running MG quest, or simply never book in the MG05-20…MG08
  window.
- **Don't move Tolfdir at all.** He's a vanilla quest giver. Calibrations can treat him as text ("I'll be elsewhere"),
  and nobody checks whether he actually left. That removes one ref, one marker and one risk.
- Markers in the bridge cell need the winning Tamriel/College cell forwarded, as README notes for the creek. College
  of Winterhold Quest Expansion is in the list (it wins MG01), so check its cell edits before placing.
- The existing Midden booking holds one guest and uses a 20–22 window. f-jzargo depends on it, so H1 must keep it
  working.

Split the job into **H-a** (bookings, refs, markers, the counters/dawn tick from issues 3 and 5) and **H-b** (fx,
rewards, items). H-a blocks every two-step start and should land before the writers' `would_play` and Play tests.
H-b can follow.

### 12. MED. Too much in parallel for the quality bar
Six packages make ~51 scenarios (plus MM and voice versions), each held to Opus critic ≥ 4.5. Batch 1 (25 scenarios)
needed three critique rounds. Five writers share one character set:
- Brelyna is in 7–9 male stories across WP1–WP5.
- Mirabelle is in WP3 and WP5.
- Onmund and J'zargo are in 5 packages on the female side.

**Fix.**
- Wave A: WP6 (premise repairs), WP5 core (cal1–3, the flag contract everyone reads), WP2 Lepka I–III (Brelyna's
  voice is set here).
- Wave B: WP1, WP3 and WP4, once WP5 and WP2 have fixed the voices and flags.
- Before wave A, write one character sheet per shared NPC (voice, fear, what's already been revealed, which story owns
  which reveal).

### 13. LOW
- Mail ids 80, 81 belong to the shared range (README: 1–19 College, 80–99 shared). College has room for 19, so
  renumber, or merge 80/81 into 18/19 text.
- `col-enchanting` stages: §2 says 10–30, the card says "20 (complete)". `col-rival`: the stages for the moves between
  10 and 40 are undefined. `col-colette`: 20 complete and 30 "she left" are both terminal, so mark 30 as a failed
  complete.
- **The Colette deadline.** "Today only" plus a letter by morning mail means a player who sleeps in Riften loses
  Colette permanently, and with her retake III. Count the deadline only on wakes inside the College hold, or give
  2–3 days. That's also kinder to amendment 10's "no narrow windows".
- **Ench F**: a one-step night Talk with Sergius, who is in the Hall until 24 and sleeps 03–11, leaves a ~4 h window.
  **Wager**: a night Talk with J'zargo, who sleeps 22–06, leaves ~2 h. Fix: book both (two-step), or "evening" with
  the journal saying so.
- **The waits**: the plan counts 3, but there are more. Add `ds.stormok` (+1 day), weather, the Colette timer,
  Brelyna's 3-day `alt.wait`, the Ledger cooldown, mail-gated starts (lepka2) and the existing retake dawns. Most are
  fine. Cut `ds.stormok` (the MG04 gate already spaces it out) and give the weather wait a fallback after 3 nights
  ("The sky is late. Tonight anyway.").
- §0.1 p.8: "after MG04 the Eye already talks to the Psijics" is the wrong flavour reason. The Psijic vision is in
  Under Saarthal and Hitting the Books, and Good Intentions is Septimus. The gate is fine.
- Ancano-f: "a Nord specimen" assumes the player's race. Use the race name or "specimen".
- Arniel-f ◆B: "Arniel in front, {partner} behind" makes one man "from behind" again. Fine as a choice, but don't
  make it the default.
- Audit items not covered: P4 (the Companions stage 10 journal lies for Vilkas) and P6 (the stage 30 journal names
  Athis for a male player). R11 covers P5 only. Add both to WP6 as Sonnet one-liners.

---

## Audit and stats coverage

| item | plan | status |
|---|---|---|
| P1.1 Onmund-demonstrator, graded | R1 | covered (add the booking, issue 7) |
| P1.2 Drevis → Illusion grade | R2 | covered, but creates an F-only stage (issue 7) |
| P1.3 male path for every stage slot | Destruction, Conj, Ench, Conj III | **Restoration not covered** |
| P2 f-onmund journal | R3 | covered |
| P3 dead threads (cheat, jz.ally, urag-retake) | R4, R10 | covered |
| P4, P6 Companions journals | — | **missing** |
| P5 dice-invite-f | R11 | covered |
| P8 retake grades | R5 | covered, but counts only if it calls 120 (issue 3) |
| P9 lead split | §4 | covered on paper; labels off (issue 8) |
| stats: F penetrates, opt-in strap on men | wager, conj3-f, FF ×3 | covered (amendment 8 respected) |
| stats: ≤ 2 mirrors, own FF families | §0.1 p.4, §0.4 | covered on paper; thin F cards (issue 9) |
| stats: pose ≠ lead | checklist | covered |
| stats: M vaginal ≤ 1/3, breasts/feet/furniture | checklist, §4.2 | covered |
| stats: retake ≠ she-taken (strap via table) | R6 | covered |
| stats: he-taken / he-overtime dirt | R7 | covered |
| stats: soft-night-ff own story | R8 | covered |

Checked and fine:
- Babette is in no story.
- Tolfdir has no sex beats.
- No vanilla quest is edited; only stages are read.
- Strap-on on a male NPC appears only as a menu option with an equal path (wager ◆B, conj3-f ◆C).
- Starts walk the player to the NPC by marker; the helper moves only NPCs.
- Narrow hours are removed in R9.
- Requirements are told in dialogue and the journal.

---

## Lead-split recount

Unit: one story per sex. A story with two equal-weight branches counts 0.5 / 0.5. MM and solo stories are left out.
The base is the audit (College + Companions batch 1), plus R1 and R8.

**The plan's own labels (arithmetic verified):**

| | L | D | S | n | split |
|---|---|---|---|---|---|
| M batch 2 | 15.5 | 4 | 1.5 | 21 | |
| M total (base L5 D6 S4 after R8) | 20.5 | 10 | 5.5 | 36 | **57 / 28 / 15** |
| F batch 2 | 5 | 14.5 | 1.5 | 21 | |
| F total (base L5 D11 S6 after R1, R8) | 10 | 25.5 | 7.5 | 43 | **23 / 59 / 17** |

**With labels matched to the pitches** (issue 8):
- fire M, ench M, lepka2 M → S;
- ancano 0.75 D / 0.25 L for both sexes;
- chorus 0.75 S / 0.25 L for both sexes;
- cal2-f → S.

| | L | D | S | n | split | target |
|---|---|---|---|---|---|---|
| M batch 2 | 12 | 4.25 | 4.75 | 21 | | |
| M total | 17 | 10.25 | 8.75 | 36 | **47 / 28 / 24** | 60 / 25 / 15 (miss) |
| F batch 2 | 4.5 | 13.75 | 2.75 | 21 | | |
| F total | 9.5 | 24.75 | 8.75 | 43 | **22 / 58 / 20** | 25 / 60 / 15 (ok) |

If R8 isn't done, the plan's male total drops to 49 / 31 / 21 on its own labels and ~39 / 31 / 30 on the corrected
ones. Including Companions batch 2 (stats-review §2 projections) moves the female mod-wide split to about 33 / 51 / 16.

---

## Amendment 12 (MM ~3 %): planned MM versions to cut

Amendment 12 was added after the plan: the audience is mostly MF and FF plus mixes (MFF, MMF, groups). MM is allowed
but not worth the effort, so batch 2 should build no new MM versions. Every MM item in the plan is cut:

| plan item | what it is | verdict | spend the effort on instead |
|---|---|---|---|
| `osvg-col-ench-mm` (§0.1 p.1, card 1.4, WP1 table) | Sergius examines the male player, flag `osvg.opt.mm` | **cut** | M ench as **MFF**: Nirya charges the gem and Sergius calls in a second student for "a second source" (Brelyna, whose sculpting reads the gem's light). Or keep it MF and spend the time on issue 8's L fix. |
| `osvg-col-jz-midden-mm` (card 4.2, kink 56) | "Humiliate" with J'zargo on the bottom | **cut** | Make "humiliate" an **MFF** branch: J'zargo also brought Nirya to watch him win, and she switches sides. That's a real threesome in place of watching from the wall. |
| res-ancano blackmail `-mm` ("he's on the bottom", card 4.5) | MM on the blackmail branch | **cut** | Blackmail branch as **MFF**: two calibration partners in front of Ancano (both whose protocols he stole). This also gives the rarely reached branch more weight. |
| §2 table "+1 MM" (WP1, WP4) and the rule "MM only if the main work is done" | | remove from the plan | |

Not MM content, keep: `pairing MM` on the J'zargo moves (4.1) is only how a start selects a male player with a male
NPC, and those stubs have no sex. The existing MM stories (`conj-contract-mm`, Companions `farkas-mm`,
`spar-athis-mm`) stay as they are.

More places where a mix would add value (the current batch has MFF ×3 for M and MMF ×4 for F):
- **Storm F**: Faralda plus Onmund called from the balcony (MFF from the female player's side, or FFM), in place of
  the second exhibition. That also fixes issue 9's gate repeat.
- **Lepka III M**: the paralysed player plus Brelyna and Nirya, who "checks the work" (MFF, she leads). It breaks up
  the Brelyna-only run.
- **The Dunce F**: Mirabelle plus Colette as the second "petitioner" (FFF is a mix too; FF is the audience's second
  pillar).
- **Tribunal M**: Mirabelle plus Faralda as the second judge (MFF). It's cheaper than the wave-b Faralda version, and
  it's a group scene with spectators.

All threesomes follow R6 6–7 (one at a time, `hold`) and the dual-male rules (no contact between the men unless the
card says so).
