# Review: College B2 helper part A (commit 218b560)

Scope: `src/papyrus/GO_HelperScript.psc`, `src/papyrus/GO_PlayerAliasScript.psc`, `plugin/records.json` (and the
built `GuildOverhaul.esp`). Checked against `design/COLLEGE-B2-PLAN.md` §3 (H1–H6, H9), `build/b2-helper-A-interface.md`
and R6 13–17. The live load order was read through houseCARL. Line numbers are for the file at 218b560.

## Verified OK (no action)

- FormIDs in the built esp match the interface: markers `000834`–`00083C`, wait quest `00083D`, `GO_Refs` order
  (Aela, J'zargo, then Faralda … Arniel) and the `GO_Markers` order. The hardcoded ref IDs in `CollegeGuestAvailable`
  (1320) are the right placed refs (`JzargoRef 01C1A3` … `ArnielGaneRef 01C1AB`, `MirabelleErvineRef 01C1B9`).
- MG01–MG08 really are `01F251`–`01F258`. `WinterholdLocation` is `018A51`, and the College locations are its children.
  `winterhold.IsChild(here)` has the right direction ("is the other location a child of this one"). `GameDaysPassed` is
  `0x39`.
- `GO_CollegeBookingWait`: alias IDs 0/1/2 match `GetAlias(i)`. The aliases are Optional + AllowReserved with
  `DefaultStayAtCurrentLocationSkipFallout`, priority 81, and the quest is not start-enabled. The helper calls
  `ForceRefTo` only after `Start()` (R6 17).
- The new cell overrides (`000D74`, Hall of Elements/Countenance/Attainment, Arcanaeum, Arch-Mage's Quarters) carry
  the previous winner's cell header unchanged. Only child refs differ, so they revert no lighting or navcut data.
- Queue snapshot: `DrainCommands` swaps queue, args and options before its first native call, so each command runs
  exactly once even when two drains overlap (R6 13). Arguments are captured when a command is queued.
- Dawn: `lastDawn` is updated before any latent call and the tick counts by the difference in days. A sleep, a wait,
  the 06:00 timer and a load can't count the same dawn twice. A skip of several days adds N, as the spec asks.
  `OnSleepStop` and `OnUpdateGameTime` arriving in either order count once.
- The Aela torch hold (498a408) and the Drevis double paths are unchanged apart from where their arguments come from.
- Tolfdir, Urag, Ancano and Savos are not in `GO_Refs` or the allow list. No vanilla quest is edited.

## Findings

### 1. HIGH: a game load cancels every booking, including the existing Midden visit (regression)
`OnGameLoad` 192–202. On every load, `CloseBooking()` runs and `middenReturnRequested = true` is set. Neither sets
`osvg.book.fail`. Scenario: the player accepts J'zargo's Midden invite (or a B2 invite), saves, and later reloads,
dies or quits and continues. The guest goes home, `osvg.at.N`/`GO_CollegeAtMidden` never become 1, and the journal
still points to the marker. The player can't recover. Before 218b560 a load left the Midden visit alone.
R6 15 covers temporary *items/effects*. A booking lasts hours and is already persistent (quest aliases and anchors are
saved).
**Fix:** keep bookings across a load. Re-run `CollegeGuestAvailable` on the next update (it already releases an
unavailable guest) and clear only `osvg.at.*` until the update recomputes it. If you do want a cancel on load, call
`ReportBookingFailure()` so the invitation can be offered again.

### 2. HIGH: the vanilla-alias guard refuses almost every guest for the whole College questline, and the legacy Midden invite fails silently (regression)
`CollegeGuestAvailable` 1331–1337 (`requireStarted = false` for MG01–MG08) and `ScheduleMiddenVisit` 1208–1211.
In this load order:
- MG01 is **StartGameEnabled** (CoW Quest Expansion override). It has UniqueActor aliases for Mirabelle, Nirya,
  Onmund, Brelyna, J'zargo and Faralda, so those six can't be booked until MG01 completes.
- MG02 aliases J'zargo, Onmund, Brelyna and Arniel. MG03 aliases J'zargo, Nirya, Faralda and Mirabelle. MG05
  aliases Mirabelle, Faralda, Arniel, Sergius and Nirya. MG06 aliases Mirabelle and Sergius. MG07 aliases Faralda,
  Arniel and Mirabelle. MG08 has forced Faralda, Sergius and Arniel refs.
Reference aliases stay filled for as long as the quest runs, not only during the stages that use the NPC. So from
joining until MG08 completes, almost every guest is refused at every stage except Colette. That window is the plan's
"Рано (MG01=200 → MG02)" window and most of Batch 2. The existing `f-jzargo` Midden invite (stage 300, index 2,
marker 3) now hits this guard during MG02/MG03. That story doesn't read `osvg.book.fail`, and only Mirabelle gets a
notification, so J'zargo just never comes.
**Fix:** replace the blanket "any alias of a running MG quest" rule with a table of (quest, NPC, stage range) entries
for when vanilla actually moves or uses the NPC, for example MG02 stages before Saarthal is cleared, or MG08 ≥ 10 for
Faralda/Sergius/Arniel. A cheaper option is to keep the alias test but require `GetStage()` inside a per-quest active
range. Also show a generic "<Name> is busy" notification for every refused guest, and give the legacy Midden invite a
`book.fail` branch.

### 3. HIGH: an explicit 120 without a grade uses a stale grade, and the race-result fallback no longer works
`ReadMailbox` 858 (`MailArg("osvg.arg.grade", GO_ArgGrade)`), `Enqueue` 782–784 and `CaptureEndingCommands` 841–844.
`SaveMailArg` writes every explicit grade into `GO_ArgGrade` and returns that global when the flag is 0. After the
first B2 ending that sends `osvg.arg.grade: 3`, the global stays at 3. Scenario: a later ending sends
`osvg.do: 120` + school with no grade (the conjuration start's onEnd does this, with the grade set by a choice. A
path or retake that misses the choice, or any R5 migration that forgets the grade, gets the same result). That exam
gets the old grade instead of the race result. `Enqueue` falls back to `GO_RaceResult` only when the value is outside
1–3, which no longer happens. `ReadMailbox` also returns `explicitGrade = true`, so the story's own race grade
(`endingExamResult`, with `osvg.exam.grade`/`cap` applied) is dropped as well. The same stale fallback applies to
`osvg.arg.school` (857), which can grade the wrong school.
**Fix:** for `CMD_GRADE`, read the grade and school from the raw flags (`TakeFlag`) and never fall back to the
globals. If the grade is 0, use this ending's `endingExamResult`, then `GO_RaceResult` only when this story ran a race,
and otherwise reject the command (log it, do not grade). Count `explicitGrade` only when a grade flag was actually
present.

### 4. MEDIUM: the mailbox consumes argument flags that a stage command queued by the same ending needs
`ReadMailbox` 861–863 and 872–874. Each `osvg.do*` read takes `osvg.arg.index2/index3/window` and
`osvg.arg.actor/alpha/fx`, whatever the commands are. Stage commands from `onEnd.quests` (`GuildOverhaul.esp|000829`)
fire later than the mailbox: the DLL's `SetTheirStageSoon` waits until everyone is out of OStim, then 1 s more,
and the mailbox reads 0.5 s after `OSV_ScriptEnd`. Scenario: an ending has `osvg.do: 120` plus stage 300 with
`osvg.arg.window: 1, osvg.arg.index2: 8`. The mailbox takes the window and second guest, and stage 300 then gets
window 0. Marker 4–12 then refuses the booking, and marker 3 becomes a one-guest legacy Midden visit. Stage 350
likewise loses actor/alpha/fx; before this commit those were read when the command ran. A leftover window flag (a
story that set it but had no `osvg.do`) does the reverse: it turns the next Aela stage 300 (marker 1/2) into a failed
`ScheduleBooking`.
**Fix:** in `ReadMailbox`, take the 300 extras only if one of first/second/third is 300, and take invisibility args
only for 350/360. In `QueueCommand`, ignore the window flag for markers 1–2 (Aela).

### 5. MEDIUM: guard list misses the CoW Quest Expansion quests that are installed
1338–1349. `Cow_Breathing`, `Cow_enchantment`, `COW_CentralQuest`, `Cow_restoration` and `Cow_Destruction`
(College Of Winterhold - Quest Expansion.esp) have UniqueActor aliases for the bookable teachers. The helper doesn't
check them, so it can move Faralda or Colette in the middle of one of those quests. This breaks the rule "never move
an NPC a running quest needs". `SexLabAmorousAdventures{Mirabelle,Brelyna}` also aliases guests, which is less
critical.
**Fix:** add these quests through `Quest.GetQuest` with `requireStarted = true`. A missing mod makes `GetQuest`
return None, so the check is harmless without it.

### 6. MEDIUM: spectator claim and the 10-second fallback can close a booking mid-story, or let the wrong story close it
`ClaimBooking` 1453–1456 and `UpdateBooking` 1504–1514. (a) Any beat from any `osvg-col-*` story near the marker
while `osvg.at.N == 1` claims the booking, even an unrelated College story. Its end then releases the guests before
the booked scene plays. (b) After a claim, if the player is out of OStim for 10 s real time, the booking closes:
for example a dialogue-only opening beat, a spectator story where the player only watches, or a gap between two
OStim threads. The guests are then `MoveTo`'d back to their anchors while the story is still running.
**Fix:** claim only when a booked guest is in the player's thread, or when the story id is the one passed with the
booking (add an `osvg.arg.story` or a story-id prefix). Start the fallback only after `OSV_ScriptEnd` failed to
arrive, e.g. with the player out of OStim and no OSV beat for N seconds, not after any 10 s outside OStim.

### 7. MEDIUM: `debt.<school>` key format conflicts with the plan
`CommitExam` 632/644 and `RepublishExamTotals` 681 use `osvg.col.debt.destruction` etc. The plan's card (line 249:
`osvg.col.debt.1: 0`) and the WP table use numeric keys, and the interface says `osvg.col.debt.<school>` after listing
schools as numbers. A writer who follows the plan writes or reads `osvg.col.debt.1`, which the helper never sees. A
story that clears a debt flag directly (plan line 249) also leaves `osvg.col.debts`/`debt.first` stale until the next
grade or load.
**Fix:** settle one key in the interface (name or number, with an example). Stories must not write `debt.*`
themselves; only command 120 changes it. If they must, recompute the totals in `RepublishExamTotals` from a mailbox
command.

### 8. LOW-MEDIUM: `CollegeGuestAvailable` is expensive and runs every 2 s per guest
`UpdateBooking` 1486 and `UpdateMiddenVisit` 1237. Each call walks every alias of MG01–MG08 (MG05 has 43) plus about
22 `GetQuest` lookups, so a few hundred native calls per guest. This runs every 2 s from the moment of booking,
possibly a game day ahead, and every 0.5 s while the race is sampling in the same `OnUpdate`. That delays race
sampling and command drains.
**Fix:** cache the result per guest for a game minute, or check only at hold time, at window start and on quest stage
changes.

### 9. LOW: `osvg.exam.grade` / `osvg.exam.cap` are taken at `OSV_ScriptEnd`, before `onEnd.flags` are applied
293–294. The DLL applies `onEnd.flags` after sending the event. A start that sets these flags in `onEnd` (not in the
story's `sets`) misses this story, and the leftover flag forces or caps the next story's race grade. Nothing in the
packs uses this today. **Fix:** read them in `CaptureEndingCommands` (the finished ≥ 1 path), or document that they
go in `sets` only.

### 10. LOW: `draining` has two meanings
`OnUpdate` 571/591 sets and clears `draining` around the Midden/booking/Drevis block. A second `OnUpdate` that passed
the top check before the first set it can then clear the flag while a `DrainCommands` or `StartDrevisDoubleStory` on
another thread still relies on it. Commands still run exactly once, thanks to the swap, but two drains can interleave
(two bookings, two summons). **Fix:** use a separate `updateBusy` flag for the OnUpdate world block and leave
`draining` to `DrainCommands`.

### 11. LOW: a re-invite while a party is booked sets `osvg.book.fail = 1` although the booking is still live
`ScheduleBooking` 1366. If the player asks the same NPC again, the gate shows the refusal while the guest is still
coming. **Fix:** when the marker, window and guests are the same as the live booking, return success without changing
anything.

## Not verified (needs a playtest)
- Marker placements (Countenance table `0,-560,0`, Arcanaeum `0,48,-48`, etc.) against Spaghetti's Faction Halls
  NavCuts and Window Shadows, which edit those cells. Check them in game with `osvg.at.N`.
- `MoveTo(marker, 90*i - 45*(n-1))` offsets on benches and tables can land in furniture.
