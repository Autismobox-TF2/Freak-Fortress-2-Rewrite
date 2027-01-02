from cases import case, passive
GIFT = "models/props_halloween/halloween_gift.mdl"
SNP = "models/bots/sniper/bot_sniper.mdl"

def val(key, on=(), off=(), good=None, at=0.4, text=""):
    """A state that some players should have at a moment and others not"""
    def f(c):
        look = lambda who: getattr(c, who) if who in ("b", "a") else c.e[int(who)]
        for who in on:
            c.ok(good(c.at(look(who), key, at) or ""), f"{text or key} of {who}: {c.at(look(who), key, at)}")
        for who in off:
            c.ok(not good(c.at(look(who), key, at) or ""), f"{text or key} not on {who}: {c.at(look(who), key, at)}")
    return f
def back(key, who, after, good):
    def f(c):
        p = getattr(c, who) if who in ("b", "a") else c.e[int(who)]
        c.ok(not good(c.at(p, key, after) or ""), f"{key} over after the duration ({c.at(p, key, after)})")
    return f
def both(*fs): return lambda c: [f(c) for f in fs]
GROUPS = [  # extra settings, who has it, who not, what happens before
    ({"boss": "true"}, ("b",), ("a", "0"), []),
    ({"boss": "false", "target": "true"}, ("2",), ("b", "a", "0"), ["px_target {b} {e2}"]),
    ({"boss": "false", "enemies": "true"}, ("0", "7"), ("b", "a"), []),
    ({"boss": "false", "allies": "true"}, ("a",), ("b", "0"), []),
    ({"boss": "false", "enemies": "true", "distance": "400"}, ("0", "1"), ("3", "7"), []),
]
def groups(part, settings, key, good, length, at=0.3):
    for more, on, off, pre in GROUPS:
        case(part, {**settings, **more}, both(val(key, on, off, good, at), back(key, on[0], length + 0.5, good)), wait=length + 0.8, pre=pre)

# ---- rage_model
is_gift = lambda v: "halloween_gift" in v
groups("rage_model", {"model": GIFT, "animations": "false", "duration": "0.8"}, "model", is_gift, 0.8)
case("rage_model", {"model": SNP, "animations": "true", "duration": "0"}, val("model", ("b",), ("0",), lambda v: "bot_sniper" in v, 1.6), wait=1.8)

# ---- rage_skin
sk = lambda n: lambda v: v.split(":")[1:] == ["1", str(n)] or v.split(":")[0] == str(n)
case("rage_skin", {"skin": "3", "duration": "0.8"}, both(val("skin", ("b",), ("0",), sk(3), 0.3), back("skin", "b", 1.3, sk(3))), wait=1.6)
case("rage_skin", {"skin": "2", "duration": "0"}, val("skin", ("b",), (), sk(2), 1.4), wait=1.6)
case("rage_skin", {"skin": "random", "count": "4"}, lambda c: c.ok(2 <= len({c.at(c.b, "skin", 0.12 + 0.15 * i) for i in range(16)}) <= 4, f"{len({c.at(c.b, 'skin', 0.12 + 0.15 * i) for i in range(16)})} different skins of 4"), do=["slot", "wait 0.15"] * 16)

# ---- size
size = lambda n: lambda v: v and abs(float(v) - n) < 0.02
case("rage_scale", {"boss": "1.4", "enemies": "0.5", "allies": "0.8", "distance": "400", "duration": "0.9"}, both(val("scale", ("b",), (), size(1.4)), val("scale", ("0", "1"), ("3", "7"), size(0.5)), val("scale", ("a",), (), size(0.8)), back("scale", "0", 1.4, size(0.5)), back("scale", "b", 1.4, size(1.4))), wait=1.7)
case("rage_scale", {"target": "0.6", "duration": "0.8"}, both(val("scale", ("2",), ("b", "0"), size(0.6)), back("scale", "2", 1.3, size(0.6))), wait=1.6, pre=["px_target {b} {e2}"])
passive("special_scale", {"scale": "0.7"}, val("scale", ("b",), ("0",), size(0.7)), do=["wait 0.3", "go", "wait 0.6"])

# ---- rage_outline
on1 = lambda v: v == "1"
for more, on, off, pre in GROUPS:
    more = {"boss": "false", "enemies": "false", **more}
    case("rage_outline", {"duration": "0.8", **more}, both(val("glow", on, [o for o in off if o != "b"], on1), back("glow", on[0], 1.3, on1)), wait=1.6, pre=pre)

