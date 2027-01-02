from cases import case, passive
def has(c, p, w, t=0.4): return w in (c.at(p, "weapons", t) or "")
def weapons(c, p, t=0.4): return [x.split(":") for x in (c.at(p, "weapons", t) or "").split(" ") if x]
def ammo(c, p, w, t=0.4):
    for x in weapons(c, p, t):
        if x[0].startswith(w): return float(x[2].split("/")[1])
def clip(c, p, w, t=0.4):
    for x in weapons(c, p, t):
        if x[0].startswith(w): return float(x[2].split("/")[0])
WHO = [({"boss": "true"}, ["b"], ["0", "a"], []), ({"boss": "false", "target": "true"}, ["2"], ["b", "0"], ["px_target {b} {e2}"]), ({"boss": "false", "target": "false", "enemies": "true"}, ["0", "7"], ["b", "a"], []),
       ({"boss": "false", "target": "false", "allies": "true"}, ["a"], ["b", "0"], []), ({"boss": "false", "target": "false", "enemies": "true", "distance": "400"}, ["0", "1"], ["3", "7"], [])]
def look(c, w): return getattr(c, w) if w in ("b", "a") else c.e[int(w)]

# ---- rage_target_copy_weapons. e4 is a Sniper, e5 an Engineer
FIX = ["at_slot {b} 988", "wait 0.4"]
FX = {"rage_restore_loadout": {"slot": "988"}}
case("rage_target_copy_weapons", {"melee": "false", "class": "true", "delay": "1.0"}, lambda c: (c.ok(has(c, c.b, "tf_weapon_sniperrifle") and has(c, c.b, "tf_weapon_smg"), f"has {c.at(c.b, 'weapons', 0.4)}"), c.ok(not has(c, c.b, "tf_weapon_club"), "melee weapon not copied"), c.ok(c.at(c.b, "class", 0.4) == "2", "class of the target"), c.ok(c.at(c.b, "model", 0.4) == c.at(c.b, "model", -0.03), "same model"), c.ok(c.at(c.b, "attack", 0.4) == "0" or c.at(c.b, "blocked", 0.2) == "1", "can't attack during the delay"), c.ok(c.at(c.b, "attack", 1.5) == "1", "and can after")), wait=1.7, pre=["px_target {b} {e4}"], post=FIX, extra=FX)
case("rage_target_copy_weapons", {"melee": "true", "class": "false"}, lambda c: (c.ok(has(c, c.b, "tf_weapon_club"), "melee weapon too"), c.ok(c.at(c.b, "class", 0.4) == "3", "class stays")), wait=0.7, pre=["px_target {b} {e4}"], post=FIX, extra=FX)
for tools in ("true", "false"):
    case("rage_target_copy_weapons", {"tools": tools}, lambda c, tools=tools: c.ok(has(c, c.b, "tf_weapon_pda_engineer") == (tools == "true"), f"tools {tools}: {c.at(c.b, 'weapons', 0.4)}"), wait=0.7, pre=["px_target {b} {e5}"], post=FIX, extra=FX, nothing=tools == "false")

# ---- rage_disarm
def count(c, p, t): return len([x for x in weapons(c, p, t) if not x[0].startswith(("tf_weapon_pda", "tf_weapon_spellbook"))])
case("rage_disarm", {"slots": "0 ; 1", "duration": "1.2", "distance": "400"}, lambda c: (c.ok(count(c, c.e[0], 0.5) == 1 and has(c, c.e[0], "tf_weapon_shovel", 0.5), f"only melee left: {c.at(c.e[0], 'weapons', 0.5)}"), c.eq("weapons of who is far", count(c, c.e[3], 0.5), count(c, c.e[3], -0.03), 0), c.eq("weapons after the duration", count(c, c.e[0], 2.0), count(c, c.e[0], -0.03), 0)), wait=2.2)
case("rage_disarm", {"slots": "0 ; 1", "random": "1", "duration": "1.0", "distance": "400"}, lambda c: c.eq("weapons left", count(c, c.e[0], 0.5), 2, 0), wait=1.8)
case("rage_disarm", {"slots": "1", "duration": "0", "enemies": "false", "target": "true"}, lambda c: (c.ok(not has(c, c.e[1], "tf_weapon_shotgun", 1.5) and has(c, c.e[1], "tf_weapon_minigun", 1.5), "the target's secondary is gone for good"), c.eq("others", count(c, c.e[0], 0.5), count(c, c.e[0], -0.03), 0)), wait=1.7, pre=["px_target {b} {e1}"], post=["at_class {e1} 6"])

# ---- rage_block_weapon
SGB = "at_weapon {b} tf_weapon_shotgun_soldier"
for more, on, off, pre in WHO:
    more = {"target": "false", **more}
    case("rage_block_weapon", {"weapon": "1", "duration": "1.0", **more}, lambda c, on=on, off=off: (c.ok(all(sec(c, look(c, w), 0.6) for w in on), f"can't take out the secondary: {[c.at(look(c, w), 'active', 0.6) for w in on]}"), c.ok(all(not sec(c, look(c, w), 0.6) for w in off), f"others can: {[c.at(look(c, w), 'active', 0.6) for w in off]}"), c.ok(all(not sec(c, look(c, w), 2.0) for w in on), "again after the duration")), do=["slot", "wait 0.15", "px_secondary", "wait 1.2", "px_secondary", "wait 0.8"], pre=["px_regen", "wait 0.2", "px_melee", "wait 0.6"] + pre, post=["px_melee"])
