#!/usr/bin/env python3
"""mod_metrics.py - metrics over OStim VN story packs, so writers can keep poses, acts, tropes and pacing evenly
distributed across a whole mod.  Standard library only.  Read-only: nothing in the packs or the MO2 instance is changed.

    python mod_metrics.py PACK_DIR [PACK_DIR ...] [-o report.md] [--json report.json]
                          [--kinks-md KINKS.md] [--kinks-json sidecar.json]
                          [--mo2 MO2_INSTANCE] [--profile PROFILE]
                          [--mods DIR] [--scenes-dir DIR] [--no-scenes] [--scene-cache FILE]

A pack folder holds story files (*.json: a map of script id -> script, docs/script.schema.json of OStim VN),
quests.json and pack.json (those two are only read for quests, NPC names and quest -> story links).
Scene data is read from the enabled mods of the MO2 profile (modlist.txt, top wins) under
SKSE/Plugins/OStim/scenes, like OStim VN's tools/studio-mcp/data.js does (env MO2_MODS / OSTIM_SCENES also work).
Defaults for --mo2 and --profile come from local.config.json at the repo root (keys "mo2", "profile"; git-ignored).
See the README of the repo for the full list of sections.
"""
import argparse, collections, difflib, glob, json, math, os, re, statistics, sys

# ----------------------------------------------------------------------------------------------------- helpers

SEX_TXT = {"narrator": "narrator", "player": "player"}
NON_STORY = {"pack.json", "quests.json", "scripts.json", "tags.json", "kinks.json", "kinks-sidecar.json"}


def read_json(path):
    try:
        with open(path, encoding="utf-8-sig") as f:
            return json.load(f)
    except Exception:
        return None


def text_of(t):
    """a text field: a string, or a map of language -> text (en first)"""
    if isinstance(t, str):
        return t
    if isinstance(t, dict) and t:
        return t.get("en") or next(iter(t.values()))
    return ""


def pct(a, b):
    return "%.0f%%" % (100.0 * a / b) if b else "-"


def md_table(head, rows):
    if not rows:
        return "_none_\n"
    out = ["| " + " | ".join(head) + " |", "|" + "|".join("---" for _ in head) + "|"]
    for r in rows:
        out.append("| " + " | ".join(str(c).replace("|", "\\|") for c in r) + " |")
    return "\n".join(out) + "\n"


def fmt(x, d=1):
    return ("%." + str(d) + "f") % x if isinstance(x, float) else str(x)


# ----------------------------------------------------------------------------------------------------- scenes

EXPLICIT_RULES = [  # (category, regex over the action type); first match wins
    ("vaginal sex", r"^(vaginalsex|sex|mounting)$"),
    ("anal sex", r"^analsex$"),
    ("blowjob / deepthroat", r"blowjob|deepthroat|lickingpenis|lickingtesticles|penilelicking|rubbingpenisagainstface"),
    ("cunnilingus", r"cunnilingus|lickingvagina|vulvaleating|vulvallicking|oraltoying|oralfingering"),
    ("rimjob / anilingus", r"rimjob|anilingus"),
    ("handjob", r"handjob"),
    ("footjob", r"footjob"),
    ("boob / thigh / butt job", r"boobjob|thighjob|buttjob|breastsmothering"),
    ("fingering / toying / fisting", r"fingering|toying|fisting|rubbingclitoris|vulvalrubbing"),
    ("masturbation", r"masturbation"),
    ("tribbing / grinding", r"tribbing|grinding"),
    ("spanking / slapping", r"spanking|breastslapping"),
    ("hair pulling", r"pullinghair"),
    ("cum on body", r"cumon|facial|ejaculation"),
    ("nipple / breast play", r"nipple|gropingbreast"),
    ("vampire bite", r"vampirebite"),
]
SOFT_RULES = [
    ("kissing", r"kiss"),
    ("holding / hugging / cuddling", r"^hold|hug|cuddl|patting"),
    ("groping", r"groping"),
    ("spectating / sleeping / idle", r"spectat|sleep|breath|teasing|default|tongueout|undress|leglock"),
]
EXPLICIT = [(c, re.compile(r)) for c, r in EXPLICIT_RULES]
SOFT = [(c, re.compile(r)) for c, r in SOFT_RULES]
POSE_TAGS = {"missionary", "doggystyle", "doggy", "cowgirl", "reversecowgirl", "spooning", "sixtynine", "69", "standing",
             "sitting", "kneeling", "lotus", "prone", "laying", "spitroast", "facesitting", "mating", "piledriver",
             "bridge", "carry", "against wall", "wall"}
POSITION_TAGS = {"standing", "kneeling", "lyingback", "lyingside", "lyingfront", "allfours", "sitting", "ontop", "bendover",
                 "squatting", "spreadlegs", "suspended", "onbottom", "upsidedown", "facingaway"}
CREATURE_TAGS = {"creature", "bestiality", "werewolf", "canine", "riekling", "draugr", "falmer"}


ORAL = re.compile(r"blowjob|deepthroat|cunnilingus|lickingvagina|vulva(l)?(licking|eating)|rimjob|anilingus|lickingpenis|"
                  r"lickingtesticles|penilelicking|rubbingpenisagainstface|facesitting|oraltoying|oralfingering")


def pose_classes(rec, setup_fur=None):
    """pose classes of a scene (a scene can be in several): standing, lying, kneeling, sitting, bendover, furniture"""
    u = set()
    for x in rec["actors"]:
        u |= set(x["tags"])
    out = []
    if "standing" in u and not (u & {"lyingback", "lyingside", "lyingfront", "onbottom", "kneeling"}):
        out.append("standing")
    if u & {"lyingback", "lyingside", "lyingfront", "onbottom"}:
        out.append("lying")
    if "kneeling" in u:
        out.append("kneeling")
    if "sitting" in u:
        out.append("sitting")
    if "bendover" in u:
        out.append("bendover")
    if rec.get("furniture") or setup_fur:
        out.append("furniture")
    return out


def category_of(atype):
    for c, rx in EXPLICIT:
        if rx.search(atype):
            return c, True
    for c, rx in SOFT:
        if rx.search(atype):
            return c, False
    return "other (" + atype + ")", False


def enabled_mods(modlist):
    try:
        with open(modlist, encoding="utf-8-sig") as f:
            return [l[1:].strip() for l in f.read().splitlines() if l.startswith("+")]
    except Exception:
        return []


def load_scenes(a):
    """-> dict lower id -> record; the first (top of modlist.txt) wins"""
    cache = a.scene_cache
    if cache and os.path.exists(cache):
        j = read_json(cache)
        if j and j.get("scenes"):
            return j["scenes"], j.get("meta", {})
    mods_dir = a.mods or os.environ.get("MO2_MODS") or (os.path.join(a.mo2, "mods") if a.mo2 else "")
    modlist = os.path.join(a.mo2, "profiles", a.profile, "modlist.txt") if a.mo2 and a.profile else ""
    dirs = []
    mods = enabled_mods(modlist)
    for m in mods:
        d = os.path.join(mods_dir, m, "SKSE", "Plugins", "OStim", "scenes")
        if os.path.isdir(d):
            dirs.append((m, d))
    extra = a.scenes_dir or os.environ.get("OSTIM_SCENES") or os.path.join(mods_dir, "OStim Standalone", "SKSE", "Plugins", "OStim", "scenes")
    if os.path.isdir(extra) and extra not in [d for _, d in dirs]:
        dirs.append(("OStim Standalone", extra))
    out, bad = {}, 0
    for m, d in dirs:
        for root, _, files in os.walk(d):
            for fn in files:
                if not fn.lower().endswith(".json"):
                    continue
                sid = fn[:-5]
                k = sid.lower()
                if k in out:
                    continue
                j = read_json(os.path.join(root, fn))
                if not isinstance(j, dict):
                    bad += 1
                    continue
                acts = [x for x in (j.get("actors") or []) if isinstance(x, dict)]
                out[k] = {
                    "id": sid, "mod": m,
                    "actors": [{"sex": (x.get("intendedSex") or "").lower(), "type": (x.get("type") or "npc").lower(),
                                "tags": [str(t).lower() for t in (x.get("tags") or [])]} for x in acts],
                    "furniture": j.get("furniture") if isinstance(j.get("furniture"), str) else None,
                    "tags": [str(t).lower() for t in (j.get("tags") or []) if isinstance(t, str)],
                    "actions": [{"type": str(x["type"]).lower(), "actor": x.get("actor"), "target": x.get("target")}
                                for x in (j.get("actions") or []) if isinstance(x, dict) and isinstance(x.get("type"), str)],
                }
    meta = {"mods_scanned": len(dirs), "unparsable": bad, "modlist": modlist, "scenes": len(out)}
    if cache:
        try:
            with open(cache, "w", encoding="utf-8") as f:
                json.dump({"scenes": out, "meta": meta}, f)
        except Exception:
            pass
    return out, meta


def scene_pairing(rec):
    return "".join(sorted(({"male": "M", "female": "F"}.get(x["sex"], "?") for x in rec["actors"]), key=lambda c: "MF?".index(c)))


def is_human(rec):
    return all(x["type"] in ("npc", "") for x in rec["actors"]) and not (set(rec["tags"]) & CREATURE_TAGS)


# ----------------------------------------------------------------------------------------------------- packs

class Script:
    def __init__(self, pack, fname, sid, d):
        self.pack, self.file, self.id, self.d = pack, fname, sid, d
        self.main = d.get("versionOf") or sid
        self.is_version = bool(d.get("versionOf"))
        self.beats = d.get("beats") or {}
        self.start = d.get("start")
        self.title = text_of(d.get("title")) or ""
        self.cast = d.get("cast") or {}
        self.setup = d.get("setup") or {}
        self.pairing = d.get("pairing")
        self.kinks = d.get("kinks")
        self.quest = None
        self.main_script = None  # filled for versions


def load_pack(path):
    pack = {"name": os.path.basename(os.path.normpath(path)), "path": path, "scripts": [], "quests": {}, "npcs": {}, "errors": []}
    pj = read_json(os.path.join(path, "pack.json")) or {}
    pack["meta"] = pj
    if pj.get("name"):
        pack["title"] = pj["name"]
    for f in sorted(glob.glob(os.path.join(path, "*.json"))):
        fn = os.path.basename(f)
        if fn.lower() in NON_STORY:
            continue
        j = read_json(f)
        if not isinstance(j, dict):
            pack["errors"].append("%s: unreadable" % fn)
            continue
        got = 0
        for sid, d in j.items():
            if isinstance(d, dict) and isinstance(d.get("beats"), dict):
                pack["scripts"].append(Script(pack["name"], fn, sid, d))
                got += 1
        if not got:
            pack["errors"].append("%s: no scripts in it" % fn)
    byid = {s.id: s for s in pack["scripts"]}
    for s in pack["scripts"]:
        if s.is_version:
            s.main_script = byid.get(s.main)
            m = s.main_script
            if m is not None:  # a version takes its main script's cast and setup unless it sets them
                if not s.cast:
                    s.cast = m.cast
                s.setup = dict(m.setup, **s.setup)
    q = read_json(os.path.join(path, "quests.json")) or {}
    pack["npcs"] = q.get("npcs") or {}
    pack["quests"] = q.get("quests") or {}
    for qid, qd in pack["quests"].items():
        for st in qd.get("starts") or []:
            sid = st.get("story") if isinstance(st, dict) else None
            if sid in byid:
                byid[sid].quest = qid
    for s in pack["scripts"]:  # versions: the quest of the main script
        if s.is_version and s.main_script is not None and s.quest is None:
            s.quest = s.main_script.quest
    return pack


def targets(x):
    """beat ids named by a `next` / `choice.next` / `onClimax` value: a string; a list of strings and/or conditional
    entries {requires, beat}; or a map (onClimax: {who: beat})"""
    out = []
    if isinstance(x, str):
        if x:
            out.append(x)
    elif isinstance(x, list):
        for i in x:
            out += targets(i)
    elif isinstance(x, dict):
        for k in ("beat", "next", "target", "goto"):
            if isinstance(x.get(k), str):
                out.append(x[k])
                break
        else:
            for k, v in x.items():
                if k != "requires":
                    out += targets(v)
    return out


def beat_next(b):
    """every beat a beat can lead to: its choices' targets or `next` (plain or conditional list), plus the `onClimax`
    targets (the story jumps there when a climax happens)"""
    if b.get("end"):
        return []
    out = []
    if isinstance(b.get("choices"), list):
        for c in b["choices"]:
            if isinstance(c, dict):
                out += targets(c.get("next"))
    else:
        out += targets(b.get("next"))
    out += targets(b.get("onClimax"))
    return list(dict.fromkeys(out))


def enum_paths(beats, start, cap=20000):
    """simple paths start -> end beat; -> (list of paths (lists of beat ids), truncated)"""
    paths, trunc = [], False
    stack = [(start, [start], {start})]
    while stack:
        cur, path, seen = stack.pop()
        b = beats.get(cur)
        if not isinstance(b, dict):
            continue
        if b.get("end"):
            paths.append(path)
            if len(paths) >= cap:
                return paths, True
            continue
        for n in beat_next(b):
            if n in seen or n not in beats:
                continue
            stack.append((n, path + [n], seen | {n}))
    return paths, trunc


