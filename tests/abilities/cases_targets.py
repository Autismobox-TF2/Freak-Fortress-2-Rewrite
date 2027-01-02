import re
import math
from cases import case, passive
flat = lambda a, b: math.dist(a[:2], b[:2])
fired = lambda c, slot: [round(t, 2) for t, s in c.slots() if s == slot]

# ---- engine follow-up: dashes with a target, launching, dropping, landing, speed by health
toward = lambda c, i, t: flat(c.pos(c.b, t), c.pos(c.e[i], t))
near_end = lambda c, i: min(toward(c, i, t / 20) for t in range(1, 30))
case("rage_lunge", {"where": "nearest enemy", "speed": "900", "duration": "1.5", "low": "911"}, lambda c: (c.ok(near_end(c, 0) < 110, f"reaches the nearest enemy ({near_end(c, 0):.0f} units)"), c.started(911)), wait=1.8, stage="500 900", pre=["px_face {b} 0 180", "wait 0.1"], post=["at_look {b} 0"])
case("rage_lunge", {"where": "target", "speed": "900", "duration": "1.5", "low": "912"}, lambda c: (c.ok(near_end(c, 1) < 110, f"reaches the target ({near_end(c, 1):.0f} units)"), c.started(912)), wait=1.8, stage="1200 600", pre=["px_target {b} {e1}", "px_place {e0} {b} -500 0 0", "wait 0.1"])
case("rage_lunge", {"where": "nearest enemy", "where distance": "300", "speed": "900", "low": "913"}, lambda c: (c.ok(c.moved(c.b, 0.5) < 30, "nobody within the distance, no dash"), c.not_started(913)), wait=1.2, stage="600 900", nothing=True)
case("rage_lunge", {"where": "aimed enemy", "speed": "900", "duration": "1.5", "low": "914"}, lambda c: c.ok(near_end(c, 0) < 110, f"reaches the aimed enemy ({near_end(c, 0):.0f} units)"), wait=1.8, stage="500 900", pre=["at_look {b} {e0}", "wait 0.1"], post=["at_look {b} 0"])
case("rage_launch", {"boss": "700", "forward": "1.0", "push": "300"}, lambda c: (c.eq("upward", c.up(c.b, 0, 0.15), 700, 40), c.eq("forward", c.speed(c.b, 0, 0.2), 300, 60)), wait=1.8)
case("rage_launch", {"boss": "", "enemies": "500", "distance": "400"}, lambda c: (c.eq("near enemy", c.up(c.e[0], 0, 0.15), 500, 40), c.ok(c.up(c.e[3], 0, 0.3) < 30, "far enemy stays"), c.ok(c.up(c.b, 0, 0.3) < 30, "the boss stays")), wait=1.5)
case("rage_launch", {"boss": "", "target": "450"}, lambda c: (c.eq("target", c.up(c.e[2], 0, 0.15), 450, 40), c.ok(c.up(c.e[0], 0, 0.3) < 30, "others stay")), wait=1.3, pre=["px_target {b} {e2}"])
case("rage_drop", {"boss": "true", "speed": "800", "gravity": "6.0", "low": "921", "high": "922"}, lambda c: (c.ok(c.down(c.b, 0, 0.3) < -780, f"falls with {c.down(c.b, 0, 0.3):.0f}"), c.started(921, 922), c.eq("gravity after landing", c.num(c.b, "gravity", 1.2), 1.0, 0.02)), wait=1.5, pre=["at_up {b} 400"])
case("rage_drop", {"boss": "true", "low": "923"}, lambda c: c.when(923, 0.0, 0.1), wait=0.6)
case("rage_drop", {"boss": "false", "enemies": "true", "speed": "800", "low": "915"}, lambda c: (c.ok(c.down(c.e[1], 0, 0.3) < -780, "the enemy in midair falls"), c.eq("landings", len(fired(c, 915)), 1, 0), c.ok(not c.dmg(c.e[1], by=False), "no fall damage")), wait=1.2, pre=["at_up {e1} 400"])
case("rage_drop", {"boss": "false", "enemies": "true", "speed": "800", "low": "930"}, lambda c: (c.ok(bool(c.dmg(c.e[1])), "who lands is the target"), c.no_hit(c.e[0], "not others")), wait=1.2, pre=["at_up {e1} 400"], extra={"rage_damage_landed": {"slot": "930", "target": "20", "enemies": "", "distance": "2000"}})
passive("special_land", {"height": "150", "low": "916"}, lambda c: c.eq("landings", len(fired(c, 916)), 1, 0), do=["go", "px_vel {b} 0 0 700", "wait 2.2", "px_vel {b} 0 0 300", "wait 1.2"])
passive("special_land", {"height": "50", "cooldown": "3", "low": "917"}, lambda c: c.eq("landings", len(fired(c, 917)), 1, 0), do=["wait 3.2", "go", "px_vel {b} 0 0 400", "wait 1.6", "px_vel {b} 0 0 400", "wait 1.6"])
case("rage_speed", {"boss": "300", "enemies": "", "no health": "500", "duration": "2.0"}, lambda c: (c.eq("full health", c.num(c.b, "speed", 0.3), 300, 5), c.ok((c.num(c.b, "speed", 1.2) or 0) > 440, f"low health {c.num(c.b, 'speed', 1.2)}")), do=["slot", "wait 0.6", "at_health {b} 100", "wait 0.9", "at_health {b} 20000", "wait 0.8"])
case("rage_speed", {"boss": "", "enemies": "", "nearest enemy": "400", "no health": "200", "duration": "1.5"}, lambda c: (c.eq("full health", c.num(c.e[0], "speed", 0.3), 400, 8), c.ok((c.num(c.e[0], "speed", 1.1) or 999) < 260, f"low health {c.num(c.e[0], 'speed', 1.1)}")), do=["slot", "wait 0.6", "at_health {e0} 20", "wait 1.2"])

