from cases import case, passive
import math
R = "tf_projectile_rocket"
SG = ["at_sentry {e5} 90", "wait 0.4"]
GIFT = "models/props_halloween/halloween_gift.mdl"
def stands(c, p, t=0.8): return c.moved(p, t) < 25
PUSHALL = ["at_press {b} 8 0.7", "at_press {e0} 8 0.7", "at_press {e1} 8 0.7", "at_press {a} 8 0.7"]

# ---- rage_hold
case("rage_hold", {"duration": "1.0"}, lambda c: (c.eq("boss held s", (lambda s: s[1] if s else None)(c.span_held(c.b)), 1.0, 0.25), c.eq("target held s", (lambda s: s[1] if s else None)(c.span_held(c.e[0])), 1.0, 0.25), c.ok(not c.span_held(c.e[1]), "other enemies not held")), wait=1.8, pre=["px_target {b} {e0}"])
case("rage_hold", {"duration": "0.8", "boss": "false", "target": "false", "enemies": "true", "distance": "400"}, lambda c: (c.ok(not c.span_held(c.b), "boss not held"), c.ok(bool(c.span_held(c.e[0])) and bool(c.span_held(c.e[1])), "near enemies held"), c.ok(not c.span_held(c.e[3]), "far enemies not held")), wait=1.4)
case("rage_hold", {"duration": "0.8", "boss": "false", "target": "false", "allies": "true"}, lambda c: (c.ok(bool(c.span_held(c.a)), "ally held"), c.ok(not c.span_held(c.e[0]), "enemy not held")), wait=1.4)
case("rage_hold", {"duration": "1.0", "boss": "false", "target": "true", "attack": "false"}, lambda c: c.eq_cond(c.e[0], 87, 1.0, 0.2), do=["slot", "wait 0.2", "at_press {e0} 1 0.6", "wait 1.2"], pre=["px_target {b} {e0}", "at_look {e0} {b}"], post=["at_look {e0} 0"], stage="60 500")
case("rage_hold", {"duration": "1.4", "boss": "false", "target": "true", "attack": "true", "color": "80 ; 255 ; 90 ; 255"}, lambda c: (c.ok(any(b["color"].startswith("80,255,90") for b in c.beams()), "rings around them"), c.ok(bool(c.span_held(c.e[0])), "can't move"), c.ok(any(e.rest.startswith(str(c.e[0])) for e in c.tr.find("ANGLES", c.t, c.t + 1.3)), "can still aim")), do=["slot", "wait 0.2", "px_face {e0} 20 30", "wait 1.6"], pre=["px_target {b} {e0}"])

# ---- rage_dizzy
def sway(c, p, start=0, end=9):
    a = [v for _, v in c.tr.between(p, "angles", c.t + start, c.t + end)]
    return (max((abs(v[2]) for v in a), default=0), max((abs(v[1] - a[0][1]) for v in a), default=0))
case("rage_dizzy", {"duration": "2.0", "sway": "30", "fov": "120", "aim": "true", "flash": "true"}, lambda c: (c.between("view tilts up to", sway(c, c.e[0])[0], 15, 45), c.ok(c.span(c.e[0], "fov", lambda v: v == "120") is not None, "field of view 120"), c.eq("ends after s", (c.span(c.e[0], "fov", lambda v: v == "120") or [0, None])[1], 2.0, 0.6), c.ok(any("Fade" in t for t in c.texts()), "screen flashes"), c.ok(sway(c, c.b)[0] < 3, "not the boss")), wait=3)
case("rage_dizzy", {"duration": "1.5", "sway": "0", "tilt": "180", "fov": "0", "flash": "false", "enemies": "false", "target": "true"}, lambda c: (c.ok(sway(c, c.e[0])[0] > 150, f"upside down ({sway(c, c.e[0])[0]:.0f})"), c.ok(sway(c, c.e[1])[0] < 5, "only the target"), c.ok(not any("Fade" in t for t in c.texts()), "no flashes"), c.ok(c.span(c.e[0], "fov", lambda v: v not in ("0", "90", "75")) is None, "field of view stays")), wait=2.2, pre=["px_target {b} {e0}"])
case("rage_dizzy", {"duration": "1.5", "aim": "false", "sway": "40"}, lambda c: c.ok(sway(c, c.e[0])[1] < 6, f"aim stays ({sway(c, c.e[0])[1]:.0f} degrees)"), wait=2, nothing=True)
case("rage_dizzy", {"duration": "1.2", "enemies": "true", "distance": "400"}, lambda c: (c.ok(sway(c, c.e[0])[0] > 3, "near"), c.ok(sway(c, c.e[3])[0] < 3, "not far away")), wait=1.8)
case("rage_dizzy", {"duration": "1.2", "enemies": "false", "allies": "true", "boss": "true"}, lambda c: (c.ok(sway(c, c.a)[0] > 3 and sway(c, c.b)[0] > 3, "ally and boss"), c.ok(sway(c, c.e[0])[0] < 3, "no enemies")), wait=1.8)

