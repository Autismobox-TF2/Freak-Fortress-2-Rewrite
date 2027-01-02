from cases import case, passive
import math

R = "tf_projectile_rocket"

# ---- rage_haywire. The Sentry Gun belongs to e5, the Engineer, at 300 units
def haywire(**kw):
    def f(c):
        shots = c.new("tf_projectile")
        n = kw.get("shots")
        if n is not None:
            c.eq("rockets", len(shots), n, 1.2)
        if kw.get("some"):
            c.between("rockets", len(shots), 1, kw["some"] + 1)
        if kw.get("none"):
            c.ok(not shots, f"no rockets out of reach ({len(shots)})")
        if kw.get("effect"):
            c.ok(kw["effect"] in c.effects(), "particle effect on the Sentry Gun")
        if kw.get("aimed"):
            e = [e for e in shots if e["speed"] > 0]
            c.ok(bool(e), "rockets fly")
        if kw.get("owner") is not None:
            owners = {s["owner"] for s in shots}
            teams = {s["team"] for s in shots}
            c.ok((c.num(c.b, "team") in teams) == kw["owner"], f"rockets on team {teams}")
        if kw.get("damage"):
            d = [h["damage"] for h in c.tr.damage(c.t, c.end) if "rocket" in h["by"]]
            c.ok(bool(d) and max(d) <= kw["damage"] * 1.5 and max(d) >= kw["damage"] * 0.4, f"rocket damage up to {max(d) if d else 0:g} (config {kw['damage']})")
    return f
NEAR = dict(pre=["at_sentry {e5} 90", "wait 0.4"], stage="200 900 1000 1100 1200 330")
SG = ["at_sentry {e5} 90", "wait 0.4", "px_place {e5} {b} -300 400 0"]
# A rocket that is aimed at the ground explodes before it is seen, so only an aim counts them all. Rockets that hurt could break the Sentry Gun or kill its builder, and then it stops
case("rage_haywire", {"duration": "3.0", "rocket interval": "0.5", "turn interval": "1.0", "rocket damage": "1"}, haywire(some=6, owner=False), wait=4, pre=SG)
case("rage_haywire", {"duration": "2.0", "rocket interval": "0.25", "aim": "1", "rocket damage": "1", "traitor": "true", "sentry particle": "ghost_smoke"}, haywire(shots=8, owner=True, effect="ghost_smoke"), wait=3.2, pre=SG)
case("rage_haywire", {"duration": "2.0", "distance": "150"}, haywire(none=True), wait=1.5, pre=SG, nothing=True)
case("rage_haywire", {"duration": "4.0", "rocket interval": "0.4", "aim": "1", "turn interval": "0.4", "rocket damage": "60", "traitor": "true"}, haywire(aimed=True, damage=60), wait=5, pre=SG, stage="200 260 320 380 440")
case("rage_haywire", {"duration": "4.0", "rocket interval": "0.4", "aim": "2", "turn interval": "0.4", "rocket damage": "30"}, haywire(aimed=True, owner=False), wait=5, pre=SG)

# ---- rage_attack
def attacks(least, most, both=None):
    def f(c):
        d = c.hits(c.e[0])
        c.ok(d, "hits")
        c.between("swings", len([e for e in c.tr.find("SOUND", c.t, c.t + 9) if e.rest.startswith(f"{c.b} ") and "swing" in e.rest]), least, most)  # A hit can push the enemy out of reach
        c.ok(not d or d[-1]["time"] - c.t <= 2.9, "stops after the duration")
    return f
case("rage_attack", {"duration": "2.5", "alternate": "false"}, attacks(2, 5), wait=4.5, stage="62 300", pre=["at_look {b} {e0}"], post=["at_look {b} 0"])
case("rage_attack", {"duration": "2.5", "alternate": "true"}, attacks(2, 5), wait=4.5, stage="62 300", pre=["at_look {b} {e0}"], post=["at_look {b} 0"])

# ---- rage_chain: enemies at 150, 300, 450, ... on both sides
def chain(c):
    d = [c.dmg(e) for e in c.e[:4]]
    first = d[0][0] if d[0] else None
    c.eq("first hit", first, 90)
    c.eq("second hit", d[1][0] if d[1] else None, 45, 3)
    c.eq("third hit", d[2][0] if d[2] else None, 22.5, 3)
    b = c.beams()
    c.ok(any(x["color"] == "10,200,30,250" for x in b), f"color of the lightning {sorted({x['color'] for x in b})[:3]}")
case("rage_chain", {"damage": "90", "multiply": "0.5", "color": "10 ; 200 ; 30 ; 250"}, chain, wait=2.5)
case("rage_chain", {"damage": "50", "multiply": "1.0", "players": "2"}, lambda c: c.eq("enemies hit", len({h["victim"] for h in c.hits()}), 2, 0), wait=2.5)
case("rage_chain", {"damage": "50", "multiply": "1.0", "distance": "220"}, lambda c: c.eq("enemies hit", len({h["victim"] for h in c.hits()}), 2, 0), wait=2.5, stage="150 300 700 950 1200")
case("rage_chain", {"damage": "50", "multiply": "1.0", "target": "true"}, lambda c: (c.ok(bool(c.hits()) and c.hits()[0]["victim"] == c.e[2], "starts with the target")), wait=2.5, pre=["px_target {b} {e2}"])
case("rage_chain", {"damage": "50", "target": "true", "miss_low": "901", "miss_high": "902"}, lambda c: (c.no_hit(None, "without a target"), c.started(901, 902)), wait=1)
case("rage_chain", {"damage": "50", "distance": "100", "miss_high": "903"}, lambda c: (c.no_hit(None, "out of reach"), c.started(903)), wait=1)
case("rage_chain", {"damage": "50", "type": "64"}, lambda c: c.ok(bool(c.hits()) and bool(c.hits()[0]["type"] & 64), "damage type 64 (blast)"), wait=1)
case("rage_chain", {"damage": "50", "multiply": "1.0", "sight": "true"}, lambda c: c.ok(bool(c.hits(c.e[0])), "hits who it can see"), wait=2)
case("rage_chain", {"damage": "50", "sight": "true", "miss_low": "904"}, lambda c: (c.no_hit(None, "through a wall"), c.started(904)), wait=1, pre=[f"px_place {{e{i}}} {{b}} {120 + 40 * i} 0 -220" for i in range(9)] + ["wait 0.1"])
case("rage_chain", {"damage": "50", "sight": "false"}, lambda c: c.ok(bool(c.hits()), "goes through a wall"), wait=1, wall=True)

# ---- rage_damage
def all_hit(n, amount, tol=None):
    def f(c):
        v = {}
        for h in c.hits():
            v.setdefault(h["victim"], h["damage"])
        c.eq("enemies hurt", len(v), n, 0)
        for d in list(v.values())[:4]:
            c.eq("damage", d, amount, tol)
    return f
