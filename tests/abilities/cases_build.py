from cases import case, passive

def own(c, t=0.5):
    """Sentry Guns by builder at a moment: [(entity, state)]"""
    out = []
    for ent, states in c.tr.buildings.items():
        s = [x for tt, x in states if tt <= c.t + t]
        gone = any(int(e.rest.split()[0]) == ent for e in c.tr.find("GONE", max([tt for tt, x in states if tt <= c.t + t], default=0), c.t + t))
        if s and s[-1]["class"] == "obj_sentrygun" and not gone:
            out.append((ent, s[-1]))
    return out
def mine(c, t=0.5): return [(e, s) for e, s in own(c, t) if s["builder"] == str(c.b)]
MINE = ["at_sentry {b} 90", "wait 0.4"]
THEIRS = ["at_sentry {e5} 90", "wait 0.4"]
def lv(c, s, t): return float(dict(s).get("level")) if s else None

# ---- rage_sentry
case("rage_sentry", {"level": "3", "distance": "120", "health": "100", "particle": "ghost_smoke", "beam": "dxhr_sniper_rail_blue"}, lambda c: (c.eq("Sentry Guns", len(mine(c)), 1, 0), c.eq("level", float(mine(c, 5)[0][1]["level"]) if mine(c, 5) else None, 3, 0), c.eq("health it costs", (c.num(c.b, "hp", -0.03) or 0) - (c.num(c.b, "hp", 0.4) or 0), 100, 1), c.ok("ghost_smoke" in c.effects() and any("dxhr" in x for x in c.effects()), f"both effects {c.effects()[:3]}"), c.ok(mine(c) and mine(c)[0][1]["disabled"] == "0", "works at once"), c.eq("distance", (lambda i: ((i[0]["pos"][0] - c.pos(c.b)[0]) ** 2 + (i[0]["pos"][1] - c.pos(c.b)[1]) ** 2) ** 0.5 if i else None)(c.info(name="obj_sentrygun")), 120, 25)), do=["slot", "wait 0.4", "px_info", "wait 5"])
case("rage_sentry", {"level": "1", "health": "999999"}, lambda c: (c.eq("Sentry Guns", len(mine(c)), 1, 0), c.ok(c.at(c.b, "alive", 0.4) == "1", "never kills the boss"), c.eq("health left", c.num(c.b, "hp", 0.2), 1, 0)), wait=0.6)
case("rage_sentry", {"level": "1", "max": "2", "sound": "weapons/explode3.wav"}, lambda c: (c.eq("Sentry Guns after 3 uses", len(mine(c, 2.2)), 2, 0), c.ok(c.sounds_like("explode3"), "its sound")), do=["slot", "wait 0.4", "px_face {b} 0 60", "slot", "wait 0.4", "px_face {b} 0 60", "slot", "wait 1.6"])
case("rage_sentry", {"level": "2", "speed": "900"}, lambda c: (c.ok(len(mine(c, 2)) == 1, "a Sentry Gun"), c.ok((lambda i: i and ((i[-1]["pos"][0] - c.pos(c.b)[0]) ** 2 + (i[-1]["pos"][1] - c.pos(c.b)[1]) ** 2) ** 0.5 > 250)(c.info(name="obj_sentrygun")), "thrown away from the boss")), do=["px_face {b} -20 0", "slot", "wait 1.8", "px_info", "wait 0.3"])

# ---- boost and level
case("rage_sentry_boost", {"ammo": "true", "level": "0", "particle": "ghost_smoke", "duration": "0.8"}, lambda c: (c.ok(mine(c) and int(mine(c)[0][1]["shells"]) > 100, f"ammo full ({mine(c)[0][1]['shells'] if mine(c) else '-'})"), c.eq("level", float(mine(c)[0][1]["level"]) if mine(c) else None, float(mine(c, -0.02)[0][1]["level"]) if mine(c, -0.02) else 0, 0), c.ok([r for r in c.new("info_particle") if r["effect"] == "ghost_smoke" and r["end"] and abs(r["end"] - r["time"] - 0.8) < 0.3], "effect for its duration")), do=["slot", "wait 1.5"], pre=MINE + ["px_sentry {b} shells 5", "wait 0.1"])
case("rage_sentry_boost", {"ammo": "false", "level": "3"}, lambda c: (c.eq("level", float(mine(c)[0][1]["level"]) if mine(c) else None, 3, 0)), wait=0.7, pre=MINE + ["px_sentry {b} level 1", "wait 0.1"])
case("rage_sentry_level", {"level": "1", "distance": "600", "particle": "ghost_smoke"}, lambda c: (c.ok({s["level"] for e, s in own(c)} == {"1"}, f"levels {[s['level'] for e, s in own(c)]}"), c.ok("ghost_smoke" in c.effects(), "effect")), wait=0.7, pre=THEIRS + ["px_sentry {e5} level 3", "wait 0.2"], stage="150 300 350 400 450 250")
case("rage_sentry_level", {"level": "1", "distance": "200"}, lambda c: c.ok("3" in {s["level"] for e, s in own(c)}, f"not beyond the distance {[s['level'] for e, s in own(c)]}"), wait=0.7, pre=THEIRS + ["px_sentry {e5} level 3", "wait 0.2"], stage="150 300 450 600 750 900")

