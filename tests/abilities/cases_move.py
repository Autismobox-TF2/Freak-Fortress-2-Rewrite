import re
from cases import case, passive
import math
DUCK, JUMP, M2, RL, M3 = 4, 2, 2048, 8192, 33554432

# ---- rage_lunge
case("rage_lunge", {"speed": "900", "duration": "0.5", "low": "901", "high": "902", "conditions": "28"}, lambda c: (c.eq("speed", c.speed(c.b, 0, 0.3), 900, 120), c.started(901, 902), c.ok(c.cond(c.b, 28) is not None, "condition 28"), c.between("ends after s", c.slots()[0][0] if c.slots() else None, 0.05, 0.75)), wait=1.6, stage="1300 1400", pre=["px_face {b} -20 0"])
case("rage_lunge", {"speed": "900", "duration": "0.5", "up": "10"}, lambda c: c.ok(c.up(c.b, 0, 0.2) < 330, f"upward speed {c.up(c.b, 0, 0.2):.0f}, limited by 10 degrees"), wait=1.2, stage="1300 1400", pre=["px_face {b} -60 0"], nothing=True)
case("rage_lunge", {"speed": "900", "duration": "0.5", "up": "60"}, lambda c: c.ok(c.up(c.b, 0, 0.2) > 550, f"upward speed {c.up(c.b, 0, 0.2):.0f}"), wait=1.2, stage="1300 1400", pre=["px_face {b} -60 0"])
case("rage_lunge", {"speed": "900", "duration": "0.6", "down": "10", "land": "false"}, lambda c: c.ok(c.down(c.b, 0, 0.15) > -330, f"downward speed {c.down(c.b, 0, 0.15):.0f}"), wait=1.2, stage="1300 1400", pre=["at_up {b} 300", "px_face {b} 70 0"], nothing=True)
case("rage_lunge", {"speed": "700", "duration": "0.6", "upward": "400"}, lambda c: (c.eq("upward", c.up(c.b, 0, 0.15), 400, 70), c.eq("forward", c.speed(c.b, 0, 0.3), 700, 90)), wait=1.2, stage="1300 1400", pre=["px_face {b} 30 0"])
ST = ["slot", "wait 0.2", "px_face {b} -5 90", "wait 0.25", "wait 1"]
def turned(c):
    v = c.vels(c.b, 0.3, 0.55); f = c.vels(c.b, 0, 0.2)
    if not v or not f: return None
    a = math.degrees(math.atan2(f[0][1], f[0][0])); b = math.degrees(math.atan2(v[-1][1], v[-1][0]))
    return abs((b - a + 540) % 360 - 180)
case("rage_lunge", {"speed": "700", "duration": "0.8", "steer": "true", "land": "false"}, lambda c: c.ok((turned(c) or 0) > 50, f"turned {turned(c)} degrees"), do=ST, stage="1300 1400", pre=["px_face {b} -20 0"])
case("rage_lunge", {"speed": "700", "duration": "0.8", "steer": "false", "land": "false"}, lambda c: c.ok((turned(c) or 0) < 25, f"goes straight on ({turned(c)} degrees)"), do=ST, stage="1300 1400", pre=["px_face {b} -20 0"], nothing=True)
case("rage_lunge", {"speed": "500", "duration": "1.2", "land": "false", "low": "903"}, lambda c: c.when(903, 1.2, 0.2), wait=1.8, stage="1300 1400")
case("rage_lunge", {"speed": "500", "duration": "3.0", "land": "true", "low": "904", "upward": "300"}, lambda c: c.between("ends on landing, after s", c.slots()[0][0] if c.slots() else None, 0.3, 1.4), wait=2, stage="1300 1400")

# ---- rage_slam
def slam(c):
    c.eq("upward speed", c.up(c.b, 0, 0.6), 700, 80), c.ok(c.moved(c.b, 0.25) < 15, "hangs still first"), c.ok(c.span(c.b, "gravity", lambda v: float(v) > 7.5, 0.7, 9) is not None or c.down(c.b, 0.9, 2.5) < -900, f"drops at {-c.down(c.b, 0.9, 2.5):.0f}")
    c.ok(c.cond(c.b, 28) is not None, "condition until landing"), c.started(905, 906), c.between("lands after s", c.slots()[0][0] if c.slots() else None, 1.0, 2.0), c.ok(c.at(c.b, "gravity", 2.8) in ("1.00", "0.00"), "normal gravity after")