# ---- any target
import cases_effect, cases_weapon
hp = lambda c, p, t: c.num(p, "hp", t) or 0
case("rage_damage", {"boss": "100", "enemies": "", "allies": ""}, lambda c: (c.eq("the boss loses", hp(c, c.b, -0.03) - hp(c, c.b, 0.3), 100, 3), c.no_hit(c.e[0], "no enemies")))
case("rage_damage", {"allies": "30", "enemies": ""}, lambda c: (c.eq("the ally loses", hp(c, c.a, -0.03) - hp(c, c.a, 0.3), 30, 3), c.no_hit(c.e[0], "no enemies")))
case("rage_shield", {"boss": "false", "nearest enemy": "true", "damage": "0.0", "types": "", "duration": "3"}, lambda c: (c.ok(hp(c, c.e[0], 0.8) >= hp(c, c.e[0], 0.05), "the shield blocks it"), c.ok(hp(c, c.e[1], 0.8) < hp(c, c.e[1], 0.05), "no shield on others")), do=["slot", "wait 0.2", "at_hurt {e0} {b} 30", "at_hurt {e1} {b} 30", "wait 0.8"])
guns = lambda c, p, t: [w for w in (c.at(p, "weapons", t) or "").split() if w]
case("rage_disarm", {"slots": "2", "duration": "1.0", "enemies": "false", "boss": "true"}, lambda c: (c.ok(len(guns(c, c.b, 0.5)) < len(guns(c, c.b, -0.03)), f"the boss has {guns(c, c.b, 0.5)}"), c.ok(len(guns(c, c.b, 1.6)) == len(guns(c, c.b, -0.03)), f"and gets back {guns(c, c.b, 1.6)}")), wait=2)
case("rage_disarm", {"slots": "0 ; 1", "duration": "1.0", "enemies": "false", "allies": "true"}, lambda c: (c.ok(len(guns(c, c.a, 0.5)) < len(guns(c, c.a, -0.03)), f"the ally has {guns(c, c.a, 0.5)}"), c.ok(guns(c, c.e[0], 0.5) == guns(c, c.e[0], -0.03), "not enemies")), wait=1.6)
case("rage_disguise", {"boss": "false", "nearest enemy": "true", "duration": "1.0"}, lambda c: (c.ok("3" in (c.at(c.e[0], "cond", 0.5) or "").split(","), "the nearest is disguised"), c.ok("3" not in (c.at(c.b, "cond", 0.5) or "").split(","), "not the boss"), c.ok("3" not in (c.at(c.e[0], "cond", 1.6) or "").split(","), "until it ends")), wait=1.8)
case("rage_restore_loadout", {"class": "false", "model": "false", "weapons": "true"}, lambda c: (c.ok(len(guns(c, c.b, 0.5)) == len(guns(c, c.b, -0.03)) + 1, f"the weapon that was gone is back: {guns(c, c.b, -0.03)}, then {guns(c, c.b, 0.5)}")), wait=0.8, pre=["rv_strip {b} 1", "wait 0.2"])
case("rage_sentry", {"level": "1", "duration": "1.0"}, lambda c: (c.ok(bool(c.info(end=0.6, name="obj_sentrygun")), "stands at first"), c.ok(not c.info(start=1.2, name="obj_sentrygun"), "and breaks")), do=["slot", "wait 0.4", "px_info", "wait 1.2", "px_info", "wait 0.3"], stage="1300 1400")