# ---- rage_pull
def pulled(c, p, t=0.35): return c.dist(c.b, p) - c.dist(c.b, p, t)
case("rage_pull", {"multiply": "1.5", "upward": "300"}, lambda c: (c.ok(pulled(c, c.e[2]) > 60, f"target pulled {pulled(c, c.e[2]):.0f} units"), c.eq("speed", c.speed(c.e[2], 0, 0.2), 1.5 * c.dist(c.b, c.e[2]), 110), c.eq("upward", c.up(c.e[2], 0, 0.2), 300, 60), c.ok(abs(pulled(c, c.e[0])) < 20, "others stay")), wait=1, pre=["px_target {b} {e2}"])
case("rage_pull", {"multiply": "-1.0", "speed": "0", "target": "false", "enemies": "true", "distance": "400"}, lambda c: (c.ok(pulled(c, c.e[0]) < -20, "pushed away"), c.ok(abs(pulled(c, c.e[3])) < 20, "not beyond the distance")), wait=1)
case("rage_pull", {"multiply": "0", "speed": "500", "target": "false", "enemies": "true"}, lambda c: (c.eq("speed near", c.speed(c.e[1], 0, 0.2), 500, 60), c.eq("speed far", c.speed(c.e[3], 0, 0.2), 500, 60)), wait=0.8)
case("rage_pull", {"multiply": "0.0", "speed": "300", "target": "false", "allies": "true"}, lambda c: (c.ok(c.speed(c.a, 0, 0.3) > 100, "ally pulled"), c.ok(c.speed(c.e[0], 0, 0.3) < 30, "no enemies")), wait=0.8, pre=["px_place {a} {b} 0 400 0"])
case("rage_pull", {"target": "false", "enemies": "true", "angle": "8"}, lambda c: (c.ok(c.speed(c.e[0], 0, 0.3) > 60, "in front"), c.ok(c.speed(c.e[1], 0, 0.3) < 30, "14 degrees off stays")), wait=0.8)
case("rage_pull", {"multiply": "0.3", "upward": "250", "weightless": "1.0", "beam": "materials/cable/rope.vmt"}, lambda c: (c.ok(c.up(c.e[2], 0.6, 0.95) > 200, f"no gravity for a second ({c.up(c.e[2], 0.6, 0.95):.0f})"), c.ok(bool(c.beams()) or bool(c.new("env_beam")) or bool(c.new("keyframe_rope")), "beam between them")), wait=1.6, pre=["px_target {b} {e2}"])

# ---- rage_abduct
def abduct(c):
    c.ok("teleported_mvm_bot" in c.effects(), "particle effect"), c.ok(any(c.cond(e, 15) for e in c.e), "stunned")
    c.ok(max(c.heights(e, 0, 3) for e in c.e) > 60, f"lifted {max(c.heights(e, 0, 3) for e in c.e):.0f} units")
case("rage_abduct", {"count": "25", "interval": "0.05", "distance": "200", "duration": "3", "width": "250", "height": "500", "speed": "100", "stun": "1.0", "damage": "20", "kill": "0", "particle": "teleported_mvm_bot"}, abduct, wait=5, stage="90 120 150 180")
case("rage_abduct", {"count": "25", "interval": "0.05", "distance": "150", "duration": "3", "width": "250", "height": "300", "speed": "200", "stun": "0", "kill": "0.5", "damage": "0"}, lambda c: (c.ok(any(c.dead(e) for e in c.e), "kills high up"), c.ok(not any(c.cond(e, 15) for e in c.e), "no stun")), wait=4, stage="90 120 150 180", weak=True)

# ---- rage_scramble
case("rage_scramble", {"duration": "2.0", "chance": "1.0"}, lambda c: (c.ok(c.moved(c.e[0], 1.5) < 40, f"can't walk ({c.moved(c.e[0], 1.5):.0f} units)"), c.ok(c.moved(c.e[0], 3.6, 2.4) > 100, "can walk after"), c.ok(c.moved(c.b, 1.5) > 100, "the boss can")), do=["slot", "at_press {e0} 8 1.5 0", "at_press {b} 16 1.5 0", "wait 2.4", "at_press {e0} 8 1.2 0", "wait 1.4"], stage="700 900")
case("rage_scramble", {"duration": "2.0", "chance": "0.5"}, lambda c: c.between("units walked", c.moved(c.e[0], 1.8), 40, 420), do=["slot", "at_press {e0} 8 1.8 0", "wait 2"], stage="700 900")
case("rage_scramble", {"duration": "1.5", "chance": "1.0", "enemies": "false", "target": "true", "distance": "3000"}, lambda c: (c.ok(c.moved(c.e[0], 1.1) < 40, "target"), c.ok(c.moved(c.e[1], 1.1) > 80, "not others")), do=["slot", "at_press {e0} 8 1.1 0", "at_press {e1} 8 1.1 0", "wait 1.6"], stage="700 900", pre=["px_target {b} {e0}"])
case("rage_scramble", {"duration": "1.5", "chance": "1.0", "distance": "500"}, lambda c: c.ok(c.moved(c.e[0], 1.1) > 80, "not beyond the distance"), do=["slot", "at_press {e0} 8 1.1 0", "wait 1.6"], stage="700 900")
case("rage_scramble", {"duration": "1.5", "chance": "1.0", "enemies": "false", "allies": "true"}, lambda c: (c.ok(c.moved(c.a, 1.1) < 40, "ally"), c.ok(c.moved(c.e[0], 1.1) > 80, "no enemies")), do=["slot", "at_press {a} 8 1.1 0", "at_press {e0} 8 1.1 0", "wait 1.6"], stage="700 900")