case("rage_slam", {"freeze": "0.3", "upward": "700", "delay": "1.0", "gravity": "8.0", "conditions": "28", "low": "905", "high": "906", "thirdperson": "true"}, slam, wait=3)

# ---- special_flap
passive("special_flap", {"upward": "600", "forward": "200", "interval": "0.4", "cost": "10"}, lambda c: (c.eq("upward", c.up(c.b, 0, 1.2), 600, 90), c.eq("rage used in a second", 100 - (c.num(c.b, "rage", 1.05) or 0), 30, 11), c.ok(c.speed(c.b, 0, 1.2) > 100, "forward")), do=["at_rage {b} 99", "at_up {b} 200", "go", f"at_press {{b}} {JUMP} 1.0", "wait 1.5"])
passive("special_flap", {"cost": "10"}, lambda c: c.ok(c.up(c.b, 0.1, 1) < 60, "nothing without rage"), do=["at_rage {b} 0", "at_up {b} 200", "go", f"at_press {{b}} {JUMP} 0.8", "wait 1"], nothing=True)

# ---- rage_speed
case("rage_speed", {"boss": "450", "enemies": "150", "distance": "500", "duration": "1.5"}, lambda c: (c.eq("boss", c.num(c.b, "speed", 0.6), 450, 3), c.eq("near enemy", c.num(c.e[0], "speed", 0.6), 150, 3), c.ok(c.num(c.e[3], "speed", 0.6) == c.num(c.e[3], "speed", -0.02), "far enemy stays"), c.eq("lasts s", (c.span(c.b, "speed", lambda v: v == "450") or [0, None])[1], 1.5, 0.3)), wait=2.4)
case("rage_speed", {"target": "* 0.5", "allies": "+ 100", "duration": "1.0"}, lambda c: (c.eq("target", c.num(c.e[1], "speed", 0.5), 0.5 * (c.num(c.e[1], "speed", -0.02) or 0), 4), c.eq("ally", c.num(c.a, "speed", 0.5), 100 + (c.num(c.a, "speed", -0.02) or 0), 4), c.ok(c.num(c.e[1], "speed", 1.6) == c.num(c.e[1], "speed", -0.02), "back after")), wait=1.8, pre=["px_target {b} {e1}"])
passive("special_speed", {"full health": "300", "no health": "450"}, lambda c: (c.eq("full health", c.num(c.b, "speed", 0.3), 300, 12), c.eq("half health", c.num(c.b, "speed", 0.9), 375, 12), c.eq("almost dead", c.num(c.b, "speed", 1.5), 450, 12)), do=["wait 0.4", "go", "wait 0.4", "px_hp {b} 0.5", "wait 0.6", "px_hp {b} 0.01", "wait 0.7"])
passive("special_speed", {"full health": "300", "no health": "300", "watched": "450", "watchers": "1", "watch angle": "40"}, lambda c: (c.eq("watched", c.num(c.b, "speed", 0.4), 450, 12), c.eq("not watched", c.num(c.b, "speed", 1.2), 300, 12)), do=["wait 0.4", "go", "wait 0.5"] + [f"px_face {{e{i}}} 0 180" for i in range(9)] + ["px_face {k} 0 180", "wait 1"])
passive("special_speed", {"full health": "420", "no health": "420", "while": "28"}, lambda c: (c.ok((c.num(c.b, "speed", 0.3) or 0) != 420, f"usual speed {c.num(c.b, 'speed', 0.3)}"), c.eq("with the condition", c.num(c.b, "speed", 0.9), 420, 6)), do=["wait 0.4", "go", "wait 0.4", "at_cond {b} 28 5", "wait 0.8"])

