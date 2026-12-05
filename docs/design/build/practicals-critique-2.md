# Practicals (guild-college) — critique 2

Pack: `out/public/out/studio/guild-college` (the MCP sees it as `out/studio/guild-college`). I read all 8 stories
(MF + FF) with `read_story`, ran `scene_info` on every scene used (slot order checked against `positions`), `check`
(0 errors, 42 warnings, all known: OARE fallbacks, intended big steps), `would_play` walks (retake marked route,
restoration "I'm fine") and `list_quests` for the starts. I compared it against QUESTS.md 2.1.

**Overall: 4 / 5. NOT PASS.** Revision 2 is a different pack. It is hard now: every Faralda route ends in real sex
or a real denial, `destruction-hard` is the best story in the slice, FF has its own leads (facesitting, the strap,
being spanked while she sits on your face), and the promised kinks are in beats (frost on nipples, cut-and-heal,
rune and steam, the guard and Tolfdir at the door). By content it's roughly 80/20. Six must-fixes remain. All are
cheap, and most are text-only. The biggest one is a prop that isn't there: the "desk" and "ledger" that the
bent-over scenes keep leaning on.

## Scores

| Story | Dialogue | Character | Heat | Coherence | Choices | Overall | r1 |
|---|---|---|---|---|---|---|---|
| `gate` | 4 | 4 | 4 | 4 | 4 | **4** | 3 |
| `enrolment` | 4 | 4 | – | 4 | 3 | **3.5** | 3 |
| `destruction` | 4 | 4 | 4 | 3 (desk) | 3 (telegraphed) | **4** | 3 |
| `destruction-hard` | 5 | 5 | 5 | 4 (place) | 4 | **4.5** | 2 |
| `restoration` | 4 | 4 (broke off-voice) | 4 | 3 (count) | 4 | **4** | 3 |
| `retake` | 4 | 5 | 4 | 2 (desk, Q1 spoils Q2, dead promise) | 4 | **3.5** | 2 |
| `after-class` | 4 | 5 | – | 3 (pose) | 4 | **3.5** | 2 |
| `soft-night` | 4 | 5 | 3 (soft, fits) | 4 | 4 | **4** | 3 |

## Round-1 must-fix check

| r1 | Status |
|---|---|
| M1 retake lines vs scene | **Partly.** The bodies now match: bent over, a spank per stroke beat (OARE_StandingSpank is a one-shot transition), rear sex, arms held. But the text still puts the player over a desk that the furniture-free OARE scenes don't have. See MF1. |
| M2 FF soft-night `touch` roles | Fixed. MNBVLyingSideRub slot 0 = Colette rubs; the line says so. |
| M3 FF restoration `broke` speech | Fixed. The player's question is narrated as muffled. |
| M4 destruction start vs text | Fixed via (b): "The door locks. Tolfdir won't come looking until morning…", "that evening" gone. (A new place issue is in `destruction-hard`. See MF2.) |
| M5 gate `release` climax | Fixed. The climax is now `now` on `bold-finish` / `lead-finish`, and `release` has none. |
| M6 FF gate `bold` | Fixed. Throat and clit under your mouth and fingers matches MNBVStandingNeckKissFingering (slot 1 = player). |

Round-1 SHOULDs: S1–S10, S12, S13 done. S11 half-done (Conjuration removed, but the specialty still changes no line).
S14 not done. S15 partly done.

Role checks that pass (all slots verified): gate MF/FF, destruction MF frost (player sucks, slot 0), FF ice-release
(AnubsLesbian-4, player sits), FF takeover (BillyyLacunnknl-3: player kneels, Faralda spanks; BillyyLcunn1-4: "Touch
yourself" matches the self-fingering), hard MF (AnubsFemfoot-3: palm on the chest, wrist pinned, all in the
description), hard FF (Lesdilpile-3/-4: toy, 69), restoration FF (warmup, broke on AnubsLesbiandomination-6,
broke-penalty on AnubsLesbian-4), soft-night FF (`praised` on LeanGrind: player rubs, Colette holds the head).
`noBack` is on every graded ending in both pairings, plus on `broke`, which is right because it locks the fail.

---

## MUST-FIX (6)

**MF1. The desk and ledger don't exist in the bent-over scenes.** OARE_StandingSpankIdle / Spank / RearSex /
RearSexHoldingArms / RearSexNoHands are `furniture: none`: one actor bent forward in open floor. No any-pair table sex
scene exists (only the idle `OARE_TableIdleFemaleFacingAway`), so fix the text. Lines to change:
- `retake` (MF+FF) `summons`: "Bend over the desk. Hands flat on the ledger, where I can see them." →
  *"Everything off below the waist. Turn around and bend over. Hands on your knees, where I can see them."*
- `bend`: "The ledger is cold under your palms. She lays the ruler…" → *"The room is cold on your bare skin. She lays
  the ruler across your ass and leaves it there while she turns a page of the ledger on her desk."*
