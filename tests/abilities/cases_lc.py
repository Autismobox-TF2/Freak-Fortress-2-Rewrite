from cases import case, passive
import math
def selfhits(c, p, start=0, end=9): return [h for h in c.hits(p, start, end, by=False) if h["attacker"] == p]
def hit(c, p, damage, at=1.35):
    h = selfhits(c, p); t = [e for e in h]
    c.eq(f"damage to {p}", t[0]["damage"] if t else None, damage, 3)
def deaths(c): return [e.rest.split() for e in c.tr.find("DEATH", c.t, c.t + 9)]
def tilt(c, p):
    a = [v for _, v in c.tr.between(p, "angles", c.t, c.t + 9)]
    return max((abs(v[2]) for v in a), default=0), max((abs(v[1] - a[0][1]) for v in a), default=0)
T = {"enemies": "false", "target": "true"}
def spot(c):
    hit(c, c.e[1], 50); c.ok(not selfhits(c, c.e[2]), "150 units further is not hit")
    c.eq("thrown sideways", c.speed(c.e[2], 1.2, 1.55), 433, 45); c.eq("thrown up", c.up(c.e[2], 1.2, 1.55), 500, 60)
    c.eq("boss thrown sideways", c.speed(c.b, 1.2, 1.55), 433, 45); c.ok(c.speed(c.e[2], 0, 1.15) < 30, "not thrown before")
    c.ok(c.speed(c.e[6], 1.2, 1.6) < 30, "far away isn't thrown"); c.ok(any("hammer_mechanism" in r["model"] for r in c.new()), "hammer")
    c.ok("hammer_impact_button" in c.effects() and "hammer_bones_kickup" in c.effects(), f"effects {c.effects()}")
    for s in ("strongman_fast_swing", "strongman_fast_whoosh", "strongman_fast_impact", "explode_1", "explode5"): c.ok(c.sounds_like(s), s)
case("rage_hammer", {**T, "damage": "50"}, spot, wait=2.4, pre=["px_target {b} {e1}"], boss_kind="sounds")
case("rage_hammer", {**T, "damage": "50", "push": "0"}, lambda c: (c.ok(not selfhits(c, c.e[0]), "one who left is not hit"), c.ok(c.sounds_like("explode7") , "sound of a miss")), do=["slot", "wait 0.4", "at_press {e0} 8 1.2", "wait 2"], pre=["px_target {b} {e0}"], boss_kind="sounds")
case("rage_hammer", {"damage": "50", "push": "0", "distance": "400"}, lambda c: (hit(c, c.e[0], 50), hit(c, c.e[1], 50), c.ok(not selfhits(c, c.e[3]), "too far")), wait=2)
case("rage_hammer", {**T, "damage": "50", "push": "300", "push distance": "200", "radius": "160"}, lambda c: (hit(c, c.e[0], 50), hit(c, c.e[1], 50), c.eq("thrown sideways", c.speed(c.e[1], 1.2, 1.55), 260, 45), c.eq("up", c.up(c.e[1], 1.2, 1.55), 300, 50), c.ok(c.speed(c.e[2], 1.2, 1.6) < 30, "300 units further stays")), wait=2.2, pre=["px_target {b} {e0}"])
case("rage_hammer", {**T, "damage": "50", "wait": "true", "push": "0"}, lambda c: (hit(c, c.e[0], 50), c.ok(not selfhits(c, c.e[0], 0, 2.3), "not before the landing")), wait=4, pre=["px_target {b} {e0}", "at_float {e0} 150 1.2"])
case("rage_hammer", {**T, "damage": "50", "wait": "false", "push": "0"}, lambda c: (c.ok(not selfhits(c, c.e[0]), "in midair is skipped"), c.ok(not any("hammer_mechanism" in r["model"] for r in c.new()), "no hammer")), wait=3, pre=["px_target {b} {e0}", "at_float {e0} 150 1.2"], nothing=True)
case("rage_hammer", {"enemies": "false", "boss": "true", "push": "0"}, lambda c: (c.ok(c.dead(c.b) in (None, False, []), "boss lives"), c.ok(c.num(c.b, "hp", 1.0) == c.num(c.b, "hp", 1.8), "boss keeps the health")), wait=2, nothing=True)
case("rage_hammer", {**T, "push": "0"}, lambda c: c.ok(any(int(d[0]) == c.e[0] and d[2] == "necro_smasher" and d[1] == d[0] for d in deaths(c)), f"dies, nobody gets it {deaths(c)}"), wait=2, pre=["px_target {b} {e0}"], weak=True)
case("rage_hammer", {**T, "push": "0", "icon": "world"}, lambda c: c.ok(any(int(d[0]) == c.e[0] and d[2] == "world" for d in deaths(c)), f"icon {deaths(c)}"), wait=2, pre=["px_target {b} {e0}"], weak=True)
def slap(c):
    for p in c.e[:3]: c.between("sideways", c.speed(p, 0, 0.12), 55, 330)
    c.between("highest up", max(c.up(p, 0, 0.12) for p in c.e[:3]), 60, 310)  # A weak slap, under 140, leaves a player on the ground
    c.ok(any(("pl_fallpain" in s or "pl_pain" in s) for s in c.sounds()), f"slap sound"); c.ok(c.speed(c.e[4], 0, 0.3) < 30, "too far"); c.ok(not c.hits(c.e[0], by=False), "no damage")
