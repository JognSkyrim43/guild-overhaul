# Conjuration ticket 1 (dremora contract): critique 2

Critic: Opus, 2026-12-05. I re-read all 10 stories in `osvg-col-conjuration.json` (exported as text from disk), the
`conjuration` quest and its starts in `quests.json`, and the builder's "Conjuration revision 2" in
`design/build/practicals-report.md`. I judged them against R4 §6–7, the user's amendments 1–7 and R5.

## Score: 4.2 / 5. REVISE (small: two line-level must-fixes, then a verification pass)

All eight round-1 must-fixes are really fixed, and the contract holds on every route I walked. Two new continuity bugs
of the same kind as M1 remain on the lead routes: Phinis's notes and the player's last line describe things that did not
happen on some branches. Both are fixed with conditional lines. Heat and voice are unchanged, so still the best in the
College slice. Every path plays to its end.

---

## Tool run: every route plays, no crash

**The ostimvn MCP (port 8850) could not walk these stories.** That endpoint is answered by the open Studio tab in Brave,
and its in-memory copy of `guild-college` is stale:
- `list_packs` shows only `conj-contract` and `-mm`;
- `list_quests` has no `conjuration` quest and no Phinis;
- `export_text` / `would_play` on `osvg-col-conj-she-lead` fail with "no story".

**Risk:** a *write* through the ostimvn MCP right now would save that stale pack over the builder's work on disk.
Reload the tab with F5 (it has no unsaved changes) before anyone writes through it.

**What I used instead.** I walked the routes with a fresh `node tools/studio-mcp/server.js` (osv-studio) against the files
on disk, in `out/public` @ d7a3ca5 "Support conditions inside stories", which is the same shared tool code.
`preview_quest` with the main quest at 200, at 21:00 in 01EB74, indoors: **8 routes, all `ended: true`**. There was no
`requirementsPass` crash, and the conditional lines and the conditional `next` resolve correctly.

| route | player | contract | part 1 | part 2 | stage / flags |
|---|---|---|---|---|---|
| A | M | dawn, obey, leave | she-lead: strip → pace → after → notes (870 words) | none | 30, do 120, school 3 |
| B | M | dawn, silent, touch | she-taken: kneel → command → after (778) | none | 30 |
| C | M | harm, silent, leave | she-taken: carry → again → **hook** (909) | she-overtime-word: dare → look → more (1016) | 20, then 30 |
| D | M | harm, obey, touch | she-lead: over → again → **hook** (877) | she-overtime: watch → bite (847) | 20, then 30 |
| E | F | dawn, obey, touch | he-lead: tease → hard → after (750) | none | 30 |
| F | F | dawn, silent, leave | he-taken: ask → offer → again (785) | none | 30 |
| G | F | harm, silent, touch | he-taken: stare → command → **hook** (596) | he-overtime: dare → beg → more (753) | 20, then 30 |
| H | F | harm, obey, leave | he-lead: beg → pace → **hook** (708) | he-overtime-word: anal → word (718) | 20, then 30 |

Shape (B1–B3, amendments 1, 2 and 4):
- 3 menus per story, with 2–3 options each.
- 9–13 beats per playthrough.
- 600–1000 words per part.
- The player has 25–39% of the lines.
- The narrator has 35–42% of the lines, except in the mute routes, where it is 57–66%. This is still accepted, because
  the mute is the kink and the lip-read lines were added.

## Round-1 must-fixes: status

| MF | Status | Evidence |
|---|---|---|
| M1 bite vs harm | **Fixed** | Route D: "bares her teeth… stops a hair from the skin" / "such a bitable little wrist". Route H: the he-lead thumb version. Notes follow the same flag. |
| M2 double ending | **Fixed** | In C, D, G and H, part 1 ends at `hook`: no dress, no report, "Try to dismiss me" or the lip-read *Dawn?*. The `finish`/`peak` choices and `again2`'s conditional `next` route there. The overtime is the only ending. |
| M3 word must work | **Fixed** | C and H open with "Your word has to mean it." / "(…my mouth doesn't mean it.)", and the later "Leave him" works. |
| M4 obey/silent law | **Fixed (minimal)** | Planted on page 2: "Will and voice bind the act…". The overtime `refuse` has an obey=1 line ("Be precise. You never were.") and obey=0 lines ("Ah. My mouth. Did you miss it?"). The recommended malicious-obedience fork was not built. It is acceptable, see S5 below. |
| M5 quill | **Fixed** | C ends with "half a quill in each hand… I'll grade you from memory." |
| M6 counting | **Fixed** | `pace`/`pace2` is now "Make her/him wait", 2 beats, ends in "Please", grade 2. |
| M7 repeats | **Fixed** | "had my use of you" appears once per route. `taken.again2` has its own exit ("a book she'd finished"), and `more2` has "jerks dry in her fist". |
| M8 grade on coda | **Fixed** | Overtime: beg 1 / bite 2, and word 2 / look 1. The coda is grade-neutral. |

Should-fixes done: S1 (endings differ; he-overtime has no Phinis; the "not telling him" lines are cut), S3, S4, S5.1,
S7, S9 (mostly), S10, S11, S12, S13. Not done: S2 (partly), S6 and S5.2. See below.

