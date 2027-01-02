from cases import case, passive
M2, RL, M3 = 2048, 8192, 33554432
HB = ["px_hit {e0} {b} 20", "wait 0.3"]

# ---- special_start
passive("special_start", {"delay": "0.8", "low": "901", "high": "902"}, lambda c: (c.when(901, 0.8, 0.3), c.started(902)), do=["wait 1.4"], from_created=True)
passive("special_start", {"high": "903"}, lambda c: c.started(903), do=["wait 0.5"], from_created=True)

# ---- special_button
def presses(c, slot): return [t for t, s in c.slots() if s == slot]
def P(b=RL, s=0.08): return f"at_press {{b}} {b} {s}"
passive("special_button", {"button": "13", "cost": "20", "cooldown": "1.0", "low": "901", "high": "902", "text": "PRESS IT", "y": "0.62"}, lambda c: (c.eq("uses", len(presses(c, 901)), 2, 0), c.started(902), c.eq("rage left", c.num(c.b, "rage", 2.0), 50, 1.5), c.ok(any("0.62 PRESS IT" in t for t in c.texts(-3)), "text at its height")), do=["at_rage {b} 90", "wait 0.4", "go", P(), "wait 0.4", P(), "wait 0.9", P(), "wait 0.8"])
passive("special_button", {"button": "25", "cost": "50", "cooldown": "0", "low": "903"}, lambda c: c.not_started(903), do=["at_rage {b} 40", "wait 0.3", "go", P(M3), "wait 0.5"], nothing=True)
passive("special_button", {"button": "11", "cost": "0", "cooldown": "0.2", "charges": "2", "recharge": "1.5", "low": "904"}, lambda c: (c.eq("uses saved up", len([t for t in presses(c, 904) if t < 1.4]), 2, 0), c.ok(len([t for t in presses(c, 904) if t > 1.4]) == 1, "one more after the recharge")), do=["wait 3.4", "go", P(M2), "wait 0.35", P(M2), "wait 0.35", P(M2), "wait 1.2", P(M2), "wait 0.5"])
passive("special_button", {"button": "13", "cost": "0", "cooldown": "0", "hold": "0.6", "low": "905"}, lambda c: (c.eq("uses", len(presses(c, 905)), 1, 0), c.ok(presses(c, 905) and presses(c, 905)[0] > 1.0, "only after a long press")), do=["wait 0.3", "go", P(s=0.2), "wait 0.6", P(s=0.8), "wait 1.2"])
passive("special_button", {"button": "13", "cost": "0", "cooldown": "0.3", "repeat": "true", "low": "906"}, lambda c: c.eq("uses while held for 1.5 s", len(presses(c, 906)), 5, 1), do=["wait 0.3", "go", P(s=1.5), "wait 1.8"])
passive("special_button", {"button": "13", "cost": "0", "cooldown": "0", "hold": "0.3", "look": "45", "low": "907"}, lambda c: (c.eq("uses", len(presses(c, 907)), 1, 0), c.ok(presses(c, 907) and presses(c, 907)[0] > 0.8, "only when looking up")), do=["wait 0.3", "go", P(s=0.4) + " 0", "wait 0.8", P(s=0.4) + " -60", "wait 0.9"])
passive("special_button", {"button": "13", "cost": "0", "cooldown": "0", "ground": "false", "low": "908"}, lambda c: (c.eq("uses", len(presses(c, 908)), 1, 0), c.ok(presses(c, 908) and presses(c, 908)[0] > 0.4, "only in midair")), do=["wait 0.3", "go", P(), "wait 0.5", "at_float {b} 200 0.5", "wait 0.1", P(), "wait 0.6"])
passive("special_button", {"button": "13", "cost": "0", "cooldown": "0", "air": "false", "low": "909"}, lambda c: (c.eq("uses", len(presses(c, 909)), 1, 0), c.ok(presses(c, 909) and presses(c, 909)[0] < 0.4, "only on the ground")), do=["wait 0.3", "go", P(), "wait 0.5", "at_float {b} 200 0.5", "wait 0.1", P(), "wait 0.6"])
passive("special_button", {"button": "13", "cost": "0", "cooldown": "0", "water": "true", "ground": "false", "air": "false", "low": "910"}, lambda c: (c.eq("uses", len(presses(c, 910)), 1, 0)), do=["wait 0.3", "go", P(), "wait 0.4", "px_water {b} 2 1.0", "wait 0.2", P(), "wait 0.9"])
passive("special_button", {"button": "13", "cost": "0", "cooldown": "0", "limited": "true", "low": "911", "text": "LIMITED"}, lambda c: (c.eq("uses", len(presses(c, 911)), 3, 0), c.ok(presses(c, 911) and presses(c, 911)[0] > 0.3, "nothing before it got uses")), do=["wait 0.3", "go", P(), "wait 0.4", "at_slot {b} 990"] + [P(), "wait 0.25"] * 2 + ["at_slot {b} 991"] + [P(), "wait 0.25"] * 3 + ["wait 0.2"], extra={"rage_button_uses_a": {"slot": "990", "ability": "special_button", "uses": "2", "add": "false"}, "rage_button_uses_b": {"slot": "991", "ability": "special_button", "uses": "1", "add": "true"}})