case("rage_damage", {"enemies": "40", "distance": "500"}, all_hit(3, 40), wait=0.6)
case("rage_damage", {"target": "70", "enemies": "0"}, lambda c: (c.eq_hit(c.e[4], 70), c.no_hit(c.e[0], "on others")), wait=0.6, pre=["px_target {b} {e4}"])
case("rage_damage", {"enemies": "10", "max health": "0.5", "distance": "200"}, lambda c: c.eq_hit(c.e[0], 10 + 0.5 * c.num(c.e[0], "maxhp"), 4), wait=0.6)
case("rage_damage", {"enemies": "20", "distance": "2000", "share": "0.5"}, lambda c: c.eq("enemies hurt", len({h["victim"] for h in c.hits()}), len(c.e) / 2, 0.6), wait=0.6)
case("rage_damage", {"enemies": "20", "distance": "2000", "share": "0.01"}, lambda c: c.eq("enemies hurt, at least one", len({h["victim"] for h in c.hits()}), 1, 0), wait=0.6)
case("rage_damage", {"enemies": "20", "distance": "2000", "angle": "8"}, lambda c: (c.ok(bool(c.hits(c.e[0])), "in front is hurt"), c.no_hit(c.e[1], "14 degrees off")), wait=0.6)
case("rage_damage", {"enemies": "100", "distance": "600", "falloff": "0.5"}, lambda c: (c.eq_hit(c.e[0], 100 - 50 * c.dist(c.b, c.e[0]) / 600, 5), c.eq_hit(c.e[2], 100 - 50 * c.dist(c.b, c.e[2]) / 600, 5)), wait=0.6)
case("rage_damage", {"enemies": "100", "distance": "600", "falloff": "1.0", "minimum": "60"}, lambda c: (c.eq_hit(c.e[2], 60, 3), c.eq_hit(c.e[0], 100 - 100 * c.dist(c.b, c.e[0]) / 600, 8)), wait=0.6)
case("rage_damage", {"enemies": "20", "type": "64"}, lambda c: c.ok(bool(c.hits()) and bool(c.hits()[0]["type"] & 64), "damage type 64"), wait=0.6)
case("rage_damage", {"enemies": "100", "distance": "200", "heal": "0.5"}, lambda c: c.eq("health gained", c.num(c.b, "hp", 0.5) - c.num(c.b, "hp", -0.05), 50, 6), wait=0.8, pre=["at_health {b} 10000", "wait 0.2"])
case("rage_damage", {"enemies": "15", "distance": "200", "repeat": "3", "interval": "0.4"}, lambda c: (c.eq("hits", len(c.dmg(c.e[0])), 4, 0), c.eq("time between hits", (c.hits(c.e[0])[-1]["time"] - c.hits(c.e[0])[0]["time"]) / max(1, len(c.hits(c.e[0])) - 1), 0.4, 0.06)), wait=2.4)
def combo(c):
    d = c.dmg(c.e[0])
    c.eq("uses that hit", len(d), 4, 0)
    if len(d) == 4:
        c.eq("second use", d[1], 30, 2), c.eq("third use", d[2], 40, 2), c.eq("after a pause", d[3], 20, 2)
case("rage_damage", {"enemies": "20", "distance": "200", "combo": "0.5", "combo time": "0.6"}, combo, do=["slot", "wait 0.3", "slot", "wait 0.3", "slot", "wait 2.6", "slot", "wait 0.4"])

# ---- rage_strike
def strike(c, at, amount=None, tol=None):
    pass
case("rage_strike", {"aim": "false", "delay": "1.0", "damage": "100", "radius": "500", "falloff": "0.0", "particle": "ExplosionCore_MidAir", "particle2": "ghost_smoke", "color": "20 ; 30 ; 40 ; 200", "push": "0"},
     lambda c: (c.eq("hits after s", c.hits()[0]["time"] - c.t if c.hits() else None, 1.0, 0.15), c.eq_hit(c.e[0], 100), c.eq_hit(c.e[2], 100), c.no_hit(c.e[3], "outside the radius"),
                c.ok({"ExplosionCore_MidAir", "ghost_smoke"} <= set(c.effects()), "both particle effects"), c.ok(any(x["color"] == "20,30,40,200" for x in c.beams()), "color of the beams")), wait=2)
case("rage_strike", {"aim": "true", "delay": "0.8", "damage": "100", "radius": "120", "falloff": "0.0"}, lambda c: (c.eq_hit(c.e[0], 100), c.no_hit(c.e[2], "far from the aim")), wait=1.6, stage="300 600 900", pre=["px_face {b} 12.8 0"])
case("rage_strike", {"target": "true", "delay": "0.6", "damage": "80", "radius": "100", "falloff": "0.0"}, lambda c: (c.eq_hit(c.e[3], 80), c.no_hit(c.e[0], "not the target")), wait=1.4, pre=["px_target {b} {e3}"])
case("rage_strike", {"enemies": "true", "distance": "500", "delay": "0.6", "damage": "30", "radius": "40", "falloff": "0.0"}, lambda c: (c.ok(all(c.dmg(e) for e in c.e[:3]), "every enemy near is hit"), c.no_hit(c.e[4], "too far")), wait=1.4)
case("rage_strike", {"enemies": "true", "share": "0.5", "delay": "0.6", "damage": "30", "radius": "30", "falloff": "0.0"}, lambda c: c.eq("enemies hit", len({h["victim"] for h in c.hits()}), len(c.e) / 2, 1), wait=1.4)
case("rage_strike", {"aim": "false", "count": "3", "interval": "0.4", "delay": "0.5", "push": "0", "damage": "20", "radius": "300", "falloff": "0.0"}, lambda c: (c.eq("hits", len(c.dmg(c.e[0])), 3, 0), c.eq("last hit after s", c.hits(c.e[0])[-1]["time"] - c.t if c.hits(c.e[0]) else None, 1.3, 0.15)), wait=2.2)
case("rage_strike", {"aim": "false", "delay": "0.5", "damage": "100", "radius": "500", "falloff": "1.0", "curve": "1.0"}, lambda c: (c.eq_hit(c.e[0], 100 * (1 - c.dist(c.b, c.e[0]) / 500), 9), c.eq_hit(c.e[1], 100 * (1 - c.dist(c.b, c.e[1]) / 500), 9)), wait=1.3)
case("rage_strike", {"aim": "false", "delay": "0.5", "damage": "100", "radius": "500", "falloff": "1.0", "curve": "2.0"}, lambda c: c.ok(bool(c.dmg(c.e[1])) and c.dmg(c.e[1])[0] < 100 * (1 - c.dist(c.b, c.e[1]) / 500) - 5, f"less damage than without a curve ({c.dmg(c.e[1])[:1]})"), wait=1.3)
case("rage_strike", {"aim": "false", "delay": "0.4", "damage": "10", "radius": "400", "push": "900"}, lambda c: c.ok(c.dist(c.b, c.e[0], 1.2) > c.dist(c.b, c.e[0]) + 60, f"pushed from {c.dist(c.b, c.e[0]):.0f} to {c.dist(c.b, c.e[0], 1.2):.0f} units"), wait=1.6)
case("rage_strike", {"aim": "false", "delay": "0.4", "damage": "10", "radius": "500", "push": "-900"}, lambda c: c.ok(c.dist(c.b, c.e[1], 0.9) < c.dist(c.b, c.e[1]) - 60, f"pulled from {c.dist(c.b, c.e[1]):.0f} to {c.dist(c.b, c.e[1], 0.9):.0f} units"), wait=1.3)
case("rage_strike", {"aim": "false", "delay": "0.5", "damage": "20", "beams": "false"}, lambda c: (c.ok(not c.beams(), "no beams"), c.ok(bool(c.hits()), "still hits")), wait=1.2)
case("rage_strike", {"aim": "false", "delay": "0.5", "damage": "100", "radius": "500", "falloff": "0", "buildings": "0.5"}, lambda c: c.eq("damage to the Sentry Gun", int(c.sentry()[0][1]["hp"]) - int(c.sentry()[-1][1]["hp"]) if c.sentry() else None, 50, 8), wait=1.2, **NEAR)
case("rage_strike", {"aim": "false", "delay": "0.5", "damage": "20", "radius": "500", "falloff": "0", "airborne": "false"}, lambda c: (c.no_hit(c.e[0], "in midair"), c.ok(bool(c.dmg(c.e[1])), "on the ground is hit")), wait=1.2, pre=["at_float {e0} 150 1.5"])
case("rage_strike", {"aim": "false", "delay": "0.5", "damage": "20", "radius": "500", "falloff": "0", "airborne": "true"}, lambda c: c.ok(bool(c.dmg(c.e[0])), "in midair is hit"), wait=1.2, pre=["at_float {e0} 150 1.5"])
case("rage_strike", {"aim": "false", "delay": "0.5", "damage": "20", "shake": "true"}, lambda c: c.ok(any(t.startswith("Shake") for t in c.texts()) or bool(c.new("env_shake")), "the ground shakes"), wait=1.2)
case("rage_strike", {"aim": "false", "delay": "1.3", "damage": "20", "hammer": "true"}, lambda c: c.ok(any("hammer" in r["model"].lower() for r in c.new()), "the hammer appears"), wait=2)