# ---- gravity
case("rage_gravity", {"boss": "0.4", "enemies": "2.0", "distance": "500", "duration": "1.2"}, lambda c: (c.eq("boss", c.num(c.b, "gravity", 0.5), 0.4, 0.02), c.eq("near enemy", c.num(c.e[0], "gravity", 0.5), 2.0, 0.02), c.ok(c.num(c.e[3], "gravity", 0.5) != 2.0, "far enemy stays"), c.eq("lasts s", (c.span(c.b, "gravity", lambda v: v == "0.40") or [0, None])[1], 1.2, 0.3)), wait=2)
case("rage_gravity", {"target": "3.0", "allies": "0.5", "duration": "0.8"}, lambda c: (c.eq("target", c.num(c.e[1], "gravity", 0.4), 3.0, 0.02), c.eq("ally", c.num(c.a, "gravity", 0.4), 0.5, 0.02)), wait=1.3, pre=["px_target {b} {e1}"])
passive("special_gravity", {"gravity": "0.3"}, lambda c: c.eq("gravity", c.num(c.b, "gravity", 0.3), 0.3, 0.02), do=["wait 0.5", "go", "wait 0.5"])

# With a gravity of its own: back at that one after a climb and after a slam, and at the normal one when the boss is taken away
SG = {"special_gravity": {"gravity": "0.4"}}
def own_gravity(c, during, after, gone):
    c.eq("before", c.num(c.b, "gravity", -0.02), 0.4, 0.02), c.ok(any(v not in ("0.40",) for _, v in c.tr.between(c.b, "gravity", c.t + 0.05, c.t + during)), f"changes during the move {sorted(set(v for _, v in c.tr.between(c.b, 'gravity', c.t, c.t + during)))}")
    c.eq("after it", c.num(c.b, "gravity", after), 0.4, 0.02), c.ok(c.num(c.b, "gravity", gone) in (0.0, 1.0), f"without the boss {c.at(c.b, 'gravity', gone)}, boss is {c.at(c.b, 'boss', gone)!r}")
GONE = ['ff2_makeboss "#{ub}"', "wait 0.6"]
passive("special_climb", {"button": "11", "distance": "60"}, lambda c: own_gravity(c, 0.8, 1.9, 2.5), do=["wait 0.4", "at_wall {b} 250", "go", f"at_press {{b}} {M2} 0.7", "wait 2"] + GONE, extra=SG)
case("rage_slam", {"freeze": "0.3", "upward": "500", "delay": "0.8", "gravity": "8.0", "low": "905", "high": "906"}, lambda c: own_gravity(c, 2.5, 2.9, 3.5), do=["slot", "wait 3"] + GONE, extra=SG)

