# Review: conditions (`feat/conditions`, 36de4a0)

Worktree `<OStim VN worktree>`, commit 36de4a0 on top of fbb4e11 (noBack, #66).
Reviewed 2026-12-05. I read the whole diff and director.js in full, and grepped view/, view/dev/studio, tools/, dll/ and studio-app for code that assumes `next` is a string.

## Verdict: FIX FIRST (one small fix)

The runtime (DLL evaluator, Director, Back/noBack, onClimax, sequences, authored indices in events) holds up. I found
no correctness bug in game code. The one must-fix is in the MCP preview walk: a numeric choice index means a different
choice than everywhere else. It feeds `would_play` walks and `preview_quest` flag/ending simulation. The fix takes a few lines.

Tests run (all pass): `tools/test-director.js` 51/51, `tools/studio-mcp/test.js` 202/202, `tools/test-quests.js` 241/241,
`tools/test-examples.js` 189/189, `tools/test-starts.js` 35/35, `tools/check-scripts.js` OK (8 old warnings).
Not run: DLL build, studio-e2e (headless Chrome), in-game playtest.

## Findings, ranked

### 1. MEDIUM (must fix): preview walk treats numeric choice indices as visible indices
`view/dev/studio/js/play/effects.js:181-199` (used by `walkStory`, `view/dev/studio/js/mcp/tools.js:1242`, so `would_play`
`choices` and `preview_quest` `talk[].choices`).
- `choices = b.choices.filter(passes)`, then `pick = want` (a number) indexes the **filtered** list. Everywhere else an
  index is authored: `read_story` prints `choice ${i}` over `b.choices` (tools.js:268), `test` is authored
  (checker checks it against `b.choices.length`), `OSV_Choice` / `GetLastChoice` carry `beat().choices.indexOf(c)`
  (director.js:352), and the docs say "index from 0" of the story's choices.
- Scenario: beat `talk` has choices `[0 "Introduce yourself" requires visits==0, 1 "Ask about last time" requires >=2,
  2 "Take the seat"]`, flags visits=2. A preview with `"choices": [2]` (from read_story's numbering) throws "has no
  choice 2", and `[1]` takes "Take the seat", not "Ask about last time". The wrong choice's `sets` then go into
  `flags_set` and the quest endings. `step.choice` also reports the visible index, which disagrees with read_story.
- Fix: for a number, take `b.choices[want]` (authored). If that choice is hidden, throw a `code = "choice"` error
  that says its requirements fail and lists the visible ones by authored index. Report `b.choices.indexOf(c)` in
  `step.choice`. Text / beat-id matching can stay on the visible list.

### 2. LOW: `preview_quest` labels a walk that never reaches its end as "no story can play"
`view/dev/studio/js/mcp/quest-tools.js:565` sets `r = "stopped"` when `!walk.ended`. That matches the game (the
Director fails, so the result is OSV_ScriptEnd 0). But line 568 appends " (no story can play for these actors now)"
whenever `r !== result`, which is wrong for this case. Fix: a separate note such as "(the story stops at '<beat>':
<walk note>)".

### 3. LOW: the previous beat's lines stay on screen while requirements are checked
`view/js/director.js:169-180`. Without a scene move, `show()` doesn't call `VN.load` until the `requirements` reply
arrives. Until then the old beat's lines remain, with the buttons disabled (busy). It usually lasts a frame, at
most the 5 s bridge timeout. Fix if wanted: `VN.load([], !!backwards)` before `eligible()` when any entry has
`requires`, or leave it.

### 4. LOW: Write tab's delete shares route objects between beats
`view/dev/studio/js/build/build.js:283-290`. When 2+ beats have `next === id` and the deleted beat's `next` is an
array, each gets `gone.next`. `filter()` makes new arrays, but the `{beat, requires}` objects are shared, so changing
a route target in one beat (doc.js:200 `n.beat = v`) also changes it in the other for the session. Fix:
`b.next = JSON.parse(JSON.stringify(gone.next))`.

### 5. LOW: checker's two fallback rules disagree on `requires: {}`
`view/dev/studio/js/check-core.js:981` warns "needs a fallback entry without requires" unless some entry lacks the key.
Line 991 (`covered`) treats `requires: {}` as unconditional, and so does the runtime (all pass). So
`[{beat: x, requires: {flags:...}}, {beat: y, requires: {}}]` gets a false "no fallback" warning. Fix: use the same
predicate in both places.

### 6. LOW (cosmetic): "[object Object]" in messages when `next` is an array
`view/dev/studio/js/mcp/tools.js:756` and `:763` (add_beat `after` a routed beat), `:934` (new_beat.next as routes),
`:939`, and `view/dev/studio/js/script-text.js:206` (`@next differs`). Fix: format with
`Array.isArray(n) ? JSON.stringify(n) : n` (or `nextTargets(n).join("/")`). Behavior is otherwise right: `add_beat
after` moves the routes to the new beat, rename and delete handle arrays, and import and export round-trip them,
`requires` on lines and choices included.

### 7. INFO: `Object.hasOwn` is new to the in-game runtime
`view/js/director.js:82,92` is the first ES2022 builtin in `view/js` (the runtime avoids even `?.`/`??`), and the host
is Ultralight. Magelight 1.10.0's `MgWCore.dll` contains the `hasOwn` builtin name next to `findLast` and
`structuredClone` (the same JSC generation), so it is very likely fine. If it were missing, every beat would throw in
`show()`. A one-line `Object.prototype.hasOwnProperty.call` removes the doubt, or one in-game smoke run confirms it.

### 8. INFO (by design, documented): all choices hidden or no route passing
`canForward` turns true, and Next / autoTick then call `fail()`, which ends the story (OSV_ScriptEnd 0, a toast). The
docs and the checker's warnings cover it. A softer option would be to log it when the beat shows instead of when Next
is pressed. Not required.

## Checked and fine
- Order: `show()` sends the beat `sets` before `eligible()`, which waits on `Promise.all(flagWrites)`. Choice `sets` go
  in `flagWrites` before `go(c.next)`. Routes are checked when Next is pressed, after the beat's sets. The DLL also
  handles ops in order on the game thread.
- Back: it waits for the pending writes of the step it leaves (`undoWrites`), restores, and re-evaluates with
  `backwards` (no beat `sets` again). The restore write is in `flagWrites`, so the check waits for it. The test covers it.
- noBack: `clearHistory()` still runs before the beat's sets (step `null`). A choice step dropped by noBack is harmless.
- onClimax: `climaxTick` returns while `D.moving` (check pending), so the climax count stays unseen and is handled on
  the next push. A jump goes through `go → show → eligible` again. Stale replies are dropped by `token` + `beatId`.
- Sequences: `startSequence` runs inside the ready callback, and `seqTick → D.forward` goes through route checks.
- Index mapping in game: the panel (`panel.js:58,84`) and `OSVCall choose` use the visible list. Events and the last
  choice use the authored index. autoTick maps the authored `test` / `?choice=` to visible, falling back to the first.
- DLL: `BadRequirements` is factored out cleanly. Inline `requires.furniture` is refused at load (the checker also
  errors). `CheckRequirements` uses the bound `g_roles` and the story's cast, and `.at()` throws inside the
  Dispatcher's catch. `g_script` equals `D.name` for API starts, Play, chain and OSVTest.
- Schema (2020-12, so `$ref` + `not` siblings work), checker and DLL agree on route shape, unknown keys and furniture.
- Studio Play host `requirements` uses WouldPlay with Play's flags and hour. The mock bridge handles flags and hour.
- No remaining code assumes `next` is a string: graph, util, stuck, doc, build rename and delete, MCP edit_beat
  rename / delete-refs / checkNext, script-text, effects, the DLL `BadType`. Rust and ui-serve.py don't read `next`.