- `q1-wrong`: "drive your hips into the edge of the desk" → *"hard enough to rock you forward onto your toes."*
- `strap` / `strap-marked`: "holds you pinned to the desk on it" → *"holds you there on it by the hips."*;
  `strap`: "Hands stay on the ledger" → *"Hands stay on your knees."*
- `q2-right` MF: "knocks your cock against the underside of the desk" → *"swings your cock untouched between your
  legs."* FF: "grinds you against the edge of the desk" → *"rocks you forward onto your toes."*
- `two-wrong`: "until your knees shake against the desk" → *"until your knees shake."*
- `answered` MF: "You come across her desk" → *"You come untouched onto her floor"*. FF: "with your cheek on her
  ledger" → *"bent double, gripping your own knees"*.
- `answered-marked` MF: "You spill against the desk" → *"You spill onto the floor"*.
- `destruction` MF `ice-release`: "Bend over the desk." → *"Turn around. Bend over."*; "She goes over the desk with
  her robes rucked up" → *"She bends forward with her robes rucked up"*; "She comes with her cheek on the ledger,
  biting her sleeve" → *"She comes bent double, biting her sleeve"*.
- `destruction-ff` `lightning`: "She goes over the desk without being told twice" → *"She turns and bends forward
  without being told twice."* `rushed`: "bend her over the desk" → *"bend her forward"*. `spark-release`: "She comes
  bent over her own ledger" → *"She comes bent double"*.
(The desk in `spark-prep`, the rune pressed into it, is fine, because no body uses it.)

**MF2. `destruction-hard` can start in the Hall of the Elements.** The start allows `01EB74` or `01EB7A`, but the
text needs her private room: "She leaves the key in the lock, on the outside, where anyone in the corridor could turn
it", "They stop at her door", "Tolfdir, shut the door". The Hall of the Elements has no corridor door of hers, and
Tolfdir teaches there in person. Fix: limit `destruction-hard`'s `where` to `Skyrim.esm|01EB74` (as `retake`
already is).

**MF3. `retake` `dismissed` promises a retake that can't happen.** It sets `osvg.col.retake.pending: 0`, then says
"Come back when you can." `retake` needs pending 1, so the door is shut for good. Fix (better for a hard pack): in
`dismissed` set `{"osvg.col.retake.pending":1,"osvg.col.retake.dawns":0,"osvg.col.retake.result":0}`. The four-dawn
loop then reruns the exam (stage 40–59 and `retake-late` both still match). Or, if one attempt is the design, change
the line to *"No credit. That stays in the ledger. There is no second makeup."*

**MF4. `retake` `q1-wrong` gives away question 2.** "Lightning takes magicka. Frost takes stamina." is said one beat
before "Shock drains what, besides health?". Replace with *"Stamina. Frost takes stamina. That's one. Count it."*

**MF5. `restoration` `release` / `release-assisted`: the count comes after the climax.** `climax: now` fires when
the beat starts (reference 9d), so the player comes and *then* reads "On three. One. Two." and "Not yet. Not yet.
Now." The count on her word is the whole payoff of the vow. Split each into two beats:
- `count` (MF `OStim2PCowgirlHoldingBodyMF`, FF `MNBVKneelingLyingLeanScissoring3`; climax `player: hold`):
  narrator "Colette shuts the book…" + *colette: "Book's closed. Now you may. On three. One…"* → `release`
- `release` (same scene, `player: now`): *colette: "Two. Go on, come for me, you've earned it."* + the existing
  narrator and "Oh, look at you. Good. So good."
- Same for `release-assisted`: `count-assisted` (hold): *"Pass, so you get it with conditions. Not yet. Not
  yet…"* → `release-assisted` (now): *"Now. Now, quickly, before I change my mind."*
  (Same pattern, lower priority: `retake` `answered` "You may. Now." and hard `heard` "Now you may. Now." also come
  after the `now`. Split them if you do this one.)

**MF6. Two one-line pose slips.**
- `destruction-hard` MF `heard` (NibblesCowgirlfemdom-3, her hands pin your wrists, none at the throat): "her hand
  tight on your throat and her eyes on the door" → *"her hands pinning your wrists and her eyes on the door"*.
- `after-class` (MF+FF) on `OARE_Sitting` (sitting *facing each other with a gap*): `sit` "pats the floor beside her"
  → *"pats the rug across from her"*. `tease` "has to put her forehead on your shoulder. She shoves you" → *"has to
  put her forehead on her knees. Then she leans across and shoves you, not gently."*

---

## The pegging question (MF retake)

