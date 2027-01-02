"""Cases for the groups of one enemy, "where" and rage_repeat"""
import math
from cases import case, passive

LOOK = lambda n: dict(pre=["at_look {b} {e%d}" % n, "wait 0.1"], post=["at_look {b} 0"])
FLOOR = dict(pre=["px_face {b} 6.5 0", "wait 0.1"], post=["at_look {b} 0"], stage="600 300 900 1050")  # Looks at the feet of e0. A look at the body goes on to the wall
OFF = {"boss": "false", "target": "false"}
held = lambda c: [i for i, e in enumerate(c.e) if c.span_held(e)]
flat = lambda a, b: math.dist(a[:2], b[:2])
FAR = "300 450 600 750 900 1050"

case("rage_hold", {"duration": "0.8", **OFF, "aimed enemy": "true"}, lambda c: c.ok(held(c) == [2] and not c.span_held(c.b), f"only the one under the crosshair, held {held(c)}"), wait=1.2, **LOOK(2))
case("rage_hold", {"duration": "0.8", **OFF, "aimed enemy": "true", "distance": "120"}, lambda c: c.ok(held(c) == [], f"nobody beyond the distance, held {held(c)}"), wait=1.2, **LOOK(3), nothing=True)
case("rage_hold", {"duration": "0.8", **OFF, "nearest enemy": "true"}, lambda c: c.ok(held(c) == [1], f"only the nearest, held {held(c)}"), wait=1.2, pre=["px_place {e0} {b} 800 0 0", "wait 0.1"])
case("rage_hold", {"duration": "0.8", **OFF, "random enemy": "true", "distance": "500"}, lambda c: c.ok(len(held(c)) == 1 and held(c)[0] < 3, f"one within the distance, held {held(c)}"), wait=1.2)
case("rage_hold", {"duration": "0.8", "nearest enemy": "true"}, lambda c: c.ok(held(c) == [0, 2], f"next to the usual target, held {held(c)}"), wait=1.2, pre=["px_target {b} {e2}"])
case("rage_damage", {"enemies": "", "nearest enemy": "40"}, lambda c: (c.eq_hit(c.e[0], 40, 2), c.no_hit(c.e[1], "not the others")))
case("rage_damage", {"enemies": "", "aimed enemy": "40", "distance": "2000"}, lambda c: (c.eq_hit(c.e[2], 40, 2), c.no_hit(c.e[0], "not the others")), **LOOK(2))
case("rage_damage", {"enemies": "", "random enemy": "40", "distance": "2000"}, lambda c: c.eq("enemies hit", len({h["victim"] for h in c.hits()}), 1, 0))
case("rage_condition", {"boss": "", "target": "", "enemies": "", "allies": "", "aimed enemy": "30 ; 1.0", "nearest enemy": "28 ; 1.0"}, lambda c: (c.ok(c.cond(c.e[2], 30) is not None and c.cond(c.e[0], 30) is None, "one condition for the aimed enemy"), c.ok(c.cond(c.e[0], 28) is not None and c.cond(c.e[2], 28) is None, "another for the nearest")), wait=1.3, **LOOK(2))
case("rage_charm", {"duration": "1.0", "walk": "true", "enemies": "false", "aimed enemy": "true"}, lambda c: (c.ok(c.moved(c.e[1], 0.9) > 60, "the aimed enemy"), c.ok(c.moved(c.e[0], 0.9) < 30, "not others")), wait=1.4, stage="450 600 700", **LOOK(1))
case("rage_daze", {"duration": "1.0", "target": "false", "boss": "true"}, lambda c: (c.ok(c.cond(c.b, 15) is not None, "the boss"), c.ok(c.cond(c.e[0], 15) is None, "no enemies")), wait=1.4)
case("rage_daze", {"duration": "1.0", "target": "false", "nearest enemy": "true"}, lambda c: (c.ok(c.cond(c.e[0], 15) is not None, "the nearest"), c.ok(c.cond(c.e[1], 15) is None, "no others")), wait=1.4)
sw = lambda c, p, t: c.at(p, "team", t) == c.at(c.b, "team", t)
case("rage_switch_team", {"duration": "1.2", "enemies": "false", "nearest enemy": "true"}, lambda c: (c.ok(sw(c, c.e[0], 0.6), "the nearest switches"), c.ok(not any(sw(c, e, 0.6) for e in c.e[1:]), "nobody else")), wait=2.2)
guns = lambda c, p, t: len([w for w in (c.at(p, "weapons", t) or "").split(",") if w])
case("rage_disarm", {"slots": "0 ; 1", "duration": "1.0", "enemies": "false", "aimed enemy": "true", "distance": "2000"}, lambda c: c.ok([i for i, e in enumerate(c.e) if c.at(e, "weapons", 0.5) != c.at(e, "weapons", -0.03)] == [2], "only the aimed enemy loses weapons"), wait=1.8, **LOOK(2))
case("rage_speed", {"boss": "", "enemies": "", "nearest enemy": "100", "duration": "1.5"}, lambda c: (c.eq("speed of the nearest", c.speed(c.e[0], 0.5, 1.0), 100, 20), c.ok(c.speed(c.e[1], 0.5, 1.0) > 150, "others walk normally")), do=["slot", "at_press {e0} 8 1.2 0", "at_press {e1} 8 1.2 0", "wait 1.8"], stage="700 900")