# ---- rage_touch
TOUCH = ["px_place {e0} {b} 52 0 0", "wait 0.1"]
case("rage_touch", {"duration": "1.0", "damage": "90", "type": "8", "interval": "0.3", "particle": "ghost_smoke"}, lambda c: (c.eq_hit(c.e[0], 90), c.eq("hits", len(c.dmg(c.e[0])), 4, 1), c.ok(bool(c.hits()) and bool(c.hits()[0]["type"] & 8), "damage type 8"), c.ok("ghost_smoke" in c.effects(), "particle effect"), c.no_hit(c.e[1], "not touched")), wait=2, pre=TOUCH, stage="45 400 600")
case("rage_touch", {"duration": "1.0", "damage": "10", "push": "800"}, lambda c: c.ok(c.moved(c.e[0], 0.8) > 60, f"thrown {c.moved(c.e[0], 0.8):.0f} units away"), wait=1.5, pre=TOUCH, stage="45 400 600")
case("rage_touch", {"duration": "1.0", "damage": "10", "reach": "200", "interval": "5"}, lambda c: (c.ok(bool(c.dmg(c.e[0])), "hurts at 180 units"), c.no_hit(c.e[1], "at 400 units")), wait=1.4, stage="180 400 600")
case("rage_touch", {"duration": "1.0", "damage": "10", "reach": "4"}, lambda c: c.no_hit(c.e[0], "at 180 units with a short reach"), wait=1.4, stage="180 400 600", nothing=True)
case("rage_touch", {"duration": "1.0", "damage": "10", "front": "true"}, lambda c: c.no_hit(c.e[0], "behind the boss"), wait=1.4, pre=["px_place {e0} {b} -45 0 0"], stage="45 400 600", nothing=True)
case("rage_touch", {"duration": "1.0", "damage": "10", "front": "false"}, lambda c: c.ok(bool(c.dmg(c.e[0])), "hurts behind the boss"), wait=1.4, pre=["px_place {e0} {b} -45 0 0"], stage="45 400 600")
def blocked(c):
    """If the path of the boss bends, because it can't go straight on"""
    way = [math.degrees(math.atan2(v[4], v[3])) for _, v in c.tr.between(c.b, "move", c.t, c.t + 1.3) if math.hypot(v[3], v[4]) > 100]
    return bool(way) and max(abs((w - way[0] + 540) % 360 - 180) for w in way) > 25
WALK = ["slot", "at_press {b} 8 1.2 0", "wait 1.6"]
case("rage_touch", {"duration": "1.5", "damage": "1", "through": "true"}, lambda c: c.ok(c.moved(c.b, 1.3) > 200, f"walks through: {c.moved(c.b, 1.3):.0f} units"), do=WALK, stage="100 900 1200")
case("rage_touch", {"duration": "1.5", "damage": "1", "through": "false"}, lambda c: c.ok(c.moved(c.b, 1.3) < 120 or blocked(c), f"stopped by the player, or slides past: {c.moved(c.b, 1.3):.0f} units"), do=WALK, stage="100 900 1200", nothing=True)
case("rage_touch", {"duration": "1.0", "damage": "10", "buildings": "40", "reach": "60"}, lambda c: c.ok(bool(c.sentry()) and int(c.sentry()[-1][1]["hp"]) <= int(c.sentry()[0][1]["hp"]) - 35, "hurts the Sentry Gun"), wait=1.4, pre=["at_sentry {e5} 90", "px_place {b} {e5} 0 60 0", "wait 0.3"], stage="500 600 700 800 900 300")

# ---- rage_bombs
def bombs(c):
    b = [r for r in c.new() if "bomb" in r["class"] or r["class"].startswith(("tf_projectile", "tf_generic", "prop_"))]
    c.eq("bombs", len(b), 4 * 7, 4.5)
    c.ok(any("bomb_temp" in r["model"] for r in b) or any("bomb_temp" in i["model"] for i in c.info()), "own model")
    last = [r["end"] - r["time"] for r in b if r["end"]]
    c.eq("fuse s", max(last) if last else None, 1.2, 0.35)
case("rage_bombs", {"duration": "2.0", "interval": "0.3", "minimum": "4", "maximum": "4", "fuse": "1.2", "speed": "300", "damage": "40", "model": "models/props_lakeside_event/bomb_temp.mdl"}, bombs, do=["slot", "wait 0.9", "px_info", "wait 3.2"], stage="700 800 900")
case("rage_bombs", {"duration": "1.0", "interval": "0.2", "minimum": "3", "maximum": "3", "damage": "40", "fuse": "0.6", "speed": "150"}, lambda c: c.ok(bool(c.hits()) and max(c.dmg(None)) <= 40 * 1.15, f"damage up to {max(c.dmg(None) or [0]):g} (config 40)"), wait=2.6, stage="80 130 180")

# ---- rage_projectiles
def shots(n, speed=None, cls=R, **kw):
    def f(c):
        s = c.new(cls)
        c.eq("projectiles", len(s), n, 0)
        if speed and s:
            c.eq("speed", s[0]["speed"], speed, speed * 0.04)
        if kw.get("more"):
            kw["more"](c, s)
    return f
case("rage_projectiles", {"count": "4", "interval": "0.3", "speed": "700", "damage": "50"}, shots(4, 700, more=lambda c, s: (c.eq("time between shots", (s[-1]["time"] - s[0]["time"]) / 3, 0.3, 0.05), c.ok(bool(c.hits()) and 25 <= max(c.dmg(None)) <= 63, f"damage up to {max(c.dmg(None) or [0]):g} (config 50)"))), wait=2.6, stage="350 700 900")
case("rage_projectiles", {"count": "5", "classname": "tf_projectile_pipe", "speed": "600", "fuse": "0.8"}, shots(5, None, "tf_projectile_pipe", more=lambda c, s: c.eq("fuse s", max((r["end"] or 99) - r["time"] for r in s) if s else None, 0.8, 0.25)), wait=2.2, stage="1300 1400")
case("rage_projectiles", {"count": "3", "turn": "90"}, lambda c: c.eq("degrees between shots", abs((c.info(name=R)[1]["ang"][1] - c.info(name=R)[0]["ang"][1] + 540) % 360 - 180) if len(c.info(name=R)) > 1 else None, 90, 3), do=["slot", "wait 0.1", "px_info", "wait 0.5"], stage="1300 1400")
case("rage_projectiles", {"count": "1", "pitch": "30"}, lambda c: c.eq("degrees up", -((c.info(name=R)[0]["ang"][0] + 180) % 360 - 180) if c.info(name=R) else None, 30, 3), do=["slot", "wait 0.1", "px_info", "wait 0.5"], stage="1300 1400")
case("rage_projectiles", {"count": "1", "auto aim": "30"}, lambda c: c.ok(any(c.hits(e) for e in c.e), "hits an enemy off the crosshair"), wait=1.6, stage="400 420 900", pre=["px_face {b} -12 8"])
case("rage_projectiles", {"count": "1", "auto aim": "10"}, shots(0), wait=0.8, pre=["px_face {b} 0 180"], nothing=True)
case("rage_projectiles", {"count": "6", "from": "sky", "radius": "200", "height": "500"}, shots(6, more=lambda c, s: (c.ok(all(math.dist(r["pos"][:2], c.pos(c.b)[:2]) <= 260 for r in s), "within the radius"), c.between("height", max(r["pos"][2] for r in s) - c.pos(c.b)[2], 350, 620))), wait=0.8)
case("rage_projectiles", {"count": "6", "from": "ground", "radius": "200", "classname": "tf_projectile_pipe"}, shots(6, None, "tf_projectile_pipe", more=lambda c, s: c.ok(all(abs(r["pos"][2] - c.pos(c.b)[2]) < 120 for r in s), "start at the ground")), wait=0.8)
case("rage_projectiles", {"count": "8", "spread": "25"}, lambda c: c.between("spread in degrees", max((i["ang"][1] for i in c.info(name=R)), default=0) - min((i["ang"][1] for i in c.info(name=R)), default=0), 4, 60), do=["slot", "wait 0.08", "px_info", "wait 0.5"], stage="1300 1400")
case("rage_projectiles", {"count": "1", "crit": "true", "damage": "30"}, lambda c: c.ok(bool(c.hits()) and bool(c.hits()[0]["type"] & 1048576) or (bool(c.dmg(None)) and max(c.dmg(None)) > 70), f"critical hit, {max(c.dmg(None) or [0]):g} damage"), wait=1.2, stage="300 900")
case("rage_projectiles", {"count": "1", "crit": "0.0", "damage": "30"}, lambda c: c.ok(bool(c.dmg(None)) and max(c.dmg(None)) < 45, f"no critical hit, {max(c.dmg(None) or [0]):g} damage"), wait=1.2, stage="300 900")
case("rage_projectiles", {"count": "1", "stun": "1.5", "damage": "10"}, lambda c: c.eq_cond(c.e[0], 15, 1.5, 0.85), wait=3.2, stage="300 900")
case("rage_projectiles", {"count": "1", "damage": "1", "blast": "50", "blast radius": "250", "blast low": "905", "blast high": "906"}, lambda c: (c.ok(any(abs(d - 50) < 4 for d in c.dmg(c.e[1])), f"blast damage {c.dmg(c.e[1])}"), c.no_hit(c.e[3], "outside the blast"), c.started(905, 906)), wait=1.4, stage="300 380 1000 1100")
case("rage_projectiles", {"count": "1", "damage": "1", "blast": "1", "blast radius": "300", "blast buildings": "60"}, lambda c: c.ok(bool(c.sentry()) and int(c.sentry()[-1][1]["hp"]) <= int(c.sentry()[0][1]["hp"]) - 50, "blast hurts the Sentry Gun"), wait=1.6, stage="350 700 800 900 1000 380", pre=SG)
case("rage_projectiles", {"count": "1", "sound": "weapons/explode3.wav"}, lambda c: c.ok(any("explode3" in s for s in c.sounds(end=0.3)), "sound of the shot"), wait=0.6, stage="1300 1400")
case("rage_projectiles", {"count": "3", "interval": "0.4", "freeze": "true"}, lambda c: c.ok(c.moved(c.b, 0.8) < 25, f"boss stands still ({c.moved(c.b, 0.8):.0f} units)"), do=["slot", "at_press {b} 8 0.8", "wait 1.8"], stage="1300 1400", nothing=True)
case("rage_projectiles", {"count": "1", "model": "models/props_halloween/halloween_gift.mdl", "particle": "ghost_smoke", "speed": "300"}, lambda c: (c.ok(any("halloween_gift" in i["model"] for i in c.info()), "own model"), c.ok("ghost_smoke" in c.effects(), "particle effect")), do=["slot", "wait 0.3", "px_info", "wait 0.3"], stage="1300 1400")

