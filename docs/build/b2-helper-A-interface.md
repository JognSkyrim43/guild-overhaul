# College Batch 2 · Helper

## Book a guest

Use command **300** in the invitation story's ending. Write the flags together in the ending's `sets` or the quest start's `onEnd.flags`.

```json
{
  "osvg.do": 300,
  "osvg.arg.index": 3,
  "osvg.arg.index2": 8,
  "osvg.arg.marker": 7,
  "osvg.arg.window": 1,
  "osvg.arg.story.0": 7762799,
  "osvg.arg.story.1": 6499687,
  "osvg.arg.story.2": 2976879,
  "osvg.arg.story.3": 7102819,
  "osvg.arg.story.4": 49,
  "osvg.arg.journal": 143785994
}
```

- Use `osvg.arg.index` for the first guest and `osvg.arg.index2` / `osvg.arg.index3` for up to two more. Omit unused slots. Duplicate guests fail the booking.
- `osvg.arg.window` is `1` for 06:00–20:00, `2` for 20:00–06:00 and `-1` to cancel the current Batch 2 booking. The helper holds one party at a time. It schedules the next window if less than one game hour remains. A guest already within 500 units waits there. After one game hour the helper moves the remaining available guests to the marker.
- Supply the exact expected story ID, preferably the main story ID so its variants can also claim the party. The example encodes `osvg-col-cal1`. Only that story can claim this booking. A claimed booking survives short gaps between threads and releases at that version's `OSV_ScriptEnd`. Unclaimed bookings expire at the end of their window. Loading a save keeps the booking and rechecks the guests and readiness on the next update.
- Gate the booked story on `osvg.at.<marker> = 1` and its own plot and cast requirements. This flag means the player and every booked guest are at the rendezvous and the window is open. It clears when the story claims the party. During `MG05 >= 20` and `MG08 < 200`, only marker 3 or 6 can be booked. The helper rechecks active quest stages every 30 seconds and just before it holds or moves a guest.
- If the invitation has a journal objective, supply `osvg.arg.journal` as `localQuestFormId * 65536 + objectiveIndex`. The example uses quest `OSVGuildCollege.esp|000892` and objective 10. Use the authored quest's own `onEnd.stage` for journal progression. The helper shows the supplied objective when it accepts the booking and hides it on refusal or a dropped booking. Let the invitation be offered again when `osvg.book.fail = 1`. A new accepted booking clears that flag, and a repeated invitation for the same party, marker and window retains the live booking.
- A pure dialogue invitation, with no story ending, can instead use stage `300` on `GuildOverhaul.esp|000829`. Set `GO_ArgIndex` (`GuildOverhaul.esp|000817`) and `GO_ArgMarker` (`GuildOverhaul.esp|000818`) in `onEnd.globals`. Put the extra guests, window, story and journal flags in `onEnd.flags`. The stage snapshots its arguments when it is queued. Send each command through one path.
- The existing J'zargo Midden invitation uses command 300, index 2 and marker 3 with the window flag omitted. It keeps 20:00–22:00 and `GO_CollegeAtMidden` (`GuildOverhaul.esp|000833`). Refusal resets the dare flags and sets `osvg.book.fail`. Marker `-1` with the guest index cancels a legacy booking.

OStim VN flags hold integers. To generate the numbered story flags, pack three ASCII bytes per flag, low byte first, in order from 0. This Node.js example prints the flag object to merge into the invitation.

```js
const id = Buffer.from("osvg-col-cal1", "ascii");
const flags = {};
for (let i = 0; i < id.length; i += 3) {
  flags[`osvg.arg.story.${i / 3}`] = id.readUIntLE(i, Math.min(3, id.length - i));
}
console.log(JSON.stringify(flags, null, 2));
```

| GO_Refs index | Guest | Placed ref in Skyrim.esm |
|---|---|---|
| 2 | J'zargo | 01C1A3 |
| 3 | Faralda | 01C1A5 |
| 4 | Colette | 01C1A8 |
| 5 | Mirabelle | 01C1B9 |
| 6 | Brelyna | 01C1A4 |
| 7 | Nirya | 01C1A9 |
| 8 | Onmund | 01C1A2 |
| 9 | Sergius | 01C23F |
| 10 | Arniel | 01C1AB |

| GO_Markers index | Rendezvous | Local ID in GuildOverhaul.esp |
|---|---|---|
| 3 | Existing Midden marker | 000831 |
| 4 | Courtyard statue | 000834 |
| 5 | Eye circle, Hall of the Elements | 000835 |
| 6 | Arch-Mage's Quarters | 000836 |
| 7 | Hall of Countenance table | 000837 |
| 8 | Hall of Countenance bench | 000838 |
| 9 | Hall of Attainment chair | 000839 |
| 10 | Arcanaeum table | 00083A |
| 11 | West spectator spot, Arcanaeum | 00083B |
| 12 | East spectator spot, Arcanaeum | 00083C |