traded = lambda c, i: flat(c.pos(c.b, 0.3), c.pos(c.e[i], -0.03)) < 60 and flat(c.pos(c.e[i], 0.3), c.pos(c.b, -0.03)) < 60
case("rage_target_swap", {"target": "false", "nearest enemy": "true"}, lambda c: c.ok(traded(c, 0), "traded places with the nearest"), wait=0.7)
case("rage_target_swap", {"target": "false", "aimed enemy": "true"}, lambda c: c.ok(traded(c, 2), "traded places with the aimed enemy"), wait=0.7, **LOOK(2))
case("rage_target_swap", {"target": "false", "enemies": "true", "distance": "200"}, lambda c: c.ok(traded(c, 0), "traded places with the only one in range"), wait=0.7)
case("rage_steal_conditions", {"conditions": "30", "duration": "1.0", "target": "false", "nearest enemy": "true"}, lambda c: (c.eq_cond(c.b, 30, 1.0, 0.2), c.ok("30" not in (c.at(c.e[0], "cond", 0.3) or "").split(","), "taken from the nearest")), wait=1.6, pre=["at_cond {e0} 30 20", "wait 0.1"])

# ---- where
S = {"delay": "0.6", "damage": "60", "radius": "60", "falloff": "0.0", "push": "0"}
hurt = lambda c: sorted({i for i, e in enumerate(c.e) if c.dmg(e)})
for where, want, kw in (("look", [0], dict(FLOOR)), ("target", [3], dict(pre=["px_target {b} {e3}"])), ("aimed enemy", [2], LOOK(2)), ("nearest enemy", [0], {})):
    case("rage_strike", {**S, "where": where}, lambda c, want=want, where=where: c.ok(hurt(c) == want, f"{where} hits {hurt(c)}"), wait=1.4, **kw)
case("rage_strike", {**S, "where": "random enemy", "where distance": "700"}, lambda c: c.ok(len(hurt(c)) == 1 and hurt(c)[0] < 4, f"one within the distance {hurt(c)}"), wait=1.4)
case("rage_strike", {**S, "where": "enemies", "where distance": "500"}, lambda c: c.ok(hurt(c) == [0, 1, 2], f"every enemy within the distance {hurt(c)}"), wait=1.4)
case("rage_strike", {**S, "where": "boss", "radius": "200"}, lambda c: c.ok(hurt(c) == [0], f"around the boss {hurt(c)}"), wait=1.4)
case("rage_strike", {**S, "where": "nearest enemy", "aim": "true", "enemies": "true"}, lambda c: c.ok(hurt(c) == [0], f"goes before the old settings {hurt(c)}"), wait=1.4)
GIFT = "models/props_halloween/halloween_gift.mdl"
around = lambda c, name, p, far: [r for r in c.new(name) if r.get("pos") and flat(r["pos"], c.pos(p)) <= far]
for where, i, kw in (("target", 3, dict(pre=["px_target {b} {e3}"])), ("look", 0, FLOOR)):
    case("rage_meteors", {"where": where, "duration": "1.5", "rate": "10", "distance": "120", "height": "300", "speed": "700", "angle": "80"}, lambda c, i=i: (lambda r, a: c.ok(len(r) > 5 and len(a) >= len(r) * 0.9, f"{len(a)} of {len(r)} rockets above the place"))(c.new("tf_projectile"), around(c, "tf_projectile", c.e[i], 230)), wait=2, **{"stage": FAR, **kw})
