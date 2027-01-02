from cases import case, passive
M2, RL, M3 = 2048, 8192, 33554432
R = "tf_projectile_rocket"

# ---- rage_condition
case("rage_condition", {"boss": "33 ; 1.0", "enemies": "30 ; 1.5", "allies": "16 ; 1.2", "distance": "400"}, lambda c: (c.eq_cond(c.b, 33, 1.0, 0.15), c.eq_cond(c.e[0], 30, 1.5, 0.15), c.eq_cond(c.a, 16, 1.2, 0.15), c.no_cond(c.e[3], 30, "beyond the distance")), wait=2.2)
case("rage_condition", {"target": "30 ; 1.0"}, lambda c: (c.eq_cond(c.e[2], 30, 1.0, 0.15), c.no_cond(c.e[0], 30, "on others")), wait=1.5, pre=["px_target {b} {e2}"])
case("rage_condition", {"enemies": "30 ; 1.0", "distance": "3000", "chance": "50"}, lambda c: c.between("enemies with the condition over 4 uses", sum(c.cond(e, 30, i * 1.3, 0.3) is not None for e in c.e for i in range(4)) / (4 * len(c.e)), 0.2, 0.8), do=["slot", "wait 1.3"] * 4)
case("rage_condition", {"boss": "28 ; 1.0", "remove": "true"}, lambda c: c.ok("28" in (c.at(c.b, "cond", -0.03) or "").split(",") and "28" not in (c.at(c.b, "cond", 0.3) or "").split(","), "condition taken away"), wait=0.6, pre=["at_cond {b} 28 20", "wait 0.1"])
case("rage_condition", {"boss": "28 ; 0"}, lambda c: c.ok("28" not in (c.at(c.b, "cond", 0.3) or "").split(","), "a duration of 0 removes it"), wait=0.6, pre=["at_cond {b} 28 20", "wait 0.1"], nothing=True)
case("rage_condition", {"enemies": "22 ; 3.0 ; 25 ; 3.0", "distance": "200"}, lambda c: (c.ok(c.cond(c.e[0], 22) is not None and c.cond(c.e[0], 25) is not None, "burns and bleeds"), c.ok(bool(c.hits(c.e[0])), "with the boss as attacker")), wait=2)

# ---- special_condition
passive("special_condition", {"start": "28 ; 1.5", "always": "57"}, lambda c: (c.ok("57" in (c.at(c.b, "cond", 0.3) or "").split(","), "condition all the time"), c.ok("28" in (c.at(c.b, "cond", 0.3) or "").split(",") and "28" not in (c.at(c.b, "cond", 2.5) or "").split(","), "condition at the start")), do=["wait 2.9"], from_created=True)
passive("special_condition", {"always": "28", "button": "13", "hold": "true", "minimum": "50", "cost": "10", "drain": "20", "low": "901", "high": "902", "end_low": "903", "end_high": "904"}, lambda c: (c.eq("on while held s", (c.cond(c.b, 28, 0) or (0, None))[1], 1.0, 0.25), c.eq("rage left", c.num(c.b, "rage", 1.4), 60, 5), c.started(901, 902), c.started(903, 904)), do=["at_rage {b} 90", "wait 0.2", "go", f"at_press {{b}} {RL} 1.0", "wait 1.6"])
passive("special_condition", {"always": "28", "button": "13", "minimum": "50"}, lambda c: c.no_cond(c.b, 28, "with too little rage"), do=["at_rage {b} 40", "wait 0.2", "go", f"at_press {{b}} {RL} 0.6", "wait 0.8"], nothing=True)
passive("special_condition", {"always": "28", "button": "25", "hold": "false", "minimum": "0", "cost": "0", "drain": "0", "cooldown": "2.0", "low": "905", "end_low": "906"}, lambda c: (c.eq("on until pressed again s", (c.cond(c.b, 28, 0) or (0, None))[1], 0.8, 0.25), c.eq("times turned on during the cooldown", [s for _, s in c.slots()].count(905), 1, 0)), do=["at_rage {b} 50", "wait 0.2", "go", f"at_press {{b}} {M3} 0.1", "wait 0.8", f"at_press {{b}} {M3} 0.1", "wait 0.4", f"at_press {{b}} {M3} 0.1", "wait 0.6"])