def reachable(beats, start):
    seen, st = set(), [start]
    while st:
        c = st.pop()
        if c in seen or c not in beats:
            continue
        seen.add(c)
        st.extend(beat_next(beats[c]))
    return seen


def effective_scenes(s, scenes):
    """beat id -> (scene id used by the game, installed?, declared?). A beat without `scene` inherits from the beat before it."""
    inh = {}
    beats = s.beats
    order = [s.start] if s.start in beats else []
    seen = set(order)
    carry = {s.start: None}
    i = 0
    while i < len(order):
        cur = order[i]
        i += 1
        b = beats[cur]
        sc = b.get("scene") if isinstance(b.get("scene"), str) else carry.get(cur)
        inh[cur] = sc
        for n in beat_next(b):
            if n in beats and n not in seen:
                seen.add(n)
                carry[n] = sc
                order.append(n)
    res = {}
    for bid, b in beats.items():
        declared = isinstance(b.get("scene"), str) and b["scene"]
        cands = [b["scene"]] if declared else []
        fb = b.get("fallback")
        if declared and fb:
            cands += fb if isinstance(fb, list) else [fb]
        if not declared:
            cands = [inh.get(bid)] if inh.get(bid) else []
        used, inst = (cands[0] if cands else None), False
        if scenes:
            for c in cands:
                if c and c.lower() in scenes:
                    used, inst = c, True
                    break
        res[bid] = (used, inst, bool(declared), (cands[0] if cands else None))
    return res


# ----------------------------------------------------------------------------------------------------- slots / leaders

def slot_roles(s, nslots):
    """slot index -> role key ('player' or a cast role / 'partner'): setup.positions, else player first then partner(s)"""
    pos = s.setup.get("positions")
    if isinstance(pos, list) and pos:
        roles = [str(x) for x in pos]
    else:
        roles = ["player", "partner"] + ["partner%d" % i for i in range(2, 9)]
    return (roles + ["?"] * nslots)[:max(nslots, len(roles))]


def is_player_role(r):
    return r == "player"


def npc_roles(s):
    return [r for r in (s.cast or {}).keys()]


def player_sex(s, scenes):
    """'M'/'F'/'?': the sex of the scene slot the player sits in on the start beat"""
    b = s.beats.get(s.start) or {}
    sc = b.get("scene")
    rec = scenes.get(sc.lower()) if scenes and isinstance(sc, str) else None
    cands = [b.get("scene")] + ([b["fallback"]] if isinstance(b.get("fallback"), str) else (b.get("fallback") or []))
    if scenes:
        for c in cands:
            if isinstance(c, str) and c.lower() in scenes:
                rec = scenes[c.lower()]
                break
    if not rec:
        return "?"
    roles = slot_roles(s, len(rec["actors"]))
    for i, r in enumerate(roles[:len(rec["actors"])]):
        if is_player_role(r):
            return {"male": "M", "female": "F"}.get(rec["actors"][i]["sex"], "?")
    return "?"


# ----------------------------------------------------------------------------------------------------- rule check

GIVE_UP = re.compile(
    r"\b(i can'?t take (any more|it|this|more)|can'?t take (any more|it|this)|i can'?t (go on|continue|do (this|it) any ?more)|"
    r"i give up|i yield|i surrender|i submit|(please|pls),? (no more|stop|enough|let me)|no more,? please|"
    r"(please|just) stop( it| this| now)?\b|stop,? please|make it stop|make (her|him|them) stop|that'?s enough|enough,? please|"
    r"it'?s too much|too much,? (please|i)|have mercy|mercy\b|let me go|let me stop|i beg (you )?(to )?(stop|for mercy)|"
    r"i can'?t( anymore| any more)|i'?m done\b|no more\b)", re.I)
NOT_GIVE_UP = re.compile(r"(don'?t|do not|never|won'?t|not|didn'?t) (you )?(ever )?(stop|let me go)|(keep|keeps) (going|it up)|"
                         r"(don'?t|never|not) (give up|yield|surrender)|stop (teasing|talking|me)\b.*\b(and|or)\b", re.I)


def give_up_hit(t):
    return bool(GIVE_UP.search(t)) and not NOT_GIVE_UP.search(t)


# ----------------------------------------------------------------------------------------------------- analysis

STOP = set("""a an the and or but if of to in on at by for with from as is are was were be been being am i you he she it we they
me him her us them my your his its our their this that these those there here so than then not no do does did done have has had
will would can could shall should just up out over into onto off about all any some one more too very now what who how when where
why which while let lets s t d ll re ve m don didn doesn won isn aren wasn weren can't i'm you're it's that's he's she's we're
they're i'll you'll i've you've don't didn't doesn't won't isn't""".replace("\n", " ").split())
TOK = re.compile(r"[a-z0-9']+")


def tokens(t):
    t = t.lower().replace("\u2019", "'").replace("\u2018", "'")
    return TOK.findall(t)


def sentences(t):
    t = t.replace("\u2019", "'")
    return [x.strip() for x in re.split(r"(?<=[.!?])\s+|\n+", t) if x.strip()]


def analyse_script(s, scenes, quests_npcs):
    beats = s.beats
    r = {"pack": s.pack, "id": s.id, "main": s.main, "version": s.is_version, "title": s.title, "file": s.file,
         "pairing": s.pairing if isinstance(s.pairing, str) else (
             "".join(x.get("sex", "*") if x.get("type", "npc") == "npc" else "C" for x in s.pairing) if isinstance(s.pairing, list) else None),
         "quest": s.quest}
    start = s.start if s.start in beats else None
    reach = reachable(beats, start) if start else set()
    r["beats"] = len(beats)
    r["unreachable"] = sorted(set(beats) - reach)
    cb = [b for b, d in beats.items() if isinstance(d, dict) and isinstance(d.get("choices"), list)]
    r["choice_beats"] = len(cb)
    r["forks"] = len([b for b in cb if len(beats[b]["choices"]) >= 2])
    r["choices"] = sum(len(beats[b]["choices"]) for b in cb)
    r["endings"] = sorted(b for b, d in beats.items() if isinstance(d, dict) and d.get("end"))
    r["then"] = sorted(b for b, d in beats.items() if isinstance(d, dict) and d.get("then"))
    r["no_back"] = sum(1 for d in beats.values() if isinstance(d, dict) and d.get("noBack"))
    paths, trunc = enum_paths(beats, start) if start else ([], False)
    r["paths"] = len(paths)
    r["paths_truncated"] = trunc
    lens = [len(p) for p in paths]
    r["path_avg"] = statistics.mean(lens) if lens else 0
    r["path_min"] = min(lens) if lens else 0
    r["path_max"] = max(lens) if lens else 0
    r["path_min_ids"] = paths[lens.index(r["path_min"])] if lens else []
    r["path_max_ids"] = paths[lens.index(r["path_max"])] if lens else []

    # optional continuations: a choice near the end where one option leads to 2+ more beats than the shortest option
    opt_rem = collections.defaultdict(lambda: collections.defaultdict(list))
    for p in paths:
        for i, bid in enumerate(p[:-1]):
            if isinstance(beats[bid].get("choices"), list):
                opt_rem[bid][p[i + 1]].append(len(p) - i - 1)
    cont = []
    for bid, opts in opt_rem.items():
        mins = {n: min(v) for n, v in opts.items()}
        if len(mins) >= 2 and min(mins.values()) <= 3 and max(mins.values()) - min(mins.values()) >= 2:
            longer = [n for n, v in mins.items() if v == max(mins.values())]
            cont.append({"beat": bid, "short": min(mins.values()), "long": max(mins.values()), "to": longer})
    r["continuations"] = sorted(cont, key=lambda x: x["beat"])
    ctext = re.compile(r"\b(again|more|another|keep going|continue|stay|one more|don'?t stop|go on|round)\b", re.I)
    r["continuation_choices"] = sum(1 for b in cb for c in beats[b]["choices"] if ctext.search(text_of(c.get("text"))))

    # scenes
    eff = effective_scenes(s, scenes)
    slots_cache = {}
    scene_uses, acts_beats, acts_stories_set = [], collections.Counter(), set()
    cats_beats = collections.Counter()
    pos_c, tag_c, fur_c = collections.Counter(), collections.Counter(), collections.Counter()
    not_installed, doer = [], collections.Counter()
    explicit_beats = 0
    beat_lead, beat_explicit, beat_pairs = {}, {}, collections.Counter()
    beat_info = {}  # bid -> scene id, pose classes, furniture, oral directions (for the balance rules)
    setup_fur = (s.setup.get("furniture") or {}).get("type") if isinstance(s.setup.get("furniture"), dict) else None
    for bid, b in beats.items():
        used, inst, declared, first = eff[bid]
        if declared:
            scene_uses.append(used)
        if declared and scenes and not inst:
            not_installed.append(bid)
        rec = scenes.get(used.lower()) if (scenes and used) else None
        if not rec:
            continue
        if declared:
            for t in rec["tags"]:
                if t in POSE_TAGS:
                    tag_c[t] += 1
            for x in rec["actors"]:
                for t in x["tags"]:
                    if t in POSITION_TAGS:
                        pos_c[t] += 1
            fur_c[rec["furniture"] or setup_fur or "none"] += 1
            beat_pairs[scene_pairing(rec)] += 1
        roles = slots_cache.setdefault(len(rec["actors"]), slot_roles(s, len(rec["actors"])))
        ex_here = False
        seen_cat, seen_act = set(), set()
        pl = np_ = 0
        for a in rec["actions"]:
            cat, explicit = category_of(a["type"])
            if declared:
                seen_act.add(a["type"])
            if explicit:
                ex_here = True
                seen_cat.add(cat)
                if isinstance(a["actor"], int) and a["actor"] < len(roles):
                    if is_player_role(roles[a["actor"]]):
                        pl += 1
                    else:
                        np_ += 1
        beat_explicit[bid] = ex_here
        og = ogt = False
        for a in rec["actions"]:
            if ORAL.search(a["type"]):
                if isinstance(a["actor"], int) and a["actor"] < len(roles) and is_player_role(roles[a["actor"]]):
                    og = True
                if isinstance(a["target"], int) and a["target"] < len(roles) and is_player_role(roles[a["target"]]):
                    ogt = True
        beat_info[bid] = {"scene": rec["id"], "poses": pose_classes(rec, setup_fur), "oral": any(ORAL.search(a["type"]) for a in rec["actions"]),
                          "oral_give": og, "oral_get": ogt, "cats": sorted(seen_cat),
                          "npc_male": any(x["sex"] == "male" and not is_player_role(roles[i]) for i, x in enumerate(rec["actors"][:len(roles)]))}
        if declared:
            for t in seen_act:
                acts_beats[t] += 1
            for c in seen_cat:
                cats_beats[c] += 1
            if ex_here:
                explicit_beats += 1
            doer["player"] += pl
            doer["npc"] += np_
        beat_lead[bid] = "player" if pl > np_ else ("npc" if np_ > pl else None)
    r["scene_uses"] = scene_uses
    r["_beat_info"], r["_beat_explicit"], r["_paths"] = beat_info, beat_explicit, paths
    r["not_installed"] = not_installed
    r["action_beats"] = dict(acts_beats)
    r["cat_beats"] = dict(cats_beats)
    r["explicit_beats"] = explicit_beats
    r["positions"] = dict(pos_c)
    r["pose_tags"] = dict(tag_c)
    r["furniture"] = dict(fur_c)
    r["scene_pairings"] = dict(beat_pairs)
    r["doer"] = dict(doer)
    r["player_sex"] = player_sex(s, scenes) if scenes else "?"

    # who leads: setup.dominant, else the action doers
    dom = s.setup.get("dominant")
    if isinstance(dom, list) and dom:
        dom_player = "player" in dom
        dom_npc = any(x != "player" for x in dom)
        lead = "player" if dom_player and not dom_npc else ("npc" if dom_npc and not dom_player else "mixed")
        r["lead_source"] = "setup.dominant"
    else:
        tot = doer["player"] + doer["npc"]
        if tot == 0:
            lead, r["lead_source"] = "unknown", "no explicit actions"
        else:
            share = doer["player"] / tot
            lead = "player" if share >= 0.65 else ("npc" if share <= 0.35 else "mixed")
            r["lead_source"] = "action doers"
    r["lead"] = lead
    r["dominant"] = dom if isinstance(dom, list) else None

    # climax handling
    cl = collections.Counter()
    for bid, b in beats.items():
        c = b.get("climax")
        if isinstance(c, str):
            cl[c] += 1
        elif isinstance(c, dict):
            for who, v in c.items():
                cl[v] += 1
                cl[v + ":" + who] += 1
        if b.get("onClimax"):
            cl["onClimax"] += 1
        if b.get("sequence"):
            cl["sequence"] += 1
        if b.get("excitement") is not None:
            cl["excitement"] += 1
    if s.d.get("onClimax"):
        cl["story onClimax"] += 1
    r["climax"] = dict(cl)

    # text
    lines = []
    who_c = collections.Counter()
    for bid, b in beats.items():
        for ln in b.get("say") or []:
            if not isinstance(ln, dict):
                continue
            who = str(ln.get("who", ""))
            t = text_of(ln.get("text"))
            lines.append((bid, who, t))
            who_c[who] += 1
    r["lines"] = len(lines)
    r["words"] = sum(len(tokens(t)) for _, _, t in lines)
    r["who"] = dict(who_c)
    r["empty_beats"] = sum(1 for b in beats.values() if not b.get("say"))
    r["lines_data"] = lines

    # pacing along the paths: first explicit beat / first choice, as the fraction of the path
    fe, fc = [], []
    for p in paths[:2000]:
        ie = next((i for i, bid in enumerate(p) if beat_explicit.get(bid)), None)
        ic = next((i for i, bid in enumerate(p) if isinstance(beats[bid].get("choices"), list)), None)
        if ie is not None:
            fe.append(ie / max(1, len(p) - 1))
        if ic is not None:
            fc.append(ic / max(1, len(p) - 1))
    r["first_explicit"] = statistics.mean(fe) if fe else None
    r["first_choice"] = statistics.mean(fc) if fc else None
    # last explicit beat: beats of tail after it, on the longest path
    tail = None
    if r["path_max_ids"]:
        p = r["path_max_ids"]
        idx = [i for i, bid in enumerate(p) if beat_explicit.get(bid)]
        tail = len(p) - 1 - idx[-1] if idx else None
    r["tail_after_explicit"] = tail

    # rule check: the player gives up / begs for stop where an NPC leads
    flags, info = [], 0
    for bid, b in beats.items():
        bl = beat_lead.get(bid) or ("npc" if lead == "npc" else ("player" if lead == "player" else None))
        if lead == "npc" and bl is None:
            bl = "npc"
        cand = []
        for ln in b.get("say") or []:
            if isinstance(ln, dict) and ln.get("who") == "player":
                cand.append(("line", text_of(ln.get("text"))))
        for c in b.get("choices") or []:
            if isinstance(c, dict):
                cand.append(("choice", text_of(c.get("text"))))
        for kind, t in cand:
            if give_up_hit(t):
                if bl == "npc" or (bl is None and lead in ("npc", "mixed")):
                    flags.append({"story": s.id, "beat": bid, "kind": kind, "text": t, "lead": bl or lead})
                else:
                    info += 1
    r["rule_flags"] = flags
    r["rule_other"] = info
    return r