# ---- rage_particle
def parts(on, off, n=None):
    def f(c):
        got = [r for r in c.new("info_particle") if r["effect"] == "ghost_smoke"]
        near = set()
        for r in got:
            who = {c.b: "b", c.a: "a", **{e: str(i) for i, e in enumerate(c.e)}}.get(r["parent"], "?")
            near.add(who)
        c.ok(set(on) <= near and not (set(off) & near), f"effect on {sorted(near)}, should have {on} and not {off}")
        c.ok(got and all(r["end"] and abs(r["end"] - r["time"] - 0.8) < 0.3 for r in got), "goes away after the duration")
    return f
for more, on, off, pre in GROUPS:
    case("rage_particle", {"particle": "ghost_smoke", "duration": "0.8", **more}, parts(on, off), wait=1.6, pre=pre)
case("rage_particle", {"particle": "ghost_smoke", "duration": "0.8", "height": "120"}, lambda c: c.eq("height", next((i["pos"][2] - c.pos(c.b)[2] for i in c.info(name="info_particle") if any(r["entity"] == i["entity"] for r in c.new("info_particle"))), None), 120, 12), do=["slot", "wait 0.4", "px_info", "wait 0.6"])
case("rage_particle", {"particle": "ghost_smoke", "duration": "0.8", "attachment": "head"}, lambda c: c.ok(any(r["effect"] == "ghost_smoke" and r["parent"] == c.b for r in c.new("info_particle")), "hangs on the boss"), wait=1.2)

# ---- color
red = lambda v: v.startswith("200,10,20,90")
groups("rage_color", {"color": "200 ; 10 ; 20 ; 90", "duration": "0.8"}, "color", red, 0.8)
case("rage_color", {"color": "200 ; 10 ; 20 ; 90", "duration": "0"}, both(val("color", ("b",), (), red, 1.4), lambda c: c.ok(any(i["color"].endswith(",90") for i in c.info(name="tf_weapon")), "weapons too")), do=["slot", "wait 0.5", "px_info", "wait 1.2"])
passive("special_color", {"color": "10 ; 200 ; 30 ; 255"}, val("color", ("b",), ("0",), lambda v: v.startswith("10,200,30,255")), do=["wait 0.3", "go", "wait 0.6"])

# ---- rage_fog
fog = lambda v: v not in ("", "-1")
case("rage_fog", {"duration": "0.9", "color": "10 ; 20 ; 30", "start": "111", "end": "333", "density": "0.4"}, both(val("fog", ("b", "0", "a"), (), fog), back("fog", "0", 1.5, fog), lambda c: c.ok(any(e.rest.startswith("color=10,20,30 start=111 end=333 density=0.40") for e in c.tr.find("FOG", c.t, c.end)), f"fog {[e.rest for e in c.tr.find('FOG', c.t, c.end)][:2]}")), do=["slot", "wait 0.4", "px_fog", "wait 1.3"])
for who, on, off in (("boss", ("b",), ("0", "a")), ("enemies", ("0",), ("b", "a")), ("allies", ("a",), ("b", "0"))):
    case("rage_fog", {"duration": "0.8", "boss": "false", "enemies": "false", "allies": "false", who: "true"}, val("fog", on, off, fog), wait=1.4)

# ---- rage_music
case("rage_music", {"path": "ui/gamestartup2.mp3", "time": "60", "duration": "1.0"}, lambda c: c.ok(any(e.time - c.t > 0.7 and "gamestartup2" not in e.rest for e in c.tr.find("MUSIC", c.t, c.end)), "the boss's own music comes back"), wait=2.2, boss_kind="sounds")

# ---- texts
def seen(c, word): return {int(p) for t in c.texts() if word in t and len(t.split(" ")) > 1 for p in t.split(" ")[1].split(",") if p.isdigit()}
def text(word, on, off, kind=""):
    def f(c):
        look = lambda who: getattr(c, who) if who in ("b", "a") else c.e[int(who)]
        s = seen(c, word)
        c.ok(all(look(w) in s for w in on) and not any(look(w) in s for w in off), f"text for {on}, not for {off} (got {sorted(s)})")
        if kind: c.ok(any(word in t and t.startswith(kind) for t in c.texts()), "shown as " + kind + f" {[t[:40] for t in c.texts() if word in t][:2]}")
    return f
NOBODY = {"boss": "false", "target": "false", "enemies": "false", "allies": "false", "dead": "false"}
case("rage_text", {"text": "T {boss} AND {target}", "type": "hud", "x": "0.33", "y": "0.44", "duration": "2"}, lambda c: (text("T ", ("b", "0", "a"), (), "HudMsg")(c), c.ok(any("0.33,0.4" in t for t in c.texts()), "at its place"), c.ok(not any("{boss}" in t or "{target}" in t for t in c.texts()), f"names filled in {[t[-60:] for t in c.texts() if ' AND ' in t][:1]}")), wait=0.6, pre=["px_target {b} {e0}"])
case("rage_text", {"text": "CENTERED", "type": "center"}, text("CENTERED", ("b", "0"), (), "TextMsg"), wait=0.6)
case("rage_text", {"text": "HINTED", "type": "hint"}, text("HINTED", ("b", "0"), (), "HintText"), wait=0.6)
for who, on, off, pre in (("boss", ("b",), ("0", "a"), []), ("target", ("2",), ("b", "0"), ["px_target {b} {e2}"]), ("enemies", ("0", "7"), ("b", "a"), []), ("allies", ("a",), ("b", "0"), [])):
    case("rage_text", {"text": "FOR " + who.upper(), "type": "center", **NOBODY, who: "true"}, text("FOR " + who.upper(), on, off), wait=0.6, pre=pre)