# ---- special_immune
passive("special_immune", {"conditions": "24 ; 27", "outline": "true"}, lambda c: (c.ok("24" not in (c.at(c.b, "cond", 0.4) or "").split(","), "no Jarate"), c.ok("30" in (c.at(c.b, "cond", 0.4) or "").split(","), "others work")), do=["wait 0.3", "go", "at_cond {b} 24 5", "at_cond {b} 30 5", "wait 0.7"])
passive("special_immune", {"conditions": "24", "while": "28", "outline": "false"}, lambda c: (c.ok("24" in (c.at(c.b, "cond", 0.3) or "").split(","), "Jarate works without the condition"), c.ok("24" not in (c.at(c.b, "cond", 1.0) or "").split(","), "not with it"), c.ok(c.at(c.b, "glow", 1.0) == "0", "no outline")), do=["wait 0.3", "go", "at_cond {b} 24 5", "wait 0.5", "at_cond {b} 28 5", "wait 0.7"])

# ---- rage_heal
HURT = ["at_health {b} 10000", "wait 0.15"]
def gain(c, p, t=0.4): return (c.num(p, "hp", t) or 0) - (c.num(p, "hp", -0.03) or 0)
case("rage_heal", {"amount": "0.1"}, lambda c: c.eq("health", gain(c, c.b), 0.1 * (c.num(c.b, "maxhp") or 0), 60), wait=0.7, pre=HURT)
case("rage_heal", {"amount": "500"}, lambda c: c.eq("health", gain(c, c.b), 500, 3), wait=0.7, pre=HURT)
case("rage_heal", {"amount": "-40", "boss": "false", "enemies": "true", "distance": "400"}, lambda c: (c.eq("health of a near enemy", gain(c, c.e[0]), -40, 1), c.eq("far enemy", gain(c, c.e[3]), 0, 0), c.eq("boss", gain(c, c.b), 0, 0)), wait=0.7)
case("rage_heal", {"amount": "-9000", "boss": "false", "target": "true"}, lambda c: (c.eq("health left", c.num(c.e[1], "hp", 0.4), 1, 0), c.ok(not c.dead(c.e[1]), "never kills")), wait=0.7, pre=["px_target {b} {e1}"])
case("rage_heal", {"amount": "1.0", "overheal": "1.5", "boss": "false", "allies": "true"}, lambda c: c.eq("health of the ally", c.num(c.a, "hp", 0.3), 1.5 * (c.num(c.a, "maxhp") or 0), 6), wait=0.6)
case("rage_heal", {"amount": "100", "repeat": "3", "interval": "0.4"}, lambda c: (c.eq("health in all", gain(c, c.b, 1.6), 400, 4), c.eq("after 0.6 s", gain(c, c.b, 0.6), 200, 4)), wait=2, pre=HURT)
case("rage_heal", {"amount": "100", "repeat": "9", "interval": "0.3"}, lambda c: c.eq("health until it was stopped", gain(c, c.b, 2), 300, 4), do=["slot", "wait 0.7", "slot2", "wait 1.4"], second=("rage_heal", {"repeat": "-1"}), pre=HURT)