# ----------------------------------------------------------------------------------------------------- kinks

def parse_kinks_md(path):
    names = {}
    if not path or not os.path.exists(path):
        return names
    with open(path, encoding="utf-8-sig") as f:
        txt = f.read()
    body = "\n".join(l for l in txt.splitlines()[1:])
    body = body.replace("\n", " ")
    for m in re.finditer(r"(?:^|[;:.]\s|\s)(\d{1,2}) ([^;\d]+?)(?=[;.]\s|\s*$|;)", body):
        n = int(m.group(1))
        nm = m.group(2).strip().rstrip(".,")
        if 1 <= n <= 99 and n not in names and len(nm) < 120:
            names[n] = nm
    return names


def kink_ids(vals, names):
    out, bad = set(), []
    for v in vals or []:
        if isinstance(v, int):
            out.add(v)
        elif isinstance(v, str) and v.strip().isdigit():
            out.add(int(v))
        elif isinstance(v, str):
            hit = [n for n, nm in names.items() if v.lower().strip() in nm.lower()]
            if hit:
                out.add(hit[0])
            else:
                bad.append(v)
    return out, bad


def load_kink_tags(packs, sidecar_path, names, extra=None):
    """-> {script id: set(kink numbers)} (versions inherit the main script's), unknown names, source description"""
    tags, bad, src = {}, [], []
    side = {}
    paths = [sidecar_path] if sidecar_path else []
    for p in packs:
        for fn in ("kinks.json", "kinks-sidecar.json"):
            f = os.path.join(p["path"], fn)
            if os.path.exists(f):
                paths.append(f)
    for f in paths:
        j = read_json(f)
        if isinstance(j, dict):
            src.append(f)
            side.update(j.get("stories") if isinstance(j.get("stories"), dict) else {k: v for k, v in j.items() if k not in ("quests", "stories")})
            for qid, vals in (j.get("quests") or {}).items():
                side["quest:" + qid] = vals
    if extra:  # kinks from tags.json win over kinks.json
        side.update(extra)
    for p in packs:
        for s in p["scripts"]:
            vals = s.kinks if s.kinks is not None else side.get(s.id)
            if s.kinks is not None:
                src.append("story field 'kinks'")
            if vals is None and s.quest and ("quest:" + s.quest) in side:
                vals = side["quest:" + s.quest]
            if vals is None and s.is_version and s.main_script is not None:
                vals = s.main_script.kinks if s.main_script.kinks is not None else side.get(s.main)
            if vals is not None:
                ids, b = kink_ids(vals, names)
                tags[s.id] = ids
                bad += b
    return tags, bad, sorted(set(src))


# ----------------------------------------------------------------------------------------------------- hard / soft

HS = re.compile(r"\b(hard|soft)\b", re.I)


def hard_soft(s):
    d = s.d
    for k in ("tags", "tag", "notes", "note", "intensity", "tone", "level"):
        v = d.get(k)
        if v is None:
            continue
        text = " ".join(map(str, v)) if isinstance(v, list) else str(v)
        m = HS.search(text)
        if m:
            return m.group(1).lower(), "field " + k
    m = re.search(r"(?:^|-)(hard|soft)(?:-|$)", s.main.lower())
    if m:
        return m.group(1), "id"
    m = HS.search(s.title)
    if m:
        return m.group(1).lower(), "title"
    return None, None


# ----------------------------------------------------------------------------------------------------- text tropes

def ngram_stats(script_results, nmin=3, nmax=5):
    """phrases of nmin..nmax words over the lines; per main story the distinct lines only (versions repeat their main's text)"""
    per_group_lines = collections.defaultdict(set)
    line_who = {}
    for r in script_results:
        for _, who, t in r["lines_data"]:
            per_group_lines[(r["pack"], r["main"])].add(t)
    cnt, groups = collections.Counter(), collections.defaultdict(set)
    for g, ls in per_group_lines.items():
        for t in ls:
            tk = tokens(t)
            seen = set()
            for n in range(nmin, nmax + 1):
                for i in range(len(tk) - n + 1):
                    ng = tuple(tk[i:i + n])
                    content = [w for w in ng if w not in STOP]
                    if len(content) < 2 or ng[0] in STOP and ng[-1] in STOP:
                        continue
                    cnt[ng] += 1
                    groups[ng].add(g)
    rows = [(ng, cnt[ng], len(groups[ng])) for ng in cnt if len(groups[ng]) >= 2]
    rows.sort(key=lambda x: (-x[2], -x[1], -len(x[0])))
    # drop phrases inside a longer reported phrase with the same group count
    keep = []
    longer = []
    for ng, c, g in sorted(rows, key=lambda x: -len(x[0])):
        s = " ".join(ng)
        if any(g == g2 and s in l for l, g2 in longer):
            continue
        longer.append((s, g))
        keep.append((ng, c, g))
    keep.sort(key=lambda x: (-x[2], -x[1], -len(x[0])))
    return keep, per_group_lines


def signature_lines(per_group_lines, minw=4):
    """whole sentences repeated across main stories (or 3+ times over the mod)"""
    sc, sg = collections.Counter(), collections.defaultdict(set)
    for g, ls in per_group_lines.items():
        for t in ls:
            for sn in set(sentences(t)):
                if len(tokens(sn)) < minw:
                    continue
                k = " ".join(tokens(sn))
                sc[k] += 1
                sg[k].add(g)
    rows = [(k, sc[k], len(sg[k])) for k in sc if len(sg[k]) >= 2]
    rows.sort(key=lambda x: (-x[2], -x[1]))
    return rows


def repeated_choice_texts(packs):
    c, g = collections.Counter(), collections.defaultdict(set)
    for p in packs:
        for s in p["scripts"]:
            if s.is_version:
                continue
            for b in s.beats.values():
                for ch in b.get("choices") or []:
                    t = " ".join(tokens(text_of(ch.get("text"))))
                    if t:
                        c[t] += 1
                        g[t].add(s.id)
    return [(k, c[k], len(g[k])) for k in c if len(g[k]) >= 2]


# ----------------------------------------------------------------------------------------------------- balance rules (R5-balance.md, M1-M17)

THOUGHT_RX = re.compile(r"\((you think|думаешь)|\(думаешь:", re.I)


def is_thought(ln, text):
    """a player line that is an inner thought. Convention: the whole line is wrapped in *asterisks* or (parentheses), i.e. it
    starts with `*` or `(`; or it contains "(you think" / "(думаешь:"; or the line has `"thought": true`."""
    if not isinstance(ln, dict) or ln.get("who") != "player":
        return False
    if ln.get("thought"):
        return True
    t = text.strip()
    return t.startswith("(") or t.startswith("*") or bool(THOUGHT_RX.search(t))


def load_vocab(path=None):
    path = path or os.path.join(os.path.dirname(os.path.abspath(__file__)), "explicit_words.json")
    j = read_json(path) or {}
    if not j.get("explicit"):
        sys.stderr.write("note: %s not found or empty, using a short built-in word list\n" % path)
    return j.get("explicit") or ["cock", "cunt", "pussy", "fuck*", "cum*", "tits"], j.get("dirty") or ["cock", "cunt", "pussy", "fuck*", "cum*", "slut"]


def word_rx(words):
    parts = []
    for w in words:
        w = str(w).strip().lower()
        if not w or w.startswith("#"):
            continue
        star = w.endswith("*")
        body = re.escape(w.rstrip("*")).replace(r"\ ", r"\s+")
        parts.append(r"\b" + body + (r"\w*" if star else r"\b"))
    return re.compile("|".join(parts) if parts else r"(?!x)x", re.I)


def load_tags(packs, extra_path=None):
    """tags.json sidecar(s): {story id: {kinks, tone, hardSoft, lead, leadBeats, intensity, endTypes, afterglow}, "quests": {id: {kinks, order}}}
    -> (stories map, quests map, source files, draft?).  Keys starting with _ are comments (`"_draft": true` marks best guesses)."""
    stories, quests, srcs, draft = {}, {}, [], False
    paths = [os.path.join(p["path"], "tags.json") for p in packs] + ([extra_path] if extra_path else [])
    for f in paths:
        j = read_json(f) if os.path.exists(f) else None
        if not isinstance(j, dict):
            continue
        srcs.append(f)
        draft = draft or bool(j.get("_draft"))
        for k, v in j.items():
            if k == "quests" and isinstance(v, dict):
                quests.update(v)
            elif not k.startswith("_") and isinstance(v, dict):
                stories[k] = v
    return stories, quests, srcs, draft


def stage_key(when):
    """sort key from a start's `when.stage`: 20 -> 20, '<20' -> 19.5, '>=30' -> 30, ['>=40','<60'] -> 40"""
    st = when.get("stage") if isinstance(when, dict) else None
    vals = st if isinstance(st, list) else [st]
    lows, highs = [], []
    for v in vals:
        m = re.match(r"\s*(<=|>=|<|>|=)?\s*(\d+)", str(v)) if v is not None else None
        if not m:
            continue
        n, op = int(m.group(2)), m.group(1) or "="
        (highs if op in ("<", "<=") else lows).append(n - 0.5 if op == "<" else n + 0.5 if op == ">" else n)
    return min(lows) if lows else (min(highs) if highs else 0)


def story_order(packs, results, tag_quests):
    """-> [(quest id, [main results in play order])]; order from tags quests.<id>.order, else the lowest stage of the story's starts, then id.
    Stories without a quest are left out of the series (they have no order)."""
    mains = {(r["pack"], r["id"]): r for r in results if not r["version"]}
    out = []
    for p in packs:
        stage = {}
        for qid, qd in p["quests"].items():
            for st in qd.get("starts") or []:
                sid = st.get("story") if isinstance(st, dict) else None
                if sid:
                    stage[sid] = min(stage.get(sid, 1e9), stage_key(st.get("when")))
        qids = list(p["quests"].keys()) + [q for q in tag_quests if q not in p["quests"]]
        for qid in qids:
            ids = [k[1] for k, v in mains.items() if k[0] == p["name"] and v["quest"] == qid]
            order = (tag_quests.get(qid) or {}).get("order")
            if isinstance(order, list):
                seq = [x for x in order if (p["name"], x) in mains] + sorted(x for x in ids if x not in order)
            else:
                seq = sorted(ids, key=lambda x: (stage.get(x, 1e9), x))
            seq = [mains[(p["name"], x)] for x in dict.fromkeys(seq)]
            if seq:
                out.append((qid, seq))
    return out


def max_run(vals, pred):
    best = cur = 0
    for v in vals:
        cur = cur + 1 if pred(v) else 0
        best = max(best, cur)
    return best


def parse_quests_md(path):
    """QUESTS.md -> {quest heading: set(kink numbers)} from the `**Кинки ...**: 1, 2, 28*` lines (the heading is the latest `## ` one)"""
    out, head, lines = {}, None, []
    try:
        with open(path, encoding="utf-8-sig") as f:
            lines = f.read().splitlines()
    except Exception:
        return out
    i = 0
    while i < len(lines):
        l = lines[i]
        if l.startswith("## "):
            head = re.sub(r"^##\s*[\d.]*\s*", "", l).strip()
        if "**Кинки" in l and head:
            blk = [l]
            i += 1
            while i < len(lines) and lines[i].strip() and not lines[i].startswith("#"):
                blk.append(lines[i])
                i += 1
            txt = " ".join(blk).split("**:", 1)[-1]
            out.setdefault(head, set()).update(int(n) for n in re.findall(r"\d+", txt) if 1 <= int(n) <= 99)
            continue
        i += 1
    return out