case("rage_text", {"text": "NEARBY", "type": "center", **NOBODY, "enemies": "true", "distance": "400"}, text("NEARBY", ("0", "1"), ("3", "7")), wait=0.6)
case("rage_text", {"text": "GHOSTS", "type": "center", **NOBODY, "dead": "true"}, text("GHOSTS", ("7",), ("0", "b")), wait=0.6, pre=["px_kill {e7}", "wait 0.4"])
passive("special_hud_text", {"text": "ALWAYS", "x": "0.21", "y": "0.31", "red": "1", "green": "2", "blue": "3"}, lambda c: (text("ALWAYS", ("b",), ("0", "a"), "HudMsg")(c), c.ok(any("0.21,0.31" in t or "0.20,0.31" in t for t in c.texts()), "at its place")), do=["go", "wait 4.6"])

# ---- kills
passive("special_kill_icon", {"icons": {"196": "skull_tf", "*": "wrench_golden"}}, lambda c: c.ok(any(e.rest.split()[2] == "skull_tf" for e in c.tr.find("DEATH", c.t, c.end)), f"icon {[e.rest.split()[2] for e in c.tr.find('DEATH', c.t, c.end)]}"), do=["go", "px_hit {e0} {b} 9999", "wait 0.4"])
passive("special_kill_icon", {"icons": {"*": "wrench_golden"}}, lambda c: c.ok(any(e.rest.split()[2] == "wrench_golden" for e in c.tr.find("DEATH", c.t, c.end)), f"icon for any weapon {[e.rest.split()[2] for e in c.tr.find('DEATH', c.t, c.end)]}"), do=["go", "px_hit {e0} {b} 9999", "wait 0.4"])
RAG = {"ice": "ice=1", "gold": "gold=1", "ash": "ash=1", "fire": "burning=1", "electro": "electro=1", "gibs": "gib=1", "cloak": "cloaked=1"}
for kind, want in RAG.items():
    passive("special_ragdoll", {"type": kind}, lambda c, want=want: c.ok(any(want in e.rest for e in c.tr.find("RAGDOLL", c.t, c.end)), f"body {[e.rest for e in c.tr.find('RAGDOLL', c.t, c.end)][:1]}"), do=["go", "px_hit {e0} {b} 9999", "wait 0.05", "px_ragdolls", "wait 0.15", "px_ragdolls", "wait 0.4"])
passive("special_ragdoll", {"type": "none"}, lambda c: c.ok(c.tr.find("DEATH", c.t, c.end) and not {str(r["entity"]) for r in c.new("tf_ragdoll")} & {e.rest.split()[0] for e in c.tr.find("RAGDOLL", c.t, c.end)}, "no body left"), do=["go", "px_hit {e0} {b} 9999", "wait 0.4", "px_ragdolls", "wait 0.2"])

# ---- rage_disguise. Conditions: 3 disguised, 2 disguising
case("rage_disguise", {"delay": "0", "duration": "1.0", "class": "medic"}, lambda c: (c.eq_cond(c.b, 3, 1.0, 0.4), c.ok("class=5" in dis(c), f"as a Medic ({dis(c)})")), do=["slot", "wait 0.3", "px_disguise {b}", "wait 1.4"])
case("rage_disguise", {"delay": "0.8", "duration": "5", "class": "random"}, lambda c: (c.between("disguised after s", (c.cond(c.b, 3, 0, 3) or (None,))[0], 0.5, 2.3), c.ok("class=0" not in dis(c) and dis(c) != "", f"{dis(c)}")), do=["slot", "wait 2.4", "px_disguise {b}", "wait 0.2"])
case("rage_disguise", {"delay": "0", "duration": "0", "class": "target"}, lambda c: (c.eq_cond(c.b, 3, None), c.ok(f"target={c.e[4]}" in dis(c) and "class=2" in dis(c), f"like the target ({dis(c)})")), do=["slot", "wait 0.4", "px_disguise {b}", "wait 0.2"], pre=["px_target {b} {e4}"], post=["px_undisguise {b}"])
def dis(c): return "".join(e.rest for e in c.tr.find("DISGUISE", c.t, c.end)[:1])