# ---- passives of projectiles
SHOOT = ["wait 0.3", "go", "px_shoot {b} tf_projectile_rocket 500 30", "wait 0.3", "px_info", "wait 1.5"]
passive("special_projectile_effect", {"particle": "ghost_smoke", "count": "3"}, lambda c: c.eq("effects on the rocket", c.effects().count("ghost_smoke"), 3, 0), do=SHOOT)
passive("special_projectile_blast", {"projectile": R, "distance": "100", "radius": "200", "damage": "35", "particle": "ghost_smoke", "sound": "weapons/explode5.wav"}, lambda c: (c.ok(any(abs(d - 35) < 3 for d in c.dmg(c.e[1])), f"blast damage {c.dmg(c.e[1])[:2]}"), c.ok("ghost_smoke" in c.effects(), "particle effect"), c.ok(any("explode5" in s for s in c.sounds()), "sound")), do=SHOOT, stage="400 420 900")
passive("special_black_hole", {"duration": "2.0", "radius": "400", "force": "400", "damage": "4", "limit": "1", "classname": R, "particle": "ghost_smoke"}, lambda c: (c.ok(4 in [round(d) for d in c.dmg(c.e[1])], f"damage each time {c.dmg(c.e[1])[:3]}"), c.between("hits in 2 s", len([d for d in c.dmg(c.e[1]) if round(d) == 4]), 12, 24), c.ok("ghost_smoke" in c.effects(), "particle effect"), c.ok(c.dist(c.e[1], c.e[0], 1.6) < c.dist(c.e[1], c.e[0]) - 30, "pulled in")), do=SHOOT[:-1] + ["wait 3.5"], stage="300 500 1200")

# ---- rage_beam
def beam(c, amount, delay=0.5):
    pass
case("rage_beam", {"delay": "0.5", "damage": "40", "distance": "2000", "color": "9 ; 8 ; 200 ; 250", "particle": "ghost_smoke", "duration": "0"}, lambda c: (c.eq_hit(c.e[0], 40), c.eq("hits after s", c.hits()[0]["time"] - c.t if c.hits() else None, 0.5, 0.15), c.eq("hits", len(c.dmg(c.e[0])), 1, 0), c.ok(any(b["color"] == "9,8,200,250" for b in c.beams()), "color"), c.ok("ghost_smoke" in c.effects(), "particle effect")), wait=1.4)
case("rage_beam", {"delay": "0.2", "duration": "1.0", "interval": "0.2", "damage": "10"}, lambda c: c.eq("hits", len(c.dmg(c.e[0])), 5, 1), wait=2)
case("rage_beam", {"delay": "0.2", "damage": "60", "far damage": "10", "distance": "1000"}, lambda c: c.eq_hit(c.e[0], 60 - 50 * c.dist(c.b, c.e[0]) / 1000, 5), wait=0.9, stage="500 1300")
case("rage_beam", {"delay": "0.2", "damage": "10", "distance": "300"}, lambda c: c.no_hit(c.e[0], "beyond the distance"), wait=0.9, stage="500 1300", nothing=True)
case("rage_beam", {"delay": "0.2", "damage": "10", "width": "200"}, lambda c: c.ok(bool(c.dmg(c.e[1])), "a wide beam hits next to it"), wait=0.9, stage="300 350 900")
case("rage_beam", {"delay": "0.2", "damage": "10", "width": "5"}, lambda c: c.no_hit(c.e[1], "next to a narrow beam"), wait=0.9, stage="300 350 900", nothing=True)
case("rage_beam", {"delay": "0.2", "damage": "10", "height": "200"}, lambda c: (c.no_hit(c.e[0], "below a beam that starts higher"), c.ok(bool(c.beams()), "beam shown")), wait=0.9)
case("rage_beam", {"delay": "0.2", "duration": "0.8", "damage": "1", "freeze": "true"}, lambda c: c.ok(c.moved(c.b, 0.9) < 25, f"boss stands still ({c.moved(c.b, 0.9):.0f} units)"), do=["slot", "at_press {b} 8 0.9", "wait 1.6"], stage="900 1000", nothing=True)
case("rage_beam", {"delay": "0.2", "duration": "0.8", "damage": "1", "freeze": "false"}, lambda c: c.ok(c.moved(c.b, 0.9) > 60, f"boss can walk ({c.moved(c.b, 0.9):.0f} units)"), do=["slot", "at_press {b} 8 0.9", "wait 1.6"], stage="900 1000")
TURN = ["slot", "wait 0.5", "px_face {b} 0 14", "wait 0.3", "px_face {b} 0 -28", "wait 1.2"]
case("rage_beam", {"delay": "0.1", "duration": "1.2", "interval": "0.1", "damage": "2", "turn": "true"}, lambda c: c.ok(bool(c.dmg(c.e[1])) or bool(c.dmg(c.e[2])), "follows where the boss looks"), do=TURN, stage="300 310 320")
case("rage_beam", {"delay": "0.1", "duration": "1.2", "interval": "0.1", "damage": "2", "turn": "false"}, lambda c: (c.no_hit(c.e[1], "beam stays"), c.ok(len(c.dmg(c.e[0])) > 8, "keeps hitting straight ahead")), do=TURN, stage="300 310 320")
case("rage_beam", {"delay": "0.2", "duration": "0.8", "damage": "1", "uber": "true"}, lambda c: (c.ok(not [h for h in c.tr.damage(c.t, c.t + 0.9, victim=c.b) if h["damage"] > 0], "the boss can't be hurt")), do=["slot", "wait 0.5", "px_hit {b} {e0} 50", "wait 1"], nothing=True)
case("rage_beam", {"delay": "0.2", "damage": "1", "buildings": "50", "far buildings": "50"}, lambda c: c.eq("damage to the Sentry Gun", int(c.sentry()[0][1]["hp"]) - int(c.sentry()[-1][1]["hp"]) if c.sentry() else None, 50, 5), wait=0.9, stage="900 1000 1100 1200 1250 400", pre=["at_sentry {e5} 1", "px_sentry_at {e5} {b} 700 0 0", "wait 0.3"])
case("rage_beam", {"delay": "0.1", "duration": "3.0", "interval": "0.1", "damage": "1"}, lambda c: c.between("hits before it was stopped", len(c.dmg(c.e[0])), 5, 12), do=["slot", "wait 0.9", "slot2", "wait 1.5"], second=("rage_beam", {"duration": "-1"}))

