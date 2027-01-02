from cases import case, passive
from cases_effect import text
# The settings that the other files leave out
case("rage_text", {"text": "COLORED", "type": "hud", "color": "1 ; 2 ; 3 ; 4"}, lambda c: c.ok(any("COLORED" in t for t in c.texts()), "text shown"), wait=0.6)
MANA = {"5": {"name": "MP", "start": "50", "maximum": "100", "ontick": "0"}}
def menu(weapon): return {"tickrate": "0.1", "hud": "true", "x": "0.12", "y": "0.66", "color": "9 ; 8 ; 7", "weapon": weapon, "manas": MANA, "spells": {"0": {"name": "SPELL", "delay": "0", "cooldown": "0", "low": "901", "high": "901", "button": "reload"}}}
GO = ["wait 0.6", "go", "at_press {b} 8192 0.12", "wait 0.5"]
passive("special_spell_menu", menu("2"), lambda c: (c.started(901), c.ok(c.text_at("SPELL", 0.12, 0.66), "text at its place")), do=GO)
passive("special_spell_menu", menu("196"), lambda c: c.started(901), do=GO)
passive("special_spell_menu", menu("0"), lambda c: c.not_started(901), do=GO, nothing=True)
import re
def meter(c, p, k, t=0.3):
    m = re.search(k + r" (-?\d+)", c.at(p, "meters", t) or ""); return float(m[1]) if m else None
case("rage_meters", {"rage": "33 ; 33", "boss": "true", "enemies": "false"}, lambda c: (c.eq("banner meter of the boss", meter(c, c.b, "rage"), 33, 3), c.ok(meter(c, c.e[0], "rage") != 33, "not of enemies")), wait=0.5)
case("rage_meters", {"rage": "33 ; 33", "allies": "true", "enemies": "false"}, lambda c: (c.eq("banner meter of an ally", meter(c, c.a, "rage"), 33, 3), c.ok(meter(c, c.e[0], "rage") != 33, "not of enemies")), wait=0.5)
M2, DUCK, FWD = 2048, 4, 8
QM = "models/props_halloween/halloween_gift.mdl"
for water in ("true", "false"):
    case("rage_quake_machine", {"model": QM, "duration": "2", "radius": "600", "damage": "40", "interval": "0.4", "knock chance": "0", "knock": "0", "water": water}, lambda c, water=water: c.ok(bool([h for h in c.hits(c.e[1]) if h["time"] - c.t > 0.9]) == (water == "true"), f"hurts enemies in water: {water}"), do=["px_water {e1} 3 4", "slot", "wait 3.5"], stage="250 330", nothing=water == "false")
case("rage_taunt", {"thriller": "true", "enemies": "false", "allies": "true"}, lambda c: (c.ok(c.cond(c.e[0], 7) is None, "enemies don't"), c.ok(c.cond(c.a, 7) is not None, "allies do")), wait=1.2)
for heal in ("true", "false"):
    case("rage_lock_up", {"speed": "700", "turn": "360", "duration": "4", "reach": "60", "damage": "0", "heal": heal}, lambda c, heal=heal: c.ok(((c.num(c.e[0], "hp", 3.2) or 0) > (c.num(c.e[0], "hp", 1.4) or 0) + 5) == (heal == "true"), f"can be healed: {heal} (health from {c.at(c.e[0], 'hp', 1.4)} to {c.at(c.e[0], 'hp', 3.2)})"), do=["at_health {e0} 50", "slot", "wait 1.5", "px_heal {e3} {e0}", "wait 2.8"], stage="200 1200 1300 260", nothing=heal == "false")
case("rage_bad_pickups", {"count": "50", "duration": "0", "ammo": "1.0"}, lambda c: c.ok(ammo(c, 1.5) < ammo(c, 0.1), f"ammo from {ammo(c, 0.1)} to {ammo(c, 1.5)}"), do=["px_place {e8} {b} 0 -300 0", "px_ammo {e0} 1 12", "px_pack item_ammopack_small {e7}", "slot", "wait 0.4", "px_pack_go {e0}", "wait 1.3"], stage="150 300 450 600 750 900 1050 1200 1350")
def ammo(c, t): return sum(float(x.split(":")[2].split("/")[1]) for x in (c.at(c.e[0], "weapons", t) or "").split(" ") if x.count(":") > 1)
passive("special_water_arena", {"sound": "ambient/underwater.wav", "sound interval": "1.0"}, lambda c: c.ok(sum("underwater" in s for s in c.sounds()) >= 2, f"the loop plays {sum('underwater' in s for s in c.sounds())} times in 2.8 s"), do=["go", "wait 2.8"])
passive("special_water_arena", {"minicrits": "true", "no minicrits": "18 ; 205"}, lambda c: c.ok(not any(d["type"] & 1048576 for d in c.tr.damage(c.t, c.end, victim=c.b)) and abs(c.tr.damage(c.t, c.end, victim=c.b)[0]["damage"] - 100) < 8, f"no mini-crits for these launchers {[d['damage'] for d in c.tr.damage(c.t, c.end, victim=c.b)]}"), do=["at_weapon {e0} tf_weapon_rocketlauncher", "wait 0.8", "go", "px_hit {b} {e0} 100 64", "wait 0.4"])
# The rope, thrown from midair with a ceiling or wall above
def rope(more, *steps): return dict(settings={"button": "11", "duration": "5", "steepest": "-45", **more}, do=["at_float {b} 250 0.1", "wait 0.15", "go", f"at_press {{b}} {M2} 0.1 -70", "wait 0.8", *steps])
SW = [f"at_press {{b}} {FWD} 1.6 -20", "wait 1.8"]
passive(check=lambda c: c.between("fastest swing", c.speed(c.b, 0.8, 2.6), 100, 1000), part="special_rope", **rope({"swing": "900", "sway": "0.7", "pull": "1.0"}, *SW))
passive(check=lambda c: c.ok(c.down(c.b, 0.5, 1.5) > -350, f"a fall is caught, {c.down(c.b, 0.5, 1.5):.0f}"), part="special_rope", **rope({"fall": "0.3", "width": "3.0", "y": "0.55", "text": "ROPEHEIGHT", "rope text": "ROPEHEIGHT"}, "wait 1"), nothing=True)
passive("special_flight", {"button": "1", "text": "FUELY %d", "y": "0.51"}, lambda c: c.ok(c.text_at("FUELY", y=0.51), "text at its height"), do=["wait 0.6", "go", "at_press {b} 2 0.5", "wait 0.8"])
for keep in ("true", "false"):
    case("rage_place", {"action": "go", "keep speed": keep}, lambda c, keep=keep: c.ok((c.up(c.b, 0.03, 0.25) > 150) == (keep == "true"), f"keeps its speed: {keep} ({c.up(c.b, 0.03, 0.25):.0f})"), do=["slot2", "wait 0.4", "px_vel {b} 0 0 600", "wait 0.05", "slot", "wait 0.6"], second=("rage_place", {"action": "mark"}), nothing=keep == "false")