**It's acceptable. Keep it.** I checked: no installed scene has a woman spanking a man (`find_scenes` MF "spank":
24 hits, all male-on-female; the only gender-free one is the OARE spank already used). The design approves pegging a
male player as kink 36 (Maven "Her Knife", the Conjuration dremora), the setup earns it ("the practical with something
worse", "a silvered ruler, three questions and a strap" in the journal), and it's the one scene that makes the strap
physical rather than talked about. The OARE bent-over spank-then-strap chain also reads as one continuous punishment,
which neither alternative does.
In-game checks (no edit needed): OStim's excitement may ignore `vaginalsex` with a male target. The script sets 20/70
excitement by hand and forces `now`, so the ladder still works. Also confirm that the strapon equips on Faralda in
slot 0.

If you ever want an MF version without pegging, there are two whole femdom chains with M+F slots:
- **Chair** (Hall of Countenance has chairs): `AnubsAfChairfemdom-1` (he's tied to the chair, she touches herself and
  holds his chin; this is Q1, with the ruler across his thighs) → `-3` (blowjob, Q2) → `-4` (reverse cowgirl,
  tied, Q3) → `-6` (chair toppled, she rides; the ending). Needs `furniture` on.
- **No furniture**: `AnubsAAmazon-3/-4/-5` (his legs folded back to his chest, so his ass and thighs are bared for the
  ruler, and she squats on him), with `AnubsAdultLegupFootjob-1` (her foot on his neck) for `summons`.

## SHOULD

1. **`retake` `summons` scene.** `OARE_StandingHolding` is tagged romantic (hands on hips, gripping elbows, eye
   contact) under "You failed your nerve". Use `OARE_Standing` (any pair, close, no contact).
2. **Colette's `broke` is off-voice and off-design.** QUESTS 2.1 says breaking the vow isn't a fail but a different
   scene: she stays disappointed and *keeps praising*, which is worse. The build makes her `(angry)` and clipped
   ("That's a fail… Hands flat."). Suggested:
   *colette (sad): "Oh. Oh, no, that's all right. That's perfectly all right. Hands flat for me, there's a dear."* /
   *colette: "I'll write 'diligent'. That's a mark too. Everyone gets diligent."* Keep the overstimulation and the
   facesit as they are. Her saying "good" while she won't stop is the hard part.
3. **Hours per design.** QUESTS 2.1 sets lesson hours: Faralda 20–22, Colette 15–20. None are set. "Tolfdir won't
   come looking until morning", the lantern on the bridge, "tonight" (soft-night) and "the candle burns low"
   (after-class) all read as evening. Add `hour` to `destruction*`, `retake` (20–22), `restoration` (15–20),
   `soft-night` (19–23) and `bridge` (17–7, or change "lantern" to "a guard's torch" and leave it ungated).
4. **S14 still telegraphed.** Both `*-demand` beats say "Faster. I said faster," so "Keep your own pace" is the
   obvious answer. Make her signal mixed so the player has to read her, not obey or defy: frost *"Well? Don't make me
   ask twice."*; lightning *"Faster. …No. Don't you dare listen to me."*
5. **Specialty still does nothing (S11).** One gated line each: `destruction` `elements` when `spec 1`: *"My
   specialist. Then I'll grade you harder."*; `restoration` `briefing` when `spec 2`: *"You chose my school? Nobody
   chooses my school. I'm going to be insufferable about this."*
6. **`retake` marked route skips Q2's answer.** `strap-marked` → Magicka goes straight to `q3-marked` with no reply.
   Add one line at the top of `q3-marked`: *"Magicka. Acceptable. You're still marked."* Also, "A right one costs
   one" is only true for Q1, so make it *"A right answer costs one stroke. A wrong one costs two."*
7. **Ruler vs hand.** The OARE spank is a palm. Once, in `q1-right`: *"She sets the ruler down. 'The ruler is for
   theory. This is for you.' Her palm cracks across both cheeks."* The other strokes can stay "the ruler".
8. **Small text.** FF gate `bold`: "slick" twice (clit… stone… slick too). Make the stone *"wet with snowmelt"*.
   Destruction `late`: "Get dressed. Hard suits you." is close to praise; *"Get dressed. You'll keep."* is colder.
9. **noBack on the win climaxes.** Add `noBack` to `release` / `release-assisted` (and the MF5 `count` beats), so a
   won vow can't be backed into `test` and re-scored.
10. **Missed-the-bridge line (design).** Players who skipped the bridge (gate 0) get no nod. QUESTS asks for one in the
    first lesson: *"You weren't at the bridge. Pity. You hear better out there."*

## Softening, sameness and lore

- **Softening:** none. No safewords, no check-ins, no "are you okay". Colette's "You can stop me or let me go on" is a
  soft-night choice in her voice, and that's fine.
- **Samey:** repeated lines ("Frost on the skin isn't pain…", "And what would you call it with the ledger shut?",
  "Faster. I said faster.") only ever appear on mutually exclusive routes (gate 2 → hard only; frost vs lightning).
  A player never sees one twice. OK.
- **Voices:** Faralda praises only with "Acceptable" everywhere (S4 fixed), and her "says nothing at all" is a good
  closeness tell. Colette is chatty, insecure and praising in every beat except `broke` (SHOULD 2). Mirabelle is dry.
  All good.
- **Lore:** MG01 untouched (bridge only while < 30, enrolment needs ≥ 200, and Faralda still asks for "the spell I
  asked for"). Frost drains stamina and shock drains magicka (correct). The Frozen Hearth, Urag and Tolfdir are used in
  character. No breaks.

## To PASS

Do MF1–MF6, all of them text or start edits except the MF5 beat split. That's enough for PASS. SHOULD 1–3 are the
next most valuable.