# ---- rage_shield
def got(c, i=0): d = c.tr.damage(c.t, c.end, victim=c.b); return d[i]["damage"] if len(d) > i else None
def shield(types="2", dmg=200): return ["slot", "wait 0.2", f"px_hit {{b}} {{e0}} {dmg} {types}", "wait 0.3"]
case("rage_shield", {"duration": "3", "damage": "0.25"}, lambda c: c.eq("damage through", got(c), 50, 5), do=shield())
case("rage_shield", {"duration": "3", "damage": "0.0"}, lambda c: c.ok((got(c) or 0) == 0, "nothing gets through"), do=shield(), nothing=True)
case("rage_shield", {"duration": "3", "damage": "0.0", "types": "blast ; fire"}, lambda c: (c.eq("bullets", got(c, 0), 200, 10), c.ok(sum(d["damage"] for d in c.tr.damage(c.t + 0.4, c.end, victim=c.b)) == 0, "blast and fire blocked")), do=shield() + ["px_hit {b} {e0} 200 64", "wait 0.2", "px_hit {b} {e0} 200 8", "wait 0.3"])
case("rage_shield", {"duration": "3", "damage": "0.0", "types": "melee ; bullet"}, lambda c: (c.ok(sum(d["damage"] for d in c.tr.damage(c.t, c.t + 0.75, victim=c.b)) == 0, "melee and bullets blocked"), c.eq("blast", (lambda d: d[0]["damage"] if d else None)(c.tr.damage(c.t + 0.75, c.end, victim=c.b)), 200, 10)), do=shield() + ["px_hit {b} {e0} 200 128", "wait 0.3", "px_hit {b} {e0} 200 64", "wait 0.3"])
case("rage_shield", {"duration": "3", "damage": "0.0", "angle": "60"}, lambda c: (c.ok(not c.tr.damage(c.t, c.t + 0.45, victim=c.b), "from the front blocked"), c.ok((lambda d: d and d[-1]["damage"] > 150)(c.tr.damage(c.t + 0.4, c.end, victim=c.b)), "from behind not")), do=shield() + ["px_place {e0} {b} -150 0 0", "wait 0.1", "px_hit {b} {e0} 200 2", "wait 0.3"])
case("rage_shield", {"duration": "9", "damage": "0.0", "health": "300", "low": "907", "high": "908"}, lambda c: (c.started(907, 908), c.eq("damage after it broke", (lambda d: d[-1]["damage"] if d else None)(c.tr.damage(c.t, c.end, victim=c.b)), 200, 10)), do=shield() + ["px_hit {b} {e0} 200 2", "wait 0.2", "px_hit {b} {e0} 200 2", "wait 0.3"])
case("rage_shield", {"duration": "1.0", "damage": "0.0", "low": "909"}, lambda c: (c.when(909, 1.0, 0.2), c.eq("damage after", (lambda d: d[-1]["damage"] if d else None)(c.tr.damage(c.t, c.end, victim=c.b)), 200, 10)), do=["slot", "wait 1.4", "px_hit {b} {e0} 200 2", "wait 0.3"])
case("rage_shield", {"duration": "3", "damage": "0.5", "heal": "0.5"}, lambda c: c.eq("health in the end", (c.num(c.b, "hp", 0.45) or 0) - (c.num(c.b, "hp", 0) or 0), -50, 10), do=shield(), pre=HURT)
case("rage_shield", {"duration": "3", "damage": "0.0", "reflect": "0.5"}, lambda c: c.eq("damage to the attacker", (c.num(c.e[0], "hp", 0) or 0) - (c.num(c.e[0], "hp", 0.45) or 0), 100, 12), do=shield())
case("rage_shield", {"duration": "3", "damage": "0.0", "chance": "0.5"}, lambda c: c.between("hits through of 12", len([d for d in c.tr.damage(c.t, c.end, victim=c.b) if d["damage"] > 0]), 2, 10), do=["slot", "wait 0.1"] + ["px_hit {b} {e0} 50 2", "wait 0.05"] * 12 + ["wait 0.2"])
case("rage_shield", {"duration": "3", "damage": "0.0", "boss": "false", "allies": "true"}, lambda c: (c.ok(gain(c, c.a, 0.45) == 0, "the ally is safe"), c.eq("the boss isn't", got(c), 200, 10)), do=["slot", "wait 0.2", "px_hit {a} {e0} 50 2", "px_hit {b} {e0} 200 2", "wait 0.3"])
case("rage_shield", {"duration": "3", "damage": "0.0", "boss": "false", "target": "true"}, lambda c: c.ok(gain(c, c.a, 0.45) == 0, "the target is safe"), do=["slot", "wait 0.2", "px_hit {a} {e0} 50 2", "wait 0.3"], pre=["px_target {b} {a}"], nothing=True)
case("rage_shield", {"duration": "3", "damage": "0.0", "boss": "false", "allies": "true", "distance": "300"}, lambda c: c.ok(gain(c, c.a, 0.45) < -30, "not beyond the distance"), do=["slot", "wait 0.2", "px_hit {a} {e0} 50 2", "wait 0.3"], pre=["px_place {a} {b} 0 500 0"])
# A real knife, because a hit of a plugin is never a backstab
STAB = ["at_weapon {e8} tf_weapon_knife", "wait 0.8", "slot", "at_behind {e8} {b} 50", "at_look {e8} {b}", "wait 0.4", "at_press {e8} 1 0.3", "wait 0.8", "at_look {e8} 0"]
# Engine PR 82: a shield for the rest of the round goes when its boss goes, and "heal" never takes health above the maximum away
def ally_hits(c): return [round(d["damage"]) for d in c.tr.damage(c.t, c.end, victim=c.a)]
AH = ["at_health {a} 150", "px_hit {a} {e0} 40 2", "wait 0.4"]
case("rage_shield", {"duration": "0", "damage": "0.0", "boss": "false", "allies": "true"}, lambda c: (lambda t: (c.ok(t[:2] == [150, 110], f"health of the ally after a hit of 40: with the shield {t[:1]}, after the boss was taken away {t[1:2]}, when the same player is the boss again {t[2:]}"), c.ok(t[2:] == [110], "full damage from the new boss's enemies too")))([int(c.num(c.a, "hp", e.time - c.t + 0.3) or 0) for e in c.tr.find("NOTE", c.t, c.end) if e.rest.strip() == "HIT"]),
     do=["slot", "wait 0.3", "px_say HIT"] + AH + ['ff2_makeboss "#{ub}"', "wait 0.6", "px_say HIT"] + AH + ['ff2_makeboss "#{ub}" "{title}" 3', "wait 0.8", "px_say HIT"] + AH)