case("rage_meteors", {"where": "enemies", "duration": "1.5", "rate": "10", "distance": "60", "height": "300", "speed": "700", "angle": "85", "where distance": "700"}, lambda c: c.ok(sum(bool(around(c, "tf_projectile", e, 130)) for e in c.e[:3]) == 3, "rockets above every enemy near"), wait=2, stage=FAR)
case("rage_trap", {"where": "target", "model": GIFT, "delay": "0.3", "duration": "1.5", "damage": "20", "reach": "60"}, lambda c: (c.ok(bool(c.dmg(c.e[3])), "the trap is on the target"), c.no_hit(c.e[0], "not elsewhere")), wait=2, pre=["px_target {b} {e3}"], stage=FAR)
case("rage_quake_machine", {"where": "nearest enemy", "model": GIFT, "duration": "1.5", "radius": "120", "damage": "40", "knock chance": "0"}, lambda c: (c.ok(bool(c.dmg(c.e[0])), "the machine is on the nearest enemy"), c.no_hit(c.e[2], "not elsewhere")), wait=4, stage=FAR)
for where, i, kw in (("nearest enemy", 0, {}), ("target", 3, dict(pre=["px_target {b} {e3}"])), ("look", 0, FLOOR)):
    case("rage_parasite", {"where": where, "delay": "0.1", "duration": "1.5", "damage": "5", "jump": "false"}, lambda c, i=i: c.ok(hurt(c) == [i], f"starts on {hurt(c)}"), wait=2, **{"stage": FAR, **kw})
case("rage_lightning_orb", {"where": "target", "duration": "1.2", "damage": "11", "speed": "10"}, lambda c: (c.ok(bool(c.dmg(c.e[3])), "the ball is on the target"), c.no_hit(c.e[0], "not elsewhere")), wait=1.8, pre=["px_target {b} {e3}"], stage=FAR)
for of in ("sky", "ground"):
    case("rage_projectiles", {"count": "8", "from": of, "where": "target", "radius": "80", "height": "300"}, lambda c: (lambda r, a: c.ok(len(r) >= 8 and len(a) == len(r), f"{len(a)} of {len(r)} at the target"))(c.new("tf_projectile"), around(c, "tf_projectile", c.e[3], 130)), wait=0.8, pre=["px_target {b} {e3}"], stage=FAR)
case("rage_abduct", {"where": "target", "count": "25", "interval": "0.05", "distance": "60", "duration": "2", "width": "150", "height": "300", "speed": "100", "stun": "1.0", "damage": "0", "kill": "0"}, lambda c: (c.ok(c.cond(c.e[3], 15, 0, 3) is not None, "beams on the target"), c.ok(c.cond(c.e[0], 15, 0, 3) is None, "not elsewhere")), wait=3, pre=["px_target {b} {e3}"], stage=FAR)
built = lambda c, name, p: [i for i in c.info(name=name) if flat(i["pos"], c.pos(p)) < 90]
case("rage_totem", {"where": "target", "duration": "2"}, lambda c: c.ok(bool(built(c, "obj_dispenser", c.e[3])), "the Dispenser is on the target"), do=["slot", "wait 0.5", "px_info", "wait 0.3"], pre=["px_target {b} {e3}"], stage=FAR)
case("rage_sentry", {"where": "target", "level": "1"}, lambda c: c.ok(bool(built(c, "obj_sentrygun", c.e[3])), "the Sentry gun is on the target"), do=["slot", "wait 0.5", "px_info", "wait 0.3"], pre=["px_target {b} {e3}"], stage=FAR)
case("rage_sentry", {"where": "look", "level": "1"}, lambda c: c.ok(bool(c.info(name="obj_sentrygun")) and flat(c.info(name="obj_sentrygun")[0]["pos"], c.pos(c.b)) > 180, "the Sentry gun is where the boss looks"), do=["px_face {b} 12 0", "slot", "wait 0.5", "px_info", "wait 0.3"], stage="1300 1400")
for where, i, kw in (("target", 3, dict(pre=["px_target {b} {e3}"])), ("nearest enemy", 0, {}), ("aimed enemy", 2, dict(pre=["at_look {b} {e2}", "wait 0.1", "at_look {b} 0"]))):
    case("rage_teleport_aim", {"where": where, "delay": "0"}, lambda c, i=i: (c.ok(flat(c.pos(c.b, 0.2), c.pos(c.e[i], -0.03)) < 70, "at the enemy"), c.ok(c.at(c.e[i], "alive", 1.5) == "1", "who stays alive"), c.ok(c.moved(c.b, 3.6, 2.6) > 60, "and the boss can walk away")), do=["slot", "wait 2.5", "at_press {b} 8 1", "wait 1.3"], stage=FAR, **kw)