# ---- rage_charm
case("rage_charm", {"duration": "1.5", "walk": "true"}, lambda c: (c.ok(c.dist(c.b, c.e[1]) - c.dist(c.b, c.e[1], 1.4) > 120, f"walks {c.dist(c.b, c.e[1]) - c.dist(c.b, c.e[1], 1.4):.0f} units to the boss"), c.ok(c.moved(c.e[1], 2.8, 1.9) < 80, "stops after")), wait=3, stage="500 600 700")
case("rage_charm", {"duration": "1.2", "walk": "false"}, lambda c: (c.ok(c.moved(c.e[0], 1.0) < 30, "only looks, can't move"), c.ok(looks(c, c.e[0], c.b, 0.6), "looks at the boss")), do=["px_face {e0} 0 90", "slot", "at_press {e0} 8 1", "wait 1.6"], stage="500 600 700")
case("rage_charm", {"duration": "1.2", "walk": "false", "free": "true"}, lambda c: c.ok(c.moved(c.e[0], 1.0) > 80, "can still move"), do=["slot", "at_press {e0} 8 1", "wait 1.6"], stage="500 600 700")
case("rage_charm", {"duration": "1.0", "enemies": "false", "target": "true", "distance": "300"}, lambda c: (c.ok(c.moved(c.e[1], 0.9) > 60, "target"), c.ok(c.moved(c.e[0], 0.9) < 30, "not others")), wait=1.4, stage="500 600 700", pre=["px_target {b} {e1}"])
case("rage_charm", {"duration": "1.0", "distance": "550"}, lambda c: (c.ok(c.moved(c.e[0], 0.9) > 60, "near"), c.ok(c.moved(c.e[2], 0.9) < 30, "not beyond the distance")), wait=1.4, stage="450 500 900")
def looks(c, p, q, t):
    a = c.at(p, "angles", t); x, y = c.pos(p, t), c.pos(q, t)
    return bool(a and x and y) and abs((math.degrees(math.atan2(y[1] - x[1], y[0] - x[0])) - a[1] + 540) % 360 - 180) < 12

# ---- rage_grab
M3, RL = 33554432, 8192
def grab(c):
    c.between("held at", c.dist(c.b, c.e[0], 1.4), 120, 290), c.ok(any("Hold it 2" in t for t in c.texts()), "text with the number left")
    c.ok(c.speed(c.e[0], 1.5, 2.6) > 700 or c.up(c.e[0], 1.5, 2.6) > 400, f"thrown at {c.speed(c.e[0], 1.5, 2.6):.0f}"), c.eq_hit(c.e[0], 60, 6, "damage of the throw")
case("rage_grab", {"holds": "2", "throws": "1", "hold button": "25", "throw button": "13", "distance": "200", "range": "1000", "speed": "1200", "damage": "60", "text": "Hold it %d, throw %d"}, grab, do=["slot", "wait 0.3", f"at_press {{b}} {M3} 1.3 0", "wait 1.2", f"at_press {{b}} {M3 + RL} 0.2 0", "wait 1.2"], stage="500 900")
case("rage_grab", {"holds": "1", "range": "300"}, lambda c: c.ok(c.dist(c.b, c.e[0], 1.0) > 450, "out of range"), do=["slot", "wait 0.3", f"at_press {{b}} {M3} 0.9 0", "wait 1.2"], stage="500 900")
case("rage_grab", {"holds": "2", "width": "110", "distance": "150"}, lambda c: c.ok(c.dist(c.b, c.e[0], 1.2) < 350, "a wide crosshair grabs next to it"), do=["px_place {e0} {b} 500 65 0", "slot", "wait 0.3", f"at_press {{b}} {M3} 0.9 0", "wait 1.2"], stage="500 1300")
case("rage_grab", {"holds": "2", "width": "20", "distance": "150"}, lambda c: c.ok(c.dist(c.b, c.e[0], 1.2) > 450, "a narrow one doesn't"), do=["px_place {e0} {b} 500 65 0", "slot", "wait 0.3", f"at_press {{b}} {M3} 0.9 0", "wait 1.2"], stage="500 1300")