case("rage_shield", {"duration": "3", "damage": "0.0", "heal": "0.5", "boss": "false", "allies": "true"}, lambda c: c.eq("health above the maximum after a blocked hit", c.num(c.a, "hp", 0.9), 900, 12), do=["slot", "wait 0.2", "at_health {a} 900", "wait 0.2", "px_hit {a} {e0} 100 2", "wait 0.6"])
case("rage_shield", {"duration": "3", "damage": "0.0", "backstab": "true"}, lambda c: c.ok((got(c) or 0) == 0, "backstab blocked"), do=STAB, nothing=True)
case("rage_shield", {"duration": "3", "damage": "0.0", "backstab": "false"}, lambda c: c.ok((got(c) or 0) > 0, f"backstab goes through ({got(c)})"), do=STAB)

# ---- rage_attributes: 107 is move speed, 26 max health
case("rage_attributes", {"attributes": "442 ; 1.4", "duration": "1.2", "boss": "false", "enemies": "true", "distance": "400"}, lambda c: (c.eq("speed of a near enemy", c.num(c.e[0], "speed", 0.7), 1.4 * (c.num(c.e[0], "speed", -0.03) or 0), 8), c.ok(c.num(c.e[3], "speed", 0.7) == c.num(c.e[3], "speed", -0.03), "far enemy stays"), c.ok(c.num(c.e[0], "speed", 2.2) == c.num(c.e[0], "speed", -0.03), "gone after the duration")), wait=2.4)
case("rage_attributes", {"attributes": "442 ; 1.4", "duration": "1.0", "boss": "false", "target": "true", "allies": "true"}, lambda c: (c.eq("target", c.num(c.e[2], "speed", 0.6), 1.4 * (c.num(c.e[2], "speed", -0.03) or 0), 8), c.eq("ally", c.num(c.a, "speed", 0.6), 1.4 * (c.num(c.a, "speed", -0.03) or 0), 8)), wait=1.6, pre=["px_target {b} {e2}"])

