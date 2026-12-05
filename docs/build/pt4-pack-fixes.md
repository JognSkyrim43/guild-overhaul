# Playtest 4: pack fixes (guild-college), 2026-12-05

The pack is not exported or installed. Backup before these fixes: `backups/20261205-college-pre-pt4-fixes/guild-college`.
The helper was not touched.

## Bug 2: the Hall of the Elements starts

Onmund's and J'zargo's practice packages run in the Hall of the Elements, so their two talk starts move there.

| start | place | new say | new reply |
|---|---|---|---|
| `f-onmund-ask` | Skyrim.esm\|01EB7A, indoors | "Your flames are wobbling again. Half the Hall can see it." | unchanged |
| `f-jzargo-dare` | Skyrim.esm\|01EB7A, indoors | "I watched your sparks. You think you're faster than me?" | "...Ask the practice dummies. Tonight, after eight, below the courtyard. Bring five septims." |

## Bug 3: `climax: now` before its text

This covers every beat in the pack with `now`: 76 beats in 12 male-player, female-player and FF scripts. It was done
by `scratchpad/pt4.py` (spec per beat).

- **Build-up.** The build-up lines stay on the original beat id. That beat keeps the scene, clothes, excitement and
  sets, and it now holds (`hold`) every actor who climaxes later. So parents, choices and `onClimax` targets are
  unchanged.
- **Climax beats.** Each actor's climax gets its own following beat: `<id>-c`, `-c2`, `-c3`. It is `noBack`, opens on
  the line that shows that climax, and has 2-3 lines.
- **Later actors.** Actors who climax later stay on `hold` until their own beat. In the beats where one sentence held
  both climaxes, the line was split.
- **Drevis double (3 actors).** The 3-actor beat is now `both` (build-up), `both-c` (player), `both-c2` (the double,
  cool) and `both-c3` (Drevis, hot). Each actor gets exactly one `now`, and the others are held. That stops the
  1/2/2 repeats.
- **Unchanged.** Beats whose first line already shows the climax: conj `finish` (she-lead), `more2`, he-overtime-word
  `mouth`, and he-taken `again2`.
- **Re-homed warnings.** Thirteen build or climax beats came out with narrator lines only. Each got one in-voice
  character line. The checker warning count is back to 131, the same as before, and none of the warnings is new.

## Bug 4: the vow "Hold her eyes"

Restoration `test-eyes` (MF and FF): the player's start excitement goes from 66 to 74. The count stays at 56 and the
assisted count at 40.

## Low: hoods

OStim VN's `unequip` is for equip objects only, so I used `undress` parts instead:
- J'zargo: `lift`, `his-anal` and `ride` undress `["head", 31, "top", "bottom", "hands", "feet"]`, and `ambush`
  undresses `["head", 31, "bottom"]`.
- Onmund: `strip` undresses `["head", 31, "top"]`, and `feet` uses the full list.
- OStim still applies its own undress slot list. If the hood stays on, enable slot 31 / head in OStim's undress
  settings.

## Checks

- check-scripts: 0 errors, 131 warnings.
- Every route ends.
- Not tested in game.

## After the climax-split review (college-climax-split-review.md)

### Must-fixes

- **Restoration `release` (MF and FF).** The build-up opens with a new narrator line: she plants her hands on your
  knees and arches back, grinding deep and fast. The FF version has its own wording.
- **Drevis double `both-c`.** The player line is now "I can feel you both. I can feel you twitch."
- **J'zargo `his-peak-c`.** The filler thought is replaced with a body line about her cunt spasming and her ass
  milking him.
- **Drevis `peak-c`.** Added "You clench on him so hard he stops moving…".
- **Urag `finish`.** The invented hand on her back is gone. She stays bent over the ledger, braced and spreading
  herself, while he strokes, which is what `AnubsAfARoundtable-1` shows.

### Low items

- J'zargo `ride-peak`: "That's me deciding" (it echoed "Take it").
- Destruction-hard `d-finish-c` (MF and FF): added the spark line, and Faralda now says "Yours… gods… yours…".

### Sweep of the other splits

I scripted lines per `-c` beat and word overlap with the parent beat, then read every flagged beat. Two kinds of fix:

