# PR #68 review: Keep OStim VN stories running through climaxes

Branch `fix/climax-end`, commit 77559e1. Reviewed with `git diff origin/main...HEAD`, the OStim NG source
(`tools/ostim-src/OStimNG`, ThreadActorClimax.cpp, ThreadManager.cpp, Thread.cpp/.h, MCMTable.h), and a read-only
disassembly of the installed `mods/OStim Standalone/SKSE/Plugins/OStim.dll` (meta.ini `version=7.5.2a`), with the
symbols from its OStim.pdb (llvm-objdump / llvm-pdbutil).

## Verdict: MERGE (after the pending in-game playtest)

The patch is correct for the installed DLL. Every byte check and offset matches, unknown builds are left alone, and
NPC threads and player threads without a story keep OStim's behaviour. Nothing below blocks the merge. The PR says
"Skyrim playtesting remains pending": run it before the merge (scenario list at the end).

## What I verified

- **Build identity.** The installed OStim.dll has PE TimeDateStamp `0x6AF6CB29` and SizeOfImage `0x884000`. Both
  match `kTimestamp` / `kImageSize` (Climax.cpp:16-17). `Matches()` reads the PE header first and only then reads the
  bytes at the RVAs, so another build fails at the header check without any out-of-range read. VR and any other OStim
  build fail the check, log one warning and are not patched (Climax.cpp:69-71).
- **Sites.** `?climaxInner@ThreadActor` is at RVA 0xCA010 (pdb). Both sites are inside it:
  - 0xCA36D: `mov rax,[rsi+0xB0]; mov dword [rax+0x124],0xFA0`, guarded by `isPlayer` (0xD4) and MCM 0xE30
    `endOnPlayerOrgasm`. This is source line 126.
  - 0xCA3BE: the same store. It is reached from the `endOnAllOrgasm` loop (0xDFB, jumps at 0xCA2B2/0xCA346) and from
    the male/female branch (0xDF9 `endOnMaleOrgasm`, 0xDFA `endOnFemaleOrgasm`, futa through `futaUseMaleClimax`).
    The compiler merged source lines 122 and 129 into this one store.
  - 0xCA3FC is the `!isPlayerThread() && endNPCSceneOnOrgasm` store (0xE31). It is correctly left alone.
  - Thread+0x124 is `stopTimer` and thread+0x10 is `m_threadId`. The 0xCA272/0xCA275 load that `Matches` checks
    confirms the 0x10 offset (the argument of `sendOrgasmEvent(thread->m_threadId, ...)`). The player thread is always
    id 0 (ThreadManager.cpp `startThreadNoLock`).
- **Patch geometry.** Each site is 17 bytes, overwritten with a 14-byte `jmp [rip+0]` plus an absolute address and 3
  bytes that never run. No branch in the function targets the inside of either range. The targets are 0xCA37E and
  0xCA3CF, the resume addresses, and 0xCA3BE, the start of site 2. Both continuations overwrite the flags before
  reading them (a `cmp` at 0xCA37E, and `mov/mov/call` at 0xCA3CF), so clobbering the flags in the stub is safe. On
  both paths the stub leaves `rax` = thread, as the original code did. It doesn't touch the stack. The absolute jumps
  work at any distance, so there are no trampoline-size problems.
- **Stub.** It is about 60 bytes per site, well inside 256. xbyak with a user buffer doesn't change memory
  protection. The code is made RX before the jumps go live and the instruction cache is flushed. The original
  protection of the OStim page is restored correctly: `protection` is overwritten by the second VirtualProtect call,
  which is the one that matters.
- **Install timing.** Install runs at kDataLoaded, before any save loads, so no OStim thread can be inside
  climaxInner while the 17 bytes are written non-atomically. OStim doesn't hook its own code. If another plugin had
  patched these bytes first, `Matches` fails and nothing is written.
- **SE/AE.** The patch touches OStim.dll only, not Skyrim, so no Address Library entries are involved. OStim NG ships
  one DLL for SE and AE.