# ---- rage_trap
def trap(c):
    s = [r for r in c.new() if "sawblade" in r["model"]]
    c.ok(bool(s), "the trap appears")
    c.eq("first hit after s", c.hits()[0]["time"] - c.t if c.hits() else None, 0.6, 0.3)
    c.eq_hit(c.e[0], 45)
    c.eq("time between hits", (lambda h: h[1]["time"] - h[0]["time"] if len(h) > 1 else None)([x for x in c.hits(c.e[0]) if x["damage"] > 20]), 0.4, 0.12)
    c.ok(c.cond(c.e[0], 25, 0, 99) is not None, "bleeding after")
    c.eq("gone after s", s[0]["end"] - s[0]["time"] if s and s[0]["end"] else None, 2.5, 0.8)
case("rage_trap", {"model": "models/props_forest/sawblade_moving.mdl", "delay": "0.6", "duration": "2.5", "damage": "45", "interval": "0.4", "bleed": "2", "reach": "60", "scale": "1.0", "animation": "idle"}, trap, wait=4.2, stage="250 700", pre=["px_face {b} 14 0", "px_place {e0} {b} 230 0 0"])
case("rage_trap", {"delay": "0.3", "scale": "0.5", "height": "40", "model": "models/props_forest/sawblade_moving.mdl", "duration": "2"}, lambda c: c.ok(any(abs(i["scale"] - 0.5) < 0.02 for i in c.info() if "sawblade" in i["model"]), "size 0.5"), do=["slot", "wait 0.5", "px_info", "wait 0.5"], pre=["px_face {b} 14 0"])
case("rage_trap", {"throw": "900", "minimum speed": "100", "delay": "0.0", "damage": "60", "duration": "4", "model": "models/props_halloween/halloween_gift.mdl"}, lambda c: (c.ok(bool(c.new("prop_")), "thrown"), c.ok(bool(c.dmg(c.e[0])) and c.dmg(c.e[0])[0] <= 66, f"damage {c.dmg(c.e[0])[:1]}")), wait=2, stage="250 900")
case("rage_trap", {"model": "models/props_forest/sawblade_moving.mdl", "health": "60", "delay": "0.2", "duration": "5", "damage": "1"}, lambda c: c.ok(any(i["hp"] == 60 for i in c.info() if "sawblade" in i["model"]), "health 60"), do=["slot", "wait 0.5", "px_info", "wait 0.4"], pre=["px_face {b} 14 0"])

# ---- special_drain_beam. The boss gets a Medi Gun
MG = {"tf_weapon_medigun": {"index": "29"}}
def drain(c):
    c.eq_hit(c.e[0], 8), c.eq("time between hits", c.hits(c.e[0])[3]["time"] - c.hits(c.e[0])[2]["time"] if len(c.hits(c.e[0])) > 3 else None, 0.3, 0.05)
    c.ok(c.cond(c.e[0], 15, 0, 9) is not None, "stunned")
    c.ok((c.num(c.b, "hp", 1.5) or 0) >= (c.num(c.b, "hp") or 0) + 40, "the boss gets health"), c.ok(any(b["color"].startswith("9,8,7") for b in c.beams()), "color")
passive("special_drain_beam", {"interval": "0.3", "damage": "8", "heal": "15", "stun": "0.4", "color": "9 ; 8 ; 7 ; 200", "weapon": "tf_weapon_medigun"}, drain, extra_boss=MG, cls="medic", do=["at_health {b} 10000", "at_weapon {b} tf_weapon_medigun", "wait 1", "go", "at_press {b} 1 1.8 0", "wait 2.2"], stage="200 900")
passive("special_drain_beam", {"distance": "150", "damage": "8"}, lambda c: c.no_hit(c.e[0], "too far"), extra_boss=MG, cls="medic", do=["at_weapon {b} tf_weapon_medigun", "wait 1", "go", "at_press {b} 1 1 0", "wait 1.2"], stage="300 900", nothing=True)
passive("special_drain_beam", {"width": "150", "damage": "8"}, lambda c: c.ok(bool(c.dmg(c.e[0])), "hits off the crosshair"), extra_boss=MG, cls="medic", do=["at_weapon {b} tf_weapon_medigun", "wait 1", "px_place {e0} {b} 250 80 0", "go", "at_press {b} 1 1 0", "wait 1.2"], stage="300 900")

# ---- rage_rockets
def rockets(c):
    s = c.new("tf_projectile")
    c.eq("rockets", len(s), 4, 0), c.eq("time between", (s[-1]["time"] - s[0]["time"]) / 3 if len(s) > 1 else None, 0.25, 0.05), c.eq("speed", s[0]["speed"] if s else None, 600, 30)
    c.ok("ghost_smoke" in c.effects(), "particle effect"), c.started(901, 902), c.started(903, 904), c.ok(any("halloween_gift" in i["model"] for i in c.info()), "own model")
    c.ok(bool(c.dmg(c.e[0])) and 20 <= c.dmg(c.e[0])[0] <= 51, f"damage {c.dmg(c.e[0])[:2]} (config 40)")
case("rage_rockets", {"count": "4", "interval": "0.25", "damage": "40", "speed": "600", "particle": "ghost_smoke", "model": "models/props_halloween/halloween_gift.mdl", "low": "901", "high": "902", "hit_low": "903", "hit_high": "904"}, rockets, do=["slot", "wait 0.35", "px_info", "wait 2.4"], stage="350 900", pre=["at_look {b} {e0}"], post=["at_look {b} 0"])
case("rage_rockets", {"count": "1", "type": "1"}, lambda c: c.ok(bool(c.new("tf_projectile_sentryrocket")), "sentry rocket"), wait=0.6)
case("rage_rockets", {"count": "1", "type": "2"}, lambda c: c.ok(bool(c.new("tf_projectile_energy_ball")), "Cow Mangler shot"), wait=0.6)
case("rage_rockets", {"count": "2", "interval": "0.1", "attachments": "effect_hand_L ; effect_hand_R"}, lambda c: c.ok(len(c.new(R)) == 2 and math.dist(c.new(R)[0]["pos"], c.new(R)[1]["pos"]) > 8, "from two places"), wait=0.6, stage="1200 1300")

# ---- rage_rocket_ring
def ring(c):
    s = c.new(R)
    c.eq("rockets", len(s), 10, 0), c.eq("speed at the start", s[0]["speed"] if s else None, 300, 60)
    a = c.info(0, 0.5, R); b = c.info(0.6, 2, R)
    c.ok("ghost_smoke" in c.effects(), "particle effect"), c.ok(any("halloween_gift" in i["model"] for i in a), "own model")
    if a and b:
        c.ok(b[0]["speed"] > a[0]["speed"] + 50, f"faster: {a[0]['speed']:.0f} to {b[0]['speed']:.0f}")
        d = {i["entity"]: i for i in b}; m = next((i for i in a if i["entity"] in d), None)
        if m: c.ok(abs((d[m["entity"]]["ang"][1] - m["ang"][1] + 540) % 360 - 180) > 20, "they turn")
    c.eq("gone after s", max((r["end"] or 99) - r["time"] for r in s) if s else None, 1.5, 0.5)