# ---- special_climb
def above(c, t): return (c.pos(c.b, t) or (0, 0, 0))[2] - (c.pos(c.e[0], t) or (0, 0, 0))[2]  # Above an enemy on the floor
CL = ["at_wall {b} 200", "go", f"at_press {{b}} {M2} 0.5", "wait 0.5"]
passive("special_climb", {"button": "11", "distance": "60"}, lambda c: (c.ok(abs((c.pos(c.b, 0.45) or (0, 0, 0))[2] - (c.pos(c.b, 0.1) or (0, 0, 99))[2]) < 15, "clings to the wall"), c.ok(above(c, 0.45) > 100, f"high up ({above(c, 0.45):.0f} units)")), do=CL + ["wait 0.3"])
passive("special_climb", {"button": "13"}, lambda c: c.ok((c.pos(c.b, 0.45) or (0, 0, 0))[2] < (c.pos(c.b, 0.1) or (0, 0, 0))[2] - 20, "another button doesn't"), do=CL + ["wait 0.3"])
passive("special_climb", {"button": "11", "speed": "300", "look": "20"}, lambda c: c.eq("climbing speed", c.up(c.b, 0.1, 0.8), 300, 45), do=["at_wall {b} 120", "go", f"at_press {{b}} {M2 + 8} 0.8 -50", "wait 1.2"])
passive("special_climb", {"button": "11", "speed": "300", "look": "60"}, lambda c: c.ok(c.up(c.b, 0.1, 0.7) < 60, "not looking up far enough"), do=["at_wall {b} 120", "go", f"at_press {{b}} {M2 + 8} 0.8 -40", "wait 1.2"], nothing=True)
passive("special_climb", {"button": "11", "jump": "500", "jump angle": "30"}, lambda c: (c.eq("upward speed of a leap", c.up(c.b, 0.4, 0.9), 250, 70), c.eq("speed from the wall", c.speed(c.b, 0.4, 0.9), 433, 90)), do=["at_wall {b} 200", "go", f"at_press {{b}} {M2} 0.4", "wait 0.4", f"at_press {{b}} {M2 + JUMP} 0.1", "wait 0.6"])
passive("special_climb", {"button": "11", "turn": "30"}, lambda c: c.eq("degrees between the view and the wall", abs((c.at(c.b, "angles", 0.6)[1] + 45) % 90 - 45), 30, 4), do=["at_wall {b} 250", "px_face {b} 0 90", "go", f"at_press {{b}} {M2} 0.7", "wait 0.9"])
passive("special_climb", {"button": "11", "turn": "180"}, lambda c: (c.ok(abs((c.pos(c.b, 0.6) or (0, 0, 0))[2] - (c.pos(c.b, 0.1) or (0, 0, 99))[2]) < 15, "clings in any direction"), c.ok(above(c, 0.6) > 100, f"high up ({above(c, 0.6):.0f} units)")), do=["at_wall {b} 250", "px_face {b} 0 90", "go", f"at_press {{b}} {M2} 0.7", "wait 0.9"])
passive("special_climb", {"button": "11", "attack": "false"}, lambda c: c.ok(not c.sounds_like("swing", 0.1, 0.7), "can't attack on the wall"), do=["at_wall {b} 250", "go", f"at_press {{b}} {M2 + 1} 0.7", "wait 0.9"], nothing=True)
passive("special_climb", {"button": "11", "attack": "true"}, lambda c: c.ok(c.sounds_like("swing", 0.1, 1.8), "can attack on the wall"), do=["at_wall {b} 250", "go", f"at_press {{b}} {M2 + 1} 1.7", "wait 1.9"])
passive("special_climb", {"button": "11", "airblast": "0.6"}, lambda c: c.ok((c.pos(c.b, 0.9) or (0, 0, 0))[2] < (c.pos(c.b, 0.35) or (0, 0, 0))[2] - 20, "falls after an airblast"), do=["at_wall {b} 300", "go", f"at_press {{b}} {M2} 1.4", "wait 0.4", "px_airblast {e2} {b}", "wait 1"])

# ---- special_glide
GL = ["at_float {b} 400 0.2", "wait 0.4", "go", f"at_press {{b}} {JUMP} 0.15", "wait 1.1"]
passive("special_glide", {"speed": "80", "duration": "0.8", "cooldown": "1"}, lambda c: (c.eq("falling speed", -min((v[2] for v in c.vels(c.b, 0.3, 0.7)), default=0), 80, 25), c.ok(c.down(c.b, 0.9, 1.6) < -150, "falls after the duration")), do=GL + ["wait 0.6"])
passive("special_glide", {"speed": "80", "decay": "300", "duration": "0"}, lambda c: c.eq("falling speed after 0.8 s", -min((v[2] for v in c.vels(c.b, 0.2, 0.85)), default=0), 320, 70), do=GL)
passive("special_glide", {"speed": "50", "hold": "true", "duration": "5"}, lambda c: c.ok(c.down(c.b, 0.35, 1.2) < -150, "falls when jump is let go"), do=GL)
passive("special_glide", {"speed": "50", "hold": "false", "duration": "5"}, lambda c: (c.ok(c.down(c.b, 0.3, 0.55) > -100, "keeps gliding"), c.ok(c.down(c.b, 0.8, 1.5) < -150, "jumping again stops it")), do=["at_float {b} 400 0.2", "wait 0.4", "go", f"at_press {{b}} {JUMP} 0.15", "wait 0.6", f"at_press {{b}} {JUMP} 0.1", "wait 0.8"])
passive("special_glide", {"speed": "50", "duration": "0.3", "cooldown": "3"}, lambda c: c.ok(c.down(c.b, 0.7, 1.4) < -250, "not again during the cooldown"), do=["at_float {b} 500 0.2", "wait 0.4", "go", f"at_press {{b}} {JUMP} 0.15", "wait 0.6", f"at_press {{b}} {JUMP} 0.1", "wait 0.7"])