def sec(c, p, t):
    """If this player still doesn't hold the secondary weapon"""
    held = [e.rest.split(" ") for e in c.tr.find("HOLDS", c.t, c.t + t + 0.05)]
    mine = [x for x in held if int(x[0]) == p]
    return not mine or mine[-1][1] != "1"

# ---- rage_ammo
for more, on, off, pre in WHO:
    def f(c, on=on, off=off):
        for w in on:
            p = look(c, w)
            two = [x for x in weapons(c, p, 0.3) if not x[2].endswith("/-1")]
            c.ok("metal 77" in (c.at(p, "meters", 0.3) or ""), f"metal of {w}: {(c.at(p, 'meters', 0.3) or '')[-9:]}")
        for w in off:
            c.ok("metal 77" not in (c.at(look(c, w), "meters", 0.3) or ""), f"not {w}")
    case("rage_ammo", {"metal": "77", **more}, f, wait=0.5, pre=pre)
case("rage_ammo", {"primary": "13", "secondary": "7", "boss": "false", "enemies": "true"}, lambda c: (c.eq("primary", ammo(c, c.e[0], "tf_weapon_rocketlauncher"), 13, 0), c.eq("secondary", ammo(c, c.e[0], "tf_weapon_shotgun"), 7, 0), c.ok((c.at(c.e[5], "meters", 0.3) or "")[-9:] == (c.at(c.e[5], "meters", -0.03) or "")[-9:], "metal stays when left blank")), wait=0.5)
case("rage_ammo", {"primary": "3", "metal": "50", "add": "true", "boss": "false", "enemies": "true"}, lambda c: (c.eq("primary", ammo(c, c.e[0], "tf_weapon_rocketlauncher"), 13, 0), c.ok("metal 150" in (c.at(c.e[5], "meters", 0.3) or ""), f"metal added {c.at(c.e[5], 'meters', 0.3)}")), wait=0.5, pre=["px_ammo {e0} 1 10", "px_ammo {e5} 3 100", "wait 0.1"])

# ---- rage_class
for more, on, off, pre in WHO:
    case("rage_class", {"class": "heavy", "duration": "1.0", **more}, lambda c, on=on, off=off: (c.ok(all(c.at(look(c, w), "class", 0.4) == "6" for w in on), f"class of {on}"), c.ok(all(c.at(look(c, w), "class", 0.4) == c.at(look(c, w), "class", -0.03) for w in off), f"not of {off}"), c.ok(all(c.at(look(c, w), "class", 1.7) == c.at(look(c, w), "class", -0.03) for w in on), "back after the duration"), c.ok(all(count(c, look(c, w), 1.7) == count(c, look(c, w), -0.03) for w in on), "with their weapons"), c.ok(all(abs((c.num(look(c, w), "hp", 0.4) or 0) - (c.num(look(c, w), "hp", -0.03) or 0)) < 2 for w in on), "same health")), wait=1.9, pre=pre)
def next_round(c):
    go = next((e.time for e in c.tr.find("NOTE", c.t, c.end) if e.rest.strip() == "SCOUT"), None)
    c.ok(go is not None and go < c.t + 38, f"the next round began {go - c.t if go else 0:.0f} s after the ability"), c.ok(c.at(c.b, "class", 0.4) == "6", "Heavy first")
    seen = [v for _, v in c.tr.between(c.b, "class", (go or 0) - 1, c.t + 42)]; c.ok(set(seen) == {"1"}, f"classes in the next round until 42 s: {seen}")
case("rage_class", {"class": "heavy", "duration": "40", "boss": "true"}, next_round, do=["slot", "wait 0.6", "px_god {b} 0", "px_kill {b}", "at_do {b} joinclass scout", "px_kill {a}", "nextround", "px_say SCOUT", "until 42.5"])
case("rage_class", {"class": "pyro", "duration": "0"}, lambda c: c.ok(c.at(c.b, "class", 1.6) == "7", "for good"), wait=1.8, post=["at_slot {b} 988", "wait 0.4"], extra=FX)

# ---- rage_restore_loadout
case("rage_restore_loadout", {}, lambda c: (c.ok(c.at(c.b, "class", -0.03) == "6" and c.at(c.b, "class", 0.5) == "3", "class back"), c.ok(any(x[1] == "196" for x in weapons(c, c.b, 0.5)), f"weapons back {c.at(c.b, 'weapons', 0.5)}"), c.ok("halloween_gift" not in (c.at(c.b, "model", 0.5) or ""), "model back"), c.eq("health stays", c.num(c.b, "hp", 0.5), 4321, 2)), wait=0.8, pre=["at_slot {b} 989", "wait 0.4", "at_health {b} 4321", "wait 0.1"], extra={"rage_class": {"slot": "989", "class": "heavy"}, "rage_model": {"slot": "989", "model": "models/props_halloween/halloween_gift.mdl", "duration": "0"}})