# ---- rage_taunt
case("rage_taunt", {"thriller": "true", "distance": "800"}, lambda c: (c.ok(c.cond(c.e[0], 7) is not None, "enemies taunt"), c.ok(c.cond(c.b, 7, 0, 9) is None, "the boss doesn't"), c.ok(c.cond(c.e[4], 7, 0, 9) is None, "not beyond 800")), wait=1.5, stage="150 300 450 600 1000")
case("rage_taunt", {"boss": "true"}, lambda c: (c.ok(c.cond(c.b, 7) is not None, "the boss taunts"), c.ok(c.cond(c.e[0], 7) is None, "no enemies")), wait=1.2)
case("rage_taunt", {"target": "true"}, lambda c: (c.ok(c.cond(c.e[1], 7) is not None, "the target taunts"), c.ok(c.cond(c.e[0], 7) is None, "no others")), wait=1.2, pre=["px_target {b} {e1}"])
case("rage_taunt", {"allies": "true", "distance": "300"}, lambda c: c.ok(c.cond(c.a, 7) is not None, "the ally taunts"), wait=1.2)
case("rage_taunt", {"through uber": "true"}, lambda c: c.ok(c.cond(c.e[0], 7) is not None, "invulnerable enemies taunt"), wait=1.2, pre=["at_cond {e0} 5 5"])
case("rage_taunt", {"through uber": "false"}, lambda c: c.ok(c.cond(c.e[0], 7) is None, "invulnerable enemies don't"), wait=1.2, pre=["at_cond {e0} 5 5"], nothing=True)
case("rage_taunt", {"repeat": "2", "interval": "0.8"}, lambda c: c.ok(c.cond(c.e[4], 7, 0.7, 9) is not None, "someone who comes near later taunts too"), do=["slot", "wait 0.4", "px_place {e4} {b} 300 100 0", "wait 1.6"], stage="150 300 450 600 1300")

# ---- rage_freeze
def frozen(c, p, start=0): return c.span(p, "movetype", lambda v: v == "0", start)
case("rage_freeze", {"duration": "1.5", "model": GIFT, "alpha": "77", "health": "50"}, lambda c: (c.eq("frozen s", (frozen(c, c.e[0]) or [0, None])[1], 1.5, 0.4), c.ok(any("halloween_gift" in i["model"] and i["color"].endswith(",77") for i in c.info()), "ice model with alpha 77"), c.ok(not frozen(c, c.e[1]), "only the target")), do=["slot", "wait 0.4", "px_info", "wait 1.8"], pre=["px_target {b} {e0}"])
case("rage_freeze", {"duration": "1.0", "medic duration": "2.0", "target": "false", "enemies": "true", "distance": "700"}, lambda c: (c.eq("Medic s", (frozen(c, c.e[3]) or [0, None])[1], 2.0, 0.4), c.eq("others s", (frozen(c, c.e[0]) or [0, None])[1], 1.0, 0.4), c.ok(not frozen(c, c.e[4]), "not beyond the distance")), wait=2.8, stage="150 300 450 600 1000")
case("rage_freeze", {"duration": "3.0", "health": "40", "model": "models/props_halloween/halloween_gift.mdl"}, lambda c: c.between("free after s", (frozen(c, c.e[0]) or [0, None])[1], 0.3, 1.6), do=["slot", "wait 0.6", "px_break {e1} {e0} 30", "wait 0.2", "px_break {e1} {e0} 30", "wait 1.8"], pre=["px_target {b} {e0}"])
case("rage_freeze", {"duration": "3.0", "presses": "3"}, lambda c: c.between("free after s", (frozen(c, c.e[0]) or [0, None])[1], 0.3, 2.2), do=["slot", "wait 0.4"] + ["at_press {e0} 2 0.1", "wait 0.3"] * 5 + ["wait 1.6"], pre=["px_target {b} {e0}"])
case("rage_freeze", {"duration": "3.0", "breaks": "1"}, lambda c: c.between("free after s", (frozen(c, c.e[0]) or [0, None])[1], 0.3, 1.2), do=["slot", "wait 0.6", "px_hit {e0} {b} 10 128", "wait 2.8"], pre=["px_target {b} {e0}"])
case("rage_freeze", {"duration": "1.5", "breaks": "0"}, lambda c: c.eq("frozen s", (frozen(c, c.e[0]) or [0, None])[1], 1.5, 0.4), do=["slot", "wait 0.6", "px_hit {e0} {b} 10 128", "wait 1.6"], pre=["px_target {b} {e0}"])
case("rage_freeze", {"duration": "1.5", "breaks": "16"}, lambda c: c.ok(not frozen(c, c.e[0]), "invulnerable players aren't frozen"), wait=1, pre=["px_target {b} {e0}", "at_cond {e0} 5 5"], nothing=True)
case("rage_freeze", {"duration": "1.0", "target": "false", "boss": "true", "allies": "true"}, lambda c: (c.ok(bool(frozen(c, c.b)) and bool(frozen(c, c.a)), "boss and ally"), c.ok(not frozen(c, c.e[0]), "no enemies")), wait=1.6)

# ---- rage_reverse
def back(c, p, t=0.8):
    a, b = c.pos(p, 0), c.pos(p, t); ang = (c.at(p, "angles", 0) or (0, 0, 0))[1]
    return (b[0] - a[0]) * math.cos(math.radians(ang)) + (b[1] - a[1]) * math.sin(math.radians(ang)) if a and b else 0