# ---- rage_repeat
fired = lambda c, slot: [round(t, 2) for t, s in c.slots() if s == slot]
case("rage_repeat", {"count": "4", "interval": "0.4", "low": "901", "high": "902"}, lambda c: (c.eq("times", len(fired(c, 901)), 4, 0), c.eq("the other slot", len(fired(c, 902)), 4, 0), c.eq("last after s", (fired(c, 901) or [0])[-1] - (fired(c, 901) or [0])[0], 1.2, 0.15)), wait=2)
case("rage_repeat", {"count": "3", "interval": "0.5", "restart": "true", "low": "903"}, lambda c: c.eq("times", len(fired(c, 903)), 4, 0), do=["slot", "wait 0.3", "slot", "wait 2"])
case("rage_repeat", {"count": "3", "interval": "0.5", "restart": "false", "low": "904"}, lambda c: c.eq("times", len(fired(c, 904)), 6, 0), do=["slot", "wait 0.3", "slot", "wait 2"])
case("rage_repeat", {"count": "3", "interval": "0.4", "low": "930"}, lambda c: (c.eq("hits on the first target", len(c.dmg(c.e[1])), 3, 0), c.no_hit(c.e[2], "not on a later one")), do=["slot", "wait 0.2", "px_target {b} {e2}", "wait 1.2"], pre=["px_target {b} {e1}"], extra={"rage_damage_repeated": {"slot": "930", "target": "20", "enemies": "", "distance": "2000"}})
case("rage_repeat", {"count": "1", "low": "905"}, lambda c: c.eq("times", len(fired(c, 905)), 1, 0), wait=1.5)

# ---- cards that do one thing
passive("special_damage_multi", {"players": "2.0", "buildings": "1.0"}, lambda c: c.eq_hit(c.e[0], 90, 3), do=["go", "px_hit {e0} {b} 15 0", "wait 0.4"], extra={"special_damage_multi_2": {"players": "3.0", "buildings": "1.0"}})
speeds = lambda c: [round(float(e.rest), 2) for e in c.tr.find("TIMESCALE", c.t + 0.05, c.end)]
for part in ("rage_matrix_attack", "rage_dodge_hitscan"):
    case(part, {"timescale": "1.0", "duration": "0.5"}, lambda c: c.ok(speeds(c) == [], f"leaves the speed of the game alone {speeds(c)}"), do=["at_slot {b} 931", "wait 0.3", "slot", "wait 0.8"], boss_kind="sounds", extra={"rage_slow_time": {"slot": "931", "timescale": "0.5", "duration": "6"}}, post=["host_timescale 1", "wait 6"], nothing=True)

# ---- points of the review
case("rage_shuffle", {"enemies": "true", "nearest enemy": "true", "distance": "350"}, lambda c: c.ok(traded2(c, 0, 1), "two players in range trade places, also when one is in two groups"), wait=0.7)
traded2 = lambda c, i, j: flat(c.pos(c.e[i], 0.3), c.pos(c.e[j], -0.03)) < 60 and flat(c.pos(c.e[j], 0.3), c.pos(c.e[i], -0.03)) < 60
case("rage_shuffle", {"enemies": "false", "boss": "true", "nearest enemy": "true"}, lambda c: c.ok(traded(c, 0), "the boss trades with the nearest"), wait=0.7)
case("rage_dice", {"low": "911", "high": "912", "nearest enemy": "true"}, lambda c: c.eq("rolls", len(c.slots()), 1, 0), wait=0.4)
from cases_control import TS, stopped
case("rage_time_stop", {"duration": "1.2", "enemies": "false", "nearest enemy": "true"}, lambda c: (c.ok(stopped(c, c.e[0]), "the nearest stands still"), c.ok(not stopped(c, c.e[1]), "the next one walks")), do=TS[:1] + ["at_press {e1} 8 0.8 0"] + TS[1:], stage="500 600")
case("rage_time_stop", {"duration": "1.2", "enemies": "true", "nearest enemy": "true"}, lambda c: (c.ok(stopped(c, c.e[0]), "stands still"), c.ok(c.moved(c.e[0], c.end - c.t - 0.05, 1.3) > 40, "and walks again after")), do=TS + ["at_press {e0} 8 1", "wait 1.2"], stage="500 600")
case("rage_totem", {"where": "look", "distance": "300", "duration": "2"}, lambda c: c.ok(bool(c.info(name="obj_dispenser")) and flat(c.info(name="obj_dispenser")[0]["pos"], c.pos(c.b)) < 320, "not farther than the distance"), do=["px_face {b} 5 0", "slot", "wait 0.5", "px_info", "wait 0.3"], stage="1300 1400")
passive("special_water_arena", {"overlay": ""}, lambda c: (lambda d: (c.eq("Pyro melee", d[0] if d else None, 150, 10), c.eq("Pyro secondary", d[1] if len(d) > 1 else None, 175, 12)))([h["damage"] for h in c.tr.damage(c.t, c.end, attacker=c.e[2], victim=c.b)]), do=["at_weapon {e2} tf_weapon_fireaxe", "wait 0.8", "go", "px_hit {b} {e2} 100 128", "wait 0.3", "at_weapon {e2} tf_weapon_shotgun_pyro", "wait 0.8", "px_hit {b} {e2} 100 2", "wait 0.4"], alone=True)
# A rocket hits a boss who is still inside of an enemy
case("rage_teleport_aim", {"where": "nearest enemy", "delay": "0"}, lambda c: (c.ok(any(h["damage"] > 30 for h in c.hits(c.b, by=False)), f"a rocket hits the boss inside an enemy {[round(h['damage']) for h in c.hits(c.b, by=False)]}"), c.ok(c.moved(c.b, 3.6, 2.6) > 60, "and the boss can walk away")), do=["at_look {e1} {b}", "slot", "wait 0.6", "px_shoot {e1} tf_projectile_rocket 1100 90", "wait 1.9", "at_press {b} 8 1", "wait 1.3"], stage=FAR)
case("rage_dice", {"low": "909", "high": "910", "enemies": "true", "nearest enemy": "true", "distance": "350"}, lambda c: c.eq("rolls for two enemies in range", len(c.slots()), 2, 0), wait=0.4)