---

## Remaining must-fixes

### N1. he-lead: "you said please" and "reduced to pleading" are false on most branches
In the dawn-signed route E (tease → hard), he never says please. Even so, the `after` beat has the player say
"Tell them the truth. That you said please." and has him "doesn't deny it". `notes` then has Phinis write "Subject
reduced to pleading". He only says please after `beg` (start 1) or `pace`.

**Fix:**
- Set `osvg.col.conj.begged` 1 on `beg` and on `pace2`.
- Condition the two lines on `begged == 1`.
- Add alternatives for `begged == 0`:
  - `after`, player: "Tell them the truth. A student folded you in half and you came when she told you to."
  - `notes`, Phinis: "Summoner led throughout. Subject finished on command. Bite on the summoner's thumb: noted." Keep
    the harm variant as it is.

### N2. "Summoner led throughout" after "Let her/him take over" (both lead stories)
On the `over` branch, the dremora rides or pins the player and the player says "…Thank you" / "Harder". Phinis then
writes "Summoner led throughout." she-lead already sets `osvg.col.conj.over`. he-lead's `lay` choices don't set it, so
add `over` 0/1 there as well.

**Fix:** condition the notes line on `over == 0`. For `over == 1`, use:
- Phinis: "Summoner led, then handed the lead over and said thank you for it. Underline 'thank you'."
- he-lead version: Phinis: "Summoner led, then lay back and gave orders from underneath. Novel."

In he-lead, the N1 and N2 variants are combinations of two flags (begged × over), so write 3 lines and check each in a walk.

## Should-fix (not blocking)

- **S1. he-lead is still partly a clone of she-lead (R5 B15).**
  - These lines are word-for-word the same in both stories: "Fine. Show me, then. Since you know better.", "Better.
    Lie there. Look pretty. Leave the work to someone who's done it before.", "(I signed 'obeys'. He's obeying. He's
    just obeying the one order…)", "Not yet. You don't come until I say… Obey that.", "Ask nicely.", "Louder, so Phinis
    can spell it.", "nothing bored left in it", "…Oh.", "Done? The circle is still warm."
  - `over` and `pace` are the worst.
  - One player never sees both stories, so this is not blocking. Still, rewrite `over`/`over2` and the `pace` lines in
    his own voice: a male dremora on top of a girl who invited it, smug about the invitation.
- **S2. he-taken `strip`: "He has all hour and he knows it."** The term is dawn or nothing. Change it to "all night".
- **S3. she-taken `carry2` on harm=1 (route C):** "Hard enough that you'll find the marks in the morning" brushes
  against "does no harm". On harm=1, condition it to "…and stops, the clause humming, before it can leave a mark."
- **S4. he-overtime `bite`:** "He pats your flank afterwards" has no "after"; nothing finished in that beat. Use "He pats
  your flank like you're a horse that took a fence, and keeps going."
- **S5. M4, the better version, is still worth doing.** On obey=1 the overtime gives one line and then plays exactly as
  for obey=0, so the designed "worst" night (dawn **and** obey unsigned) is no different from "dawn only". One fork in
  `refuse2` for obey=1 would fix it: "Give me an order, scrap. I'll obey it until dawn, exactly as worded." A balance
  item, not a bug.
- **S6. Furniture is still 0/10 (R5 B12).** Phinis's desk is the natural spot: bend the player over it in the overtime
  and make him lift his notebook out of the way. At the mod level this is better done as one College-wide pass than here.
- **S7. Journal and quest text.** Stage 20 says the dremora "says the night is still young", but on the mute routes it
  only mouths *Dawn?*. Use "makes it plain" instead. Stage 30 says "Phinis has filed his notes… every line of them",
  which is false after the snapped quill. Use "Phinis has filed his verdict on my Conjuration practical."
- **S8. Small nits.**
  - Overtime `more`: "You promised me the whole night." She never promised it; she claimed it. Use "You said the night
    was yours."
  - she-overtime: `float` says "Dawn's still an hour off", then "Stay down" jumps straight to "Grey light at the
    window". Add "An hour later," to `after` on that path, or leave it.
  - On obey=0, the `refuse` lines "Ah. My mouth…" and "And you never asked me to obey…" play back to back with no
    player line between them. Drop the leading "And".

## Still great (keep)

- **The contract as a choice system, and the no-dawn twist.** The `hook` beat ("smiles like someone who has read the
  contract to the end", the lip-read *Dawn?*) turns the trap into a cliffhanger. It is better than a second afterglow.
- **M3's fix is hotter than the bug was.** "Your word has to mean it." / "(…my mouth doesn't mean it.)", and then the word
  works later, when you do mean it.
- **"Make her wait".** "A daedra is shaking because I won't fuck her." "Louder, so Phinis can spell it." This is a real
  player-led beat, and the one that earns the grade.
- **The lip-read dirty talk in the mute routes:** *Tight.* *Mine.* / *Beg.* / *Wet.* It answers B7 without breaking the
  clause.
- **The snapped-quill ending:** "I'll grade you from memory. That has never once gone well for a student."
- **The he-overtime close:** "Curiosity. Now the room has a door again, and I find I'm in no hurry to use it. Don't tell
  your mage."