# ---- special_projectile_blast with other projectiles
for kind in ("tf_projectile_stun_ball", "tf_projectile_pipe", "tf_projectile_arrow", "tf_projectile_cleaver"):
    passive("special_projectile_blast", {"projectile": kind, "distance": "100", "radius": "200", "damage": "35"}, lambda c: c.ok(any(abs(d - 35) < 3 for d in c.dmg(c.e[1])), f"blast damage {c.dmg(c.e[1])[:2]}"), do=["wait 0.3", "go", f"px_shoot {{b}} {kind} 700 30", "wait 1.5"], stage="400 420 900")

# ---- special_rerolls without rolling again
passive("special_rerolls", {"start": "1", "maximum": "2", "damage": "300", "button": "13", "time": "1.0", "cooldown": "0.2", "text": "{result} ROLL {left}", "sound": "weapons/explode3.wav"}, lambda c: c.eq("the roll counts after s", c.slots()[0][0] if c.slots() else None, 1.0, 0.25), do=["wait 0.3", "go", "at_slot {b} 982", "wait 1.8"], extra={"rage_dice": {"slot": "982", "low": "901", "high": "904", "names": "Aaa ; Bbb ; Ccc ; Ddd"}})

# ---- special_projectile_blast with the other kinds of projectiles
for kind in ("tf_projectile_stun_ball", "tf_projectile_pipe", "tf_projectile_arrow", "tf_projectile_cleaver"):
    passive("special_projectile_blast", {"projectile": kind, "distance": "100", "radius": "200", "damage": "35", "particle": "ghost_smoke"}, lambda c: (c.ok(any(abs(d - 35) < 3 for d in c.dmg(c.e[0]) + c.dmg(c.e[1])), f"blast damage {c.dmg(c.e[0])[:2]} {c.dmg(c.e[1])[:2]}"), c.ok("ghost_smoke" in c.effects(), "particle effect")), do=["wait 0.3", "go", f"px_shoot {{b}} {kind} 600 30", "wait 1.5"], stage="400 420 900")

# ---- Without a fuse, bombs and pipes keep the time of the game itself
own_fuse = lambda name: lambda c: (lambda s: c.eq("the game's own fuse s", max((r["end"] or 99) - r["time"] for r in s) if s else None, 2.65, 0.65))([r for r in c.new() if name(r["class"])])
case("rage_bombs", {"duration": "0.5", "interval": "0.3", "minimum": "2", "maximum": "2", "speed": "300", "damage": "40"}, own_fuse(lambda n: "bomb" in n or n.startswith(("tf_projectile", "tf_generic", "prop_"))), wait=4, stage="1300 1400")
case("rage_projectiles", {"count": "2", "classname": "tf_projectile_pipe", "speed": "300"}, own_fuse(lambda n: n == "tf_projectile_pipe"), wait=3.4, stage="1300 1400")

# ---- Rage is only used between two limits, and a charge without a shield
def drained(rage, left):
    return lambda c: (c.ok(bool(c.cond(c.b, 17, 0)), "charges while held"), c.eq("rage left", c.num(c.b, "rage", 1.3), left, 3), c.ok(c.speed(c.b, 0.1, 1.0) > 450, f"{c.speed(c.b, 0.1, 1.0):.0f} units a second"), c.ok("17" not in (c.at(c.b, "cond", 1.5) or "").split(","), "stops when let go"))
for rage, left in ((50, 30), (95, 95), (5, 5)):
    passive("special_condition", {"always": "17", "button": "13", "minimum": "0", "drain": "20", "drain from": "10", "drain to": "90"}, drained(rage, left), do=[f"at_rage {{b}} {rage}", "wait 0.2", "go", "at_press {b} 8192 1.0", "wait 1.7"], stage="1300 1400", cls="demoman")
case("rage_fog", {"duration": "3"}, lambda c: (c.ok(c.at(c.e[0], "fog", 0.3) not in (None, "", "-1"), "fog"), c.ok(c.at(c.e[0], "fog", 2.0) not in (None, "", "-1"), "and after coming back to life"), c.ok(c.at(c.e[0], "fog", 3.6) in ("", "-1"), "gone at the end")), do=["slot", "wait 0.6", "px_kill {e0}", "wait 0.4", "px_respawn {e0}", "wait 3"])