case("rage_rocket_ring", {"count": "10", "spin": "90", "speed": "300", "end speed": "900", "duration": "1.5", "growth": "1.0", "model": "models/props_halloween/halloween_gift.mdl", "particle": "ghost_smoke"}, ring, do=["slot", "wait 0.2", "px_info", "wait 0.6", "px_info", "wait 1.6"], stage="1500 1600")
case("rage_rocket_ring", {"count": "24", "spin": "0", "speed": "500", "damage": "30", "hit_low": "905", "hit_high": "906"}, lambda c: (c.ok(bool(c.dmg(None)) and max(c.dmg(None)) <= 46, f"damage {max(c.dmg(None) or [0]):g} (config 30)"), c.started(905, 906)), wait=2, stage="200 300 400")
case("rage_rocket_ring", {"count": "8", "spin": "0", "tilt": "true"}, lambda c: c.ok(bool(c.info(name=R)) and max(i["ang"][0] % 360 if i["ang"][0] % 360 < 180 else 0 for i in c.info(name=R)) > 15, "tilts with the view"), do=["px_face {b} -30 0", "slot", "wait 0.1", "px_info", "wait 0.4"], stage="1500 1600")
case("rage_rocket_ring", {"count": "6", "spin": "0", "speed": "200", "end speed": "1200", "duration": "3", "growth": "3.0"}, lambda c: c.eq("speed after a third of the time", c.info(0.9, 1.5, R)[0]["speed"] if c.info(0.9, 1.5, R) else None, 1200, 220), do=["slot", "wait 1.15", "px_info", "wait 0.3"], stage="1500 1600", open=True)

# ---- rage_meteors
def meteors(c):
    s = c.new("tf_projectile")
    c.eq("meteors", len(s), 20, 5), c.eq("speed", s[0]["speed"] if s else None, 700, 60), c.ok(all(math.dist(r["pos"][:2], c.pos(c.b)[:2]) < 1100 for r in s), "around the boss")
    c.ok("ghost_smoke" in c.effects(), "particle effect"), c.ok(any("halloween_gift" in i["model"] for i in c.info()), "own model")
    c.ok(all(i["ang"][0] % 360 >= 55 for i in c.info(name="tf_projectile")), "steep enough")
case("rage_meteors", {"duration": "2.0", "rate": "10", "distance": "500", "height": "600", "speed": "700", "angle": "60", "model": "models/props_halloween/halloween_gift.mdl", "particle": "ghost_smoke"}, meteors, do=["slot", "wait 0.6", "px_info", "wait 2.4"])
case("rage_meteors", {"duration": "3.0", "rate": "30", "distance": "250", "height": "500", "damage": "30", "hit_low": "907", "hit_high": "908", "speed": "900"}, lambda c: (c.ok(bool(c.dmg(None)) and max(c.dmg(None)) <= 46, f"damage up to {max(c.dmg(None) or [0]):g} (config 30)"), c.started(907, 908)), wait=4.2, stage="80 120 160 200")

# ---- special_rockets
def homing(c):
    c.ok(bool(c.hits(c.e[0])), "the rocket turned and hit")
LAUNCH = {"tf_weapon_rocketlauncher": {"index": "18"}}
RL = dict(extra_boss=LAUNCH, cls="soldier")
FIRE = ["at_weapon {b} tf_weapon_rocketlauncher", "wait 1", "go", "at_press {b} 1 0.1 0", "wait 0.25", "px_info", "wait 1.8"]
passive("special_rockets", {"turn": "200", "aim angle": "80", "lose angle": "90", "retarget": "true"}, homing, do=["px_face {b} 0 20"] + FIRE, stage="700 1300", **RL)
passive("special_rockets", {"turn": "0"}, lambda c: c.no_hit(c.e[0], "without homing"), do=["px_face {b} 0 20"] + FIRE, stage="700 1300", **RL, nothing=True)
passive("special_rockets", {"turn": "200", "aim angle": "5"}, lambda c: c.no_hit(c.e[0], "outside the aim angle"), do=["px_face {b} 0 25"] + FIRE, stage="700 1300", **RL, nothing=True)
passive("special_rockets", {"extra": "4", "spread": "15"}, lambda c: (c.eq("rockets", len(c.new(R, end=0.6)), 5, 0), c.eq("degrees between", max((i["ang"][1] for i in c.info(name=R)), default=0) - min((i["ang"][1] for i in c.info(name=R)), default=0), 30, 5)), do=FIRE, stage="1300 1400", **RL)
passive("special_rockets", {"extra": "1", "split": "true", "spread": "20"}, lambda c: c.eq("rockets", len(c.new(R, end=0.6)), 2, 0), do=FIRE, stage="1300 1400", **RL)
passive("special_rockets", {"drift": "300"}, lambda c: c.ok(len(c.info(name=R)) >= 2 and max(abs((c.info(name=R)[i]["ang"][1] - c.info(name=R)[0]["ang"][1] + 540) % 360 - 180) for i in range(1, len(c.info(name=R)))) > 5, "sways off its path"), do=FIRE[:-1] + ["wait 0.2", "px_info", "wait 0.2", "px_info", "wait 0.2", "px_info", "wait 0.4"], stage="1500 1600", **RL)
passive("special_rockets", {"explosions": "3", "explosion interval": "0.3", "explosion distance": "120", "explosion radius": "160", "explosion damage": "0.5"}, lambda c: (c.ok(len(c.hits(c.e[1])) >= 2, f"{len(c.hits(c.e[1]))} explosions reach the next enemy"), c.ok(c.hits() and c.hits()[-1]["time"] - c.hits()[0]["time"] >= 0.25, "one after another")), do=FIRE, stage="400 540 700", **RL)
passive("special_rockets", {"index": "513", "extra": "4"}, lambda c: c.eq("rockets of another weapon", len(c.new(R, end=0.6)), 1, 0), do=FIRE, stage="1300 1400", **RL)
passive("special_rockets", {"model": "models/props_halloween/halloween_gift.mdl", "particle": "ghost_smoke"}, lambda c: (c.ok(any("halloween_gift" in i["model"] for i in c.info()), "own model"), c.ok("ghost_smoke" in c.effects(), "particle effect")), do=FIRE, stage="1300 1400", **RL)

# ---- rage_parasite
def parasite(c):
    d = c.hits(c.e[0])
    c.eq_hit(c.e[0], 12), c.eq("first after s", d[0]["time"] - c.t if d else None, 0.5, 0.5), c.eq("time between", d[1]["time"] - d[0]["time"] if len(d) > 1 else None, 0.3, 0.06)
    c.ok("ghost_smoke" in c.effects(), "particle effect"), c.ok(any("halloween_gift" in r["model"] for r in c.new()), "model")