Use those local IDs for quest objective targets. The wait quest is `GuildOverhaul.esp|00083D` and is owned by the helper.

## Grade an exam

Each completed exam ending sends `osvg.do: 120`, `osvg.arg.school: N`, and `osvg.arg.grade: 1|2|3`. Schools 1–6 are `destruction`, `restoration`, `conjuration`, `alteration`, `illusion`, `enchanting`. Grades are fail, pass and excellent. Use 1 on a completed “dismissed” ending. Command 120 consumes and clears the school and grade flags. Omit the grade to use this ending's race result. If it has a tracked exam school, the command can also infer that school. A command without a school or usable result is skipped. The helper takes `osvg.exam.grade` and `osvg.exam.cap` after the ending flags are applied, then clears them. These overrides apply to the race result. An explicit `osvg.arg.grade` takes precedence. The Destruction I, Restoration and first retake story edits belong to R5. Use this command on every grading ending when migrating them.

- Read `osvg.col.exams` for graded attempts, `osvg.col.fails` for failed attempts, `osvg.col.debt.<school>` for an open debt (1/0), where the suffix is one of `destruction`, `restoration`, `illusion`, `alteration`, `conjuration`, or `enchanting` (for example, `osvg.col.debt.destruction`), `osvg.col.debts` for the number open and `osvg.col.debt.first` for the first open school in numeric order (0 means none). Set the grade command's school from that debt by choosing the matching branch. A pass or excellent clears the debt for that school. A repeat fail increases the failure total and keeps one open debt. Leave all debt writes to command 120 so the per-school flag and both debt totals update together.
- `osvg.col.grade.<school>` remains the last grade with its legacy encoding of 0/1/2. `GO_ColExamNights` (`GuildOverhaul.esp|000807`) remains the underlying exam total. The first load with an empty exam total also recovers known legacy outcomes.
- `osvg.do2` and `osvg.do3` run after `osvg.do`, sharing the ending's argument values. Commands which need different values for the same argument require separate mailbox writes/endings.

## Dawn and wake

The helper advances at 06:00 or actual sleep end, once per crossed dawn in Winterhold town or the College. Keep the following as helper-owned counters and transitions.

| Flag | Dawn rule |
|---|---|
| `osvg.col.alt.wait` | Counts after `osvg.col.alt.n = 2` and sets `osvg.col.alt.skipped = 1` at 3 days |
| `osvg.col.alt.coldays` | Counts from two graded exams while both `osvg.col.alt.colstay` and `osvg.col.alt.colgone` are 0. At 5 days it sets `osvg.col.alt.letter = 1` and queues mail 8. At 8 days it sets `osvg.col.alt.colgone = 1`. The College story pack owns journal stages 10 and 30 for those outcomes. |
| `osvg.col.retake.dawns` | Counts up to 4 while `osvg.col.retake.pending = 1` |
| `osvg.col.colette.visited` | Changes from 1 to 2 at the next counted dawn, preserving the existing Colette gate |
| `osvg.col.led.cooldown` | Set to 3 when the cooldown starts. Counts down to 0. |

The integrator removes the existing `retake-dawn` and `colette-dawn` starts from the College pack so the flags have one owner. Add one event start with `"on": "wake", "pick": "first"`. Its `stories` array uses this order. Include IDs as their stories land. After consequence mail 1–19, add hint letters 20–29, the Eye dream, the Resonance closure and the Last Retake in that order.

```json
[
  "osvg-col-mail-1", "osvg-col-mail-2", "osvg-col-mail-3",
  "osvg-col-mail-4", "osvg-col-mail-5", "osvg-col-mail-6",
  "osvg-col-mail-7", "osvg-col-mail-8", "osvg-col-mail-9",
  "osvg-col-mail-10", "osvg-col-mail-11", "osvg-col-mail-12",
  "osvg-col-mail-13", "osvg-col-mail-14", "osvg-col-mail-15",
  "osvg-col-mail-16", "osvg-col-mail-17", "osvg-col-mail-18",
  "osvg-col-mail-19"
]
```

Mail N requires `osvg.mail.N = 1` and clears it on completion. Command 600 uses `osvg.arg.index` for N and `osvg.arg.days` for the delay. College mail becomes eligible at actual wake. The dream requires `osvg.col.res.dream = 1`. The Resonance closer owns its own progression flags. Writers supply `wakeList` and `dawnCounters` declarations in their `quests.<wp>.json`.

## Temporary story effects

Put the effect in the beat ID. Use `fx_strike` for a lightning flash, thunder and camera shake, `fx_eye` for the Eye pulse and `fx_heat` for a warm flash. The `GO_Fx` ModEvent carries the beat ID after the helper handles it. Match the exact active version ID when listening for story end.

**Invisibility.** Use `fx_invis_on` to hide the first NPC in the story thread, including from AI detection. Use `fx_invis_off` to show them again. Put `fx_invis_on` on the first beat to start with the effect. The beat can set `osvg.fx.invis.actor` to `-2` for the first NPC, `-3` for the second or a positive `GO_Refs` index for an actor in the current thread. Supply the same target on the off beat. For the Drevis double story, put the original Drevis first in the non-player cast and target `-2`. The legacy 350/360 commands still use `osvg.arg.actor = -2` for the last summon, `-1` for the last partner and `0` for the player.