# ---- special_hit
passive("special_hit", {"low": "901", "high": "902", "melee": "true", "cooldown": "0.5"}, lambda c: (c.eq("hits that count", len(presses(c, 901)), 2, 0), c.started(902), c.ok(c.at(c.b, "target", 0.3) == str(c.e[0]), "the enemy becomes the target")), do=["go"] + HB + HB + ["wait 0.2"] + HB)
passive("special_hit", {"low": "903", "melee": "true"}, lambda c: c.not_started(903), do=["at_weapon {b} tf_weapon_shotgun_soldier", "wait 0.7", "go", "px_hit {e0} {b} 20 2", "wait 0.4"], nothing=True)
passive("special_hit", {"low": "904", "melee": "false", "ranged": "true"}, lambda c: c.eq("hits that count", len(presses(c, 904)), 1, 0), do=["go"] + HB + ["at_weapon {b} tf_weapon_shotgun_soldier", "wait 0.7", "px_hit {e0} {b} 20 2", "wait 0.4"])
passive("special_hit", {"low": "905", "melee": "false"}, lambda c: c.eq("hits that count", len(presses(c, 905)), 2, 0), do=["go"] + HB + ["at_weapon {b} tf_weapon_shotgun_soldier", "wait 0.7", "px_hit {e0} {b} 20 2", "wait 0.4"])
passive("special_hit", {"low": "906", "chance": "0.4"}, lambda c: c.between("of 25 hits", len(presses(c, 906)), 3, 18), do=["go"] + ["px_hit {e0} {b} 1", "wait 0.05"] * 25 + ["wait 0.2"])
passive("special_hit", {"low": "907", "condition": "28"}, lambda c: (c.eq("hits that count", len(presses(c, 907)), 1, 0)), do=["go"] + HB + ["at_cond {b} 28 5"] + HB)
passive("special_hit", {"low": "908", "target condition": "30"}, lambda c: c.eq("hits that count", len(presses(c, 908)), 1, 0), do=["go"] + HB + ["at_cond {e0} 30 5"] + HB)
passive("special_hit", {"low": "909", "target without": "30"}, lambda c: c.eq("hits that count", len(presses(c, 909)), 1, 0), do=["go"] + HB + ["at_cond {e0} 30 5"] + HB)
passive("special_hit", {"low": "910", "weapons": "6 ; 196"}, lambda c: c.started(910), do=["go"] + HB)
passive("special_hit", {"low": "911", "weapons": "1105"}, lambda c: c.not_started(911), do=["go"] + HB, nothing=True)
passive("special_hit", {"low": "912", "every": "3"}, lambda c: c.eq("of 7 hits", len(presses(c, 912)), 2, 0), do=["go"] + ["px_hit {e0} {b} 1", "wait 0.1"] * 7 + ["wait 0.2"])
passive("special_hit", {"low": "901", "every": "2", "within": "0.5"}, lambda c: (c.eq("times", len(presses(c, 901)), 1, 0), c.ok(presses(c, 901) and presses(c, 901)[0] > 1.0, "a slow second hit starts over")), do=["go", "px_hit {e0} {b} 1", "wait 1", "px_hit {e0} {b} 1", "wait 0.2", "px_hit {e0} {b} 1", "wait 0.3"])

# ---- special_swing
passive("special_swing", {"weapon slot": "2", "cost": "10", "cooldown": "1.5", "low": "902", "high": "903"}, lambda c: (c.eq("times", len(presses(c, 902)), 2, 1), c.started(903), c.between("rage left", c.num(c.b, "rage", 2.6), 40, 75)), do=["at_rage {b} 90", "wait 0.4", "go", "at_press {b} 1 2.2", "wait 2.8"])
passive("special_swing", {"weapon slot": "2", "cost": "50", "low": "904"}, lambda c: c.not_started(904), do=["at_rage {b} 20", "wait 0.4", "go", "at_press {b} 1 1", "wait 1.2"], nothing=True)
passive("special_swing", {"weapon slot": "0", "low": "905"}, lambda c: c.not_started(905), do=["wait 0.4", "go", "at_press {b} 1 1", "wait 1.2"], nothing=True)
passive("special_swing", {"weapon slot": "-1", "low": "906"}, lambda c: c.started(906), do=["wait 0.4", "go", "at_press {b} 1 1", "wait 1.2"])