# ---- special_sentry
passive("special_sentry", {"build low": "901", "build high": "902"}, lambda c: c.started(901, 902), do=["go", "at_weapon {b} tf_weapon_pda_engineer_build", "wait 0.8"], extra_boss={"tf_weapon_pda_engineer_build": {"index": "25"}}, cls="engineer")
passive("special_sentry", {"projectile": "tf_projectile_pipe", "shoot low": "903", "shoot high": "904"}, lambda c: (c.started(903, 904), c.ok(not c.tr.entities or all(r["end"] for r in c.new("tf_projectile_pipe")), "the projectile disappears")), do=["go", "px_shoot {b} tf_projectile_pipe 800 50", "wait 0.6"])

# ---- rage_sentry_hijack
case("rage_sentry_hijack", {"distance": "740", "delay": "0.8", "duration": "1.5"}, lambda c: (c.ok(any(s["disabled"] == "1" for t, s in c.sentry() if 0.0 < t < 0.8), "off at first"), c.ok(any(s["team"] == c.at(c.b, "team") for t, s in c.sentry() if 0.6 < t < 1.6), "changes sides"), c.ok(c.sentry() and c.sentry()[-1][1]["team"] != c.at(c.b, "team"), "and goes back")), wait=3.4, pre=THEIRS, stage="150 300 350 400 450 250")
case("rage_sentry_hijack", {"distance": "740", "delay": "0.5", "duration": "0"}, lambda c: c.ok(c.sentry() and c.sentry()[-1][1]["team"] == c.at(c.b, "team"), "stays with the boss"), wait=2.5, pre=THEIRS, stage="150 300 350 400 450 250")
case("rage_sentry_hijack", {"distance": "200", "delay": "0.3", "duration": "3"}, lambda c: c.ok(c.sentry() and c.sentry()[-1][1]["team"] != c.at(c.b, "team"), "not beyond the distance"), wait=1.2, pre=THEIRS, stage="150 300 450 600 750 900")

# ---- dispensers
case("rage_bad_dispensers", {"duration": "1.5", "damage": "9", "interval": "0.3", "color": "12 ; 34 ; 56 ; 255"}, lambda c: (c.eq("damage of a hit", (lambda d: d[0]["damage"] if d else None)(c.tr.damage(c.t, c.end, victim=c.e[5])), 9, 1.5), c.between("hits in 1.5 s", len(c.tr.damage(c.t, c.end, victim=c.e[5])), 3, 6), c.ok(any(i["color"].startswith("12,34,56") for i in c.info(0, 1)), "color"), c.ok(not any(i["color"].startswith("12,34,56") for i in c.info(1.7)), "and back")), do=["slot", "wait 0.7", "px_info", "wait 1.4", "px_info", "wait 0.4"], pre=["px_dispenser {e5} {e5}", "wait 0.8"])

# ---- rage_totem
case("rage_totem", {"health": "450", "duration": "1.6", "distance": "1000", "interval": "0.3", "enemies": "30 ; 0.6", "enemy distance": "500", "allies": "16 ; 1.0", "ally distance": "600"}, lambda c: (c.ok(any(i["hp"] == 450 for i in c.info(name="obj_dispenser")), f"Dispenser with {[i['hp'] for i in c.info(name='obj_dispenser')]} health"), c.ok(any(c.cond(e, 30, 0, 2) for e in c.e), "condition for near enemies"), c.ok(c.cond(c.b, 16, 0, 2) is not None or c.cond(c.a, 16, 0, 2) is not None, "condition for the boss's side"), c.ok(not c.info(2.0, name="obj_dispenser"), "gone after the duration")), do=["px_face {b} 25 0", "slot", "wait 0.8", "px_info", "wait 1.4", "px_info", "wait 0.3"])
case("rage_totem", {"health": "100", "duration": "0", "enemy distance": "10", "ally distance": "10"}, lambda c: (c.ok(not any(c.cond(e, 30, 0, 2) for e in c.e), "nobody beyond the distance"), c.ok(bool(c.info(1.5, name="obj_dispenser")), "stays with duration 0")), do=["px_face {b} 40 0", "slot", "wait 1.8", "px_info", "wait 0.3"])
case("rage_totem", {"distance": "150", "duration": "3"}, lambda c: c.ok(not [i for i in c.info(name="obj_dispenser") if ((i["pos"][0] - c.pos(c.b)[0]) ** 2 + (i["pos"][1] - c.pos(c.b)[1]) ** 2) ** 0.5 > 230], "not further than the distance"), do=["px_face {b} 5 0", "slot", "wait 0.5", "px_info", "wait 0.3"], nothing=True)
