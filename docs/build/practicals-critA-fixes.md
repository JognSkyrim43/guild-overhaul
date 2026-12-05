# Practicals: critique-A fixes (gate, enrolment, destruction, destruction-hard)

Date: 2026-12-05. Source: `practicals-v2-critique-A.md`. JSON edits only (no Studio MCP, no ESP or quests.json change).
Backup: `backups/20261205-practicals-pre-critA/`. Checker: `node tools/check-scripts.js out/studio/guild-college`:
0 errors (94 warnings, mostly the old "sex before choices" / "big step" ones). Every changed route walked with
`tools/osv-studio.js would_play` (choices + flags): all play and end; conditioned lines show only for their flags.

## Scene ids
The 5 Billyy ids the critic flagged (`BillyyCganal-2/-3/-4`, `BillyyLegupa-3`, `BillyyLegup-2`) all exist: in the
Studio API (12742 scenes now; the index was stale) and on disk in `Billyy's animations for OStim 4.1.0 (Claude)`
(`manualHubs/TT FM/Regular/...`). Acts match the text (Cganal = cowgirl anal, Legupa = leg-up anal, Legup = leg-up
vaginal). Every scene in the four stories is in the index. Nothing replaced.

## osvg-col-gate (+ff)
- G1: her-led route now has a spoken player line in `held`, `mouth` (replaces "Please. Faralda...") and `taken` (critic lines, FF variants).
- Height/wind thought in `parapet`. `passed`: her one "Acceptable" ("the highest word I have, and you got it on a bridge").
- Dropped `speed` on single-speed scenes (`throat`, `taken`; FF `throat`).

## osvg-col-enrolment (+ff)
- E1: `school` thought split on `osvg.col.gate` (>=1 bridge / 0 no bridge). Player no longer knows Colette's notes or
  Phinis before Mirabelle says so; new thought after her Phinis line ("He won't have read it...").
- E2: `register` reacts to the vouch (gate 1, plus a player thought) and to the shorter note (gate 2).
- E3: `pulse` is now a menu ("She hasn't let go of your wrist."): "Ask what it reads when someone has touched you" →
  new `pulse-2` (hand at the throat and flat under his shirt, thumb on the nipple, her count breaks at twenty-one,
  "pronounced", her own pulse showing, no sex) → `school`; or "Take your hand back" → `school`. Sets
  `osvg.col.enrol.aroused` = 1. Faralda's ticket line is conditioned (gate 2: "door unlocked").
- `school` scene `OARE_HoldingChin` → `OARE_Standing`, narration no longer says "she lets go". Breath-count tic cut from `marks`.
- Words per path: 421–~700 (pulse-2 routes ~600+).

## osvg-col-destruction (+ff)
- D1: `coda-face` → new end `ink-coda` (she gets up off her knees licking the come off her fingers); `ink` only follows
  "Leave her like this".
- D2: `elements` reads the gate: gate 0 / gate 1 + lead >=1 / gate 1 + lead <=0 (critic lines).
- D4: `spark-touch` wrist line and the `takeover-finish` thighs/heels line replaced.
- D5: `ice-demand` in her voice ("You're stirring soup"); `takeover` player line "Show me how it's done" + back-talk.
- D3: `takeover-finish` shows her narration ("You lick like you're sealing a letter"); `rushed` gets his dirty line and two
  lines of her contempt; heat lines in frost-prep, frost, frost-tits, spark-kiss, lightning, spark-demand, rushed-after,
  takeover, denied, hold-pace, hold-finish. FF fist in `ice-demand` takes 4 lines with her reacting.
- Should-fix: lightning path is hauled to the lectern in `hold-pace` (line on `osvg.col.grade.destruction` 2); the
  "white handprints" thought only on the frost path. "Acceptable" spoken by her in `coda-face`. Second prompt in her voice.
- Words per path now 696–930 MF (avg ~760), 706–875 FF.

## osvg-col-destruction-hard (+ff)
- H1: `s-door` = [Bite it back] → `s-hold` (keeps her first order, silence; she gets herself off, no release) /
  [Beg, loud enough for him] → new `s-beg` ("Louder. Tolfdir is deaf in his left ear." ... "Come.") → `early`
  ("Fail. I told you to beg. I didn't tell you to mean it."). `d-door` = [Let him hear you] → `d-flip` (power shift,
  kept) / [Give her the beg, with your teeth in it] → new `d-beg` ("no." ... "I haven't said." ... "Now.") → new end
  `d-beg-end` (grade 1, "A beg with a knife in it is still a beg."). `s-break`/`d-break` removed: the player never
  ends the scene or comes on his own word; Faralda decides the climax and the mark on every path.
- H2: `elements` ties to the failed verdict; sharper silent-route thoughts; `d-finish` "Say whose ticket this is." /
  "Yours. ...Damn you, yours."; chin, s-end, early, d-beg-end get one heated line each. 657–804 words per path.
- H3: `d-end` "Top marks" → "Acceptable... the highest word I own". H4: coda "Facing the door... watch you clean me." /
  "I'll have you explain it to him." `s-deep` line fixed ("You'll pass them at breakfast."). `s-hold` wipes on her robe.
- Tolfdir stays outside the door on every path.

## Not done / notes
- Destruction is still 8 beats on the short paths (B2): length came from lines, not new beats.
- New flag: `osvg.col.enrol.aroused` (nothing reads it yet).