case("rage_slap", {"distance": "500"}, slap, wait=1)
case("rage_slap", {"enemies": "false", "boss": "true", "allies": "true"}, lambda c: (c.ok(all(max(c.up(p, 0, .6), c.speed(p, 0, .6)) > 60 for p in (c.b, c.a)), f"boss and ally {c.up(c.b,0,.3)} {c.up(c.a,0,.3)} {c.speed(c.b,0,.3)}"), c.ok(c.up(c.e[0], 0, .2) < 30, "no enemy")), wait=1)
case("rage_countdown", {**T, "duration": "3.0", "text": "LEFT %d", "end text": "NOW FREE"}, lambda c: (c.ok(sum("LEFT 2" in t for t in c.texts()) == 1 and sum("LEFT 1" in t for t in c.texts()) == 1, f"{c.texts()}"), c.ok(any("NOW FREE" in t for t in c.texts()), "end")), wait=4, pre=["px_target {b} {e0}"])
case("rage_countdown", {**T, "duration": "2.0", "text": "CENTER %d", "type": "hud", "x": "0.3", "y": "0.4", "color": "1 ; 2 ; 3 ; 255"}, lambda c: c.ok(any("HudMsg" in t and "CENTER 1" in t for t in c.texts()), f"{c.texts()}"), wait=3, pre=["px_target {b} {e0}"])
case("rage_dizzy", {"duration": "6.0", "random tilt": "25", "fov": "0", "sway": "42"}, lambda c: (c.between("highest tilt", max(tilt(c, p)[0] for p in c.e), 14, 26), c.ok(tilt(c, c.e[0])[1] < 6, "aim stays"), c.ok(sum("Fade" in t for t in c.texts()) >= 4, "flashes"), c.ok(all((c.tr.between(p, "angles", c.t + 6.3, c.t + 6.8) or [(0, (0, 0, 0))])[-1][1][2] == 0 for p in c.e[:4]), "straight again")), wait=7)
case("rage_hold", {"duration": "1.0", "boss": "false"}, lambda c: (c.ok(c.sounds_like("explode4", 0.8, 1.4), "sound at the end"), c.ok(not c.sounds_like("explode4", 0, 0.7), "not before")), wait=1.8, pre=["px_target {b} {e0}"], boss_kind="sounds")
O = {"low": "901", "high": "901", "else low": "902", "else high": "902"}
S2 = "150 280 700 800 900 1000 1100 1200 1350"
case("rage_check", {"odd": "true", "distance": "200", **O}, lambda c: (c.started(901), c.not_started(902)), stage=S2)
case("rage_check", {"odd": "true", "distance": "400", **O}, lambda c: (c.started(902), c.not_started(901)), stage=S2)
case("rage_check", {"odd": "true", "distance": "50", **O}, lambda c: c.started(902), stage=S2)
case("rage_check", {"enemies": "2", "distance": "400", **O}, lambda c: c.started(901), stage=S2)
case("rage_check", {"enemies": "3", "distance": "400", **O}, lambda c: c.started(902), stage=S2)
case("rage_target_sound", {"target": "false", "enemies": "true", "everyone": "true"}, lambda c: c.eq("sounds", sum("explode1.wav" in s for s in c.sounds()), 10, 0), stage=S2, boss_kind="sounds")
V = "at_do {b} voicemenu 0 0"
case("rage_next_voice", {"calls": "2", "duration": "3", "low": "901", "high": "902"}, lambda c: (c.eq("of 3 calls", len([1 for e in c.tr.find("ABILITY", c.t, c.end) if e.rest.split()[-1] == "901"]), 2, 0), c.started(902)), do=["slot", "wait 0.2", V, "wait 0.2", V, "wait 0.2", V, "wait 0.3"])
case("rage_next_voice", {"duration": "0.5", "low": "903"}, lambda c: c.not_started(903), do=["slot", "wait 0.9", V, "wait 0.3"], nothing=True)
case("rage_sentry_remove", {"break": "false"}, lambda c: (c.ok(any(states[0][0] < c.t for states in c.tr.buildings.values()), "a Sentry Gun before"), c.ok(not c.info(name="obj_sentrygun"), "none after")), do=["slot", "wait 0.4", "px_info", "wait 0.2"], pre=["at_sentry {b} 100", "wait 0.4"])
case("rage_sentry_remove", {"break": "true"}, lambda c: (c.ok(any(states[0][0] < c.t for states in c.tr.buildings.values()), "a Sentry Gun before"), c.ok(not c.info(name="obj_sentrygun"), "none after")), do=["slot", "wait 0.4", "px_info", "wait 0.2"], pre=["at_sentry {b} 100", "wait 0.4"])
case("rage_sentry_remove", {}, lambda c: c.ok(bool(c.info(name="obj_sentrygun")), "an enemy's Sentry Gun stays"), do=["slot", "wait 0.4", "px_info", "wait 0.2"], pre=["at_sentry {e0} 100"])
# The test plugin of like-commands/setup.sh writes the time on screen behind a HUD text
HUD = {**T, "duration": "4.0", "text": "HUDLEFT %d", "type": "hud"}
def hud(end): return lambda c: (c.ok([t.split("HUDLEFT ")[1].strip() for t in c.texts() if "HUDLEFT" in t] == ["3", "2", "1"], f"a second each {c.texts()}"), c.eq("end texts", sum("HUDFREE" in t for t in c.texts()), end, 0))
case("rage_countdown", HUD, hud(0), wait=5, pre=["px_target {b} {e0}"])
case("rage_countdown", {**HUD, "end text": "HUDFREE"}, hud(1), wait=5, pre=["px_target {b} {e0}"])
case("rage_text", {"text": "HUDFREE", "duration": "2.5"}, lambda c: c.ok(any("HUDFREE" in t for t in c.texts()), f"{c.texts()}"), wait=1)
case("rage_hold", {"duration": "1.5", "boss": "false"}, lambda c: (c.ok(c.dead(c.e[0]) not in (None, False, []), "died"), c.ok(not c.sounds_like("explode4"), "no sound at the end for the dead")), do=["slot", "wait 0.5", "px_god {e0} 0", "px_kill {e0}", "wait 1.6"], pre=["px_target {b} {e0}"], boss_kind="sounds")