case("rage_parasite", {"place": "3", "delay": "0.4", "duration": "2.0", "stay": "5", "damage": "12", "interval": "0.3", "jump": "false", "reach": "80", "model": "models/props_halloween/halloween_gift.mdl", "particle": "ghost_smoke", "height": "70"}, parasite, wait=3.5, stage="100 500 900")
case("rage_parasite", {"place": "3", "delay": "0.1", "duration": "4.0", "stay": "0.8", "damage": "5", "interval": "0.2", "jump": "true", "reach": "120", "immunity": "10"}, lambda c: c.ok(bool(c.dmg(c.e[1])), "jumps to the next enemy"), wait=4.5, stage="100 140 900", pre=["px_place {e1} {e0} 60 0 0"])
case("rage_parasite", {"place": "2", "delay": "0.1", "duration": "2.0", "damage": "5"}, lambda c: c.ok(bool(c.hits()), "sticks to a random enemy"), wait=2.2)
case("rage_parasite", {"place": "0", "delay": "0.1", "duration": "2.0", "damage": "5"}, lambda c: c.ok(bool(c.dmg(c.e[0])), "starts where the boss looks"), wait=2, pre=["at_look {b} {e0}"], post=["at_look {b} 0"])
case("rage_parasite", {"place": "3", "delay": "0.1", "duration": "2.0", "damage": "5", "radius": "250", "jump": "false"}, lambda c: (c.ok(bool(c.dmg(c.e[1])), "hurts enemies close to who carries it"), c.no_hit(c.e[2], "far from it")), wait=2, stage="100 200 900")
case("rage_parasite", {"place": "3", "delay": "0.1", "duration": "1.5", "damage": "5", "through uber": "false", "jump": "false"}, lambda c: c.ok(not [d for d in c.dmg(c.e[0]) if d > 0], "invulnerable players aren't hurt"), wait=1.8, stage="100 700 900", pre=["at_cond {e0} 5 5"], nothing=True)
case("rage_parasite", {"place": "3", "delay": "0.1", "duration": "1.5", "damage": "5", "through uber": "true", "jump": "false"}, lambda c: c.ok((c.num(c.e[0], "hp", 1.4) or 0) < (c.num(c.e[0], "hp") or 0), "invulnerable players are hurt"), wait=1.8, stage="100 700 900", pre=["at_cond {e0} 5 5"])
case("rage_parasite", {"place": "3", "delay": "0.1", "duration": "4", "stay": "4", "damage": "5", "interval": "0.2", "jump": "false", "blast off": "true"}, lambda c: c.ok(not c.dmg(c.e[0], 1.4, 9), "gone after hurting themselves"), do=["slot", "wait 1", "px_hit {e0} {e0} 30 64", "wait 1.5"], stage="100 700 900", nothing=True)
case("rage_parasite", {"place": "3", "delay": "0.1", "duration": "4", "stay": "4", "damage": "5", "interval": "0.2", "jump": "false", "blast off": "false"}, lambda c: c.ok(bool(c.dmg(c.e[0], 1.4, 9)), "stays after hurting themselves"), do=["slot", "wait 1", "px_hit {e0} {e0} 30 64", "wait 1.5"], stage="100 700 900")

# ---- rage_quake_machine
QM = "models/props_halloween/halloween_gift.mdl"
def quake(c):
    c.ok(any("halloween_gift" in r["model"] for r in c.new()), "the machine appears")
    d = [h for h in c.hits(c.e[1])]
    c.ok(bool(d) and max(h["damage"] for h in d) <= 44, f"damage up to {max([h['damage'] for h in d] or [0]):g} (config 40)")
    c.eq("time between", d[2]["time"] - d[1]["time"] if len(d) > 2 else None, 0.4, 0.08)
    c.ok(any(b["color"] == "49,101,203,255" for b in c.beams()), "rings"), c.ok("ghost_smoke" in c.effects(), "particle effect"), c.ok("ExplosionCore_MidAir" in c.effects(), "landing effect")
case("rage_quake_machine", {"model": QM, "duration": "2.5", "radius": "600", "damage": "40", "interval": "0.4", "color": "49 ; 101 ; 203 ; 255", "particle": "ghost_smoke", "land particle": "ExplosionCore_MidAir", "knock chance": "0", "gravity": "3.0", "shake": "true"}, quake, wait=5, pre=["at_float {b} 200 1", "wait 0.3"])
case("rage_quake_machine", {"model": QM, "duration": "2", "radius": "600", "damage": "1", "knock": "500", "knock up": "400", "knock chance": "100", "knock interval": "1.5"}, lambda c: c.eq("thrown up this high, 400² / 1600", c.heights(c.e[1], 0, 4), 100, 15), wait=4)
case("rage_quake_machine", {"model": QM, "duration": "2", "radius": "600", "damage": "20", "height": "80", "knock chance": "0"}, lambda c: (c.no_hit(c.e[1], "high above the ground")), wait=3.6, pre=["at_float {e1} 200 4"], nothing=True)
case("rage_quake_machine", {"model": QM, "duration": "2", "radius": "600", "damage": "40", "buildings": "0.5", "knock chance": "0", "curve": "1.0"}, lambda c: c.ok(bool(c.sentry()) and int(c.sentry()[-1][1]["hp"]) < int(c.sentry()[0][1]["hp"]), "hurts the Sentry Gun"), wait=3.6, **NEAR)
case("rage_quake_machine", {"model": QM, "duration": "6", "one": "true"}, lambda c: c.eq("machines", len([r for r in c.new() if "halloween_gift" in r["model"]]), 1, 0), do=["slot", "wait 1", "slot", "wait 1", "at_clear"])
case("rage_quake_machine", {"model": QM, "duration": "2", "one": "false"}, lambda c: c.eq("machines", len([r for r in c.new() if "halloween_gift" in r["model"]]), 2, 0), do=["slot", "wait 1", "slot", "wait 3.5"])
case("rage_quake_machine", {"model": QM, "duration": "1", "hit damage": "70", "hit push": "800", "width": "200", "damage": "0", "knock chance": "0"}, lambda c: c.ok(any(abs(d - 70) < 5 for e in c.e for d in c.dmg(e)), f"falls on an enemy for 70 {c.dmg(None)[:3]}"), wait=3, stage="90 500", pre=["at_float {b} 300 1.5", "wait 0.2", "px_place {e0} {b} 0 0 -290", "wait 0.2"])

# ---- rage_lightning_orb
case("rage_lightning_orb", {"duration": "1.5", "damage": "11"}, lambda c: (c.ok(bool(c.new("tf_projectile_lightningorb")), "the ball appears"), c.ok(11 in [round(d) for d in c.dmg(c.e[0])], f"damage {c.dmg(c.e[0])[:3]}"), c.eq("gone after s", (c.new("tf_projectile_lightningorb") or [{"end": None, "time": 0}])[0]["end"] and c.new("tf_projectile_lightningorb")[0]["end"] - c.new("tf_projectile_lightningorb")[0]["time"], 1.5, 0.4)), wait=2.4, stage="100 700")
case("rage_lightning_orb", {"duration": "1.5", "harmless": "true"}, lambda c: c.no_hit(None, "harmless"), wait=2, stage="100 700", nothing=True)
case("rage_lightning_orb", {"duration": "1.5", "speed": "300"}, lambda c: c.eq("speed", c.info(name="tf_projectile_lightningorb")[0]["speed"] if c.info(name="tf_projectile_lightningorb") else None, 300, 30), do=["slot", "wait 0.4", "px_info", "wait 0.5"], stage="1300 1400")
case("rage_lightning_orb", {"duration": "2", "follow": "true", "harmless": "true"}, lambda c: c.ok(bool(c.info(1, 9, "tf_projectile_lightningorb")) and math.dist(c.info(1, 9, "tf_projectile_lightningorb")[0]["pos"], c.pos(c.b, 1.2)) < 150, "stays on the boss"), do=["slot", "at_press {b} 8 1.1", "wait 1.2", "px_info", "wait 0.4"], stage="1300 1400")
case("rage_lightning_orb", {"duration": "2", "pull": "500", "radius": "500", "harmless": "true"}, lambda c: (c.ok(c.dist(c.b, c.e[0], 1.6) < c.dist(c.b, c.e[0]) - 50, "pulls enemies in"), c.ok(abs(c.dist(c.b, c.e[1], 1.6) - c.dist(c.b, c.e[1])) < 25, "not outside the radius")), wait=2, stage="250 900")

# ---- rage_light_cross
case("rage_light_cross", {"duration": "1.5", "side": "400", "up": "900", "width": "60", "color": "1 ; 2 ; 3 ; 255"}, lambda c: (c.ok(bool(c.beams()) or bool(c.new("env_beam")) or bool(c.new("env_laser")), f"beams appear {len(c.beams())}"), c.ok(any(b["color"] == "1,2,3,255" and abs(b["width"] - 60) < 2 for b in c.beams()) or any(i["color"].startswith("1,2,3") for i in c.info()), "color and width"), c.ok(any(abs(b["to"][2] - b["from"][2]) > 600 for b in c.beams()) or not c.beams(), "one goes up")), do=["slot", "wait 0.4", "px_info", "wait 1.6"])