# ---- special_bhop
BH = ["wait 0.3", "go", f"at_press {{b}} {JUMP + 8} 2.2 0", "wait 2.6"]
passive("special_bhop", {"keep": "1.0", "add": "250", "maximum": "450"}, lambda c: (c.ok((lambda z: sum(b > a + 200 for a, b in zip(z, z[1:])))([v[2] for v in c.vels(c.b, 0, 2.2)]) >= 2, "keeps jumping"), c.eq("speed grows to", c.speed(c.b, 1.2, 2.3), 450, 60)), do=BH)

# ---- rage_noclip
case("rage_noclip", {"duration": "1.0", "speed": "2.0", "acceleration": "10"}, lambda c: (c.eq("lasts s", (c.span(c.b, "movetype", lambda v: v == "8") or [0, None])[1], 1.0, 0.25), c.ok(c.moved(c.b, 0.9) > 200, f"flies {c.moved(c.b, 0.9):.0f} units")), do=["slot", "at_press {b} 8 0.9 -20", "wait 1.6"])
case("rage_noclip", {"duration": "1.0", "speed": "4.0"}, lambda c: c.ok(c.speed(c.b, 0.3, 0.9) > 800 or c.moved(c.b, 0.9) > 500, f"faster: {c.moved(c.b, 0.9):.0f} units"), do=["slot", "at_press {b} 8 0.9 -20", "wait 1.6"])

# ---- special_wall_hit
WH = ["at_wall {b} 120", "go", "at_press {b} 1 0.2", "wait 1"]
passive("special_wall_hit", {"upward": "500", "distance": "120"}, lambda c: c.eq("upward", c.up(c.b, 0, 1), 500, 60), do=WH)
passive("special_wall_hit", {"upward": "500", "distance": "5"}, lambda c: c.ok(c.up(c.b, 0, 1) < 60, "the wall is too far"), do=["at_wall {b} 120", "px_place {b} {b} -100 0 0", "go", "at_press {b} 1 0.2", "wait 1"], nothing=True)
passive("special_wall_hit", {"upward": "400", "limit": "2", "cooldown": "0.5"}, lambda c: (lambda n: c.eq("climbs before landing", n, 2, 0))(climbs(c)), do=["at_wall {b} 60", "go", "at_press {b} 1 2.6", "wait 2.8"])
passive("special_wall_hit", {"upward": "400", "limit": "0", "cooldown": "0.5"}, lambda c: c.ok(climbs(c) >= 3, f"no limit: {climbs(c)} climbs"), do=["at_wall {b} 60", "go", "at_press {b} 1 2.6", "wait 2.8"])
def climbs(c):
    n, last = 0, 0
    for v in c.vels(c.b, 0, 3):
        n += v[2] > 330 and v[2] > last + 80
        last = v[2]
    return n

# ---- special_steady
passive("special_steady", {"players": "false", "sentries": "false"}, lambda c: c.ok(c.moved(c.b, 0.6) > 20, f"still pushed ({c.moved(c.b, 0.6):.0f} units)"), do=["go", "px_hit {b} {e1} 100 64", "wait 0.2", "px_hit {b} {e1} 100 64", "wait 0.8"])
passive("special_steady", {"players": "true"}, lambda c: c.ok(c.moved(c.b, 0.6) < 12, f"not pushed ({c.moved(c.b, 0.6):.0f} units)"), do=["go", "px_hit {b} {e1} 100 64", "wait 0.2", "px_hit {b} {e1} 100 64", "wait 0.8"], nothing=True)
passive("special_steady", {"players": "false", "sentries": "true"}, lambda c: (c.ok(c.moved(c.b, 0.8) < 12, "a Sentry Gun doesn't push"), c.ok(bool(c.tr.damage(c.t, c.end, victim=c.b)), "but it hurts")), do=["at_sentry {e5} 90", "go", "wait 2"])