# ---- special_jar
JAR = dict(extra_boss={"tf_weapon_jar": {"index": "58", "clip": "1", "ammo": "1"}}, cls="sniper")
passive("special_jar", {"low": "901", "high": "902", "ally_low": "903", "ally_high": "904", "radius": "250", "usual": "false", "model": "models/props_halloween/halloween_gift.mdl"}, lambda c: (c.started(901, 902), c.started(903, 904), c.ok(all((c.cond(e, 24, 0, 9) or (0, 0))[1] < 0.1 for e in c.e[:2]), "no Jarate"), c.ok(any("halloween_gift" in i["model"] for i in c.info()), "own model")), do=["at_weapon {b} tf_weapon_jar", "wait 1", "px_place {a} {b} 480 60 0", "go", "at_press {b} 1 0.3 20"] + ["wait 0.05", "px_info"] * 6 + ["wait 1.6"], stage="480 540 1100", **JAR)
passive("special_jar", {"low": "905", "radius": "250", "usual": "true"}, lambda c: (c.started(905), c.ok(any(c.cond(e, 24, 0, 9) for e in c.e[:2]), "Jarate too")), do=["at_weapon {b} tf_weapon_jar", "wait 1", "go", "at_press {b} 1 0.3 20", "wait 2"], stage="200 260 900", **JAR)

# ---- special_airblast / special_stabbed / special_kill_streak
passive("special_airblast", {"low": "906", "high": "907"}, lambda c: (c.started(906, 907), c.ok(c.at(c.b, "target", 0.9) == str(c.e[0]), "the enemy is the target")), do=["at_weapon {b} tf_weapon_flamethrower", "wait 1", "go", "at_press {b} 2048 0.4 0", "wait 1"], stage="110 600", extra_boss={"tf_weapon_flamethrower": {"index": "21", "clip": "200", "ammo": "200"}}, cls="pyro")
passive("special_stabbed", {"low": "908", "high": "909"}, lambda c: (c.started(908, 909), c.ok(c.at(c.b, "target", 0.6) == str(c.e[8]), "the Spy is the target")), do=["at_weapon {e8} tf_weapon_knife", "wait 0.8", "at_behind {e8} {b} 50", "at_look {e8} {b}", "wait 0.5", "go", "at_press {e8} 1 0.3", "wait 1", "at_look {e8} 0"])
passive("special_kill_streak", {"kills": "2", "time": "1.0", "low": "910", "high": "911"}, lambda c: (c.eq("times", len(presses(c, 910)), 1, 0), c.started(911), c.ok(presses(c, 910) and presses(c, 910)[0] > 1.5, "not when the kills are far apart")), do=["go", "px_hit {e0} {b} 999", "wait 1.5", "px_hit {e1} {b} 999", "wait 0.3", "px_hit {e2} {b} 999", "wait 0.4"], weak=True)

# ---- special_round_end
passive("special_round_end", {"win_low": "901", "win_high": "902", "lose_low": "903", "lose_high": "904"}, lambda c: (c.started(901, 902), c.not_started(903, 904)), do=["go", "px_killall {b}", "wait 1"], ends_round=True)
passive("special_round_end", {"win_low": "901", "lose_low": "903", "lose_high": "904"}, lambda c: (c.started(903, 904), c.not_started(901)), do=["px_kill {a}", "wait 0.2", "go", "px_kill {b}", "wait 1"], ends_round=True)

# ---- special_countdown
passive("special_countdown", {"time": "3", "text": "CLOCK %s", "low": "905", "high": "906", "y": "0.25"}, lambda c: (c.when(905, 3.0, 1.1), c.started(906)), do=["wait 4.4"], from_created=True)
passive("special_countdown", {"time": "1", "win": "boss"}, lambda c: c.ok(any(e.rest.split()[0] == c.at(c.b, "team") for e in c.tr.find("WIN", 0, 1e9)), "the boss wins"), do=["wait 2.4"], from_created=True, ends_round=True)
passive("special_countdown", {"time": "1", "win": "enemies"}, lambda c: c.ok(any(e.rest.split()[0] not in (c.at(c.b, "team"), "0") for e in c.tr.find("WIN", 0, 1e9)), "the enemies win"), do=["wait 2.4"], from_created=True, ends_round=True)
passive("special_countdown", {"time": "1", "win": "draw"}, lambda c: c.ok(any(e.rest.split()[0] == "0" for e in c.tr.find("WIN", 0, 1e9)), "a draw"), do=["wait 2.4"], from_created=True, ends_round=True)