# ---- rage_debris
def debris(c):
    s = [r for r in c.new() if "hgibs" in r["model"]]
    c.eq("things thrown", len(s), 10, 2.1), c.eq("gone after s", max((r["end"] or 99) - r["time"] for r in s) if s else None, 1.0, 0.4)
    c.ok(all(250 <= i["speed"] <= 750 for i in c.info(0, 0.5) if "hgibs" in i["model"] and i["speed"]), "speed between 300 and 600")
    c.ok(len({i["color"] for i in c.info() if "hgibs" in i["model"]}) > 1, "random colors")
case("rage_debris", {"duration": "1.0", "interval": "0.1", "lifetime": "1.0", "minimum speed": "300", "maximum speed": "600", "minimum pitch": "-40", "maximum pitch": "-20", "colors": "true", "spread": "20", "height": "40"}, debris, do=["slot", "wait 0.35", "px_info", "wait 0.4", "px_info", "wait 2"], stage="1300 1400")
case("rage_debris", {"duration": "1.5", "interval": "0.05", "damage": "25", "reach": "60", "minimum speed": "600", "maximum speed": "700", "minimum pitch": "-10", "maximum pitch": "-5", "spread": "5", "model": "models/gibs/hgibs.mdl"}, lambda c: c.eq_hit(c.e[0], 25, 3), wait=2.4, stage="250 700")
case("rage_debris", {"duration": "0", "hold": "true"}, lambda c: (c.ok(c.moved(c.b, 0.9) < 25, "the boss can't walk"), c.ok(not c.new("prop_", 1.5, 9), "an \"end\" stops it")), do=["slot", "at_press {b} 8 0.8", "wait 1.1", "slot2", "wait 1.2"], second=("rage_debris", {"end": "true"}), stage="1300 1400", nothing=True)

# ---- rage_blink_ball
def blink(c):
    s = [r for r in c.new() if "halloween_gift" in r["model"]]
    c.ok(bool(s), "the ball appears"), c.eq_hit(c.e[0], 70), c.eq("hits on one enemy", len(c.dmg(c.e[0])), 1, 0)
    c.ok(c.moved(c.b, 1.6) > 250, f"teleported {c.moved(c.b, 1.6):.0f} units"), c.started(909, 910), c.ok("ExplosionCore_MidAir" in c.effects(), "particle effect"), c.ok(any("BALL" in t for t in c.texts()), "text")
case("rage_blink_ball", {"button": "25", "damage": "70", "speed": "500", "radius": "40", "color": "1 ; 2 ; 3 ; 255", "particle": "ExplosionCore_MidAir", "low": "909", "high": "910", "text": "BALL"}, blink, do=["slot", "wait 1", "at_press {b} 33554432 0.1", "wait 0.8"], stage="250 1300")
case("rage_blink_ball", {"button": "-1", "speed": "400", "model": "models/props_halloween/halloween_gift.mdl"}, lambda c: (c.ok(c.moved(c.b, 1.4) > 200, "using it again teleports"), c.eq("speed", c.moved(c.b, 1.4) / 0.9, 400, 110)), do=["slot", "wait 0.9", "slot", "wait 0.6"], stage="1300 1400")

# ---- rage_pierce
HITUBER = ["slot", "wait 0.2", "px_hit {e0} {b} 30", "wait 0.4"]
case("rage_pierce", {"duration": "3"}, lambda c: c.ok("5" not in (c.at(c.e[0], "cond", 0.5) or "").split(","), "a hit takes the ÜberCharge away"), do=HITUBER, pre=["at_cond {e0} 5 20", "wait 0.1"], nothing=True)
case("rage_pierce", {"duration": "3", "conditions": "28"}, lambda c: c.ok("5" in (c.at(c.e[0], "cond", 0.5) or "").split(","), "conditions that aren't listed stay"), do=HITUBER, pre=["at_cond {e0} 5 20", "wait 0.1"])
case("rage_pierce", {"duration": "0.5"}, lambda c: c.ok("5" in (c.at(c.e[0], "cond", 1.6) or "").split(","), "over after the duration"), do=["slot", "wait 1.2", "px_hit {e0} {b} 30", "wait 0.5"], pre=["at_cond {e0} 5 20", "wait 0.1"])

# ---- damage passives
passive("special_damage_limit", {"damage": "65", "classname": ""}, lambda c: c.eq_hit(c.e[0], 65, 3), do=["go", "px_hit {e0} {b} 200", "wait 0.3"])
passive("special_damage_limit", {"damage": "65", "classname": "tf_weapon_katana"}, lambda c: c.eq_hit(c.e[0], 200, 5), do=["go", "px_hit {e0} {b} 200", "wait 0.3"])
CLS = "soldier heavy pyro medic sniper engineer demoman scout spy".split()
ALLHIT = ["slot", "wait 0.1"] + [f"px_hit {{e{i}}} {{b}} 200" for i in range(9)] + ["wait 0.4"]
case("rage_class_damage", {k: str(round(0.2 + 0.1 * i, 1)) for i, k in enumerate(CLS)}, lambda c: [c.eq_hit(c.e[i], 200 * (0.2 + 0.1 * i), 8, "damage to " + k) for i, k in enumerate(CLS)], do=ALLHIT + ["slot", "wait 0.2"])
case("rage_class_damage", {"duration": "0.6", "soldier": "0.5"}, lambda c: (c.eq("during", c.dmg(c.e[0])[0] if c.dmg(c.e[0]) else None, 100, 5), c.eq("after", c.dmg(c.e[0])[-1] if c.dmg(c.e[0]) else None, 200, 8)), do=["slot", "wait 0.2", "px_hit {e0} {b} 200", "wait 0.8", "px_hit {e0} {b} 200", "wait 0.3"])
passive("special_burning_damage", {"multiply": "2.0", "melee": "true"}, lambda c: (c.eq_hit(c.e[0], 400, 15, "burning"), c.eq_hit(c.e[1], 200, 8, "not burning")), do=["px_ignite {e0} {b} 8", "wait 0.1", "go", "px_hit {e0} {b} 200", "px_hit {e1} {b} 200", "wait 0.3"])
passive("special_burning_damage", {"multiply": "2.0", "melee": "false"}, lambda c: c.eq_hit(c.e[0], 400, 15, "burning, not melee"), do=["px_ignite {e0} {b} 8", "wait 0.1", "go", "px_hit {e0} {b} 200 2", "wait 0.3"])

# ---- rage_spell
for spell, cls in (("fireball", "spellfireball"), ("bats", "spellbats"), ("orb", "lightningorb"), ("meteor", "spellmeteorshower"), ("monoculus", "spellspawnboss"), ("skeletons", "spellspawnhorde"), ("pumpkins", "spellmirv"), ("teleport", "spelltransposeteleport")):
    case("rage_spell", {"spell": spell}, lambda c, cls=cls: c.ok(bool(c.new("tf_projectile_" + cls)), f"`tf_projectile_{cls}` ({sorted({r['class'] for r in c.new('tf_projectile')})})"), wait=0.8)
case("rage_spell", {"spell": "fireball ; bats", "count": "10", "interval": "0.1", "speed": "600", "spread": "15"}, lambda c: (c.eq("spells", len(c.new("tf_projectile")), 10, 0), c.ok(len({r["class"] for r in c.new("tf_projectile")}) == 2, f"both kinds {[(round(r['time'] - c.t, 2), r['class']) for r in c.new('tf_projectile')]}"), c.eq("speed", c.new("tf_projectile")[0]["speed"] if c.new("tf_projectile") else None, 600, 60), c.eq("time between", (c.new("tf_projectile")[-1]["time"] - c.new("tf_projectile")[0]["time"]) / 9 if len(c.new("tf_projectile")) > 1 else None, 0.1, 0.03)), wait=1.6, stage="1300 1400")
case("rage_spell", {"spell": "random", "count": "6", "interval": "0.05"}, lambda c: c.ok(len({r["class"] for r in c.new("tf_projectile")}) > 1, "random spells"), wait=1)
case("rage_spell", {"spell": "tf_projectile_pipe", "crit": "1.0"}, lambda c: c.ok(bool(c.info(name="tf_projectile_pipe")) and all(i.get("crit") == "1" for i in c.info(name="tf_projectile_pipe")), "marked as a critical hit"), do=["slot", "wait 0.05", "px_info", "wait 0.8"], stage="900 1000")