WALKERS = ["slot", "at_press {e0} 8 0.8 0", "at_press {e3} 8 0.8 0", "at_press {a} 8 0.8 0", "at_press {b} 16 0.8 0", "wait 1.8", "at_press {e0} 8 0.6 0", "wait 0.8"]
case("rage_reverse", {"duration": "1.5", "distance": "700"}, lambda c: (c.ok(back(c, c.e[0]) < -40, f"walks backwards ({back(c, c.e[0]):.0f})"), c.ok(back(c, c.e[3]) > 40, "not beyond the distance"), c.ok(back(c, c.a) > 40, "not the ally"), c.ok(back(c, c.b) < -40, "not the boss"), c.ok(c.dist(c.e[0], c.b, 2.5) < c.dist(c.e[0], c.b, 1.7) - 30, "normal after")), do=WALKERS, stage="500 550 600 900")
case("rage_reverse", {"duration": "1.5", "enemies": "false", "target": "true", "boss": "true", "allies": "true"}, lambda c: (c.ok(back(c, c.e[3]) < -40, "target"), c.ok(back(c, c.b) > 40, "boss"), c.ok(back(c, c.a) < -40, "ally"), c.ok(back(c, c.e[0]) > 40, "not others")), do=WALKERS, stage="500 550 600 900", pre=["px_target {b} {e3}"])

# ---- rage_swallow
def swallow(c):
    c.ok(c.dist(c.b, c.e[1], 1.0) < c.dist(c.b, c.e[1]) - 60, "pulls enemies in")
    d = c.dmg(c.e[0]); c.ok(bool(d) and 10 <= d[-1] <= 60, f"damage in the end {d[-1:]}"), c.ok(c.speed(c.e[0], 2.3, 3.5) > 350 or c.up(c.e[0], 2.3, 3.5) > 350, f"spat out at {c.speed(c.e[0], 2.3, 3.5):.0f}")
    c.ok(c.span(c.e[0], "overlay", lambda v: "tvscreen" in v, 0, 9) is not None, "picture while inside")
case("rage_swallow", {"duration": "2.5", "radius": "800", "pull": "300", "speed": "500", "reach": "60", "damage": "20", "max damage": "55", "throw": "700", "overlay": "effects/tvscreen_noise002a", "safe": "2"}, swallow, wait=4.5, stage="120 500 1300")
case("rage_swallow", {"duration": "3", "damage": "100", "max damage": "30", "reach": "60"}, lambda c: c.eq("damage with a limit", max(c.dmg(c.e[0]) or [0]), 30, 3), wait=4.5, stage="100 1300 1400")
case("rage_swallow", {"duration": "0"}, lambda c: c.ok(not c.dmg(c.e[0], 0, 1.4) and bool(c.speed(c.e[0], 1.4, 2.6) > 200 or c.dmg(c.e[0], 1.4, 3)), "stays until the end is used"), do=["slot", "wait 1.6", "slot2", "wait 1.5"], second=("rage_swallow", {"end": "true"}), stage="100 1300 1400")
case("rage_swallow", {"duration": "1.0", "radius": "300", "pull": "600"}, lambda c: c.ok(c.moved(c.e[1], 0.8) < 25, "not beyond the radius"), wait=2, stage="200 800", nothing=True)

# ---- rage_lock_up
def lockup(c):
    s = [r for r in c.new() if "halloween_gift" in r["model"]]
    c.ok(bool(s), "it appears"), c.eq_hit(c.e[0], 6), c.eq("time between hits", c.hits(c.e[0])[2]["time"] - c.hits(c.e[0])[1]["time"] if len(c.hits(c.e[0])) > 2 else None, 0.4, 0.08)
    c.ok(any("w_easteregg" in i["model"] for i in c.info()) or any("w_easteregg" in r["model"] for r in c.new()), "other model with someone inside")
    c.eq("over after s", max((h["time"] for h in c.hits(c.e[0])), default=0) - c.t, 3.6, 0.8)
case("rage_lock_up", {"speed": "700", "turn": "360", "duration": "4.0", "reach": "60", "damage": "6", "interval": "0.4", "model": GIFT, "trap model": "models/player/saxton_hale/w_easteregg.mdl", "hide": "true", "sound interval": "1"}, lockup, do=["slot", "wait 1.5", "px_info", "wait 3.5"], stage="250 1200")
case("rage_lock_up", {"speed": "700", "turn": "360", "duration": "4.0", "hurt": "false"}, lambda c: c.ok(not [h for h in c.tr.damage(c.t + 1.4, c.end, attacker=c.a) if h["damage"] > 0], "can't be hurt inside"), do=["slot", "wait 1.6", "px_hit {e0} {a} 20 2", "wait 0.5", "at_clear"], stage="250 1200", nothing=True)
case("rage_lock_up", {"speed": "700", "turn": "360", "duration": "4.0", "hurt": "true"}, lambda c: c.ok(bool([h for h in c.tr.damage(c.t + 1.4, c.end, attacker=c.a) if h["damage"] > 0]), "can be hurt inside"), do=["slot", "wait 1.6", "px_hit {e0} {a} 20 2", "wait 0.5", "at_clear"], stage="250 1200")
case("rage_lock_up", {"speed": "700", "turn": "360", "duration": "4.0", "damage": "4", "interval": "0.3", "uber": "true"}, lambda c: c.ok(not c.dmg(c.e[0], 2.2, 9), "an ÜberCharge ends it"), do=["slot", "wait 1.6", "at_cond {e0} 5 2", "wait 1.6"], stage="250 1200", nothing=True)
case("rage_lock_up", {"speed": "250", "duration": "1.0"}, lambda c: (c.no_hit(None, "gone before it arrives"), c.ok(all(r["end"] for r in c.new("prop_")) if c.new("prop_") else True, "gone after the duration")), wait=2, stage="900 1200", nothing=True)