- **Thin climaxes.** A second body line was added to:
  - destruction-hard `s-hold-c` (MF and FF)
  - J'zargo `ride-peak-c` and `his-peak-c2`
  - double `both-c3`
  - soft-night `close-c` and `again-slow-c`
  - soft-night FF `close-c` and `close-lesson-c`
- **Near-repeats across the split.** In soft-night `close-c` (MF and FF), "Yes… oh, yes…" echoed "yes, yes, all of it"
  and is now "Hold me. Hold me there." The thought "I can't stop shaking", which echoed the restoration thought, is
  now "My whole body's ringing. Hers too."

The other `-c` beats already had a long showing line plus a reaction, so they were left as they are.

check-scripts: 0 errors.

## pt6

Playtest 6 bug 1 and bug 2. OStim climax autoTransitions: a climax on a scene with one goes to a transition scene tagged `climaxing`, and that climaxes every tagged actor whatever the stall (`hold`). Every one-at-a-time climax beat on such a scene made everyone come again. `/api/scenes` doesn't list autoTransitions, so the sweep read the scene JSON files (1998 scenes indexed).

- **Drevis double (MMF, AnubsAfFmmThrone-5 -> -6, all three):** I kept the transition. `both-c`/`-c2`/`-c3` became one `both-c` beat: player `now`, double and Drevis `allow`. The text has all three landing together: she screams into the chair-back, his cold load, Drevis's hot one, "A tie. Of course it's a tie. I'm him." Then `fade`. I used one trigger on -5 rather than playing -6 directly, because one trigger was seen giving exactly one climax each.
- **Same merge, where no neighbour scene has the same act:**
  - destruction-hard `d-finish-c`+`-c2` (anal, AnubsAdultDoggy2-5): Faralda `now`, player `allow`. The choices moved onto `d-finish-c`.
  - soft-night-ff `close-c`+`-c2` (tribbing, NibblesLesbiancuddling-5): Colette `now`, player `allow`.
  - destruction-hard-ff (not an autoTransition scene): merged the same way to keep the choices in step, both `now`.
- **Scene swaps to a neighbour without an autoTransition.** The one-at-a-time order stays.
  - conj-he-lead `finish`: Anubfemdom-4 -> -3 (same pose)
  - conj-he-lead `again`: Facesit-4 -> -3 (same pose)
  - destruction-ff `rushed`: BillyyLtrib1-4 -> -3 (on her side, leg held)
  - f-drevis `peak`: AnubsAfAChairCg-5 -> -3 (same pose)
  - f-onmund `peak-slow`: LeitoAfBedFeetMissionary-4 -> -3 (legs held)
  - f-urag `bite`: AnubsATable-6 -> AnubsAfARoundtableMissionary-4 (on her back on the counter; that family is already used in `counter`)
  - gate-ff `taken-c`: BillyyLafingstand-4 -> -3
  - retake-ff `kneel-2`: BillyyLcunn2-4 -> -3 (kneeling)
  - Each swap got the base fallback of the scene it replaces.
- **Result:** no College climax beat holds or splits actors on an autoTransition scene now. The three left on one are the single-trigger merges above.
- **Checks:** check-scripts 0 errors, 131 warnings (the baseline). Backup: `backups/20261205-college-pre-pt6-fixes`.
- **Not tested in game.** I assumed one trigger gives one climax each, from what playtest 6 saw.

### pt6 critic fixes (college-pt6-review.md)
- **Must-fix:**
  - Drevis `peak`: she rides him in a squat, which matches Cg-3.
  - retake-ff `kneel-2` / `-c`: there is no hair grip now. She is on her knees, grips Faralda's hip and has a hand between her own legs. Faralda says "There. Harder. Earn the grade." The bell line is now "...before she's done grinding on your tongue."
  - conj-he-lead `finish-c`: he bucks up with his knees at his chest and your fists on his ankles, which fits the amazon pose.
- **Low:**
  - Onmund: one leg on his shoulder, and "calf" in `-c`.
  - Drevis double: the third "Both of you" is gone.
  - destruction-hard-ff: "rub your clit with your free hand".
  - gate-ff `taken-c`: opens with "She hauls you upright against her…" (split into 2 lines).
- **Checks:** check-scripts 0 errors, 131 warnings.
- **Backups:**
  - `backups/20261205-college-pre-pt6-crit` holds the state after pt6.
  - `backups/20261205-college-pre-pt6-fixes` holds the state before pt6. I overwrote it by accident and then restored it from the scratchpad copy.