# ---- rage_charge / rage_lives
case("rage_charge", {"amount": "35"}, lambda c: c.eq("rage", c.num(c.b, "rage", 0.2), 55, 1.5), wait=0.5, pre=["at_rage {b} 20", "wait 0.1"])
case("rage_charge", {"amount": "-15"}, lambda c: c.eq("rage", c.num(c.b, "rage", 0.2), 35, 1.5), wait=0.5, pre=["at_rage {b} 50", "wait 0.1"])
case("rage_charge", {"amount": "-100", "block": "1.0"}, lambda c: (c.eq("rage while blocked", c.num(c.b, "rage", 0.6), 0, 0.5), c.ok((c.num(c.b, "rage", 1.9) or 0) > 3, "works again after")), do=["slot", "wait 0.3", "px_hit {e0} {b} 400", "px_hit {b} {e0} 900 2", "wait 1.1", "px_hit {b} {e0} 900 2", "wait 0.5"], pre=["at_rage {b} 50", "wait 0.1"])
L3 = dict(boss={"lives": "3"})
case("rage_lives", {"amount": "1", "text": "MORE LIVES"}, lambda c: (c.eq("lives", c.num(c.b, "lives", 0.4), 2, 0), c.ok(any("MORE LIVES" in t for t in c.texts()), "text")), wait=0.7, pre=["px_lives {b} 1", "wait 0.1"], boss_kind="lives")
case("rage_lives", {"amount": "5", "limit": "true"}, lambda c: c.eq("lives", c.num(c.b, "lives", 0.4), 3, 0), wait=0.7, pre=["px_lives {b} 2", "wait 0.1"], boss_kind="lives")
case("rage_lives", {"amount": "5", "limit": "false"}, lambda c: c.eq("lives", c.num(c.b, "lives", 0.4), 7, 0), wait=0.7, pre=["px_lives {b} 2", "wait 0.1"], boss_kind="lives")
case("rage_lives", {"amount": "9", "maximum": "5"}, lambda c: c.eq("lives", c.num(c.b, "lives", 0.4), 5, 0), wait=0.7, pre=["px_lives {b} 2", "wait 0.1"], boss_kind="lives")
def lives_delay(c):
    # Every use since the last map or real round start counts, so only the difference is known
    when = [t for t, v in c.tr.between(c.b, "lives", c.t + 0.05, c.end)[1:]] if hasattr(c, "end") else []
    when = [t - c.t for t in when]
    c.eq("lives that come", len(when), 2, 0), c.ok(bool(when) and when[0] >= 0.3, f"first after {when[0] if when else 0:.2f} s"), c.eq("seconds longer the second time", when[1] - (c.uses[1] - c.uses[0]) - when[0] if len(when) > 1 else None, 0.3, 0.1)
case("rage_lives", {"amount": "1", "limit": "false", "delay": "0.4", "increase": "0.3"}, lives_delay, do=["slot", "wait 1.2", "slot", "wait 7"], pre=["px_lives {b} 1", "wait 0.1"], boss_kind="lives")

# ---- rage regen and gain
passive("special_rage_regen", {"delay": "0.5", "amount": "20", "ground": "false"}, lambda c: c.eq("rage after 2.5 s", c.num(c.b, "rage", 2.5), 20 + 40, 9), do=["at_rage {b} 80", "wait 0.3", "go", "at_rage {b} 20", "wait 2.7"])
passive("special_rage_regen", {"delay": "0.2", "amount": "20", "ground": "true"}, lambda c: c.eq("rage in midair", c.num(c.b, "rage", 1.0), 20, 5), do=["at_float {b} 200 3", "at_rage {b} 80", "wait 0.3", "go", "at_rage {b} 20", "wait 1.2"])
passive("special_rage_regen", {"delay": "3.0", "amount": "30", "health": "0.5", "faster": "6.0", "low": "910", "high": "911"}, lambda c: (c.started(910, 911), c.ok((c.num(c.b, "rage", 1.8) or 0) > 40, f"shorter delay below half health: rage {c.num(c.b, 'rage', 1.8)}")), do=["at_rage {b} 80", "wait 0.3", "go", "px_hp {b} 0.4", "wait 0.1", "at_rage {b} 20", "wait 2"])
passive("special_rage_gain", {"amount": "10", "players": "20"}, lambda c: c.between("rage in 2 s", (c.num(c.b, "rage", 2.0) or 0) - (c.num(c.b, "rage", 0) or 0), 6, 17), do=["at_rage {b} 10", "wait 0.2", "go", "wait 2.2"])
passive("special_rage_gain", {"amount": "10", "players": "2"}, lambda c: c.eq("rage with many enemies", (c.num(c.b, "rage", 1.0) or 0) - (c.num(c.b, "rage", 0) or 0), 0, 0.5), do=["at_rage {b} 10", "wait 0.2", "go", "wait 1.2"], nothing=True)