# ---- special_late_kill
passive("special_late_kill", {"delay": "1.2", "particle": "ghost_smoke", "gib": "true"}, lambda c: (c.ok(not c.dead(c.e[0], 0, 0.9), "not dead right away"), c.ok(c.dead(c.e[0], 0.9, 2.0), "dead after 1.2 s"), c.ok("ghost_smoke" in c.effects(), "particle effect")), do=["go", "px_hit {e0} {b} 900", "wait 2.2"], weak=True)
passive("special_late_kill", {"minimum": "0.5", "maximum": "0.5", "hit duration": "0.6", "particle": "ghost_smoke"}, lambda c: (c.eq_hit(c.e[0], 50, 4), c.ok("ghost_smoke" in c.effects(), "particle effect on who survives")), do=["go", "px_hit {e0} {b} 100", "wait 1"])
passive("special_late_kill", {"crit chance": "100"}, lambda c: c.ok(bool(c.hits(c.e[0])) and (bool(c.hits(c.e[0])[0]["type"] & 1048576) or c.dmg(c.e[0])[0] > 250), f"critical hit {c.dmg(c.e[0])[:1]}"), do=["go", "px_hit {e0} {b} 100", "wait 0.4"])

# ---- rage_bad_pickups
def packs(c):
    dark = [i for i in c.info() if i["class"].startswith("item_") and i["color"] == "10,0,0,255"]
    c.eq("dark packs", len(dark), 3, 0)
case("rage_bad_pickups", {"count": "3", "duration": "2", "color": "10 ; 0 ; 0 ; 255"}, packs, do=["px_pack item_healthkit_small {e3}", "px_pack item_healthkit_medium {e4}", "px_pack item_ammopack_small {e2}", "px_pack item_healthkit_full {e1}", "at_stage {b} 1200 1300", "slot", "wait 0.2", "px_info", "wait 2.3"])
case("rage_bad_pickups", {"count": "50", "duration": "0", "health": "1.0"}, lambda c: c.ok((c.num(c.e[4], "hp", 1.0) or 0) < (c.num(c.e[4], "hp") or 0) - 20, f"health from {c.at(c.e[4], 'hp')} to {c.at(c.e[4], 'hp', 1.0)}"), do=["px_pack item_healthkit_medium {e8}", "wait 0.1", "px_place {e8} {b} 0 -300 0", "slot", "wait 0.3", "px_hp {e4} 0.5", "wait 0.1", "px_pack_go {e4}", "wait 1"])

# ---- rage_sky_dive
def dive(c):
    z = c.heights(c.b, 0, 3)
    c.ok(z > 1000, f"starts {z:.0f} units up"), c.started(901, 902), c.started(903, 904), c.ok(any("DIVE" in t for t in c.texts()), "text"), c.ok(c.moved(c.b, 5) < 900, "comes back")
    c.ok(any("halloween_gift" in r["model"] for r in c.new()), "decoy"), c.ok(c.dist(c.b, c.e[0], 0.5) > 0, "")
case("rage_sky_dive", {"height": "1500", "duration": "3.0", "speed": "700", "end speed": "900", "angle": "45", "low": "901", "high": "902", "end_low": "903", "end_high": "904", "text": "DIVE", "decoy": GIFT, "decoy push": "300", "decoy radius": "150", "safe": "1.0", "outline": "true", "arm": "0.5", "button": "11", "airblast": "true"}, dive, wait=6, stage="100 500")
case("rage_sky_dive", {"height": "1500", "duration": "8.0", "speed": "100", "end speed": "110", "low": "905", "arm": "0.6", "button": "11"}, lambda c: c.when(905, 1.6, 0.4), do=["slot", "wait 1", "at_press {b} 2048 0.1", "wait 2.5"])

