# College female-player batch, critique 3 (Opus, 2026-12-05)

Scope: Urag and Onmund only (the others passed in critique 2), plus the J'zargo dare start. I diffed the scripts
against round 2 and read the start in `quests.json`. The only scene that changed text is Onmund `ride`, and I
checked it against `AnubsAfBedP-5`: he lies on his back and thrusts upward, setting the pace, while she squats. Gate
4.5. I edited nothing.

**Verdict: both pass. The batch is 6/6.**

## Verified

| item | status |
|---|---|
| R2-1 Urag silence route | ✓ `finish`: the spoken "Come on my name" is gated `quiet 0`. On `quiet 1` it becomes a silent thought ("I'll never say anything out loud again"), which is a good line. `bite`: "Silent at the end. Hm." no longer contradicts the "Fuck. Mark it." she said in `mark`. |
| R2-2 Onmund `ride` | ✓ The scene is kept. The text now says his hips buck up on their own, she pushes them down with both hands on his belly, and he says "Sorry. Sorry. I can't stop." That matches the scene, where he drives from below. She still holds the leash ("You don't get to come until I do"), so the dom rule holds. The bucking makes the shy-giant beat better than the old "holds still". |
| R2-3 "Write that down" | ✓ now "Put it in the ledger." This repeats nothing and fits Urag. |
| R2-4 dare re-bookable | ✓ (see below) |
| polish 5-9 | ✓ all five. Onmund `strip` works from both routes ("With him sitting on the bed… one hand on his shoulder to keep him there"). J'zargo `clean` is "bends down". Onmund `go` has the kiss. One Onmund player line is cut. Urag's "That's one, isn't it" is gated to `allow 0`, so the bargain route spends exactly three words. |

**J'zargo dare.** `f-jzargo-dare` is now gated on `osvg.col.f.jz 0` and global `GuildOverhaul.esp|000833 == 0`.
- It can fire again whenever he isn't booked into the Midden, including after a missed 20-22 window.
- Once the story is played, it sets `f.jz` to 1 or 2 and the dare closes.
- A repeat dare re-books the same helper slot (index 2, marker 3, stage 300), which is harmless.

It is re-bookable on two conditions to check in game:
1. **The helper must reset `000833` to 0** when the Midden window passes without the scene. If it stays 1, the dare is
   closed and the Midden start stays open, so the player can still go to the Midden the next night. That case is
   fine too.
2. **Undeployed helper ESP.** Neither the dare (`== 0`) nor the Midden start (`== 1`) should pass on a global that
   doesn't exist. This is the same open question as Drevis's handoff `requires.global`.

Nothing else here blocks the gate.

## Scores

| story | heat | dirty both | thoughts | choices | length / beats | plot | voice / lore | dom rule | scene = text | repeats | **score** | Δ |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Urag "Overdue" | 5 | 5 | 5 | 4.5 | 5 (12) | 5 | 5 | 5 | 5 | 5 | **4.7 ✓** | +0.3 |
| Onmund "Steady Hands" | 4.5 | 4.5 | 5 | 4 | 5 (11) | 4.5 | 5 | 5 | 5 | 5 | **4.6 ✓** | +0.2 |

Unchanged from critique 2: Drevis 4.7, Enthir 4.7, J'zargo 4.6, drevis-double 4.6.

## Remaining (not gating, for the in-game playtest)

- The missing-global behaviour of `requires.global` and `when.globals` (Drevis handoff, the J'zargo dare and the
  Midden start).
- Whether the single-bed `bed` setup can find Onmund's bed, since his story mixes `OStimSingleBed*` scenes with `bed`
  scenes.
- How the J'zargo Khajiit slot behaves in OStim with TNG.
