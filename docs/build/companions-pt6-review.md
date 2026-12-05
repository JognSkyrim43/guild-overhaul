# Companions pt6 review: climax split, Farkas bed, Caught water edge, locations (Opus, 2026-12-05)

Scope: the pt6 section of `companions-crit1-fixes.md`, applied to `out/studio/guild-companions`. I read **all 31 split
groups**, not a sample: every build-up beat's last lines plus each `-c` / `-c2` / `-c3` beat in full, with every new
scene mapped to its description. I also checked the routing by script (no dangling or unreachable beats in any of
the 12 scripts). For each scene that carries a `now` I read its `autoTransitions` in the scene JSON under
`<MO2 instance>\mods`.

**Verdict: the split works.** Each split beat opens on the climax it shows. Routing and choices moved to the last
split, and actors who have already come are held. Every `now` clip is clean. The one exception is `BillyyLcfingmiss-4`,
which carries the autoTransition only on the player's slot (FF `fin-held-c` gives Aela the `now`, so it's fine). The
scene swaps from `-4` to `-3` match the text in every case I read (Cg2squatt-3 palms on the chest, Bmissedge-3 mating
press with her hands in her own hair, Layanal-3 letting go of the throat, Spoona-3 arms locked round the waist,
Doganal2-3 rocking back, 3pdp3/3prcgspit/3p69a/LeitoLesbian1/Lcfingmiss-3, Aside-3, Doggy1-3). The Farkas chain and
its new `OStimSingleBedLeft2PBothSittingKissMF` clasp beat match. There are no stub beats; the shortest split has 2
lines. Caught's water-edge text reads well. There are **3 must-fixes**: one route bug from the split, one location
leftover, and one stacked thought.

## Must-fix

1. **yard-vilkas `v-take-come`: the new lines assume the hush route, and the scene contradicts them.** This beat is
   shared by `v-take-name` and `v-take-quiet`. Line 2 ("He fucks you through it, slower, his hand hard over your mouth")
   and the thought ("*His name's in my mouth and his hand's over it.*") only fit the quiet route. On `BillyySide-2` his
   hands are on her thigh and waist. Fix: make line 2 neutral and true to the pose: "He fucks you through it, slower,
   one hand clamped on your thigh, the other locked round your waist." Gate the thought: `yard.name: 0` keeps the
   current one, and `yard.name: 1` gets e.g. "*He's still saying my name into my ear. I can't stop clenching.*"
2. **dice (MFF + MMF): the story is now "in the mead hall", but the cellar geography is left over.** These lines
   still put the scene below a staircase:
   - MFF `bench` (dice=2): "sits down on the bottom stair in the dark"
   - `together2`: "From the stairs comes a small strangled noise"
   - `turns2-c`: "From the dark at the foot of the stairs"
   - `debt` (MFF and MMF): "Upstairs someone drops a tray"

   Jorrvaskr's mead hall has the living-quarters stairs going *down* from it, and nothing much above it. Fix:
   - "sits down on the top step of the stairs to the quarters, in the dark"
   - "From the stairwell comes…"
   - "From the dark at the head of the stairs…"
   - "Down in the quarters someone drops a tray"

   Also add one line in `bench` or `table` that the hall has emptied (e.g. "Tilma's banked the fire and gone down.
   The hall's empty but for the four of you."). Otherwise sex on the furs of the open mead hall reads as unexplained.
3. **dice-mmf: three "I'm in control" thoughts stacked on one route.** On turns → another, the player thinks "…I'm the
   one who said when" (`turns3-c2`), then "*Every hole full, and I'm the one shaking. I said when.*" (`another2-c`, new),
   then "…every one of them on my terms…" (`another2-c3`). Cut the `another2-c` thought, or swap it for a sensory one
   ("*Torvar's beard is soaked. Athis hasn't moved an inch. I can feel him pulse.*").

## Should-fix (pattern, not gate)

4. **The "through it" template. 18 of the new middle lines use it, in all 5 stories.** Examples: "You fuck her through
   it", "She grinds down slow through it", "He holds you through it", "licks you through it", "keeps rocking back onto
   you through it". This is the split's filler formula, and it now repeats across stories as much as the old M15
   phrases did. It also weakens R4 п.7 ("every line in sex is an action, a dirty line or a sharp thought"). Vary at
   least half, using sensory detail or a voice line instead. For example:
   - caught `fin-yes-c`: "She grinds down through it, slow and deep" → "Her thighs shake against your ribs. She
     doesn't let you see it."
   - spar `win-come-c`: "She keeps rocking back onto you through it" → "njada: Don't you dare go soft in me."
   Cause: the split's rule asks for "2-3 lines", and the cheapest third line is the aftershock line. Next time add to
   the split rule: "the middle line is a reaction (sound, words, body), not 'X through it'".
5. **Player climaxes still at one heat line (2 lines in all, the second a quip or a thought).** These read as compressed
   (R4 п.6). Add one bodily line each:
   - spar `win-again2-c2` ("You come in her with her name between your teeth")
   - yard `won-again-2-c2`
   - caught `again2-c2`
   - farkas-mm `come-c2`
   - dice `turns3-c2`
   - spar-athis `loss-rival-come-c2` (Athis)
6. spar-mm `loss-rival-come` (the build-up): "He swings a knee back over you and grinds down." plus "Now. Come for me."
   That is just a transition and an order. Add one heat line, e.g. "His cock drags up yours, slick with his own spit,
   and your hips jerk off the grass."

## Minor

- farkas intro `door`: "Farkas's door is open" and "He's the size of a door" sit two lines apart. Change the thought to
  "the size of a wardrobe" or similar.
- dice `turns2-c` (dice=2): "Njada laughs into Ria's mouth" while she is sitting on Ria's face (`misf-3`). Make it "laughs
  down at Ria's face". This was already there before pt6.
- caught-ff `fin-yes-c2` inherits `Lcfingmiss-3` (Aela kneeling, rubbing). "grinding against your thigh" is a stretch.
  "rubbing herself with her free hand" fits better.

## Checked and fine

- **Caught at the water's edge (M and FF):** reads well and consistently: "kneel at the water's edge, the shallows lapping
  round your knees", "soaked to the knees", "slid down to the waterline… seeps under your back and into your hair",
  "Aela kneels in the shallows". The leftovers "On your knees, in the water" / "Kneel. In the water." and "Ice in my
  boots" still fit the shallows. The bank feet-on-chest and the heel-print callback are intact.
- **Farkas chain:** the `door` intro is in the living quarters → `then` to `osvg-cmp-farkas-bed` on ref `0794AB`.
  `slow` / `hard` undress Farkas now that `clasp` is a kissing scene. The MM version stays a version of the intro story.
- **spar bout cut:** "First round's over… a bruise coming up on your ribs" reads naturally, and the past-tense wrist grip
  keeps the tension.
- **Routing:** every split chain ends where the old beat did (choices on the last split, conditional `next` kept on
  `caught-come-c` and `v-take-come-c`). No repeats across splits beyond deliberate call-and-response and the
  intentional "tired by the third pass" callback.