# ---- rage_time_stop
def stopped(c, p, t0=0.1, t1=0.8): return c.moved(p, t1, t0) < 20
TS = ["slot", "at_press {e0} 8 0.8 0", "at_press {a} 8 0.8 0", "at_press {b} 16 0.8 0", "wait 0.2", "px_hit {e0} {b} 25", "wait 0.2", "px_hit {e0} {b} 25", "wait 1.6"]
case("rage_time_stop", {"duration": "1.2", "low": "906", "high": "907"}, lambda c: (c.ok(stopped(c, c.e[0]), "enemies stand still"), c.ok(not stopped(c, c.a) and not stopped(c, c.b), "boss and ally walk"), c.when(906, 1.2, 0.3), c.started(907), c.ok(sum(c.dmg(c.e[0], 0, 1.0)) == 0 and near50(sum(c.dmg(c.e[0], 1.0, 9))), f"damage comes at the end ({sum(c.dmg(c.e[0], 1.0, 9)):g})")), do=TS, stage="500 600")
def near50(x): return abs(x - 50) < 6
case("rage_time_stop", {"duration": "1.2", "damage": "later", "max damage": "20"}, lambda c: c.eq("damage at the end", sum(c.dmg(c.e[0], 1.0, 9)), 20, 3), do=TS, stage="500 600")
case("rage_time_stop", {"duration": "1.2", "damage": "none"}, lambda c: c.eq("damage", sum(c.dmg(c.e[0])), 0, 0), do=TS, stage="500 600", nothing=True)
case("rage_time_stop", {"duration": "1.2", "damage": "normal"}, lambda c: c.eq("damage at once", sum(c.dmg(c.e[0], 0, 0.9)), 50, 5), do=TS, stage="500 600")
case("rage_time_stop", {"duration": "1.2", "distance": "400", "allies": "true"}, lambda c: (c.ok(not stopped(c, c.e[0]), "not beyond the distance"), c.ok(stopped(c, c.a), "ally")), do=TS, stage="700 800")
case("rage_time_stop", {"duration": "1.2", "enemies": "false"}, lambda c: c.ok(not stopped(c, c.e[0]), "enemies walk"), do=TS, stage="500 600")
case("rage_time_stop", {"duration": "1.2", "conditions": "28"}, lambda c: c.ok(not stopped(c, c.e[0]), "a player with the condition walks"), do=["at_cond {e0} 28 5"] + TS, stage="500 600")
PS = ["px_shoot {e1} tf_projectile_rocket 300 30", "wait 0.1", "slot", "wait 0.3", "px_info", "wait 0.4", "px_info", "wait 1", "px_info", "wait 0.3"]
def rocket(c, t0, t1): return [i for i in c.info(t0, t1, R)]
case("rage_time_stop", {"duration": "1.2", "projectiles": "true", "turn": "true"}, lambda c: (c.ok(bool(rocket(c, .1, .5)) and bool(rocket(c, .5, .9)) and math.dist(rocket(c, .1, .5)[0]["pos"], rocket(c, .5, .9)[0]["pos"]) < 10, "the rocket hangs still"), c.ok(bool(rocket(c, 1.4, 9)) and rocket(c, 1.4, 9)[0]["team"] == c.num(c.b, "team"), "then it is the boss's")), do=PS, stage="1200 1300")
case("rage_time_stop", {"duration": "1.2", "projectiles": "false"}, lambda c: c.ok(bool(rocket(c, .1, .5)) and bool(rocket(c, .5, .9)) and math.dist(rocket(c, .1, .5)[0]["pos"], rocket(c, .5, .9)[0]["pos"]) > 60, "the rocket flies on"), do=PS, stage="1200 1300")
case("rage_time_stop", {"duration": "1.0", "buildings": "true"}, lambda c: c.ok(any(s["disabled"] == "1" for _, s in c.sentry()) and c.sentry()[-1][1]["disabled"] == "0", "Sentry Gun off, and on again after"), wait=1.8, pre=SG)
case("rage_time_stop", {"duration": "1.0", "buildings": "false"}, lambda c: c.ok(not any(s["disabled"] == "1" for _, s in c.sentry()), "Sentry Gun stays on"), wait=1.4, pre=SG, nothing=True)

# ---- rage_drown
def drowning(c, p): return [h for h in c.tr.damage(c.t, c.end, victim=p) if h["type"] & 16384]
case("rage_drown", {"duration": "14", "distance": "400"}, lambda c: (c.ok(bool(drowning(c, c.e[0])), "enemies drown"), c.ok(not drowning(c, c.e[3]), "not beyond the distance"), c.ok(not drowning(c, c.b), "not the boss")), wait=15.5)
case("rage_drown", {"duration": "14", "enemies": "false", "target": "true", "allies": "true", "boss": "true"}, lambda c: (c.ok(bool(drowning(c, c.e[3])), "target"), c.ok(bool(drowning(c, c.a)), "ally"), c.ok(bool(drowning(c, c.b)), "boss"), c.ok(not drowning(c, c.e[0]), "not others")), wait=15, pre=["px_target {b} {e3}"])

# ---- rage_friendly_fire
case("rage_friendly_fire", {"duration": "1.0"}, lambda c: (c.ok(any(h["damage"] > 0 and h["time"] < c.t + 0.9 for h in c.tr.damage(c.t, c.end, attacker=c.e[1], victim=c.e[0])), "teammates can hurt each other"), c.ok(not any(h["damage"] > 0 and h["time"] > c.t + 1.2 for h in c.tr.damage(c.t, c.end, attacker=c.e[1], victim=c.e[0])), "not after")), do=["slot", "wait 0.3", "px_hit {e0} {e1} 20", "wait 1.2", "px_hit {e0} {e1} 20", "wait 0.4"])

# ---- rage_prop
def prop(c):
    i = [i for i in c.info(0, 1) if "halloween_gift" in i["model"]]
    c.eq("props", len(i), 2, 0)
    if i:
        c.eq("size", i[0]["scale"], 1.5, 0.02), c.ok(i[0]["skin"] == 1, "skin 1"), c.ok(i[0]["color"] == "9,8,7,200", f"color {i[0]['color']}"), c.eq("height", i[0]["pos"][2] - c.pos(c.e[0], 0.3)[2], 40, 8)
    s = [r for r in c.new() if "halloween_gift" in r["model"]]
    c.eq("gone after s", s[0]["end"] - s[0]["time"] if s and s[0]["end"] else None, 1.0, 0.3), c.ok("ghost_smoke" in c.effects(), "particle effect")
