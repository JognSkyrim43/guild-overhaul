# College Batch 2 · Helper A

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
- `osvg.col.grade.<school>` remains the last grade with its legacy encoding of 0/1/2. `GO_ColExamNights` (`GuildOverhaul.esp|000807`) remains the underlying exam total. Fail and debt counts cover outcomes processed by this helper build.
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

The integrator removes the existing `retake-dawn` and `colette-dawn` starts from the College pack so the flags have one owner. Add one event start with `"on": "wake", "pick": "first"`. Its `stories` array uses this order. Include IDs as their stories land and add the Resonance closure's final ID at the end.

```json
[
  "osvg-col-mail-1", "osvg-col-mail-2", "osvg-col-mail-3",
  "osvg-col-mail-4", "osvg-col-mail-5", "osvg-col-mail-6",
  "osvg-col-mail-7", "osvg-col-mail-8", "osvg-col-mail-9",
  "osvg-col-mail-10", "osvg-col-mail-11", "osvg-col-mail-12",
  "osvg-col-mail-13", "osvg-col-mail-14", "osvg-col-mail-15",
  "osvg-col-mail-16", "osvg-col-mail-17", "osvg-col-mail-18",
  "osvg-col-mail-19", "osvg-col-res-dream"
]
```

Mail N requires `osvg.mail.N = 1` and clears it on completion. Command 600 uses `osvg.arg.index` for N and `osvg.arg.days` for the delay. College mail becomes eligible at actual wake. The dream requires `osvg.col.res.dream = 1`. The Resonance closer owns its own progression flags. Writers supply `wakeList` and `dawnCounters` declarations in their `quests.<wp>.json`.