# ---- special_class_damage
N = "soldier heavy pyro medic sniper engineer demoman scout spy".split()
passive("special_class_damage", {k: f"1.0 ; 1.0 ; {0.2 + 0.1 * i:.1f} ; 0.5" for i, k in enumerate(N)}, lambda c: [c.eq("melee of " + k, (lambda d: d[0]["damage"] if d else None)(c.tr.damage(c.t, c.end, attacker=c.e[i], victim=c.b)), 200 * (0.2 + 0.1 * i), 10) for i, k in enumerate(N)], do=["px_melee"] + ["wait 0.8", "go"] + [f"px_hit {{b}} {{e{i}}} 200 128" for i in range(9)] + ["wait 0.3"])
passive("special_class_damage", {"soldier": "0.5 ; 1.0 ; 1.0 ; 1.0"}, lambda c: c.eq("primary of the Soldier", (lambda d: d[0]["damage"] if d else None)(c.tr.damage(c.t, c.end, attacker=c.e[0], victim=c.b)), 100, 6), do=["at_weapon {e0} tf_weapon_rocketlauncher", "wait 0.8", "go", "px_hit {b} {e0} 200 64", "wait 0.3"])

# ---- special_water_weakness: arena_bosstest has no water, so the flag is set by hand
passive("special_water_weakness", {"damage": "30", "interval": "0.4", "overlay": "effects/tvscreen_noise002a", "sound interval": "1"}, lambda c: (c.eq_hit_boss(30), c.ok("tvscreen" in (c.at(c.b, "overlay", 0.6) or ""), "picture")), do=["wait 0.3", "go", "px_water {b} 3 1.6", "wait 1.8"])

# ---- rage_feign
case("rage_feign", {"duration": "1.5", "damage": "0.2", "delay": "1.0"}, lambda c: (c.eq("damage of the hit", got(c), 100, 8), c.ok(c.at(c.b, "alive", 0.5) == "1", "still alive"), c.ok(any(e.rest.startswith(f"{c.b} ") for e in c.tr.find("DEATH", c.t, c.end)) or c.cond(c.b, 64) is not None or c.cond(c.b, 4) is not None or c.cond(c.b, 66) is not None, "looks dead and turns invisible"), c.eq("invisible s", (c.cond(c.b, 64) or c.cond(c.b, 66) or c.cond(c.b, 4) or (0, None))[1], 1.5, 0.5)), do=["slot", "wait 0.2", "px_hit {b} {e0} 500 2", "wait 2.6"])

# ---- rage_meters
import re
def meter(c, p, k, t=0.3):
    m = re.search(k + r" (-?\d+)", c.at(p, "meters", t) or ""); return float(m[1]) if m else None
case("rage_meters", {"uber": "40 ; 40", "cloak": "30 ; 30", "charge": "55 ; 55", "hype": "25 ; 25", "rage": "45 ; 45", "distance": "5000"}, lambda c: (c.eq("ÜberCharge", meter(c, c.e[3], "uber"), 40, 1.5), c.eq("cloak", meter(c, c.e[8], "cloak"), 30, 3), c.eq("shield charge", meter(c, c.e[6], "charge"), 55, 4), c.eq("hype", meter(c, c.e[7], "hype"), 25, 3), c.eq("banner", meter(c, c.e[0], "rage"), 45, 3)), wait=0.6)
case("rage_meters", {"cloak": "10 ; 90", "distance": "200"}, lambda c: c.ok(meter(c, c.e[8], "cloak") == meter(c, c.e[8], "cloak", -0.03) or meter(c, c.e[8], "cloak") >= 99, "not beyond the distance"), wait=0.5, nothing=True)
case("rage_meters", {"uber": "77 ; 77", "enemies": "false", "target": "true"}, lambda c: c.eq("ÜberCharge of the target", meter(c, c.e[3], "uber"), 77, 1.5), wait=0.5, pre=["px_target {b} {e3}"])

# ---- rage_steal_conditions
case("rage_steal_conditions", {"conditions": "30 ; 28", "extra": "24", "duration": "1.0"}, lambda c: (c.ok("30" not in (c.at(c.e[1], "cond", 0.3) or "").split(","), "taken from the target"), c.eq_cond(c.b, 30, 1.0, 0.2), c.ok("24" in (c.at(c.b, "cond", 0.3) or "").split(","), "the extra condition goes along")), wait=1.6, pre=["px_target {b} {e1}", "at_cond {e1} 30 20", "at_cond {e1} 24 20", "wait 0.1"])