# ---- special_players_left
KILL = lambda n: [x for i in range(n) for x in (f"px_hit {{e{i}}} {{b}} 999", "wait 0.25")]
passive("special_players_left", {"players": "8", "repeat": "false", "low": "907", "high": "908"}, lambda c: (c.eq("times", len(presses(c, 907)), 1, 0), c.started(908)), do=["go"] + KILL(5) + ["wait 0.3"], weak=True)
passive("special_players_left", {"players": "8", "repeat": "true", "low": "909"}, lambda c: c.eq("times", len(presses(c, 909)), 4, 1), do=["go"] + KILL(5) + ["wait 0.3"], weak=True)

# ---- special_hazard
passive("special_hazard", {"damage": "50", "cooldown": "1.0", "low": "910", "high": "911"}, lambda c: (c.eq("times", len(presses(c, 910)), 2, 0), c.started(911)), do=["go", "px_world {b} 30", "wait 0.2", "px_world {b} 80", "wait 0.2", "px_world {b} 80", "wait 1", "px_world {b} 80", "wait 0.4"])
passive("special_hazard", {"damage": "50", "block": "true", "low": "912"}, lambda c: (c.started(912), c.ok(not [d for d in c.tr.damage(c.t, c.end, victim=c.b) if d["damage"] > 0], "no damage")), do=["go", "px_world {b} 200", "wait 0.4"])

# ---- special_sense
passive("special_sense", {"uber": "800", "cooldown": "1.0", "low": "901", "high": "902"}, lambda c: (c.started(901, 902), c.eq("times during the cooldown", len(presses(c, 901)), 1, 0), c.ok(c.at(c.b, "target", 0.5) == str(c.e[0]), "that enemy is the target")), do=["wait 0.3", "go", "at_cond {e0} 5 0.3", "wait 0.6", "at_cond {e0} 5 0.2", "wait 0.6"])
passive("special_sense", {"uber": "100", "decloak": "0", "low": "903"}, lambda c: c.not_started(903), do=["wait 0.3", "go", "at_cond {e2} 5 0.3", "wait 0.6", "at_cond {e8} 4 0.6", "wait 1"], nothing=True)
passive("special_sense", {"decloak": "1500", "low": "904"}, lambda c: c.started(904), do=["wait 0.3", "go", "at_cond {e8} 4 1", "wait 1.8"])
passive("special_sense", {"banner": "1500", "low": "905"}, lambda c: c.started(905), do=["wait 0.3", "go", "at_cond {e6} 17 1", "wait 0.8"])
passive("special_sense", {"sentry": "2500", "low": "906"}, lambda c: c.started(906), do=["wait 0.3", "go", "px_event player_builtobject {e5} 0 2", "wait 0.6"])
passive("special_sense", {"aim": "3000", "low": "907"}, lambda c: c.started(907), do=["px_place {e4} {b} 600 -450 0", "at_weapon {e4} tf_weapon_sniperrifle", "at_look {e4} {b}", "wait 1", "go", f"at_press {{e4}} {M2} 0.2", "wait 1.6", "at_look {e4} 0"])

# ---- rage_next_hit
case("rage_next_hit", {"hits": "2", "duration": "5", "low": "901", "high": "902"}, lambda c: (c.eq("of 4 hits", len(presses(c, 901)), 2, 0), c.started(902), c.ok(c.at(c.b, "target", 0.6) == str(c.e[0]), "who is hit is the target")), do=["slot", "wait 0.1"] + HB * 4)
case("rage_next_hit", {"hits": "1", "duration": "0.5", "low": "903"}, lambda c: c.not_started(903), do=["slot", "wait 0.9"] + HB, nothing=True)
case("rage_next_hit", {"hits": "1", "add": "true", "low": "904"}, lambda c: c.eq("hits after two uses", len(presses(c, 904)), 2, 0), do=["slot", "wait 0.1", "slot", "wait 0.1"] + HB * 3)
case("rage_next_hit", {"hits": "1", "add": "false", "low": "905"}, lambda c: c.eq("hits after two uses", len(presses(c, 905)), 1, 0), do=["slot", "wait 0.1", "slot", "wait 0.1"] + HB * 3)
SG2 = ["at_weapon {b} tf_weapon_shotgun_soldier", "wait 0.7"]
case("rage_next_hit", {"hits": "1", "melee": "true", "low": "906"}, lambda c: c.not_started(906), do=["slot", "wait 0.1", "px_hit {e0} {b} 20 2", "wait 0.4"], pre=SG2, post=["px_melee"], nothing=True)
case("rage_next_hit", {"hits": "1", "melee": "false", "low": "907"}, lambda c: c.started(907), do=["slot", "wait 0.1", "px_hit {e0} {b} 20 2", "wait 0.4"], pre=SG2, post=["px_melee"])