# ---- sounds: explode3 jump, explode4 attack, explode5 kill, explode1 target, explode2 slow, explode6 ends, explode7 picture
ACT = ["at_press {b} 2 0.1", "wait 0.8", "at_press {b} 1 0.3", "wait 0.6", "px_hit {e0} {b} 9999", "wait 0.4"]
def acts(on): return lambda c: [c.ok(c.sounds_like(f"explode{n}") == on, f"{what} sound {'plays' if on else 'does not play'}") for n, what in ((3, "jump"), (4, "attack"), (5, "kill"))]
passive("special_action_sounds", {"start": "true"}, acts(True), do=["wait 0.4", "go"] + ACT, boss_kind="sounds")
passive("special_action_sounds", {"start": "false"}, acts(False), do=["wait 0.4", "go"] + ACT, boss_kind="sounds", nothing=True)
case("rage_action_sounds", {"duration": "5"}, acts(True), do=["slot", "wait 0.1"] + ACT, boss_kind="sounds", extra={"special_action_sounds": {"start": "false"}})
case("rage_action_sounds", {"duration": "0.3"}, acts(False), do=["slot", "wait 0.8"] + ACT, boss_kind="sounds", extra={"special_action_sounds": {"start": "false"}}, nothing=True)
case("rage_target_sound", {"count": "2"}, lambda c: c.ok(any("explode1" in e.rest and int(e.rest.split()[0]) == c.e[1] for e in c.tr.find("SOUND", c.t - 0.05, c.end)), "sound from the target"), wait=0.6, pre=["px_target {b} {e1}"], boss_kind="sounds")
WALK = ["wait 0.4", "go", "at_press {b} 8 1.5", "wait 1.8"]
def shakes(c): return [(int(w[1]), float(w[2])) for w in (e.rest.split(" ") for e in c.tr.find("TEXT", c.t, c.end)) if w[0] == "Shake" and int(w[1]) in (c.a, *c.e)]
passive("special_footsteps", {"distance": "600", "strength": "15", "level": "90"}, lambda c: (c.ok({c.e[0], c.e[1]} <= {p for p, _ in shakes(c)}, f"near enemies feel it {shakes(c)[:6]}"), c.ok(all(0 < a < 15 for _, a in shakes(c)), "weaker than up close"), c.ok(c.a not in {p for p, _ in shakes(c)}, "not the ally")), do=WALK, stage="300 450 600")
passive("special_footsteps", {"strength": "0"}, lambda c: c.ok(not shakes(c), "no shaking"), do=WALK, stage="300 450 600", nothing=True)
passive("special_footsteps", {"distance": "150", "strength": "15"}, lambda c: c.ok(not shakes(c), "not felt from far"), do=WALK, stage="900 1000 1100 1200", nothing=True)

# ---- rage_picture
pic = lambda v: "tvscreen" in v
for more, on, off, pre in GROUPS:
    more = {"boss": "false", "enemies": "false", **more}
    case("rage_picture", {"path": "effects/tvscreen_noise002a", "duration": "0.8", **more}, both(val("overlay", on, off, pic), back("overlay", on[0], 1.4, pic)), wait=1.7, pre=pre)
case("rage_picture", {"path": "effects/tvscreen_noise002a", "duration": "1", "blind": "true", "muffle": "true"}, lambda c: (c.ok(any(e.rest.startswith("Fade") for e in c.tr.find("TEXT", c.t - 0.05, c.end)), "screens go black"), c.ok(True, "")), wait=1.6)
case("rage_picture", {"path": "effects/tvscreen_noise002a", "duration": "3", "killed": "true"}, lambda c: (c.ok(pic(c.at(c.e[0], "overlay", 0.5) or "") or c.sounds_like("explode7"), "for who dies"), c.ok(not pic(c.at(c.e[1], "overlay", 0.5) or ""), "not for others")), do=["go", "px_hit {e0} {b} 9999", "wait 0.7"], boss_kind="sounds", from_go=True)

# ---- rage_slow_time
def slow(c):
    t = [(e.time - c.t, float(e.rest)) for e in c.tr.find("TIMESCALE", c.t - 0.05, c.end)]
    c.ok(any(abs(v - 0.5) < 0.01 for _, v in t), f"speed of the game {t}")
    on = [x for x, v in t if abs(v - 0.5) < 0.01]; off = [x for x, v in t if on and x > on[0] and v > 0.6]
    c.eq("game time slowed s", off[0] - on[0] if off else None, 0.75, 0.25)
    c.ok(c.sounds_like("explode2") and c.sounds_like("explode6"), "sounds at the start and end")
case("rage_slow_time", {"timescale": "0.5", "duration": "1.5"}, slow, wait=2.5, boss_kind="sounds")