BAL = {"rows": [], "extra": {}}


def results_balance(results):
    return BAL


def status_range(v, g, y):
    """GREEN inside g, YELLOW inside y, else RED"""
    if g[0] <= v <= g[1]:
        return "GREEN"
    return "YELLOW" if y[0] <= v <= y[1] else "RED"


def balance_section(args, packs, scenes, results, ngr, ktags, kink_names, tags, tag_quests, tag_srcs, tag_draft):
    vocab = load_vocab(args.vocab)
    EXPL_RX, DIRTY_RX = word_rx(vocab[0]), word_rx(vocab[1])
    rows = []
    BAL["rows"] = rows

    def add(rule, metric, scope, value, target, status, num=None):
        rows.append({"rule": rule, "metric": metric, "scope": scope, "value": str(value), "target": target, "status": status, "number": num})

    mains = [r for r in results if not r["version"]]
    byid = {(r["pack"], r["id"]): r for r in results}
    tg = lambda r, k: (tags.get(r["main"]) or {}).get(k)
    is_sex = lambda r: any(r["_beat_explicit"].values())
    sex = [r for r in mains if is_sex(r)]
    names = {}
    for p in packs:
        for k, n in p["npcs"].items():
            if isinstance(n, dict) and n.get("id"):
                names[n["id"]] = n
    nm = lambda r, role: (names.get((r["cast"] or {}).get(role)) or {}).get("name") or role

    # ---- per story numbers
    S = {}
    for r in results:
        beats = r["_s"].beats
        wb, tb, pl, tot, th = {}, {}, 0, 0, 0
        dly, dnp, xw = {}, {}, {}
        for bid, b in beats.items():
            wb[bid] = tb[bid] = dly[bid] = dnp[bid] = 0
            xw[bid] = False
            for ln in b.get("say") or []:
                if not isinstance(ln, dict):
                    continue
                who = str(ln.get("who", ""))
                t = text_of(ln.get("text")).replace("’", "'")
                wb[bid] += len(tokens(t))
                tot += 1
                if EXPL_RX.search(t):
                    xw[bid] = True
                thought = is_thought(ln, t)
                if who == "player":
                    pl += 1
                    th += thought
                    tb[bid] += thought
                if who != "narrator" and not thought and DIRTY_RX.search(t):
                    (dly if who == "player" else dnp)[bid] += 1
        sexb = [b for b, e in r["_beat_explicit"].items() if e]
        paths = r["_paths"]
        d = {"pl_lines": pl, "tot_lines": tot, "thoughts": th, "sexb": sexb, "paths": paths}
        if paths:
            pw = [sum(wb[b] for b in p) for p in paths]
            d.update(w_min=min(pw), w_max=max(pw), w_avg=statistics.mean(pw), b_avg=statistics.mean(len(p) for p in paths),
                     b_min=min(len(p) for p in paths), b_max=max(len(p) for p in paths))
            mp = [sum(1 for b in p if isinstance(beats[b].get("choices"), list) and len(beats[b]["choices"]) >= 2) for p in paths]
            d.update(m_min=min(mp), m_max=max(mp))
            d["tpb_min"] = min(sum(tb[b] for b in p) / len(p) for p in paths)
            d["dirty_pl_min"] = min(sum(dly[b] for b in p if b in sexb) for p in paths)
            d["dirty_np_min"] = min(sum(dnp[b] for b in p if b in sexb) for p in paths)
        d["dirty_beats"] = sum(1 for b in sexb if dly[b] + dnp[b] > 0)
        d["xw_beats"] = sum(1 for b in sexb if xw[b])
        S[(r["pack"], r["id"])] = d
    BAL["extra"]["per_story"] = {"%s/%s" % k: {x: y for x, y in v.items() if x not in ("paths", "sexb")} for k, v in S.items()}
    sx = lambda r: S[(r["pack"], r["id"])]

    out = []
    A = out.append
    A("## 11. Balance rules\n")
    A("Rules and thresholds of `docs/design/R5-balance.md` (M1-M17, B1-B20). Scope: main stories (versions only in M12); "
      "a sex beat is a beat whose scene has an explicit act. Status GREEN / YELLOW / RED. Sex stories here: %d of %d main stories.\n" % (len(sex), len(mains)))
    if tag_srcs:
        A("Tags: %s%s.\n" % (", ".join(tag_srcs), " (**DRAFT**: best guesses, not the author's decisions)" if tag_draft else ""))
    else:
        A("_No tags.json (pack folder or --tags): tone, afterglow, end types, intensity and the kinks rules use heuristics or are skipped._\n")
    A("Inner-thought convention (player lines): a line is a thought when it starts with `*` or `(` (wrapped in `*asterisks*` or `(parentheses)`), "
      "contains `(you think` / `(думаешь:`, or has `\"thought\": true`. Dirty and explicit word lists: `tools/explicit_words.json`.\n")

    # ---- M1 / M2
    for r in sex:
        d = sx(r)
        if not d.get("paths"):
            continue
        add("B1", "M1 words per path (avg)", r["id"], "%.0f (min %d, max %d)" % (d["w_avg"], d["w_min"], d["w_max"]), "700-1200",
            status_range(d["w_avg"], (700, 1200), (550, 1500)), d["w_avg"])
        if d["w_min"] < 450:
            add("B1", "M1 words on the shortest path", r["id"], d["w_min"], ">= 450", "YELLOW", d["w_min"])
        add("B2", "M1 beats per path (avg)", r["id"], "%.1f (min %d, max %d)" % (d["b_avg"], d["b_min"], d["b_max"]), "10-16",
            status_range(d["b_avg"], (10, 16), (8, 18)), d["b_avg"])
    sizes = collections.Counter()
    for r in mains:
        for b in r["_s"].beats.values():
            if isinstance(b.get("choices"), list) and len(b["choices"]) >= 2:
                sizes[len(b["choices"])] += 1
        d = sx(r)
        if not d.get("paths"):
            continue
        lo, hi = d["m_min"], d["m_max"]
        st = "RED" if lo == 0 or hi >= 6 else ("YELLOW" if lo == 1 or hi == 5 else "GREEN")
        add("B3", "M2 choice points per path", r["id"], "%d-%d" % (lo, hi), "2-4 on every path", st, hi)
    tm = sum(sizes.values())
    if tm:
        add("B3", "M2 two-option menus", "guild", "%s (%s)" % (pct(sizes[2], tm), ", ".join("%d-way: %d" % x for x in sorted(sizes.items()))), ">= 60%",
            "GREEN" if sizes[2] / tm >= 0.6 else "YELLOW" if sizes[2] / tm >= 0.4 else "RED", 100.0 * sizes[2] / tm)
        big = sum(v for k, v in sizes.items() if k > 4)
        if big:
            add("B3", "M2 menus with more than 4 options", "guild", big, "0", "RED", big)

    # ---- M3 lead
    def lead_of(r):
        t = tg(r, "lead")
        if t in ("player", "npc", "shift"):
            return t
        for b in r["_s"].beats.values():  # the first menu that writes osvg.me.lead: +1 and -1 on different options = the player chooses who leads
            ch = b.get("choices") if isinstance(b.get("choices"), list) else []
            sg = {str((c.get("sets") or {}).get("osvg.me.lead", "")).strip()[:1] for c in ch if isinstance(c, dict)} & {"+", "-"}
            if sg:
                if len(sg) == 2:
                    return "shift"
                break
        return {"mixed": "shift", "player": "player", "npc": "npc"}.get(r["lead"])
    leads = {(r["pack"], r["id"]): lead_of(r) for r in results}
    lead_v = lambda r: leads[(r["pack"], r["id"])] if not r["version"] else (leads.get((r["pack"], r["main"])) or leads[(r["pack"], r["id"])])
    msex = [r for r in sex if lead_v(r)]
    fver = [r for r in results if r["version"] and (r["player_sex"] == "F" or r["pairing"] == "FF") and (r["pack"], r["main"]) in byid and is_sex(byid[(r["pack"], r["main"])])]

    def shares(rs):
        c = collections.Counter(lead_v(r) for r in rs)
        return {k: 100.0 * c[k] / len(rs) for k in ("player", "npc", "shift")} if rs else None
    sm, sf = shares(msex), shares(fver)
    for who, sh, n in (("M player", sm, len(msex)), ("F player", sf, len(fver))):
        if not sh:
            continue
        for k, g, y in (("player", (35, 45), (25, 55)), ("npc", (35, 45), (25, 55)), ("shift", (15, 25), (10, 30))):
            add("B5", "M3 share where %s leads" % k, "guild, " + who, "%.0f%% of %d" % (sh[k], n), "%d-%d%%" % g, status_range(sh[k], g, y), sh[k])
    if sm and sf:
        dd = abs(sm["player"] - sf["player"])
        add("B5", "M3 'player leads' M vs F", "guild", "%.0f pp" % dd, "<= 10 pp", "GREEN" if dd <= 10 else "YELLOW" if dd <= 20 else "RED", dd)
    series = story_order(packs, results, tag_quests)
    ordered = {r["id"] for _, seq in series for r in seq}
    unordered = [r["id"] for r in sex if r["id"] not in ordered]
    for qid, seq in series:
        ls = [lead_v(r) if is_sex(r) else None for r in seq]
        npc_run, pl_run = max_run(ls, lambda x: x == "npc"), max_run(ls, lambda x: x == "player")
        add("B4", "M3 NPC leads in a row", "quest " + qid, "%d (%s)" % (npc_run, " > ".join("%s:%s" % (r["id"].replace("osvg-col-", ""), l or "-") for r, l in zip(seq, ls))),
            "<= 2", "GREEN" if npc_run <= 2 else "YELLOW" if npc_run == 3 else "RED", npc_run)
        add("B4", "M3 player leads in a row", "quest " + qid, pl_run, "<= 3", "GREEN" if pl_run <= 3 else "YELLOW" if pl_run == 4 else "RED", pl_run)

    # ---- M4 voice
    for r in sex:
        d = sx(r)
        if not d["tot_lines"]:
            continue
        ps = 100.0 * d["pl_lines"] / d["tot_lines"]
        add("B6", "M4 player lines", r["id"], "%.0f%%" % ps, "20-35%", status_range(ps, (20, 35), (15, 45)), ps)
        if d["pl_lines"]:
            ts = 100.0 * d["thoughts"] / d["pl_lines"]
            add("B6", "M4 thoughts among player lines", r["id"], "%.0f%% (%d of %d)" % (ts, d["thoughts"], d["pl_lines"]), ">= 40%",
                "GREEN" if ts >= 40 else "YELLOW" if ts >= 20 else "RED", ts)
        else:
            add("B6", "M4 thoughts among player lines", r["id"], "no player lines", ">= 40%", "RED", 0)
        if "tpb_min" in d:
            add("B6", "M4 thoughts per beat (worst path)", r["id"], "%.2f" % d["tpb_min"], ">= 0.5",
                "GREEN" if d["tpb_min"] >= 0.5 else "YELLOW" if d["tpb_min"] >= 0.25 else "RED", d["tpb_min"])

    # ---- M5 dirty talk
    def hs(r):
        return tg(r, "hardSoft") or r["hard_soft"] or "hard"
    for r in sex:
        d = sx(r)
        if not d["sexb"]:
            continue
        sh = 100.0 * d["dirty_beats"] / len(d["sexb"])
        add("B7", "M5 sex beats with a spoken dirty line", r["id"], "%.0f%% (%d of %d)" % (sh, d["dirty_beats"], len(d["sexb"])), ">= 50%",
            "GREEN" if sh >= 50 else "YELLOW" if sh >= 30 else "RED", sh)
        if "dirty_pl_min" in d:
            hard = hs(r) == "hard"
            v = d["dirty_pl_min"]
            st = ("GREEN" if v >= 3 else "YELLOW" if v >= 1 else "RED") if hard else ("GREEN" if v >= 1 else "RED")
            add("B7", "M5 dirty lines by the player (worst path, %s)" % ("hard" if hard else "soft"), r["id"], v, ">= 3 hard / >= 1 soft", st, v)
            v = d["dirty_np_min"]
            add("B7", "M5 dirty lines by the partner (worst path)", r["id"], v, ">= 4", "GREEN" if v >= 4 else "YELLOW" if v >= 2 else "RED", v)

    # ---- M6 ends
    GRADE_ID = {"pass", "passed", "fail", "failed", "excellent", "early", "late", "held", "held-assisted", "broke", "broke-penalty", "dismissed", "marked"}
    GRADE_TX = re.compile(r"\b(report|ledger|mark|grade|acceptable|note that)", re.I)

    def end_type(r, bid):
        et = (tg(r, "endTypes") or {}).get(bid)
        if et:
            return et
        b = r["_s"].beats[bid]
        txt = " ".join(text_of(l.get("text")) for l in b.get("say") or [] if isinstance(l, dict))
        if bid in GRADE_ID or bid.startswith("answered") or GRADE_TX.search(txt):
            return "grade"
        if tg(r, "afterglow") in ("morning", "sleep") or re.search(r"morning|tea|sleep", bid):
            return "tender"
        return "unknown"
    ends = {r["id"]: [(e, end_type(r, e)) for e in r["endings"]] for r in sex}
    gstories = [rid for rid, es in ends.items() if es and sum(1 for _, t in es if t == "grade") * 2 >= len(es)]
    if sex:
        sh = 100.0 * len(gstories) / len(sex)
        add("B8", "M6 stories that end on a grade", "guild", "%.0f%% (%s)" % (sh, ", ".join(x.replace("osvg-col-", "") for x in gstories) or "none"), "<= 33%",
            "GREEN" if sh <= 33 else "YELLOW" if sh <= 50 else "RED", sh)
    npcl = [r for r in sex if lead_v(r) == "npc"]
    tc = collections.Counter(t for r in npcl for _, t in ends[r["id"]])
    tt = sum(tc.values())
    if tt:
        known = {k: v for k, v in tc.items() if k != "unknown"}
        top = 100.0 * max(known.values()) / tt if known else 0
        if len(known) >= 3 and top <= 40:
            st = "GREEN"
        elif len(known) == 0:
            st = "YELLOW"
        else:
            st = "RED" if len(known) <= 1 else "YELLOW"
        add("B8", "M6 end types in NPC-led stories", "guild", ", ".join("%s %d" % x for x in tc.most_common()), ">= 3 types, none > 40%", st, len(known))
        if tc.get("unknown", 0) / tt > 0.3:
            add("B8", "M6 end types unknown", "guild", pct(tc["unknown"], tt), "<= 30% (fill endTypes in tags.json)", "YELLOW", 100.0 * tc["unknown"] / tt)

    # ---- M7 cast load / voices
    cast_st, line_by, toks = collections.Counter(), collections.Counter(), collections.defaultdict(collections.Counter)
    all_lines = 0
    for r in mains:
        for role in set((r["cast"] or {}).keys()):
            if is_sex(r):
                cast_st[nm(r, role)] += 1
        for bid, who, t in r["lines_data"]:
            all_lines += 1
            if who in ("narrator", "player") or not who:
                continue
            if who == "partner" and r["cast"]:
                who = next(iter(r["cast"]))
            line_by[nm(r, who)] += 1
            toks[nm(r, who)].update(w for w in tokens(t) if w not in STOP)
    for n_, c in cast_st.most_common():
        sh = 100.0 * c / len(sex)
        add("B9", "M7 share of sex stories with this NPC", n_, "%.0f%% (%d of %d)" % (sh, c, len(sex)), "<= 35%", "GREEN" if sh <= 35 else "YELLOW" if sh <= 50 else "RED", sh)
    for n_, c in line_by.most_common():
        sh = 100.0 * c / max(1, all_lines)
        add("B9", "M7 share of all lines (narrator and player lines included in the total)", n_, "%.0f%% (%d)" % (sh, c), "<= 30%", "GREEN" if sh <= 30 else "YELLOW" if sh <= 40 else "RED", sh)
    voices = [n_ for n_, c in line_by.items() if c >= 20]
    if len(voices) >= 2:
        skip = set(w for n_ in line_by for w in tokens(n_)) | {"professor", "master", "wizard"}
        df = collections.Counter(w for n_ in voices for w in toks[n_])
        top = {}
        for n_ in voices:
            tot = sum(toks[n_].values())
            sc = {w: (c / tot) * math.log(len(voices) / df[w]) for w, c in toks[n_].items() if w not in skip and len(w) > 2}
            top[n_] = {w for w, v in sorted(sc.items(), key=lambda x: -x[1])[:30] if v > 0}
        for i, a in enumerate(voices):
            for b in voices[i + 1:]:
                u = top[a] | top[b]
                j = len(top[a] & top[b]) / len(u) if u else 0
                add("B10", "M7 voice overlap (Jaccard of top-30 own words)", "%s / %s" % (a, b), "%.2f" % j, "<= 0.35", "GREEN" if j <= 0.35 else "YELLOW" if j <= 0.5 else "RED", j)
    unused = [k for k, n in names.items() if n.get("name") not in line_by and n.get("name") not in cast_st]
    if unused:
        add("B9", "M7 NPCs of quests.json with no scene", "pack", ", ".join(names[k].get("name", k) for k in unused), "report", "INFO")

    # ---- M8 afterglow
    if sex:
        withtail = [r for r in sex if (r["tail_after_explicit"] or 0) >= 1]
        sh = 100.0 * len(withtail) / len(sex)
        add("B11", "M8 stories with a beat after the last sex beat", "guild", "%.0f%% (%d of %d)" % (sh, len(withtail), len(sex)), ">= 60%",
            "GREEN" if sh >= 60 else "YELLOW" if sh >= 40 else "RED", sh)
        ag = collections.Counter(tg(r, "afterglow") for r in sex if tg(r, "afterglow"))
        if ag:
            add("B11", "M8 afterglow types", "guild", ", ".join("%s %d" % x for x in ag.most_common()), ">= 3 types", "GREEN" if len(ag) >= 3 else "YELLOW" if len(ag) == 2 else "RED", len(ag))

    # ---- M9 poses / M10 acts
    sexbeats = [(r, b) for r in sex for b in sx(r)["sexb"]]
    if sexbeats:
        n = len(sexbeats)
        pc = collections.Counter(c for r, b in sexbeats for c in r["_beat_info"][b]["poses"])
        for c, g, y, lo in (("standing", 45, 60, False), ("furniture", 15, 5, True), ("lying", 20, 10, True)):
            v = 100.0 * pc[c] / n
            st = ("GREEN" if v >= g else "YELLOW" if v >= y else "RED") if lo else ("GREEN" if v <= g else "YELLOW" if v <= y else "RED")
            add("B12", "M9 %s beats" % c, "guild", "%.0f%% (%d of %d)" % (v, pc[c], n), (">= %d%%" if lo else "<= %d%%") % g, st, v)
        add("B12", "M9 pose classes over the guild", "guild", ", ".join("%s %d" % x for x in pc.most_common()) or "-", "report", "INFO")
        sc = collections.Counter(r["_beat_info"][b]["scene"] for r, b in sexbeats)
        top, tn = sc.most_common(1)[0]
        v = 100.0 * tn / n
        add("B12", "M9 most used scene", "guild", "%s %.0f%%" % (top, v), "<= 10%", "GREEN" if v <= 10 else "YELLOW" if v <= 15 else "RED", v)
        for r in sex:
            pp = r["path_max_ids"] or []
            cl = {c for b in pp if r["_beat_explicit"].get(b) for c in r["_beat_info"][b]["poses"]}
            add("B12", "M9 pose classes on the longest path", r["id"], "%d (%s)" % (len(cl), ", ".join(sorted(cl))), ">= 3",
                "GREEN" if len(cl) >= 3 else "YELLOW" if len(cl) == 2 else "RED", len(cl))
        cc = collections.Counter(c for r, b in sexbeats for c in r["_beat_info"][b]["cats"])
        big = [c for c, k in cc.items() if 100.0 * k / n >= 3]
        add("B13", "M10 act categories with >= 3% of sex beats", "guild", "%d (%s)" % (len(big), ", ".join("%s %.0f%%" % (c, 100.0 * cc[c] / n) for c, _ in cc.most_common(8))),
            ">= 6", "GREEN" if len(big) >= 6 else "YELLOW" if len(big) >= 4 else "RED", len(big))
        if cc:
            c, k = cc.most_common(1)[0]
            v = 100.0 * k / n
            add("B13", "M10 most common act category", "guild", "%s %.0f%%" % (c, v), "<= 35%", "GREEN" if v <= 35 else "YELLOW" if v <= 45 else "RED", v)
        ob = [(r, b) for r, b in sexbeats if r["_beat_info"][b]["oral"]]
        if len(ob) >= 4:
            for k, lab in (("oral_give", "player gives"), ("oral_get", "player receives")):
                v = 100.0 * sum(1 for r, b in ob if r["_beat_info"][b][k]) / len(ob)
                add("B13", "M10 oral beats where the %s" % lab, "guild", "%.0f%% of %d oral beats" % (v, len(ob)), ">= 25%",
                    "GREEN" if v >= 25 else "YELLOW" if v >= 10 else "RED", v)
        else:
            add("B13", "M10 oral beats", "guild", "%d (fewer than 4: direction not rated)" % len(ob), ">= 4", "INFO")

    # ---- M11 tone
    tones = [tg(r, "tone") for r in sex if tg(r, "tone")]
    if tones:
        c = collections.Counter(tones)
        top = 100.0 * max(c.values()) / len(tones)
        st = "GREEN" if len(c) >= 4 and top <= 35 else "RED" if len(c) <= 2 or top > 50 else "YELLOW"
        add("B14", "M11 tones", "guild", ", ".join("%s %d" % x for x in c.most_common()), ">= 4 tones, none > 35%", st, len(c))
        tp = 100.0 * (c.get("tender", 0) + c.get("playful", 0)) / len(tones)
        add("B14", "M11 tender + playful", "guild", "%.0f%%" % tp, ">= 20%", "GREEN" if tp >= 20 else "YELLOW" if tp >= 12 else "RED", tp)
    else:
        add("B14", "M11 tones", "guild", "no `tone` tags", "needs tags.json", "INFO")

    # ---- M12 parity
    if fver:
        clones, male = 0, 0
        for v in fver:
            m = byid[(v["pack"], v["main"])]
            a = [w for _, _, t in m["lines_data"] for w in tokens(t)]
            b = [w for _, _, t in v["lines_data"] for w in tokens(t)]
            ratio = difflib.SequenceMatcher(None, a, b, autojunk=False).ratio() if a and b else 0
            same_cast = set((m["cast"] or {}).values()) == set((v["cast"] or {}).values())
            clone = ratio >= 0.85 and same_cast
            clones += clone
            hasm = any(i.get("npc_male") for i in v["_beat_info"].values()) or any(
                (names.get(i) or {}).get("female") is False for i in (v["cast"] or {}).values())
            male += hasm
            add("B15", "M12 F version text similarity to its main", v["id"], "%.2f%s" % (ratio, " (clone)" if clone else ""), "< 0.85", "INFO", ratio)
        nc = 100.0 * (len(fver) - clones) / len(fver)
        add("B15", "M12 F stories that are not clones of the MF text", "guild", "%.0f%% (%d of %d)" % (nc, len(fver) - clones, len(fver)), ">= 33%",
            "GREEN" if nc >= 33 else "YELLOW" if nc >= 15 else "RED", nc)
        add("B15", "M12 F stories with a male NPC", "guild", male, ">= 1 (if 3+ stories)", ("GREEN" if male >= 1 else "RED") if len(fver) >= 3 else "INFO", male)
    else:
        add("B15", "M12 F-player versions", "guild", "none found", "report", "INFO")
    add("B15", "M12 M-player stories where the lead can shift", "guild", ", ".join(r["id"] for r in sex if lead_v(r) == "shift") or "none", ">= 1", "INFO")

    # ---- M13 intensity
    HARDK, PUBK = {9, 10, 13, 17, 44, 51}, {14, 16}

    def intensity(r):
        t = tg(r, "intensity")
        if isinstance(t, int):
            return t
        ks = ktags.get(r["id"], set())
        return (1 if hs(r) == "soft" else 3) + bool(ks & HARDK) + bool(ks & PUBK)
    for qid, seq in series:
        flags = [hs(r) if is_sex(r) else "none" for r in seq]
        run = max_run(flags, lambda x: x == "hard")
        add("B16", "M13 hard stories in a row", "quest " + qid, "%d (%s)" % (run, " > ".join(flags)), "<= 3", "GREEN" if run <= 3 else "YELLOW" if run == 4 else "RED", run)
        iv = [intensity(r) for r in seq if is_sex(r)]  # rests (stories without sex) do not count as the finale
        if len(iv) >= 2:
            fin, before = iv[-1], max(iv[:-1])
            add("B16", "M13 intensity of the last story vs the peak before", "quest " + qid, "%d vs %d (%s)" % (fin, before, ", ".join(map(str, iv))), "last >= peak",
                "GREEN" if fin >= before else "YELLOW", fin - before)

    # ---- M14 release
    def rel(b, who_player):
        c = b.get("climax")
        if isinstance(c, str):
            return c in ("now", "allow")
        if isinstance(c, dict):
            return any((k == "player") == who_player and v in ("now", "allow") for k, v in c.items())
        return False
    nofin = []
    for r in sex:
        bs = r["_s"].beats
        ld = lead_v(r)
        if ld == "player" and not any(rel(b, False) for b in bs.values()):
            add("B17", "M14 player-led story where the partner never climaxes", r["id"], "no partner `now`/`allow`", "at least one path", "YELLOW")
        if ld == "npc" and r["_paths"]:
            nofin.append(sum(1 for p in r["_paths"] if not any(rel(bs[b], True) for b in p)) / len(r["_paths"]))
    if nofin:
        v = 100.0 * statistics.mean(nofin)
        add("B17", "M14 paths without a release for the player, NPC-led stories", "guild", "%.0f%% (mean over %d stories)" % (v, len(nofin)), "10-20%",
            status_range(v, (10, 20), (0, 30)), v)

    # ---- M15 motif
    BODY = {"wrists", "face", "throat", "hair", "mouth", "cock", "cunt", "lap", "knees", "hips", "chest", "sits", "pins", "bends"}
    mot = [(" ".join(ng), c, g) for ng, c, g in ngr if BODY & set(ng)]
    mg = max([g for _, _, g in mot] or [0])
    add("B18", "M15 body phrase in several stories", "guild", "; ".join("\"%s\" in %d stories" % (p, g) for p, c, g in mot[:5]) or "none", "<= 2 stories",
        "GREEN" if mg <= 2 else "YELLOW" if mg == 3 else "RED", mg)

    # ---- M16 kinks
    qk, mode = {}, "pack stories"
    if args.quests_md and os.path.exists(args.quests_md):
        qk = parse_quests_md(args.quests_md)
        mode = "design quests (%s)" % os.path.basename(args.quests_md)
    else:
        for r in sex:
            if r["id"] in ktags:
                qk[r["id"]] = ktags[r["id"]]
    stars = {n for n, nmx in kink_names.items() if "*" in nmx}
    if qk:
        home = collections.Counter(k for v in qk.values() for k in v)
        d13 = 100.0 * sum(1 for v in qk.values() if 13 in v) / len(qk)
        add("B19", "M16 dubcon (13) share", mode, "%.0f%% of %d" % (d13, len(qk)), "<= 50%", "GREEN" if d13 <= 50 else "YELLOW" if d13 <= 70 else "RED", d13)
        allt = sum(len(v) for v in qk.values())
        bs = 100.0 * sum(1 for v in qk.values() for k in v if k in {34, 35, 37, 39, 42}) / max(1, allt)
        add("B19", "M16 body kinks (34, 35, 37, 39, 42) among all tags", mode, "%.0f%%" % bs, ">= 30%", "GREEN" if bs >= 30 else "YELLOW" if bs >= 20 else "RED", bs)
        if args.quests_md:
            zero = [k for k in kink_names if k not in home]
            add("B19", "M16 kinks with no home", mode, ", ".join(map(str, zero)) or "none", "0", "RED" if zero else "GREEN", len(zero))
            one = sorted(k for k in stars if home.get(k, 0) == 1)
            add("B19", "M16 `*` kinks with a single home", mode, ", ".join(map(str, one)) or "none", "0", "YELLOW" if one else "GREEN", len(one))
        else:
            add("B19", "M16 kinks with no home in this pack", mode, "%d of %d (a pack is one guild: not rated, use --quests-md for the whole mod)" % (
                len([k for k in kink_names if k not in home]), len(kink_names)), "report", "INFO")
    else:
        add("B19", "M16 kinks", mode, "no kink tags (tags.json `kinks`) and no --quests-md", "needs tags", "INFO")

    # ---- M17 ramp
    for r in sex:
        v = r["first_explicit"]
        if v is None:
            continue
        v *= 100
        add("B20", "M17 first sex beat, % into the path", r["id"], "%.0f%%" % v, "15-40%", "GREEN" if 15 <= v <= 40 else "YELLOW" if 10 <= v <= 55 else "RED", v)

    # ---- explicitness proxy
    xs = [(r, sx(r)) for r in sex if sx(r)["sexb"]]
    for r, d in xs:
        add("-", "X1 sex beats with an explicit word", r["id"], "%s (%d of %d)" % (pct(d["xw_beats"], len(d["sexb"])), d["xw_beats"], len(d["sexb"])), "no threshold", "INFO", 100.0 * d["xw_beats"] / len(d["sexb"]))
    if xs:
        a, b = sum(d["xw_beats"] for _, d in xs), sum(len(d["sexb"]) for _, d in xs)
        add("-", "X1 sex beats with an explicit word", "guild", "%s (%d of %d)" % (pct(a, b), a, b), "no threshold", "INFO", 100.0 * a / b)

    # ---- output
    order = {"RED": 0, "YELLOW": 1, "GREEN": 2, "INFO": 3}
    cnt = collections.Counter(x["status"] for x in rows)
    A("**%d rules rated: %d RED, %d YELLOW, %d GREEN** (plus %d info rows).\n" % (len(rows) - cnt["INFO"], cnt["RED"], cnt["YELLOW"], cnt["GREEN"], cnt["INFO"]))
    if unordered:
        A("Sex stories outside any quest order (no start in quests.json, no tags `quests.<id>.order`): %s. They count in the shares but not in the series (B4, B16).\n" % ", ".join(unordered))
    A("### Findings (RED first)\n")
    bad = [x for x in sorted(rows, key=lambda x: order[x["status"]]) if x["status"] in ("RED", "YELLOW")]
    A("\n".join("%s %s: %s %s (%s target %s)  " % (x["status"], x["scope"], x["metric"], x["value"], x["rule"], x["target"]) for x in bad) + "\n" if bad else "_Nothing red or yellow._\n")
    A("### All rules\n")
    A(md_table(["rule", "metric", "scope", "value", "target", "status"], [[x["rule"], x["metric"], x["scope"], x["value"], x["target"], x["status"]] for x in rows]))
    A("### Per story numbers\n")
    tr = []
    for r in mains:
        d = sx(r)
        if not d.get("paths"):
            continue
        tr.append([r["id"], "sex" if is_sex(r) else "-", "%d / %.0f / %d" % (d["w_min"], d["w_avg"], d["w_max"]), "%.1f" % d["b_avg"], "%d-%d" % (d["m_min"], d["m_max"]),
                   pct(d["pl_lines"], d["tot_lines"]), pct(d["thoughts"], d["pl_lines"]), "%.2f" % d["tpb_min"],
                   pct(d["dirty_beats"], len(d["sexb"])) if d["sexb"] else "-", pct(d["xw_beats"], len(d["sexb"])) if d["sexb"] else "-",
                   lead_v(r) or "-", hs(r) if is_sex(r) else "-"])
    A(md_table(["story", "sex", "words per path min / avg / max", "beats per path avg", "choice points per path", "player lines", "thoughts of player lines",
                "thoughts per beat (worst path)", "sex beats with dirty talk", "sex beats with explicit word", "leads", "hard/soft"], tr))
    return "\n".join(out) + "\n"