# ---- targets
N = "soldier heavy pyro medic sniper engineer demoman scout spy".split()
for i, k in enumerate(N):
    case("rage_target_class", {k2: str(901 + j) for j, k2 in enumerate(N)}, lambda c, i=i, k=k: (c.ok([s for _, s in c.slots()] == [901 + i], f"{k} starts slot {901 + i} ({[s for _, s in c.slots()]})")), wait=0.3, pre=[f"px_target {{b}} {{e{i}}}"])
case("rage_target_class", {"soldier": "", "closest": "true", "heavy": "902"}, lambda c: (c.ok(not c.slots(), "nothing for a class that is left blank"), c.ok(c.at(c.b, "target", 0.2) == str(c.e[0]), "the closest enemy is the target")), wait=0.4)
case("rage_target_class", {"soldier": "903", "cooldown": "1.0"}, lambda c: c.eq("uses", len(presses(c, 903)), 2, 0), do=["slot", "wait 0.3", "slot", "wait 0.9", "slot", "wait 0.3"], pre=["px_target {b} {e0}"])
case("rage_target_aim", {"distance": "1000", "low": "904", "high": "905", "miss_low": "906", "miss_high": "907"}, lambda c: (c.started(904, 905), c.not_started(906), c.ok(c.at(c.b, "target", 0.2) == str(c.e[0]), "who is under the crosshair")), wait=0.4)
case("rage_target_aim", {"distance": "1000", "low": "904", "miss_low": "906", "miss_high": "907"}, lambda c: (c.started(906, 907), c.not_started(904)), wait=0.4, pre=["px_face {b} 0 90"])
case("rage_target_aim", {"distance": "300", "low": "904", "miss_low": "906"}, lambda c: (c.started(906), c.not_started(904)), wait=0.4, stage="600 900")
case("rage_target_aim", {"width": "110", "low": "904"}, lambda c: c.started(904), wait=0.4, stage="600 900", pre=["px_face {b} 0 5"])
case("rage_target_aim", {"width": "10", "low": "904", "miss_low": "906"}, lambda c: c.started(906), wait=0.4, stage="600 900", pre=["px_face {b} 0 7"])
ALLY = ["px_place {a} {b} 200 0 0", "px_place {e0} {b} 900 300 0", "wait 0.1"]
case("rage_target_aim", {"friendly": "true", "low": "904"}, lambda c: (c.started(904), c.ok(c.at(c.b, "target", 0.2) == str(c.a), "a teammate")), wait=0.4, pre=ALLY, stage="800 900")
case("rage_target_aim", {"friendly": "false", "low": "904", "miss_low": "906", "distance": "400"}, lambda c: c.started(906), wait=0.4, pre=ALLY, stage="800 900")
case("rage_target_near", {"distance": "800", "low": "908", "high": "909"}, lambda c: (c.started(908, 909), c.ok(c.at(c.b, "target", 0.2) == str(c.e[0]), "the nearest enemy")), wait=0.4)
case("rage_target_near", {"distance": "100", "low": "908", "miss_low": "910", "miss_high": "911"}, lambda c: (c.started(910, 911), c.not_started(908)), wait=0.4)
case("rage_target_near", {"distance": "300"}, lambda c: (c.ok(c.at(c.b, "target", 0.2) == str(c.e[0]), "the near enemy is the target"), c.ok(c.at(c.b, "target", 0.9) in ("0", "-1", None, "-"), f"target when nobody is near: {c.at(c.b, 'target', 0.9)}"), c.ok(not c.hits(), f"a slot that hurts the target then hits nobody {c.dmg(c.e[0])}")),
     do=["slot", "wait 0.3", "px_place {e0} {b} 900 300 0", "wait 0.2", "slot", "wait 0.2", "slot2", "wait 0.5"], second=("rage_damage", {"target": "77", "enemies": "0"}), stage="150 900 1000 1100 1200")
case("rage_target_near", {"distance": "3000", "count": "3", "low": "908"}, lambda c: c.eq("enemies", len(presses(c, 908)), 3, 0), wait=0.4)
case("rage_target_near", {"distance": "3000", "random": "true", "low": "908"}, lambda c: c.ok(len({c.at(c.b, "target", 0.15 + 0.2 * i) for i in range(12)}) > 2, f"random: {len({c.at(c.b, 'target', 0.15 + 0.2 * i) for i in range(12)})} different ones in 12 uses"), do=["slot", "wait 0.2"] * 12)