# ---- special_rope
RP = ["at_float {b} 60 0.1", "wait 0.15", "go", f"at_press {{b}} {M2} 0.1 -70", "wait 0.35"]
passive("special_rope", {"button": "11", "duration": "1.0", "up": "300", "text": "ROPE", "rope text": "ONROPE", "model": "models/props_halloween/halloween_gift.mdl", "steepest": "-45", "material": "materials/cable/rope.vmt"}, lambda c: (c.ok(any("halloween_gift" in r["model"] for r in c.new()), "the hook"), c.ok(any("ONROPE" in t for t in c.texts()), "text on the rope"), c.ok(c.up(c.b, 0.3, 1.2) > 150, f"climbs at {c.up(c.b, 0.3, 1.2):.0f} (config 300)"), c.ok(any("ROPE" in t for t in c.texts(-2, 9)), "text"), c.ok(all(r["end"] for r in c.new() if "halloween_gift" in r["model"]), "ends after the duration")), do=["at_float {b} 500 0.1"] + RP[1:] + [f"at_press {{b}} {M2} 0.8 -70", "wait 1.4"])
passive("special_rope", {"button": "11", "cost": "30", "cooldown": "0.2"}, lambda c: c.eq("rage used", 90 - (c.num(c.b, "rage", 0.4) or 0), 30, 2), do=["at_rage {b} 90"] + RP + ["wait 0.4"])
passive("special_rope", {"button": "11", "steepest": "-45"}, lambda c: c.ok(not c.new("prop_", 0, 0.5) and not any("grapple" in r["model"] for r in c.new()), "not without looking up"), do=["at_float {b} 60 0.1", "wait 0.15", "go", f"at_press {{b}} {M2} 0.1 -10", "wait 0.6"], nothing=True)
passive("special_rope", {"button": "11", "down": "300", "duration": "3"}, lambda c: c.ok(c.down(c.b, 0.9, 1.6) < -150, f"goes down at {-c.down(c.b, 0.9, 1.6):.0f} (config 300)"), do=["at_float {b} 300 0.1", "wait 0.15", "go", f"at_press {{b}} {M2} 0.1 -70", "wait 0.8", f"at_press {{b}} {DUCK} 0.7 -70", "wait 1"])
passive("special_rope", {"button": "11", "duration": "4", "cooldown": "1.5", "model": "models/props_halloween/halloween_gift.mdl"}, lambda c: c.ok(any(r["end"] and 0.7 < r["end"] - c.t < 1.4 for r in c.new() if "halloween_gift" in r["model"]), "jump lets go"), do=["at_float {b} 600 0.1", "wait 0.15", "go", f"at_press {{b}} {M2} 0.1 -70", "wait 0.8", f"at_press {{b}} {JUMP} 0.1 -70", "wait 0.8"])

# ---- special_flight
passive("special_flight", {"button": "1", "lift": "1600", "duration": "0.8", "text": "FUEL %d", "sound": "weapons/flame_thrower_dg_loop.wav", "end sound": "weapons/flame_thrower_end.wav"}, lambda c: (c.ok(c.up(c.b, 0, 1.0) > 250, f"flies up at {c.up(c.b, 0, 1.0):.0f}"), c.ok(c.down(c.b, 1.2, 2.7) < -100, "falls when the tank is empty"), c.ok(any("FUEL 100" in t for t in c.texts(-3, 0.3)) and any("FUEL 0" in t for t in c.texts()), "text with the fuel"), c.ok(any("dg_loop" in s for s in c.sounds()) and any("thrower_end" in s for s in c.sounds()), "both sounds")), do=["wait 0.4", "go", f"at_press {{b}} {JUMP} 1.6", "wait 2.8"])
passive("special_flight", {"button": "11", "lift": "1600", "start": "0.0", "refill": "600"}, lambda c: c.ok(c.up(c.b, 0.5, 1.0) < 60, "an empty tank at the start, with fuel for one hop at most"), do=["wait 0.3", "go", f"at_press {{b}} {M2} 1", "wait 1.2"], nothing=True)
passive("special_flight", {"button": "11", "lift": "1600", "duration": "0.5", "delay": "0.4", "refill": "0.5", "text": "FUEL %d"}, lambda c: c.ok((lambda v: v and max(v) > min(v) + 250)([(c.at(c.b, "move", t / 10) or (0,) * 6)[5] for t in range(22, 27)]), "lifts again after the delay"), do=["wait 0.3", "go", f"at_press {{b}} {M2} 0.8", "wait 2", f"at_press {{b}} {M2} 0.5", "wait 1"])