# ---- special_arms
passive("special_arms", {"model": "models/weapons/c_models/c_scout_arms.mdl"}, lambda c: c.ok(any("c_scout_arms" in e.rest for e in c.tr.find("ARMS", c.t, c.end)), f"arms {[e.rest for e in c.tr.find('ARMS', c.t, c.end)][:2]}"), do=["wait 0.4", "go", "px_arms {b}", "wait 0.3"])

# ---- rage_give_weapon
GW = {"classname": "tf_weapon_compound_bow", "attributes": "2 ; 3.0 ; 6 ; 0.5 ; 37 ; 0.0", "index": "1005", "level": "42", "quality": "5", "preserve": "true", "clip": "1", "ammo": "9"}
def gave(c, p, t=0.4): return [x for x in weapons(c, p, t) if x[1] == "1005"]
def winfo(c): return [e.rest for e in c.tr.find("WEAPON", c.t, c.end) if " index=1005 " in e.rest]
case("rage_give_weapon", {**GW, "weapon slot": "0"}, lambda c: (c.ok(gave(c, c.b), "the weapon"), c.eq("clip", clip(c, c.b, "tf_weapon_compound"), 1, 0), c.eq("ammo", ammo(c, c.b, "tf_weapon_compound"), 9, 0), c.ok(any("level=42" in w and "quality=5" in w for w in winfo(c)), f"level and quality {winfo(c)[:1]}"), c.ok(any("2:3.00" in w and "6:0.50" in w for w in winfo(c)), "attributes"), c.ok(has(c, c.b, "tf_weapon_shovel") or any(x[1] == "196" for x in weapons(c, c.b)), "other weapons stay"), c.ok("compound_bow" in (c.at(c.b, "active", 0.4) or ""), "in hand")), do=["slot", "wait 0.3", "px_weapons {b}", "wait 0.3"], post=FIX, extra=FX)
case("rage_give_weapon", {**GW, "weapon slot": "-2"}, lambda c: c.eq("weapons left", len(weapons(c, c.b)), 1, 0), wait=0.6, post=FIX, extra=FX)
case("rage_give_weapon", {**GW, "clip": "n", "ammo": "n*2", "attributes": "2 ; n"}, lambda c: (c.ok((ammo(c, c.b, "tf_weapon_compound") or 0) == 2 * (clip(c, c.b, "tf_weapon_compound") or -1) and (clip(c, c.b, "tf_weapon_compound") or 0) > 1, f"formulas with players: clip {clip(c, c.b, 'tf_weapon_compound')}, ammo {ammo(c, c.b, 'tf_weapon_compound')}")), do=["slot", "wait 0.3", "px_weapons {b}", "wait 0.3"], post=FIX, extra=FX)
case("rage_give_weapon", {**GW, "show": "false", "alpha": "120", "red": "10", "green": "20", "blue": "30", "rank": "19", "worldmodel": "models/weapons/c_models/c_bigaxe/c_bigaxe.mdl"}, lambda c: c.ok(bool(winfo(c)), f"{winfo(c)[:1]}"), do=["slot", "wait 0.3", "px_weapons {b}", "wait 0.3"], post=FIX, extra=FX)
case("rage_give_weapon", {**GW, "show": "true", "alpha": "120", "red": "10", "green": "20", "blue": "30", "rank": "19", "worldmodel": "models/weapons/c_models/c_bigaxe/c_bigaxe.mdl"}, lambda c: (c.ok(any("color=10,20,30,120" in w for w in winfo(c)), f"color {winfo(c)[:1]}"), c.ok(any("c_bigaxe" in w for w in winfo(c)), "own model"), c.ok(any("214:" in w for w in winfo(c)), "strange rank")), do=["slot", "wait 0.3", "px_weapons {b}", "wait 0.3"], post=FIX, extra=FX)
case("rage_give_weapon", {**GW, "preserve": "false", "class": "sniper", "force switch": "true"}, lambda c: c.ok("compound_bow" in (c.at(c.b, "active", 0.4) or ""), "switches to it"), wait=0.6, post=FIX, extra=FX)
case("rage_give_weapon", {**GW, "lifetime": "1.0"}, lambda c: (c.ok(gave(c, c.b, 0.4), "there"), c.ok(not gave(c, c.b, 1.6), "gone after its lifetime"), c.ok(count(c, c.b, 1.6) == count(c, c.b, -0.03), "own weapons stay")), wait=1.8, post=FIX, extra=FX)
for more, on, off, pre in WHO[1:]:
    case("rage_give_weapon", {"classname": "tf_weapon_bat", "index": "1005", "ammo": "0", **more}, lambda c, on=on, off=off: (c.ok(all(gave(c, look(c, w)) for w in on), f"given to {on}"), c.ok(not any(gave(c, look(c, w)) for w in off), f"not to {off}")), wait=0.6, pre=pre, post=["px_regen"])