# ---- rage_check
def check(hit): return lambda c: (c.started(901, 902), c.not_started(903, 904)) if hit else (c.started(903, 904), c.not_started(901, 902))
CK = {"low": "901", "high": "902", "else low": "903", "else high": "904"}
for key, value, yes, no in (("condition", "28", ["at_cond {b} 28 3"], []), ("without", "28", [], ["at_cond {b} 28 3"]), ("target condition", "30", ["px_target {b} {e0}", "at_cond {e0} 30 3"], ["px_target {b} {e0}"]), ("ground", "true", [], ["at_float {b} 200 1"])):
    case("rage_check", {**CK, key: value}, check(True), wait=0.4, pre=yes + ["wait 0.15"])
    case("rage_check", {**CK, key: value}, check(False), wait=0.4, pre=no + ["wait 0.15"])
case("rage_check", {**CK, "lives": "2"}, check(True), wait=0.4, pre=["px_lives {b} 2", "wait 0.1"], boss_kind="lives")
case("rage_check", {**CK, "lives": "2"}, check(False), wait=0.4, pre=["px_lives {b} 3", "wait 0.1"], boss_kind="lives")

# ---- rage_sequence / rage_delay
case("rage_sequence", {"slots": "901 ; 902 ; 903", "repeat": "true"}, lambda c: c.ok([s for _, s in c.slots()] == [901, 902, 903, 901], f"order {[s for _, s in c.slots()]}"), do=["slot", "wait 0.2"] * 4)
case("rage_sequence", {"slots": "904 ; 905", "repeat": "false"}, lambda c: c.ok([s for _, s in c.slots()] == [904, 905, 905, 905], f"order {[s for _, s in c.slots()]}"), do=["slot", "wait 0.2"] * 4)
case("rage_delay", {"delay": "1.0", "low": "901", "high": "902", "text": "WAIT %d or %t"}, lambda c: (c.when(901, 1.0, 0.15), c.started(902), c.ok(any("WAIT 1 or 0:01" in t for t in c.texts()), f"text {[t for t in c.texts() if 'WAIT' in t][:1]}")), wait=1.5)
case("rage_delay", {"delay": "0.8", "restart": "true", "low": "903"}, lambda c: (c.eq("times", len(presses(c, 903)), 1, 0), c.when(903, 1.2, 0.2)), do=["slot", "wait 0.4", "slot", "wait 1.4"])
case("rage_delay", {"delay": "0.8", "restart": "false", "low": "904"}, lambda c: c.eq("times", len(presses(c, 904)), 2, 0), do=["slot", "wait 0.4", "slot", "wait 1.4"])
case("rage_delay", {"delay": "0.4", "add": "0.6", "low": "905"}, lambda c: (c.eq("first wait", presses(c, 905)[0] if presses(c, 905) else None, 0.4, 0.15), c.eq("second wait", presses(c, 905)[1] - 1.0 if len(presses(c, 905)) > 1 else None, 1.0, 0.2)), do=["slot", "wait 1", "slot", "wait 1.5"])
case("rage_delay", {"delay": "1.0", "text": "SEEN BY ALL", "everyone": "true"}, lambda c: c.ok(any("SEEN BY ALL" in t and str(c.e[0]) in t.split(" ")[1].split(",") for t in c.texts()), "enemies see the text"), wait=1.3)

# ---- rage_choice / rage_hold_button
passive("rage_choice", {"slot": "980", "button": "13", "names": "One ; Two ; Three", "low": "901", "costs": "0 ; 25 ; 90", "text": "PICK %s", "y": "0.68"}, lambda c: (c.ok([s for _, s in c.slots()] == [901, 902], f"slots {[s for _, s in c.slots()]}"), c.eq("rage left", c.num(c.b, "rage", 2.0), 55, 1.5), c.ok(any("PICK Two" in t for t in c.texts()), "text")), do=["at_rage {b} 80", "wait 0.3", "go", "at_slot {b} 980", "wait 0.4", P(), "wait 0.4", "at_slot {b} 980", "wait 0.4", P(), "wait 0.4", "at_slot {b} 980", "wait 0.6"])
def hold(t, slot): return lambda c: c.ok([s for _, s in c.slots()] == [slot], f"held {t} s: slot {[s for _, s in c.slots()]}")
for t, slot in ((0.2, 901), (0.9, 902), (1.6, 903)):
    case("rage_hold_button", {"button": "13", "low": "901", "half": "0.6", "half low": "902", "full": "1.3", "full low": "903"}, hold(t, slot), do=[P(s=t), "wait 0.05", "slot", f"wait {t + 0.5}"])