# ---- rage_place
case("rage_place", {"action": "go"}, lambda c: c.ok(math.dist(c.pos(c.b, 1.6), c.pos(c.b, 0)) < 40 and c.moved(c.b, 1.0) > 250, "back at the marked place"), do=["slot2", "go2", "wait 0.6", "px_place {b} {b} 300 0 0", "wait 0.6", "slot", "wait 0.5"], second=("rage_place", {"action": "mark"}), stage="600 700", from_go=True)

# ---- rage_target_swap
case("rage_target_swap", {}, lambda c: (c.ok(math.dist(c.pos(c.b, 0.3), c.pos(c.e[3], -0.03)) < 60 and math.dist(c.pos(c.e[3], 0.3), c.pos(c.b, -0.03)) < 60, "traded places"), c.ok(c.moved(c.e[0], 0.3) < 20, "others stay")), wait=0.7, pre=["px_target {b} {e3}"])

# ---- rage_shuffle
case("rage_shuffle", {"enemies": "true", "distance": "1000", "particle": "ghost_smoke"}, lambda c: (c.ok(sum(c.moved(e, 0.3) > 60 for e in c.e[:4]) >= 2, "enemies trade places"), c.ok(c.moved(c.b, 0.3) < 20, "not the boss"), c.ok("ghost_smoke" in c.effects(), "particle effect")), wait=0.7)
case("rage_shuffle", {"enemies": "false", "boss": "true", "allies": "true"}, lambda c: (c.ok(c.moved(c.b, 0.3) > 80 and c.moved(c.a, 0.3) > 80, "boss and ally trade"), c.ok(c.moved(c.e[0], 0.3) < 20, "no enemies")), wait=0.7)
case("rage_shuffle", {"enemies": "true", "distance": "200"}, lambda c: c.ok(all(c.moved(e, 0.3) < 20 for e in c.e[1:]), "only one in reach, so nobody moves"), wait=0.7, nothing=True)
KS = ["px_vel {e0} 0 0 500", "wait 0.05", "slot", "wait 0.6"]
case("rage_shuffle", {"enemies": "true", "distance": "350", "keep speed": "true"}, lambda c: c.ok(max(c.up(c.e[0], 0.02, 0.15), c.up(c.e[1], 0.02, 0.15)) > 300, "speed goes on"), do=KS)
case("rage_shuffle", {"enemies": "true", "distance": "350", "keep speed": "false"}, lambda c: c.ok(max(c.up(c.e[0], 0.06, 0.2), c.up(c.e[1], 0.06, 0.2)) < 100, "speed is gone"), do=KS, nothing=True)

# ---- rage_teleport_aim
case("rage_teleport_aim", {"distance": "400", "oldparticle": "ghost_smoke", "newparticle": "ExplosionCore_MidAir", "delay": "1.0"}, lambda c: (c.eq("distance", c.moved(c.b, 0.2), 400, 60), c.ok({"ghost_smoke", "ExplosionCore_MidAir"} <= set(c.effects()), "both particle effects"), c.ok(c.at(c.b, "attack", 0.3) == "0" and c.at(c.b, "attack", 1.4) == "1", "can't attack for a second")), wait=1.8, stage="1300 1400", pre=["px_face {b} 0 0"])
case("rage_teleport_aim", {"distance": "300", "preserve": "true"}, lambda c: c.ok(c.up(c.b, 0.0, 0.2) > 250, "keeps its speed"), do=["px_vel {b} 0 0 500", "wait 0.05", "slot", "wait 0.5"], stage="1300 1400")
case("rage_teleport_aim", {"distance": "300", "preserve": "false"}, lambda c: c.ok(c.up(c.b, 0.06, 0.25) < 120, "loses its speed"), do=["px_vel {b} 0 0 500", "wait 0.05", "slot", "wait 0.5"], stage="1300 1400", nothing=True)
case("rage_teleport_aim", {"distance": "300", "emptyclip": "true"}, lambda c: c.ok("tf_weapon_shotgun_soldier:10:0" in (c.at(c.b, "weapons", 0.3) or ""), f"weapon is empty ({(c.at(c.b, 'weapons', 0.3) or '')[:60]})"), do=["at_weapon {b} tf_weapon_shotgun_soldier", "wait 0.8", "slot", "wait 0.4"], stage="1300 1400")