# ---- projectiles
SH = {"classname": "tf_projectile_rocket", "speed": "700"}
case("rage_projectiles", {**SH, "homing": "300", "damage": "30", "hit low": "918"}, lambda c: (c.ok(bool(c.dmg(c.e[0])), "turns to the enemy"), c.started(918)), wait=2, stage="600 1400", pre=["at_look {b} 0", "px_face {b} -10 30", "wait 0.1"])
case("rage_projectiles", {**SH, "damage": "30", "hit low": "919"}, lambda c: (c.no_hit(c.e[0], "without homing it misses"), c.not_started(919)), wait=1.5, stage="600 1400", pre=["at_look {b} 0", "px_face {b} -10 30", "wait 0.1"], nothing=True)
case("rage_projectiles", {**SH, "damage": "0", "hit low": "943"}, lambda c: (c.ok(c.span_held(c.e[0]), "holds who it touches"), c.ok(not c.span_held(c.e[1]), "not others")), wait=1.6, stage="600 1400", extra={"rage_hold_hit": {"slot": "943", "duration": "0.8", "boss": "false", "target": "true"}}, **{"pre": ["at_look {b} {e0}", "wait 0.1"], "post": ["at_look {b} 0"]})
case("rage_projectiles", {"count": "12", "from": "sky", "height": "400", "steepness": "89"}, lambda c: c.ok(all(abs(r["vel"][0]) + abs(r["vel"][1]) < 60 for r in c.new("tf_projectile") if r.get("vel")), "fall straight down"), wait=0.6, nothing=True)

# ---- charge without a shield
case("rage_condition", {"boss": "17 ; 1.5", "target": "", "enemies": "", "allies": ""}, lambda c: c.ok(c.moved(c.b, 1.0) > 300, f"charges {c.moved(c.b, 1.0):.0f} units, speed {c.speed(c.b, 0.2, 1.0):.0f}"), wait=1.8, stage="1300 1400")
passive("special_hud_text", {"text": "THEIRS", "boss": "false", "enemies": "true"}, lambda c: cases_effect.text("THEIRS", ("0", "1"), ("b", "a"), "HudMsg")(c), do=["go", "wait 4.6"])
case("rage_disguise", {"boss": "true", "duration": "0.8"}, lambda c: c.ok("3" in (c.at(c.b, "cond", 0.4) or "").split(","), "the boss still can"), wait=1.4)
case("rage_gravity", {"boss": "0.4", "duration": "0.5"}, lambda c: (c.ok(c.down(c.b, 0, 0.6) < -900, "falls fast at the same time"), c.eq("normal gravity after both", c.num(c.b, "gravity", 1.8), 1.0, 0.02)), do=["slot", "slot2", "wait 2"], second=("rage_drop", {"boss": "true"}), pre=["at_up {b} 700"])
presses = lambda c, slot: [t for t, s in c.slots() if s == slot]
lost = lambda c, p, t: hp(c, p, 0) - hp(c, p, t)
passive("special_water", {"boss": "false", "enemies": "true", "interval": "0.4", "damage": "20", "low": "904"}, lambda c: (c.eq("times in 1.2 s", len(presses(c, 904)), 3, 1.1), c.ok(lost(c, c.e[0], 1.5) > 15, f"the enemy loses {lost(c, c.e[0], 1.5)}"), c.ok(lost(c, c.b, 1.5) <= 0, "the boss loses nothing")), do=["wait 0.2", "go", "px_water {e0} 1 1.2", "wait 1.7"])
case("rage_skin", {"boss": "false", "nearest enemy": "true", "skin": "3", "duration": "0.8"}, cases_effect.both(cases_effect.val("skin", ("0",), ("b", "1"), cases_effect.sk(3), 0.3), cases_effect.back("skin", "0", 1.3, cases_effect.sk(3))), wait=1.6)
passive("special_ragdoll", {"type": "dissolve"}, lambda c: (c.ok(c.tr.find("RAGDOLL", c.t, c.end), "a body"), c.ok(any("env_entity_dissolver" in e.rest for e in c.tr.find("ENTITY", c.t, c.end)) or not c.info(start=0.9, name="tf_ragdoll"), "it dissolves")), do=["go", "px_hit {e0} {b} 9999", "wait 0.4", "px_ragdolls", "wait 0.6", "px_info", "wait 0.2"])
over = lambda c, p, t: "trade" in (c.at(p, "overlay", t) or "")
case("rage_tradespam", {"enemies": "false", "nearest enemy": "true", "count": "3", "delay": "0.2", "duration": "1.0", "distance": "2000"}, lambda c: (c.ok(over(c, c.e[0], 0.5), "the nearest"), c.ok(not over(c, c.e[1], 0.5) and not over(c, c.b, 0.5), "nobody else")), wait=2)
case("rage_tradespam", {"count": "3", "delay": "0.2", "duration": "1.0", "distance": "400"}, lambda c: (c.ok(over(c, c.e[0], 0.5), "near enemies as before"), c.ok(not over(c, c.e[4], 0.5) and not over(c, c.b, 0.5), "not far ones or the boss")), wait=2)

