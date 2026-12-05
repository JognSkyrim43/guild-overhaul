# Version logic audit: male vs female player (College + Companions), 2026-12-05

Read-only audit of `out/public/out/studio/guild-college` and `guild-companions` (story JSON + `quests.json`) against
QUESTS.md §2/§3, COLLEGE-F-PLAN.md and COMPANIONS-PLAN.md. No pack files were changed.

How a start picks a sex: `when.pairing` on a start is checked against the player and the start's NPC
(`GetPCIsSex`/`GetIsSex`, docs/quests.md). `"MF"` with a female NPC means a male player; `"MF"` with a male NPC means
a female player; `"MM"` with a male NPC means a male player. A start with no pairing fires for both sexes, and the
story's version that fits the actors plays (checked with `would_play`: all FF/MM versions pick correctly; the
checker reports 0 errors in both packs).

Scope rule (from the user): stories that exist for one sex only are fine. This audit only flags a quest that serves
both sexes where one sex loses the premise, the progression or the meaning.

---

## 1. Matrices

### 1.1 Practicals (`practicals`): premise = an exam with a teacher, a mark in the ledger, progression by stage

| stage / start | pairing filter | male player | female player | premise for M | premise for F |
|---|---|---|---|---|---|
| 5 → 10 `bridge` | none | Faralda MF `osvg-col-gate` | Faralda FF `gate-ff` | yes (entrance exam) | yes |
| <20 → 20 `vouched` / `enrol` | none | Mirabelle MF `enrolment` (no sex) | Mirabelle FF `enrolment-ff` | yes | yes |
| 20 → 30 `destruction` / `-vouched` / `-hard` | none | Faralda MF, `grade.destruction` 0/1/2 | Faralda FF, same grades | yes (teacher, grade) | yes, FF only |
| 30 → 40 `restoration` | none | Colette MF, `grade.restoration` | Colette FF, same | yes | yes, FF only |
| ≥40 → 50 `retake` | none | Faralda pegging (strap, anal) | Faralda strap, vaginal | yes (no new grade for either) | yes, FF only |
| ≥40 `after-class` → `soft-night` → 60 | none | Colette MF, romance, stage 60 | Colette FF, same | yes | yes, FF only |
| ≥20/≥40 `conjuration(-spec)` | none | Phinis, `conj-contract-mm` (no sex) | Phinis, `conj-contract` MF (no sex) | yes | yes |
| ≥30 `f-drevis` | MF + male NPC = **F only** | — | Drevis "Unseen", no grade, no stage | — | half: a teacher, "the lesson", but no mark |
| ≥30 `f-urag` / `f-urag-retake` | F only | — | Urag "Overdue", no grade, no stage | — | off: librarian; the retake hook changes nothing in the retake |
| ≥40 `f-jzargo-dare` → `f-jzargo` | F only | — | J'zargo "Midden Game" | — | off: rival student; `jz.ally` read by nothing |
| ≥40 `f-enthir-ask` → `f-enthir` | F only | — | Enthir "Certainty, Wholesale" | — | off: cheat dealer; `osvg.col.cheat` read by nothing |
| ≥40 `f-onmund-ask` → `f-onmund` | F only | — | Onmund "Steady Hands", affection +30 | — | off: student romance, no stage (Colette's gives stage 60) |

Result: progression works for both sexes. Every stage-advancing start has no pairing filter, and every core story has
an FF version. But the female player's exams, marks and stages are **only** FF. All five of her male-partner stories
are side content: none sets a `grade.*`, none advances a stage, and none is tied to an exam.

### 1.2 Contract Practical (`conjuration`): premise = sign a contract, summon, the outcome is your Conjuration mark

| stage / start | pairing | male player | female player | premise M / F |
|---|---|---|---|---|
| 10 `term-she` / `noterm-she` | MF + female dremora = M | `conj-she-taken` (pegging, needs `pact.obey`=0) or `she-lead` | — | yes |
| 10 `term-he` / `noterm-he` | MF + male dremora = F | — | `conj-he-taken` or `he-lead` | yes |
| 20 `overtime-she` / `-he` | same split | `she-overtime(-word)` | `he-overtime(-word)` | yes / yes |
| → 30 | | `grade.conjuration` 1/2 in every path | same | yes / yes |

The Helper spawns the right dremora (`osvg.arg.index` 1 = F dremora for an M player, 2 = M dremora for an F player,
practicals-report.md). No gap and no imbalance: this is the one College quest where the female player gets a male
examiner-partner with a grade.

### 1.3 Whelp (`whelp`): premise = the yard initiation, proving yourself to the Companions

| stage / start | pairing | male player | female player | premise M / F |
|---|---|---|---|---|
| ≥5 → 10 `yard` | MF + Aela = M | Aela: public chase, Torvar's bet, mark | — | yes |
| ≥5 → 10 `yard-vilkas` | MF + Vilkas = F | — | Vilkas: private, "tell no one", no chase, no bet (`yard.chase` 0) | — / **partial** |
| ≥10 → 20 `dice-invite` | MM + Torvar = **M only** | Torvar's invitation, stage 20 | **never** (stage 20 is skipped) | yes / journal gap |
| ≥10 → 30 `dice` (Njada, MFF) / `dice-f` (Torvar, MMF) | M / F | Ria + Njada, player leads | Athis + Torvar, player leads | yes / yes |
| ≥10 `spar` / `spar-athis` | M / F | Njada (win/lose) | Athis (win/lose) | yes / yes |
| ≥10 `mm-on` → `spar-athis-mm`, `farkas-mm` | MM + flag | Athis MM, Farkas MM (opt-in) | — | optional |
| C01≥200 `farkas` | MF + Farkas = F | — (unless MM flag) | Farkas → `farkas-bed` chain | one-sex, fine |

### 1.4 Prey (`prey`): premise = Aela hunts you, the creek catch, the terms

| stage / start | pairing | male player | female player | premise M / F |
|---|---|---|---|---|
| ≥5 → 10 `deal-water` / `deal-stones` | none | talk, both | talk, both | yes / yes |
| ≥10 → 20 `creek` | none | `osvg-cmp-caught` MF, Aela leads | `caught-ff` FF, Aela leads | yes / yes |
| `call-off` | none | both | both | — |

Hunt logic holds for both. The mark lines are guarded (`mark` 1/2 for him; for her `mark` 3 = "My shield-brother's
teeth", a good payoff of the Vilkas secret). As in Practicals, the core quest is FF-only for the female player.

---

## 2. Lead split per sex (against the new targets)

Each story reachable from a start is counted once for the sex that plays it. MM opt-ins are excluded. L = the player
leads, D = the NPC leads, S = shifting (a player choice decides who leads, or the lead changes mid-story).
Non-sex stories are excluded (enrolment, conj-contract).

| | L | D | S | n |
|---|---|---|---|---|
| **Male**, target 60 / 25 / 15 | 2 (13 %): she-lead, dice | 6 (40 %): restoration, retake, she-taken, she-overtime, she-overtime-word, caught | 7 (47 %): gate, destruction, destruction-hard, after-class, soft-night, yard, spar | 15 |
| **Female**, target 25 / 60 / 15 | 5 (24 %): he-lead, enthir, onmund, dice-mmf, farkas | 8 (38 %): restoration-ff, retake-ff, he-taken, he-overtime, he-overtime-word, drevis, urag, caught-ff | 8 (38 %): gate-ff, destruction-ff, destruction-hard-ff, after-class-ff, soft-night-ff, jzargo, yard-vilkas, spar-athis | 21 |

- Male is far below target on L (13 vs 60) and over on D and S. The FF/MF mirrors make the sexes lead the same way, so
  the core exams can't hit opposite targets. Fixes: tag the S stories by their default branch, and make the male-side
  exams default to the player leading (gate, destruction, after-class and soft-night already have a "you lead" branch;
  promote it to the first/default choice, or start the M version in the lead). New male-only stories should be
  player-led.
- Female L is on target, D is short (38 vs 60) and S is over. The three female-only side stories where the player
  leads (Enthir, Onmund, Farkas) push L up. New female content (see P1) should be NPC-led: a male examiner who leads.

---

## 3. Ranked problems

### P1 — HIGH · Practicals · female player · premise break (the user's finding, confirmed)
**What.** The female player's whole exam track (gate, Destruction, Restoration, retake, the Colette romance at stage
60) is the FF mirror of the female teachers. Her male-partner content is five side stories (`f-drevis`, `f-urag`,
`f-jzargo`, `f-enthir`, `f-onmund`). They have no exam, no `grade.*`, no ledger line and no stage. COLLEGE-F-PLAN §0
says so outright: "ни одна концовка не оценка", "новых стадий нет". The male player gets every exam, every grade and
the romance with his default partner sex. QUESTS §2.1 "М и Ж" planned an on-premise answer: in Destruction the
female player picks "Faralda FF **or** Onmund the demonstrator MF", and in Restoration ticket 3 Colette supervises
Onmund. Neither was built: Onmund became a supper date.
**Fix.**
1. Add `destruction-onmund` (F only: `pairing` MF on Onmund, stage 20, hour 20–23, `onEnd` stage 30). It is a
   **version of the Destruction ticket** with the same `grade.destruction` 0/1/2 endings and the same
   `retake.pending` on failure. Faralda sets the ticket and grades from the side (narrator/voice lines, or MFF with
   Faralda as a non-sexual third slot). Onmund demonstrates on the player. Gate it on the same `affection`/`gate`
   flags as the existing three Destruction starts, and offer it beside the FF start. Faralda: "Onmund will
   demonstrate. I'll mark."
2. Turn `f-drevis` into the **Illusion practical**: Drevis is the Master Wizard and the text already says "That's
   the lesson". Set `osvg.col.grade.illusion` from its two endings (held the spell = 2, broke on the fourth stroke = 1),
   and add a journal stage or objective ("Drevis has entered my Illusion mark"). It stays F only. That is fine.
3. Give the female player one male-teacher path for every stage-advancing slot (Destruction via Onmund-demonstrator,
   Restoration ticket 3 via Onmund-patient when it is built, Conjuration already has it). Then the FF mirrors become
   one choice out of two, not the only route.

### P2 — MEDIUM · Practicals · female · imbalance of meaning (romance)
**What.** The male player's soft romance (Colette, `soft-night`) sets stage 60 and a journal entry. The female
player's MF soft romance (`f-onmund`, "mirror of soft-night" by the plan) gives only affection +30, with no journal
and no stage. Stage 60 is reachable for her only through Colette FF.
**Fix.** Let `f-onmund` end with a journal entry: either a new stage 65 ("I stayed with Onmund; the bread was burnt
and his fire was steady in the morning") or let it also satisfy 60 through a second start that sets stage 60 with
different journal text (a stage can't have per-sex text, so use a separate stage).

### P3 — MEDIUM · Practicals · female · dead threads make the side stories filler
**What.** `f-enthir` sets `osvg.col.cheat` 1 and `f-jzargo` sets `osvg.col.f.jz.ally` 1. Nothing reads either one
(the tribunal and the Enthir hook aren't built). `f-urag-retake` opens on "I need the reading for my retake", but it
doesn't touch `retake.pending` and doesn't change the retake. So the one side story pitched at the exam does nothing
for the exam.
**Fix.** `f-urag-retake`: set `osvg.col.retake.prepped` 1. `osvg-col-retake(-ff)` reads it: one question is answered
for you, and there is a lighter-strike line plus a better ending choice. `f-enthir`: the bought answers raise the next
grade by one (Destruction/Restoration starts read `osvg.col.cheat`), with a risk line later. `jz.ally`: unlock an
extra line in `f-enthir` ("J'zargo sent you? Then the price is different").

### P4 — MEDIUM · Whelp · female · initiation premise weakened, and the journal lies
**What.** The male player's initiation is public: Aela's chase, Torvar's bet, Njada's "Two septims", a mark. The
female player's `yard-vilkas` is a private secret ("nobody in that hall hears of it"). It has no chase
(`yard.chase` 0), no bet and no pack watching. But stage 10's shared journal says "I've been sniffed, chased and
marked in the yard. Torvar won a septim on it, or lost one. Njada wants a rematch", which is false on her route.
**Fix.** Either (a) add the planned FF `yard` with Aela for the female player (COMPANIONS-PLAN §3.1 "Вариант Ж с Айлой
остаётся на потом"), keeping the chase, the bet and the mark, and leave Vilkas as the alternative. Or (b) give
`yard-vilkas` a stage of its own (e.g. 11: "Vilkas caught me alone at the practice dummy. I'm not to tell anyone.
Torvar already suspects."). Option (b) also needs a short public beat: Torvar calling a bet from the porch at the
start, then Vilkas leading her out of the light.

### P5 — LOW · Whelp · female · stage 20 never fires
**What.** `dice-invite` has `pairing: "MM"` on Torvar, so only a male player gets stage 20 ("Torvar asked me down to a
game of dice"). `dice-f` goes from 10 straight to 30. That isn't a blocker, but the female journal skips an entry and
the dice game arrives without an invitation.
**Fix.** Add `dice-invite-f` (Torvar, `pairing` MF, same `when`, `onEnd` stage 20, `dice.ready` 1, reply naming
Athis: "Bring coin. Athis is in."), and make `dice-f` require `dice.ready` 1 the way `dice` does.

### P6 — LOW · Whelp · male · stage 30 journal points at Athis
**What.** Stage 30's text, "Athis keeps asking when I'll come out to the yard again", fits the female route (Athis
spars with her). A male player without the MM flag spars Njada and has no Athis thread.
**Fix.** Make it neutral: "Someone in the yard keeps asking when I'll come out again."

### P7 — LOW · Prey · female · core hunt is FF-only (same pattern as P1, lower stakes)
**What.** The hunt premise is intact for both sexes, and the Vilkas-teeth line is good. But as in Practicals, a
female player who wants a male partner has no on-premise hunter: her Companions male partners are all Whelp side
starts (Vilkas, Athis, Torvar, Farkas). Aela is the design's hunter, so this is a design choice, not a bug.
**Fix (when Prey grows).** Planned P3 "Reverse hunt" / P5 "Hounds" could take a male hunter (Vilkas or Farkas
tracking her for Aela) as the F-side alternative to `caught-ff`.

### P8 — LOW · Practicals · both · retake grades nothing
**What.** `osvg-col-retake(-ff)` clears `retake.pending` but never re-enters `grade.destruction` /
`grade.restoration`. The "makeup exam" doesn't make anything up. Both sexes are affected equally.
**Fix.** The retake endings set the failed school's grade to 1 ("credit") or keep 0 ("dismissed"). Read
`retake.colette` to pick the school.

### P9 — INFO · lead split
See §2. Male: 13/40/47 (L/D/S) against 60/25/15. Female: 24/38/38 against 25/60/15. The male side needs player-led
defaults. The female side needs NPC-led additions, so the P1 fixes (Onmund-demonstrator led by Faralda/Onmund, Drevis
NPC-led) move it toward target.

## 4. Checked and fine
- Every FF version is written for two women (no male anatomy except Faralda's strap, which is equipped
  (`equip strapon`) and set up in the journal for both sexes). The MM versions (`farkas-mm`, `spar-athis-mm`,
  `conj-contract-mm`) are written for two men. Conditional lines (`mark`, `retake.welts`) are guarded with `requires`.
- Conjuration: the dremora's sex follows the player's sex consistently through contract → term → overtime, with
  grades in every path.
- No stage-advancing start in any quest is locked to one sex, except `dice-invite` (P5).