case("rage_hold_button", {"button": "13", "low": "904", "half": "0.3", "half low": "905", "maximum": "0.7"}, lambda c: c.when(905, 0.7, 0.2), do=[P(s=2), "wait 0.05", "slot", "wait 2.2"])
case("rage_hold_button", {"button": "25", "low": "906", "sound delay": "0.3", "loop delay": "0.8", "loop interval": "0.4"}, lambda c: c.ok(sum("explode3" in s for s in c.sounds()) >= 1 and sum("explode5" in s for s in c.sounds()) >= 2, "both sounds"), do=[P(M3, 1.9), "wait 0.05", "slot", "wait 2.2"], boss_kind="sounds")

# ---- special_power / rage_power
passive("special_power", {"half": "0.3", "full": "0.6", "levels": "0.0 ; 0.5 ; 1.0", "low": "901", "text": "POWER %d%", "y": "0.02"}, lambda c: (c.started(901, 902, 903), c.ok(any("POWER 100" in t for t in c.texts()), "text"), c.ok([s for _, s in c.slots()] == [901, 902, 903], f"order {[s for _, s in c.slots()]}")), do=["wait 0.4"] + KILL(7) + ["wait 0.5"], weak=True, from_created=True)
passive("special_power", {"half": "0.3", "full": "0.6", "low": "901"}, lambda c: (c.started(923), c.ok([s for t, s in c.slots() if s in (921, 922, 923)][-1:] == [921], "no power left after it was used up")), do=["go", "wait 0.2"] + KILL(7) + ["at_slot {b} 981", "wait 0.4", "at_slot {b} 981", "wait 0.4"], weak=True, extra={"rage_power": {"slot": "981", "levels": "0.0 ; 0.5 ; 1.0", "low": "921", "use": "1.0"}})

# ---- rage_dice / special_rerolls
case("rage_dice", {"low": "901", "high": "904", "names": "A ; B ; C ; D"}, lambda c: (c.eq("slots started", len(c.slots()), 14, 0), c.ok(len({s for _, s in c.slots()}) >= 3 and all(901 <= s <= 904 for _, s in c.slots()), f"different ones {sorted({s for _, s in c.slots()})}")), do=["slot", "wait 0.15"] * 14)
case("rage_dice", {"low": "905", "high": "906", "enemies": "true"}, lambda c: c.eq("a roll for every enemy", len(c.slots()), len(c.e) + 1, 1.1), wait=0.4)
case("rage_dice", {"low": "907", "high": "908", "allies": "true"}, lambda c: c.ok(1 <= len(c.slots()) <= 2, f"rolls for allies: {len(c.slots())}"), wait=0.4)
passive("special_rerolls", {"start": "1", "maximum": "2", "damage": "300", "button": "13", "time": "1.0", "cooldown": "0.2", "text": "{result} ROLL {left}", "sound": "weapons/explode3.wav"}, lambda c: (c.ok(any("ROLL 1" in t for t in c.texts()), "text with the rerolls left"), c.ok(any("explode3" in s for s in c.sounds()), "sound of rolling again"), c.eq("the last roll counts after s", c.slots()[0][0] if c.slots() else None, 0.5, 0.2)), do=["wait 0.3", "go", "at_slot {b} 982", "wait 0.4", P(), "wait 1.8"], extra={"rage_dice": {"slot": "982", "low": "901", "high": "904", "names": "Aaa ; Bbb ; Ccc ; Ddd"}})
passive("special_rerolls", {"start": "0", "maximum": "1", "damage": "300", "time": "1.0", "text": "ROLL {left}"}, lambda c: c.ok(any("ROLL 1" in t for t in c.texts()), "damage gives another one"), do=["wait 0.3", "go", "px_hit {e0} {b} 400", "wait 0.2", "at_slot {b} 982", "wait 1.5"], extra={"rage_dice": {"slot": "982", "low": "901", "high": "904", "names": "Aaa ; Bbb ; Ccc ; Ddd"}})

# ---- rage_gaze
AWAY = [f"px_face {{e{i}}} 0 180" for i in range(1, 9)]
case("rage_gaze", {"duration": "1.5", "angle": "30", "cooldown": "1.6", "distance": "1500", "low": "901", "high": "902"}, lambda c: (c.eq("enemies who look", len(presses(c, 901)), 1, 0), c.started(902), c.ok(c.at(c.b, "target", 0.6) == str(c.e[0]), "that enemy is the target")), wait=1.8, pre=AWAY)
case("rage_gaze", {"duration": "1.7", "angle": "30", "cooldown": "0.5", "distance": "1500", "low": "903"}, lambda c: c.eq("times", len(presses(c, 903)), 3, 1), wait=2.4, pre=AWAY)
case("rage_gaze", {"duration": "1", "angle": "30", "distance": "100", "low": "904"}, lambda c: c.not_started(904), wait=1.2, nothing=True)
case("rage_gaze", {"duration": "1", "angle": "8", "reverse": "true", "cooldown": "9", "low": "905"}, lambda c: (c.eq("enemies the boss looks at", len(presses(c, 905)), 1, 0)), wait=1.2)