case("rage_prop", {"model": GIFT, "duration": "1.0", "scale": "1.5", "skin": "1", "color": "9 ; 8 ; 7 ; 200", "height": "40", "distance": "400", "particle": "ghost_smoke", "animation": "idle"}, prop, do=["slot", "wait 0.3", "px_info", "wait 1.2"])
case("rage_prop", {"model": GIFT, "duration": "1.5", "follow": "true", "hide": "true", "enemies": "false", "target": "true"}, lambda c: (c.ok(bool(c.info(0.9)) and any("halloween_gift" in i["model"] and math.dist(i["pos"], c.pos(c.e[0], c.info(0.9)[0]["time"])) < 60 for i in c.info(0.9)), "moves along"), c.ok((c.at(c.e[0], "color", 0.5) or "").split(",")[3:4] == ["0"] or (c.at(c.e[0], "color", 0.5) or "").endswith(",10"), f"the player can't be seen ({c.at(c.e[0], 'color', 0.5)})")), do=["slot", "at_press {e0} 8 0.8", "wait 1", "px_info", "wait 0.8"], stage="600 700", pre=["px_target {b} {e0}"])
case("rage_prop", {"model": "player", "duration": "1.0", "enemies": "false", "boss": "true", "allies": "true", "animation air": "idle"}, lambda c: c.eq("images of players", len([i for i in c.info() if "models/player/" in i["model"]]), 2, 0), do=["slot", "wait 0.3", "px_info", "wait 1"])

# ---- special_water_arena
def water(c):
    c.ok(c.at(c.e[0], "overlay", 0.5) == "effects/water_refracting" or "water" in (c.at(c.e[0], "overlay", 0.5) or ""), f"picture `{c.at(c.e[0], 'overlay', 0.5)}`")
    c.ok(c.moved(c.e[0], 1.2) > 20 or (c.pos(c.e[0], 1.2) or (0, 0, 0))[2] > (c.pos(c.e[0]) or (0, 0, 0))[2] + 10, "players swim up")
passive("special_water_arena", {"overlay": "effects/water_warp", "minicrits": "true", "replace": "true"}, water, do=["go", "at_press {e0} 2 1", "wait 1.6"], alone=True)
passive("special_water_arena", {"pyro melee": "2.0", "pyro secondary": "3.0"}, lambda c: (lambda d: (c.eq("Pyro melee", d[0] if d else None, 200, 12), c.eq("Pyro secondary", d[1] if len(d) > 1 else None, 300, 15)))([h["damage"] for h in c.tr.damage(c.t, c.end, attacker=c.e[2], victim=c.b)]), do=["at_weapon {e2} tf_weapon_fireaxe", "wait 0.8", "go", "px_hit {b} {e2} 100 128", "wait 0.3", "at_weapon {e2} tf_weapon_shotgun_pyro", "wait 0.8", "px_hit {b} {e2} 100 2", "wait 0.3"], alone=True)

# ---- rage_daze
case("rage_daze", {"duration": "1.5", "slowdown": "0.8", "flags": "1", "particle": "ghost_smoke"}, lambda c: (c.eq_cond(c.e[0], 15, 1.5, 0.15), c.ok(c.cond(c.e[1], 15) is None, "only the target"), c.ok("ghost_smoke" in c.effects(), "particle effect"), c.eq("walking speed", c.speed(c.e[0], 0.6, 1.2), 90, 15)), do=["slot", "at_press {e0} 8 1.2 0", "wait 2.2"], pre=["px_target {b} {e0}"], stage="700 900")
case("rage_daze", {"duration": "1.0", "flags": "98"}, lambda c: (c.eq_cond(c.e[0], 15, 1.0, 0.85), c.ok(c.moved(c.e[0], 0.8) < 60, "can't really walk")), do=["slot", "at_press {e0} 8 0.8", "wait 2.6"], pre=["px_target {b} {e0}"])
case("rage_daze", {"duration": "1.0", "target": "false", "enemies": "true", "distance": "400"}, lambda c: (c.ok(c.cond(c.e[0], 15) is not None and c.cond(c.e[1], 15) is not None, "near enemies"), c.ok(c.cond(c.e[3], 15) is None, "not beyond the distance")), wait=1.4)
case("rage_daze", {"duration": "1.0", "target": "false", "allies": "true"}, lambda c: c.ok(c.cond(c.a, 15) is not None, "ally"), wait=1.4)
case("rage_daze", {"duration": "1.0", "uber": "false"}, lambda c: c.ok(c.cond(c.e[0], 15) is None, "not with ÜberCharge"), wait=1, pre=["px_target {b} {e0}", "at_cond {e0} 5 5"], nothing=True)
case("rage_daze", {"duration": "1.0", "uber": "true"}, lambda c: c.ok(c.cond(c.e[0], 15) is not None, "also with ÜberCharge"), wait=1.3, pre=["px_target {b} {e0}", "at_cond {e0} 5 5"])