- **State and thread safety.** `g_state` is one lock-free 64-bit atomic: bit 0 means a story is playing, and the
  higher bits are a generation counter. Every player ThreadStarted/ThreadEnded event, and every save load
  (`OnPreLoad`), bumps the generation and clears the flag synchronously in OStim's callback (Scene.cpp:310-311,
  1074). Arming and disarming use a CAS against the generation captured at that thread's start (Scene.cpp:763-766,
  Climax.cpp:60-64), so a late page call can't arm a newer thread. OStim only sends these events for the player
  thread (ThreadManager.cpp:17-35), so NPC scenes don't reset it. The stub reads the low byte from OStim's loop
  thread (a plain aligned load on x86). Nothing is kept per thread, so nothing leaks.
- **Endings.**
  - A completed story calls `sets`, then `event end` (disarm), then `stop` (director.js:330-342). The thread stops
    through StopScene, not through the timer.
  - The player's End (OStim's key) stops the thread directly. That is unaffected.
  - An interrupted story (`D.stop()`, not silent) sends `end` and disarms.
  - Loading a save: `D.stop(true)` sends no event (app.js:61), but `OnPreLoad` clears the guard.
  - A `then` chain stays on the same OStim thread (docs/api.md, "Then"). The next story re-arms with the same epoch
    and generation, and a chain that fails stops the scene (Scene.cpp:928-936).
  - OStim's own sequence end and the duration timer (Thread.cpp:107-109) don't use these stores. A stop timer that
    was already set when the story started is deliberately not cleared.
- **Settings.** The MCM values are never written. The player, male, female, futa and all-actors settings all go
  through the two guarded stores.
- **Save/load mid-scene.** OStim doesn't resume threads after a load (it frees the old ones), and `OnPreLoad`
  clears the guard.
- **Tests.** `node tools/test-director.js`: 58 passed, 0 failed. The new tests cover "now" and "allow", the order of
  end events and an interrupted story. No CI checks ran on the branch (CI runs the DLL build on PRs or by hand, so
  trigger it).

## Findings (ranked, none blocking)

1. **Low: climaxes in the gap between two chained stories can still end the scene.**
   - *Where:* director.js:330 (`event end` before `chain`) and Dispatcher.cpp:108 (disarm).
   - *What happens:* in a `then` chain, the guard is off from story A's `end` until story B's `start`, which covers
     the walk to the new furniture. A climax there sets the 4 s timer, and story B is stopped right after it begins.
     The same applies to a forced climax that OStim delays with `awaitingClimaxInner` (it waits for the moan or the
     talk to finish) when the player clicks past the last beat before that climax lands.
   - *Fix:* skip the disarm on a completed `end` whose beat has `then`, and let `ChainFallback` (which stops the
     scene anyway) or the next story's `start` take over. Or make `Scene::Chain` keep the guard armed until
     `ChainArrived` or `ChainFallback`.
2. **Low: no log of when the guard turns on or off.** Climax.cpp:60 and Scene.cpp:763 log nothing, so a user report
   like "the scene still ended" can't be checked from OStimVN.log. *Fix:* in `Scene::StoryPlaying`, log at info level
   whether the CAS took, for example `climax guard: on (thread 0, story X)` and `off`. That means
   `Climax::StoryPlaying` should return the CAS result.
3. **Nit: wrong comment.** Scene.cpp:359 says "kPostLoad", but `Scene::Init` runs at kDataLoaded (main.cpp:49-55).
   The reasoning ("before OStim starts threads") still holds. *Fix:* change it to "kDataLoaded".
4. **Nit: the new behaviour is tied to one exact OStim build.** The next OStim release turns the guard off silently,
   apart from one warning in the log. That is safe, but the docs (reference.md:271-278) could tell users what that
   warning means, and the release checklist should re-derive the sites for each new OStim version.
5. **Nit: a story that leaves without a stop keeps the guard armed until the thread ends.** If the page dies or is
   hidden mid-story without sending `end`, the guard stays on for that player thread until the thread ends or a save
   loads. That is harmless (the player can still end the scene) and needs no change. It is noted for completeness.

## Playtest before merging (male player, `nspdev_ostimvn_cinecam`, endOnMaleOrgasm on)

1. A story with climax `now` that goes on to an `after` beat: the scene doesn't end at about 4 s, and the ending
   stops it normally.
2. The same with `allow` and a natural climax.
3. A scene without a story: climax ends the scene as before.
4. Press End mid-story: the scene stops.
5. A story with a `then` chain: smoke test only.
6. OStimVN.log shows `climax guard: enabled for OStim 7.5.2a`.