# ----------------------------------------------------------------------------------------------------- build the data

def build(args):
    packs = [load_pack(p) for p in args.packs]
    scenes, smeta = ({}, {"note": "scenes skipped"}) if args.no_scenes else load_scenes(args)
    results = []
    for p in packs:
        names = {}
        for k, n in p["npcs"].items():
            names[k] = n.get("name", k) if isinstance(n, dict) else k
        p["npc_names"] = names
        for s in p["scripts"]:
            r = analyse_script(s, scenes, names)
            r["hard_soft"], r["hard_soft_src"] = hard_soft(s)
            r["cast"] = {k: (v or {}).get("id") for k, v in (s.cast or {}).items()}
            r["story_text_only"] = False
            r["_s"] = s
            results.append(r)
    return packs, scenes, smeta, results


def render(args, packs, scenes, smeta, results):
    md = []
    A = md.append
    mains = [r for r in results if not r["version"]]
    groups = collections.defaultdict(list)
    for r in results:
        groups[(r["pack"], r["main"])].append(r)

    A("# Mod metrics\n")
    A("Packs: %s. Scripts: %d (%d main stories, %d versions). Scene data: %s.\n" % (
        ", ".join(p["name"] for p in packs), len(results), len(mains), len(results) - len(mains),
        "%d installed scenes (%d mods scanned)" % (smeta.get("scenes", 0), smeta.get("mods_scanned", 0)) if scenes else "not loaded"))
    errs = [e for p in packs for e in p["errors"]]
    if errs:
        A("Pack warnings: " + "; ".join(errs) + "\n")

    # ------------------------------------------------------------------ 1 structure
    A("## 1. Structure\n")

    def agg(rs):
        def s(k):
            return sum(r[k] for r in rs)
        paths = [r for r in rs if r["paths"]]
        return {
            "stories": len([r for r in rs if not r["version"]]), "versions": len([r for r in rs if r["version"]]),
            "beats": s("beats"), "choice_beats": s("choice_beats"), "forks": s("forks"), "choices": s("choices"),
            "paths": s("paths"),
            "avg_path": statistics.mean([r["path_avg"] for r in paths]) if paths else 0,
            "min_path": min([r["path_min"] for r in paths]) if paths else 0,
            "max_path": max([r["path_max"] for r in paths]) if paths else 0,
            "continuations": sum(len(r["continuations"]) for r in rs), "endings": s("endings") if False else sum(len(r["endings"]) for r in rs),
            "no_back": s("no_back"), "then": sum(len(r["then"]) for r in rs), "lines": s("lines"),
        }
    rows = []
    totals = {}
    for p in packs:
        rs = [r for r in results if r["pack"] == p["name"]]
        a = agg(rs)
        totals[p["name"]] = a
        rows.append([p["name"], a["stories"], a["versions"], a["beats"], a["choice_beats"], a["choices"],
                     fmt(a["forks"] / a["stories"] if a["stories"] else 0), a["paths"], fmt(a["avg_path"]), a["min_path"], a["max_path"],
                     a["continuations"], a["endings"], a["no_back"], a["then"]])
    if len(packs) > 1:
        a = agg(results)
        totals["TOTAL"] = a
        rows.append(["**TOTAL**", a["stories"], a["versions"], a["beats"], a["choice_beats"], a["choices"],
                     fmt(a["forks"] / a["stories"] if a["stories"] else 0), a["paths"], fmt(a["avg_path"]), a["min_path"], a["max_path"],
                     a["continuations"], a["endings"], a["no_back"], a["then"]])
    A(md_table(["pack", "stories", "versions", "beats", "choice beats", "choices", "forks/story", "paths", "avg beats/path",
                "shortest", "longest", "optional continuations", "ending beats", "noBack beats", "`then` links"], rows))
    A("_Counts beats, choices and paths over all scripts incl. versions (the M/F/FF/MM rewrites of a main story); stories = main scripts. "
      "Forks = beats with 2+ choices. Optional continuation = a choice within 3 beats of the end where one option runs 2+ beats longer than the shortest one._\n")

    A("### Per story\n")
    rows = []
    for r in results:
        rows.append([("" if not r["version"] else "↳ ") + r["id"], r["quest"] or "", r["pairing"] or "any", r["player_sex"], r["beats"], r["forks"], r["choices"],
                     r["paths"] if not r["paths_truncated"] else str(r["paths"]) + "+", fmt(r["path_avg"]), r["path_min"], r["path_max"],
                     len(r["continuations"]), len(r["endings"]), r["no_back"], r["lines"], r["words"]])
    A(md_table(["script", "quest", "pairing", "player", "beats", "forks", "choices", "paths", "avg", "min", "max", "contin.", "ends", "noBack", "lines", "words"], rows))
    bad = [r for r in results if r["unreachable"]]
    if bad:
        A("Unreachable beats: " + "; ".join("%s: %s" % (r["id"], ", ".join(r["unreachable"])) for r in bad) + "\n")
    cont_rows = [[r["id"], c["beat"], "%d vs %d beats left" % (c["short"], c["long"]), ", ".join(c["to"])] for r in results for c in r["continuations"]]
    if cont_rows:
        A("### Optional continuations\n")
        A(md_table(["script", "choice beat", "shortest vs longest option", "longer option leads to"], cont_rows))
    no_cont = [r["id"] for r in mains if not r["continuations"]]
    if no_cont:
        A("Main stories without an optional continuation: %s.\n" % ", ".join(no_cont))

    # quests
    qrows = []
    for p in packs:
        for qid, qd in p["quests"].items():
            sts = sorted({x["story"] for x in qd.get("starts") or [] if isinstance(x, dict) and x.get("story")})
            qrows.append([p["name"], qid, qd.get("type", ""), len(qd.get("stages") or []), len(qd.get("starts") or []), ", ".join(sts)])
    if qrows:
        A("### Quests\n")
        A(md_table(["pack", "quest", "type", "stages", "starts", "stories"], qrows))

    # ------------------------------------------------------------------ 2 pacing
    A("## 2. Pacing\n")
    rows = []
    for r in results:
        rows.append([r["id"], r["lines"], fmt(r["lines"] / r["beats"] if r["beats"] else 0), fmt(r["words"] / r["lines"] if r["lines"] else 0),
                     r["empty_beats"], pct(r["first_explicit"] * 100, 100) if r["first_explicit"] is not None else "-",
                     pct(r["first_choice"] * 100, 100) if r["first_choice"] is not None else "-",
                     r["tail_after_explicit"] if r["tail_after_explicit"] is not None else "-", r["explicit_beats"]])
    A(md_table(["script", "lines", "lines/beat", "words/line", "beats w/o lines", "first explicit beat (avg % into path)", "first choice (avg % into path)",
                "beats after last explicit (longest path)", "explicit scene beats"], rows))
    tl = sum(r["lines"] for r in results)
    tb = sum(r["beats"] for r in results)
    A("Mod: %.1f lines per beat, %.1f words per line." % (tl / tb if tb else 0, sum(r["words"] for r in results) / tl if tl else 0))
    A("")

    # ------------------------------------------------------------------ 3 scenes
    A("## 3. Scenes\n")
    if not scenes:
        A("_Scene data not loaded (--no-scenes or MO2 not found): only declared scene ids are counted._\n")
    use_beats = collections.Counter()
    use_groups = collections.defaultdict(set)
    use_pack_groups = collections.defaultdict(set)
    for r in results:
        for sc in r["scene_uses"]:
            k = sc.lower()
            use_beats[k] += 1
            use_groups[k].add((r["pack"], r["main"]))
    disp = {}
    for r in results:
        for sc in r["scene_uses"]:
            disp.setdefault(sc.lower(), sc)
    A("Distinct scenes used: **%d** over %d scene-beats.\n" % (len(use_beats), sum(use_beats.values())))
    rows = []
    for k, n in use_beats.most_common():
        g = use_groups[k]
        flag = "**shared**" if len(g) >= 2 else ""
        inst = "" if (not scenes or k in scenes) else "NOT INSTALLED"
        rec = scenes.get(k)
        kind = "" if not rec else ("explicit" if any(category_of(a["type"])[1] for a in rec["actions"]) else "neutral")
        rows.append([disp[k], kind, n, len(g), ", ".join(sorted(x[1] for x in g)), flag, inst])
    A("### Usage per scene id\n")
    A("explicit = the scene has a sexual act; neutral = standing / kissing / holding / idle.\n")
    A(md_table(["scene", "kind", "beats", "stories", "used in", "", ""], rows))
    shared = [(disp[k], sorted(x[1] for x in use_groups[k])) for k in use_beats if len(use_groups[k]) >= 2]
    A("**Same scene in 2+ stories: %d** of %d scenes.\n" % (len(shared), len(use_beats)))
    ni = [(r["id"], b) for r in results for b in r["not_installed"]]
    if ni:
        A("Beats whose scene (and fallbacks) are not installed: " + "; ".join("%s/%s" % x for x in ni) + "\n")

    # actions
    act_beats = collections.Counter()
    cat_beats = collections.Counter()
    for r in results:
        act_beats.update(r["action_beats"])
        cat_beats.update(r["cat_beats"])
    A("### Act categories (beats whose scene has the act; one beat counts once per category)\n")
    ex_total = sum(r["explicit_beats"] for r in results)
    rows = [[c, n, pct(n, max(1, sum(r["beats"] for r in results)))] for c, n in cat_beats.most_common()]
    A(md_table(["category", "beats", "of all beats"], rows))
    A("Explicit-scene beats: %d.\n" % ex_total)
    A("### OStim action types (beats)\n")
    A(md_table(["action type", "beats", "category"], [[t, n, category_of(t)[0]] for t, n in act_beats.most_common(40)]))
    # per story act mix
    cats_all = [c for c, _ in cat_beats.most_common(10)]
    rows = [[r["id"]] + [r["cat_beats"].get(c, 0) or "" for c in cats_all] for r in mains]
    A("### Act mix per main story (beats)\n")
    A(md_table(["story"] + cats_all, rows))

    # positions / furniture
    pos_c, pose_c, fur_c, pair_c = collections.Counter(), collections.Counter(), collections.Counter(), collections.Counter()
    for r in results:
        pos_c.update(r["positions"])
        pose_c.update(r["pose_tags"])
        fur_c.update(r["furniture"])
        pair_c.update(r["scene_pairings"])
    A("### Positions, poses, furniture\n")
    A("Actor positions (slot tags of the used scenes): " + (", ".join("%s %d" % x for x in pos_c.most_common()) or "-") + "\n")
    A("Pose tags: " + (", ".join("%s %d" % x for x in pose_c.most_common()) or "-") + "\n")
    A("Furniture (scene's furniture, else setup.furniture.type): " + (", ".join("%s %d" % x for x in fur_c.most_common()) or "-") + "\n")
    A("Scene actor mixes (M/F by slot): " + (", ".join("%s %d" % x for x in pair_c.most_common()) or "-") + "\n")

    # leads
    A("### Who leads\n")
    rows = []
    for r in results:
        d = r["doer"]
        rows.append([r["id"], r["lead"], r["lead_source"], ", ".join(r["dominant"]) if r["dominant"] else "", d.get("player", 0), d.get("npc", 0)])
    A(md_table(["script", "leads", "from", "setup.dominant", "explicit acts the player does", "explicit acts an NPC does"], rows))
    lc = collections.Counter(r["lead"] for r in mains)
    A("Main stories by lead: " + ", ".join("%s %d" % x for x in lc.most_common()) + ".\n")

    # pairing
    A("### Pairing coverage\n")
    rows = []
    for (pk, m), rs in sorted(groups.items()):
        pairs = sorted({r["pairing"] or "any" for r in rs})
        pls = sorted({r["pairing"] and ("%s-player" % r["player_sex"]) or "?" for r in rs})
        main = next((r for r in rs if not r["version"]), rs[0])
        rows.append([pk, m, ", ".join(pairs), ", ".join(sorted({"%s:%s" % (r["pairing"] or "any", r["player_sex"]) for r in rs}))])
    A(md_table(["pack", "story", "pairings", "pairing:player sex"], rows))
    pc = collections.Counter(r["pairing"] or "any" for r in results)
    A("Scripts by pairing: " + ", ".join("%s %d" % x for x in pc.most_common()) + ".\n")
    pcm = collections.Counter(("".join(sorted(r["pairing"], key=lambda c: "MF*C".find(c))) if r["pairing"] else "any") for r in mains)
    A("Main stories by pairing: " + ", ".join("%s %d" % x for x in pcm.most_common()) + ".\n")
    psx = collections.Counter(r["player_sex"] for r in results)
    A("Player sex (the sex of the scene slot the player seats in on the start beat): " + ", ".join("%s %d" % x for x in psx.most_common()) + ".\n")
    sets = {}
    for (pk, m), rs in groups.items():
        sets[m] = {r["pairing"] or "any" for r in rs}
    allp = set().union(*sets.values()) if sets else set()
    miss = [(m, sorted(allp - v)) for m, v in sets.items() if allp - v]
    if miss:
        A("Pairings the mod has but this story lacks: " + "; ".join("%s: %s" % x for x in miss) + ".\n")
    if not any("M" in (r["pairing"] or "") and "F" not in (r["pairing"] or "") for r in results) and results:
        A("No all-male pairing (MM) script exists anywhere in the loaded packs.\n")
    if not any(r["pairing"] and len(r["pairing"]) >= 3 for r in results) and results:
        A("No 3+ person script exists in the loaded packs.\n")

    # ------------------------------------------------------------------ 4 text
    A("## 4. Text\n")
    who_tot = collections.Counter()
    for r in results:
        who_tot.update(r["who"])
    tot_lines = sum(who_tot.values())
    narr = who_tot.get("narrator", 0)
    pl = who_tot.get("player", 0)
    npcl = tot_lines - narr - pl
    A("Lines: %d. Narrator %d (%s), player %d (%s), characters %d (%s). Narrator : character ratio %.2f.\n" % (
        tot_lines, narr, pct(narr, tot_lines), pl, pct(pl, tot_lines), npcl, pct(npcl, tot_lines), narr / max(1, pl + npcl)))
    rows = [[r["id"], r["lines"], pct(r["who"].get("narrator", 0), r["lines"]), pct(r["who"].get("player", 0), r["lines"]),
             pct(r["lines"] - r["who"].get("narrator", 0) - r["who"].get("player", 0), r["lines"])] for r in mains]
    A(md_table(["story", "lines", "narrator", "player", "characters"], rows))
    ngr, per_group_lines = ngram_stats(results)
    A("### Repeated phrases (3-5 words, in 2+ main stories)\n")
    A("Counted over the distinct lines of each main story, so a version that repeats its main story's text does not count twice. "
      "Stopword-only phrases left out; a phrase inside a longer one with the same reach is dropped.\n")
    A(md_table(["phrase", "stories", "occurrences"], [[" ".join(ng), g, c] for ng, c, g in ngr[:40]]))
    sig = signature_lines(per_group_lines)
    A("### Signature lines (a sentence of 4+ words repeated in 2+ main stories)\n")
    A(md_table(["sentence (normalised)", "stories", "occurrences"], [[k, g, c] for k, c, g in sig[:30]]))
    # within story repeated sentences
    within = collections.Counter()
    for g, ls in per_group_lines.items():
        wc = collections.Counter()
        for t in ls:
            for sn in sentences(t):
                if len(tokens(sn)) >= 4:
                    wc[" ".join(tokens(sn))] += 1
        for k, c in wc.items():
            if c >= 2:
                within[(g[1], k)] = c
    if within:
        A("Sentences repeated inside one story: " + "; ".join("%s: \"%s\" x%d" % (g, k, c) for (g, k), c in within.most_common(12)) + "\n")
    rc = repeated_choice_texts(packs)
    rc.sort(key=lambda x: (-x[2], -x[1]))
    if rc:
        A("### Choice texts used in 2+ stories\n")
        A(md_table(["choice text (normalised)", "stories", "uses"], [[k, g, c] for k, c, g in rc[:20]]))
    # openers
    first_words = collections.Counter()
    for g, ls in per_group_lines.items():
        for t in ls:
            tk = tokens(t)
            if len(tk) >= 2:
                first_words[" ".join(tk[:2])] += 1
    A("Most common line openers (first two words): " + ", ".join("\"%s\" %d" % x for x in first_words.most_common(10)) + ".\n")

    # ------------------------------------------------------------------ 5 climax
    A("## 5. Climax handling\n")
    rows = []
    for r in results:
        c = r["climax"]
        rows.append([r["id"], c.get("hold", 0), c.get("allow", 0), c.get("now", 0), c.get("onClimax", 0), c.get("story onClimax", 0), c.get("sequence", 0), c.get("excitement", 0),
                     ", ".join("%s %d" % (k.split(":", 1)[1] + "→" + k.split(":", 1)[0], v) for k, v in sorted(c.items()) if ":" in k and k.startswith("now:"))])
    A(md_table(["script", "hold", "allow", "now", "onClimax beats", "story onClimax", "sequence", "excitement", "who climaxes (now)"], rows))
    ct = collections.Counter()
    for r in results:
        ct.update({k: v for k, v in r["climax"].items() if ":" not in k})
    A("Mod totals: " + (", ".join("%s %d" % x for x in ct.most_common()) or "none") + ".\n")
    nocl = [r["id"] for r in mains if not any(k in r["climax"] for k in ("now", "allow", "onClimax", "story onClimax"))]
    if nocl:
        A("Main stories that never release or react to a climax (no `now`, `allow` or `onClimax`): %s.\n" % ", ".join(nocl))
    pn = collections.Counter()
    for r in results:
        for k, v in r["climax"].items():
            if k.startswith("now:"):
                pn["player" if k[4:] == "player" else "NPC/other"] += v
    if pn:
        A("Who is made to climax (`now`): " + ", ".join("%s %d" % x for x in pn.most_common()) + ".\n")

    # ------------------------------------------------------------------ 6 NPC
    A("## 6. NPC usage\n")
    name_of = {}
    for p in packs:
        for k, n in p["npc_names"].items():
            name_of[k] = n
    idname = {}
    for p in packs:
        for k, n in p["npcs"].items():
            if isinstance(n, dict) and n.get("id"):
                idname[n["id"]] = n.get("name", k)
    npc_lines = collections.Counter()
    npc_stories = collections.defaultdict(set)
    npc_scenes = collections.defaultdict(set)
    npc_beats = collections.Counter()
    for r in results:
        for bid, who, t in r["lines_data"]:
            if who in ("narrator", "player"):
                continue
            if who == "partner" and r["cast"]:
                who = next(iter(r["cast"]))
            nm = idname.get(r["cast"].get(who), name_of.get(who, who))
            npc_lines[nm] += 1
            npc_stories[nm].add((r["pack"], r["main"]))
    # scenes: beats where the NPC speaks, per distinct scene
    for p in packs:
        for s in p["scripts"]:
            eff = effective_scenes(s, scenes)
            for bid, b in s.beats.items():
                for ln in b.get("say") or []:
                    who = str(ln.get("who", "")) if isinstance(ln, dict) else ""
                    if who in ("narrator", "player") or not who:
                        continue
                    if who == "partner" and s.cast:
                        who = next(iter(s.cast))
                    nm = idname.get(((s.cast or {}).get(who) or {}).get("id"), name_of.get(who, who))
                    if eff[bid][0]:
                        npc_scenes[nm].add(eff[bid][0].lower())
                    npc_beats[nm] += 0
    rows = [[nm, n, len(npc_stories[nm]), len(npc_scenes[nm])] for nm, n in npc_lines.most_common()]
    A(md_table(["character", "lines", "stories", "distinct scenes they speak in"], rows))
    # NPC as partner (cast of each main story)
    pc_ = collections.Counter()
    for r in mains:
        for role, i in r["cast"].items():
            pc_[idname.get(i, name_of.get(role, role))] += 1
    A("Cast appearances (main stories): " + (", ".join("%s %d" % x for x in pc_.most_common()) or "-") + ".\n")

    # ------------------------------------------------------------------ 7 hard/soft
    hs = [(r["id"], r["hard_soft"], r["hard_soft_src"]) for r in mains if r["hard_soft"]]
    A("## 7. Hard / soft\n")
    if hs:
        explicit_marks = [h for h in hs if h[2].startswith("field")]
        A("Marked: " + ", ".join("%s = %s (%s)" % h for h in hs) + ".")
        c = collections.Counter(h[1] for h in hs)
        A("\nHard %d, soft %d of %d main stories (%s soft, target ~20%%).%s\n" % (
            c.get("hard", 0), c.get("soft", 0), len(mains), pct(c.get("soft", 0), len(mains)),
            "" if explicit_marks else " Marks come from story ids / titles only (no tags or notes fields)."))
    else:
        A("_No story is marked hard or soft (tags, notes, id or title): skipped._\n")

    # ------------------------------------------------------------------ 8 kinks
    names = parse_kinks_md(args.kinks_md)
    tags, tag_quests, tag_srcs, tag_draft = load_tags(packs, args.tags)
    extra = {sid: d["kinks"] for sid, d in tags.items() if isinstance(d, dict) and "kinks" in d}
    for qid, d in tag_quests.items():
        if isinstance(d, dict) and "kinks" in d:
            extra["quest:" + qid] = d["kinks"]
    ktags, kbad, ksrc = load_kink_tags(packs, args.kinks_json, names, extra)
    if extra:
        ksrc = sorted(set(ksrc) | set(tag_srcs))
    A("## 8. Kinks\n")
    if not ktags:
        A("_No kink tags found (no `kinks` array on a story, no `kinks.json` sidecar in a pack folder, no --kinks-json): skipped. "
          "Format: `{\"story-id\": [1, 35, \"fem\"], \"quests\": {\"quest-id\": [..]}}`; numbers as in KINKS.md._\n")
    else:
        A("Tags from: %s. %d scripts tagged.\n" % (", ".join(ksrc), len(ktags)))
        cover = collections.defaultdict(set)
        for sid, ks in ktags.items():
            r = next((x for x in results if x["id"] == sid), None)
            for k in ks:
                cover[k].add(r["main"] if r else sid)
        allk = sorted(names) if names else sorted(cover)
        unc = [k for k in allk if k not in cover]
        A("Covered %d of %d kinks; uncovered: %s.\n" % (len(allk) - len(unc), len(allk),
                                                       ", ".join("%d %s" % (k, re.sub(r"\s*\(.*", "", names.get(k, ""))) for k in unc) or "none"))
        A(md_table(["kink", "stories", "which"], [["%d %s" % (k, names.get(k, "")), len(v), ", ".join(sorted(v))] for k, v in sorted(cover.items(), key=lambda x: (-len(x[1]), x[0]))]))
        thin = [(r["id"], len(ktags.get(r["id"], ()))) for r in mains if len(ktags.get(r["id"], ())) < 2]
        if thin:
            A("Main stories with fewer than 2 kinks (nothing should hold on one kink): " + ", ".join("%s (%d)" % x for x in thin) + ".\n")
        qk = collections.defaultdict(set)
        for r in mains:
            if r["quest"]:
                qk[r["quest"]] |= ktags.get(r["id"], set())
        if qk:
            A("Per quest: " + "; ".join("%s: %d kinks" % (q, len(v)) for q, v in sorted(qk.items())) + ".\n")
        if kbad:
            A("Unknown kink names: " + ", ".join(sorted(set(kbad))) + ".\n")

    # ------------------------------------------------------------------ 9 rules
    A("## 9. Rule check: the player gives up where an NPC leads\n")
    A("Design rule: the dominant ends it, not the player. Heuristic: player lines and player choices matching give-up / beg-to-stop phrases "
      "(\"can't take it\", \"please stop\", \"no more\", \"I give up\", \"mercy\" ...) in a beat where an NPC leads (by the beat's explicit acts, "
      "else setup.dominant / the story's lead). Review each: a match is a candidate, not a verdict.\n")
    flags = [f for r in results for f in r["rule_flags"]]
    # one entry per main text (versions repeat it)
    seen, uniq = set(), []
    for f in flags:
        k = (re.sub(r"-(ff|mm|mf|fm)$", "", f["story"]), f["beat"], f["text"])
        if k not in seen:
            seen.add(k)
            uniq.append(f)
    if uniq:
        A(md_table(["story", "beat", "kind", "leads", "text"], [[f["story"], f["beat"], f["kind"], f["lead"], f["text"][:220]] for f in uniq]))
    else:
        A("_No matches._\n")
    oth = sum(r["rule_other"] for r in results)
    if oth:
        A("%d further give-up phrases appear where the player leads (not flagged).\n" % oth)

    # ------------------------------------------------------------------ 10 imbalance
    A("## 10. Imbalance\n")
    sug = []
    total_scene_beats = sum(use_beats.values())
    A("### Over-used\n")
    def explicit_scene(k):
        rec = scenes.get(k)
        return bool(rec) and any(category_of(a["type"])[1] for a in rec["actions"])
    top = [(k, n) for k, n in use_beats.most_common() if explicit_scene(k) or not scenes][:8]
    neutral = [(k, n) for k, n in use_beats.most_common() if scenes and not explicit_scene(k)][:4]
    A("Explicit scenes: " + ", ".join("%s (%d beats, %d stories)" % (disp[k], n, len(use_groups[k])) for k, n in top) + ".\n")
    if neutral:
        A("Neutral scenes (hubs, openers and closers are expected to repeat): " + ", ".join("%s (%d beats, %d stories)" % (disp[k], n, len(use_groups[k])) for k, n in neutral) + ".\n")
    for k, n in top[:3]:
        if len(use_groups[k]) >= 2 or n >= 4:
            sug.append("Scene `%s` carries %d beats in %d stories: give some of them another scene (find_scenes for the same act in another pose)." % (disp[k], n, len(use_groups[k])))
    expl_cats = [(c, n) for c, n in cat_beats.most_common() if c in {c2 for c2, _ in EXPLICIT_RULES}]
    texpl = sum(n for _, n in expl_cats)
    A("Acts: " + ", ".join("%s %s" % (c, pct(n, texpl)) for c, n in expl_cats[:6]) + " (share of act-category hits).\n")
    for c, n in expl_cats[:2]:
        if texpl and n / texpl > 0.28:
            sug.append("`%s` is %s of all act-category hits: swap some beats to the under-used acts below." % (c, pct(n, texpl)))
    A("Phrases: " + ", ".join("\"%s\" (%d stories)" % (" ".join(ng), g) for ng, c, g in ngr[:8]) + ".\n")
    for ng, c, g in ngr[:3]:
        sug.append("Phrase \"%s\" recurs in %d stories (%d times): rephrase it in all but one." % (" ".join(ng), g, c))
    A("Poses: " + ", ".join("%s %d" % x for x in pose_c.most_common(6)) + "; positions: " + ", ".join("%s %d" % x for x in pos_c.most_common(5)) + ".\n")

    A("### Under-used (installed human scenes, none or few used here)\n")
    if scenes:
        inst_cat = collections.defaultdict(lambda: {"scenes": 0, "MF": 0, "FF": 0, "MM": 0, "3+": 0, "ex": []})
        inst_act = collections.Counter()
        act_ex = {}
        used_scene_keys = set(use_beats)
        for k, rec in scenes.items():
            if not is_human(rec) or not rec["actions"]:
                continue
            pk = "3+" if len(rec["actors"]) >= 3 else scene_pairing(rec)
            cs = set()
            for a in rec["actions"]:
                c, ex = category_of(a["type"])
                if ex:
                    cs.add(c)
                    inst_act[a["type"]] += 1
                    act_ex.setdefault(a["type"], []).append(rec["id"])
            for c in cs:
                d = inst_cat[c]
                d["scenes"] += 1
                if pk in d:
                    d[pk] += 1
                if len(d["ex"]) < 3 and k not in used_scene_keys and len(rec["actors"]) == 2 and pk in ("MF", "FF"):
                    d["ex"].append(rec["id"])
        rows = []
        for c, d in sorted(inst_cat.items(), key=lambda x: -x[1]["scenes"]):
            used = cat_beats.get(c, 0)
            rows.append([c, d["scenes"], d["MF"], d["FF"], d["MM"], d["3+"], used, pct(used, max(1, sum(r["beats"] for r in results))), ", ".join(d["ex"])])
        A(md_table(["act category", "installed scenes", "MF", "FF", "MM", "3+", "beats used here", "of all beats", "examples not yet used"], rows))
        unused_cat = [c for c, d in inst_cat.items() if cat_beats.get(c, 0) == 0 and d["scenes"] >= 10]
        low_cat = [c for c, d in inst_cat.items() if 0 < cat_beats.get(c, 0) <= 2 and d["scenes"] >= 30]
        for c in sorted(unused_cat, key=lambda x: -inst_cat[x]["scenes"])[:5]:
            sug.append("`%s` is never used (%d installed scenes, e.g. %s): a candidate for the next scene." % (c, inst_cat[c]["scenes"], ", ".join(inst_cat[c]["ex"][:2])))
        for c in low_cat[:3]:
            sug.append("`%s` appears in only %d beats; %d scenes are installed." % (c, cat_beats.get(c, 0), inst_cat[c]["scenes"]))
        rows = [[t, n, ", ".join(act_ex[t][:3])] for t, n in inst_act.most_common() if act_beats.get(t, 0) == 0 and n >= 5][:25]
        A("Explicit action types installed in 5+ human scenes but never used:\n")
        A(md_table(["action type", "installed scenes", "examples"], rows))
        fur_inst = collections.Counter(rec["furniture"] or "none" for rec in scenes.values() if is_human(rec) and rec["actions"])
        unused_f = [(f, n) for f, n in fur_inst.most_common() if f != "none" and f not in fur_c][:8]
        if unused_f:
            A("Furniture installed but never used: " + ", ".join("%s (%d scenes)" % x for x in unused_f) + ".\n")
            sug.append("Furniture never used: " + ", ".join(f for f, _ in unused_f[:4]) + ".")
    else:
        A("_Needs scene data._\n")
    # pacing balance
    nolead = [r["id"] for r in mains if r["lead"] == "unknown"]
    lc = collections.Counter(r["lead"] for r in mains)
    if mains and lc.get("player", 0) == 0:
        sug.append("No main story is player-led: add at least one where the player leads / the NPC submits.")
    if mains and lc.get("npc", 0) / len(mains) > 0.6:
        sug.append("%s of main stories are NPC-led: add player-led or mixed ones." % pct(lc.get("npc", 0), len(mains)))
    nc = [r["id"] for r in mains if not r["continuations"]]
    if mains and len(nc) == len(mains):
        sug.append("No story has an optional continuation near the end: add a 'one more round' choice to some.")
    A("### Suggestions\n")
    A("\n".join("- " + x for x in sug) + "\n" if sug else "_Nothing stands out._\n")

    # ------------------------------------------------------------------ 11 balance rules
    try:
        md.append(balance_section(args, packs, scenes, results, ngr, ktags, names, tags, tag_quests, tag_srcs, tag_draft))
    except Exception:  # never lose the rest of the report
        import traceback
        A("## 11. Balance rules\n\n_failed:_\n\n```\n" + traceback.format_exc() + "```\n")
    return "\n".join(md), results, totals


REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
LOCAL = read_json(os.path.join(REPO, "local.config.json")) or {}


def main():
    ap = argparse.ArgumentParser(description="Metrics over OStim VN story packs")
    ap.add_argument("packs", nargs="+", help="pack folders (stories *.json + quests.json)")
    ap.add_argument("-o", "--out", help="write the markdown report here (default: stdout)")
    ap.add_argument("--json", help="also write the numbers as JSON")
    ap.add_argument("--kinks-md", default=os.path.join(REPO, "docs", "ideas", "KINKS.md"))
    ap.add_argument("--tags", help="tags.json sidecar (per-story tags, see R5-balance.md); also read from each pack folder")
    ap.add_argument("--quests-md", help="QUESTS.md: also check the design (kinks per quest, M16) from its `**Кинки...**` lines")
    ap.add_argument("--vocab", help="explicit_words.json (default: next to this script)")
    ap.add_argument("--kinks-json", help="sidecar: {story-id: [kink numbers or names]}, optional \"quests\": {quest-id: [...]}")
    ap.add_argument("--mo2", default=LOCAL.get("mo2") or os.environ.get("MO2_INSTANCE"),
                    help="MO2 instance folder (default: local.config.json \"mo2\" or env MO2_INSTANCE)")
    ap.add_argument("--profile", default=LOCAL.get("profile") or os.environ.get("MO2_PROFILE"),
                    help="MO2 profile name (default: local.config.json \"profile\" or env MO2_PROFILE)")
    ap.add_argument("--mods", help="the MO2 mods folder (default <mo2>/mods or env MO2_MODS)")
    ap.add_argument("--scenes-dir", help="base OStim scenes folder (default env OSTIM_SCENES)")
    ap.add_argument("--no-scenes", action="store_true", help="do not read installed scenes")
    ap.add_argument("--scene-cache", help="cache file of the parsed scenes (delete it to refresh)")
    args = ap.parse_args()
    packs, scenes, smeta, results = build(args)
    report, results, totals = render(args, packs, scenes, smeta, results)
    if args.out:
        os.makedirs(os.path.dirname(os.path.abspath(args.out)), exist_ok=True)
        with open(args.out, "w", encoding="utf-8", newline="\n") as f:
            f.write(report)
        print("wrote", args.out)
    else:
        try:
            sys.stdout.reconfigure(encoding="utf-8")
        except Exception:
            pass
        print(report)
    if args.json:
        slim = [{k: v for k, v in r.items() if k != "lines_data" and not k.startswith("_")} for r in results]
        with open(args.json, "w", encoding="utf-8") as f:
            json.dump({"packs": [p["name"] for p in packs], "totals": totals, "scripts": slim, "scene_meta": smeta,
                       "balance": results_balance(results)}, f, indent=1, ensure_ascii=False, default=list)
        print("wrote", args.json)


if __name__ == "__main__":
    main()