# ---- rage_mark
def marks(c):
    t = [x for x in c.texts() if "MARK" in x]
    c.ok(any("MARK ONE" in x for x in t) and any("MARK TWO" in x for x in t), "texts of both marks"), c.ok({"ghost_smoke", "superrare_burning1"} <= {r["effect"] for r in c.new()}, "a particle effect for each mark")
    d = [c.dmg(e, 0, 1)[0] for e in c.e if c.dmg(e, 0, 1)]
    c.ok(any(abs(x - 100) < 6 for x in d) and any(abs(x - 200) < 12 for x in d), f"damage by mark {sorted(set(round(x) for x in d))}")
case("rage_mark", {"duration": "3", "marks": "2", "particles": "ghost_smoke ; superrare_burning1", "texts": "MARK ONE ; MARK TWO", "damage": "1.0 ; 2.0"}, marks, do=["slot", "wait 0.3"] + [f"px_hit {{e{i}}} {{b}} 100" for i in range(9)] + ["wait 3"])
case("rage_mark", {"duration": "2", "marks": "1", "blasts": "90", "blast radius": "300", "low": "906", "alive": "908"}, lambda c: (c.started(906), c.started(908), c.ok(any(abs(d - 90) < 95 for d in c.dmg(c.e[1])), f"an explosion hurts others {c.dmg(c.e[1])[:2]}")), do=["slot", "wait 1.2", "px_hit {e0} {b} 9999", "wait 1.2"], stage="150 200 700")

# ---- rage_change_setting
case("rage_change_setting", {"ability": "rage_delay_target", "setting": "low", "value": "912"}, lambda c: c.started(912), do=["slot", "wait 0.1", "at_slot {b} 983", "wait 0.5"], extra={"rage_delay_target": {"slot": "983", "delay": "0.1", "low": "901", "plugin_name": "ff2r_trigger_abilities"}})

# ---- rage_command
case("rage_command", {"command": "px_say CMD {player}", "end": "px_say END {player}", "enemies": "true", "duration": "0.8", "distance": "400"}, lambda c: (c.eq("commands", len(notes(c, "CMD")), 3, 1), c.eq("end after s", notes(c, "END")[0] if notes(c, "END") else None, 0.8, 0.2)), wait=1.3)
case("rage_command", {"command": "px_say CMD {player}", "enemies": "false"}, lambda c: c.eq("runs once with nobody chosen", len(notes(c, "CMD")), 1, 0), wait=0.4)
case("rage_command", {"command": "px_say CMD {player}", "boss": "true", "allies": "true", "target": "true", "enemies": "false"}, lambda c: c.eq("boss, ally and target", len(notes(c, "CMD")), 3, 0), wait=0.4, pre=["px_target {b} {e1}"])
case("rage_command", {"command": "kill", "as player": "true", "enemies": "false", "target": "true"}, lambda c: c.ok(c.dead(c.e[7]), "the player runs it"), wait=0.6, pre=["px_target {b} {e7}"])
def notes(c, w): return [e.time - c.t for e in c.tr.find("NOTE", c.t - 0.05, c.end) if e.rest.startswith(w)]

# ---- special_timer
passive("special_timer", {"interval": "0.5", "low": "901", "high": "902"}, lambda c: (c.eq("times in 2.6 s", len(presses(c, 901)), 5, 1), c.started(902)), do=["wait 0.3", "go", "wait 2.6"])
passive("special_timer", {"interval": "0.2", "max interval": "0.8", "low": "903"}, lambda c: c.ok(len(presses(c, 903)) > 3 and max(b - a for a, b in zip(presses(c, 903), presses(c, 903)[1:])) - min(b - a for a, b in zip(presses(c, 903), presses(c, 903)[1:])) > 0.1, "random times"), do=["wait 0.3", "go", "wait 4"])

# ---- special_water
passive("special_water", {"interval": "0.4", "depth": "1", "damage": "20", "low": "904", "high": "905"}, lambda c: (c.eq("times in 1.4 s", len(presses(c, 904)), 3, 1.1), c.started(905), c.eq_hit_boss(20)), do=["wait 0.2", "go", "px_water {b} 1 1.4", "wait 1.7"])
passive("special_water", {"interval": "0.4", "depth": "3", "low": "906"}, lambda c: c.not_started(906), do=["wait 0.2", "go", "px_water {b} 1 1", "wait 1.2"], nothing=True)