# ---- actions that are always on: started with the round, with a duration longer than any round (what the site exports under "Always on")
from cases_effect import val, both, size, red
ALWAYS = {"slot": "950", "duration": "9999"}
for ability, settings, check in (
    ("rage_scale", {"boss": "1.4"}, val("scale", ("b",), ("0",), size(1.4), 2.5)),
    ("rage_color", {"boss": "true", "color": "200 ; 10 ; 20 ; 90"}, val("color", ("b",), ("0",), red, 2.5)),
    ("rage_gravity", {"boss": "0.4"}, lambda c: c.eq("gravity of the boss", c.num(c.b, "gravity", 2.5), 0.4, 0.02)),
    ("rage_speed", {"boss": "200"}, lambda c: c.eq("speed of the boss", c.speed(c.b, 2.0, 2.8), 200, 20)),
    ("rage_condition", {"boss": "30 ; 9999", "duration": ""}, lambda c: c.ok("30" in (c.at(c.b, "cond", 2.5) or "").split(","), "the boss still has the condition"))):
    passive("special_start", {"low": "950"}, check, do=["wait 1.8", "at_press {b} 8 1.2 0", "wait 1.4"], from_created=True, extra={ability: {k: v for k, v in {**ALWAYS, **settings}.items() if v}})
# Time goes slower, and the seconds of the game last longer: 2 at half speed are 1
slowed = lambda c, scale, s: (lambda t: (c.ok([v for _, v in t][:2] == [scale, 1.0], f"speed of the game {t}"), c.eq("seconds of the game", t[1][0] - t[0][0] if len(t) > 1 else None, s, 0.2)))([(e.time, round(float(e.rest), 2)) for e in c.tr.find("TIMESCALE", c.t - 0.05, c.end) if e.time > c.t - 0.05][-2:])
case("rage_matrix_attack", {"timescale": "0.5", "duration": "3", "initial": "0.2", "damage": "70", "speed": "900"}, lambda c: (slowed(c, 0.5, 1.5), c.eq_hit(c.e[0], 70, 2), c.ok(c.moved(c.b, 1.0) > 60, f"dashes to the enemy ({c.moved(c.b, 1.0):.0f} units)")), do=["slot", "wait 0.3", "at_press {b} 1 0.2", "wait 2"], pre=["at_look {b} {e0}", "wait 0.1"], post=["host_timescale 1"])
case("rage_dodge_hitscan", {"timescale": "0.5", "duration": "3", "speed": "555"}, lambda c: (slowed(c, 0.5, 1.5), c.eq("speed", c.num(c.b, "speed", 0.8), 555, 2), c.ok((c.num(c.b, "speed", 2.0) or 555) < 540, "normal speed after"), c.ok(c.cond(c.b, 64) is not None, "see-through")), wait=2.2, post=["host_timescale 1"])