# ---- points of the review
case("rage_launch", {"boss": "", "enemies": "500", "nearest enemy": "500", "distance": "2000", "forward": "2", "push": "300"}, lambda c: c.ok(200 < c.speed(c.e[0], 0.1, 0.4) < 380, f"somebody in two groups is launched once {c.speed(c.e[0], 0.1, 0.4)}"), wait=0.8)
has = lambda c, k, t: [i for i, e in enumerate([*c.e, c.tr.keeper]) if str(k) in (c.at(e, "cond", t) or "").split(",")]
case("rage_disguise", {"boss": "false", "random enemy": "true", "delay": "0.6", "duration": "5"}, lambda c: c.ok(len(has(c, 2, 0.3)) == 1 and has(c, 2, 0.3) == has(c, 3, 1.0), f"the same player: smoke {has(c, 2, 0.3)}, disguise {has(c, 3, 1.0)}"), wait=1.4)
# These need rv_test.smx (rv_test.sp, next to this file)
AIR = ["slot", "wait 0.1", "rv_own {e1}", "px_shove tf_projectile_rocket {b} 600", "wait 1"]
for kind in ("hit", "blast"):
    more = {"blast": "10", "blast radius": "300"} if kind == "blast" else {}
    case("rage_projectiles", {"count": "1", "speed": "100", "damage": "20", kind + " low": "905", **more}, lambda c: (c.not_started(905), c.ok(bool(c.hits(c.b, by=False)), f"the airblasted rocket hits the boss {[round(h['damage']) for h in c.hits(c.b, by=False)]}")), do=AIR, pre=["px_face {b} -60 0"], stage="1300 1400")
case("rage_projectiles", {"count": "1", "speed": "100", "damage": "20", "blast low": "906", "blast": "10", "blast radius": "300", "hit low": "907"}, lambda c: c.started(906, 907), do=["slot", "wait 0.1", "px_shove tf_projectile_rocket {e0} 600", "wait 1"], pre=["px_face {b} -60 0"], stage="1300 1400")
case("rage_sentry", {"level": "1", "duration": "1.5", "max": "1"}, lambda c: (c.ok(bool(c.info(start=2.0, name="obj_sentrygun")), "still stands after the old time"), c.eq("Sentry guns", len({i["entity"] for i in c.info(name="obj_sentrygun")}), 1, 0)), do=["slot", "wait 0.4", "px_info", "px_face {b} 0 60", "wait 0.3", "slot2", "wait 1.6", "px_info", "wait 0.3"], second=("rage_sentry", {"level": "1", "max": "1"}), stage="1300 1400")
case("rage_disarm", {"slots": "0", "duration": "3.0", "enemies": "false", "nearest enemy": "true", "distance": "2000"}, lambda c: (c.ok((c.at(c.e[0], "boss", 1.4) or "0") not in ("", "0"), f"the player is a boss now ({c.at(c.e[0], 'boss', 1.4)})"), c.ok(len(guns(c, c.e[0], 1.4)) == 2 and len(guns(c, c.e[0], 2.6)) == 1, f"loses a weapon {guns(c, c.e[0], 1.4)} {guns(c, c.e[0], 2.6)}"), c.ok(len(guns(c, c.e[0], 4.0)) == 1, f"and it stays away {guns(c, c.e[0], 4.0)}")), do=["slot", "wait 0.8", "rv_boss {e0} \"{title}\"", "wait 1.2", "rv_strip {e0} 1", "wait 2.2"], stage="1300 1400")