**Weather.** Put `fx_weather_1` on the first Storm beat for `SkyrimStormSnow` (`Skyrim.esm|0C8221`). Use `fx_weather_2` for `SkyrimOvercastSnow` (`Skyrim.esm|04D7FB`). Both are in `GO_Weathers` (`GuildOverhaul.esp|000851`). Use the beat for Storm so the wait outside the courtyard is unaffected by the override.

To start the override when an invitation ends, send mailbox command `700` with `osvg.arg.weather` and `osvg.arg.weather.story.0`, `.1`, and so on. Encode the expected story ID in the same way as the booking ID, with the `osvg.arg.weather.story.` prefix. The expected main story can claim it through any version. An unused invitation override expires after one game day. The helper sets `osvg.weather.fail = 1` if it cannot acquire the override. Integrations holding their own weather can publish `osvg.weather.external = 1` for the duration of their override. Skyrim Papyrus exposes no getter for overrides from mods that do not publish a lock.

**Body.** Use `fx_body_1` for full and `fx_body_2` for soft. The target defaults to the first NPC. Set `osvg.fx.body.actor` on the beat for a different NPC, using the same indices as invisibility. Use `fx_body_player` for the player and set `osvg.fx.body.preset = 2` on that beat for the soft preset. The default is 1 (full). These effect arguments are consumed once. The helper publishes `osvg.body.fail = 1` when an effect cannot be applied.

Use `fx_body_check` on a beat before the player-morph choice, then gate that choice on `osvg.body.player.ok = 1`. For the soft preset, set `osvg.fx.body.preset = 2` on the check beat as well. Readiness requires an OBody assignment the helper can restore and an eligible alternative for that shape. The helper also checks it on load. The configurable Papyrus string properties `BodyFullPreset` and `BodySoftPreset` default to the installed `3BA DQW hourglass` and `OWBody - Natural`. The helper checks each actor's runtime preset list. If the preferred name is unavailable or already assigned, it searches for `hourglass` or `full`, and `natural` or `soft`, respectively. If there is no safe original or alternative, the actor keeps their preset and the story can continue.

Cleanup runs for natural end, cancellation and save load. It removes owned visual and invisibility effects, releases owned weather and restores each changed actor to the OBody preset they had before the first change.

## Rewards, items and summons

| Mailbox command | Outcome |
|---|---|
| 520 | Storm Mark, a daily power that charges the next shock spell for 50% extra magnitude |
| 530 | Incorrigible, a perk that awards 10% of the usual passing training in the failed school on later command 120 failures |
| 540 | Contract Summon, a daily power that summons a Dremora ally for 60 seconds |
| 550 | Resonance, +20% Magicka regeneration for 24 game hours, renewed on later completed Guild Overhaul stories. The helper owns `osvg.col.reward.resonance`. |

Command 110 uses `osvg.arg.index`. The College items are 1 College Tuning Fork, 2 Charged College Soul Gem, 3 Enthir’s Crib Sheet, 4 J’zargo’s Crib Sheet, 5 Tail Mark and 6 Voice Mark. The two marks are hidden abilities. Keep story and quest progression flags in the pack.

Command 330 uses `osvg.arg.index` 1 for the female Dremora, 2 for the male Dremora, and 4 for the friendly Flame Atronach. Supply `osvg.arg.marker` explicitly when a placed marker is needed. Command 340 dismisses the temporary actor. The atronach is cleaned up after it leaves its OStim thread, leaves the player's cell or has waited an unused game hour. The Dremora's availability flag `osvg.col.conj.summoned` drops to 0 on dismissal, death, disappearance or when the player leaves the spawn cell after the thread. `osvg.col.conj.index` keeps the last successful Dremora index so Phinis's evening re-summon can send the same 330 command. For pre-B2 saves with no recorded index, use the original contract branch's configured index. Only offer the retry at journal stages 10 or 20 with `osvg.col.conj.summoned = 0`. The helper sets the flag on successful placement.

## Legacy exams and discovery

On the first load with `osvg.col.exams = 0`, the helper takes the greater of `GO_ColExamNights` and the identifiable legacy attempts in Destruction, Restoration and Conjuration. It reconstructs known open debts and the minimum known failure count from per-school retakes and the old pending-retake flags. Unattributed attempts in the old global still count toward the total.

Give hint letters 20–29 their own `requires` with `osvg.col.hint.<N> = 0` alongside the plan's quest and story gates. Their endings set `osvg.col.hint.<N> = 1` and advance the correct journal objective. Place them in the ordered Winterhold wake start with `pick: "first"`. Command 400 leaves `osvg.rand` available for the next start. Commands 120 and 500 support school 6 (Enchanting); the latter grants a perk point.
