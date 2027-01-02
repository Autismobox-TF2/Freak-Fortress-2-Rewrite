"""The abilities that come with every boss, and triggers that had no case yet"""
from cases import case, passive
from cases_minion import MIN, back, dead

stunned = lambda c, p, start=0: c.cond(p, 15, start)
STUN = {"delay": "0", "duration": "1.5", "solo": "1.5", "add": "0", "max": "9", "particle": "", "scaling": "false"}
case("rage_stun", {**STUN, "distance": "500"}, lambda c: (c.eq("stunned s", (stunned(c, c.e[0]) or (0, None))[1], 1.5, 0.3), c.ok(bool(stunned(c, c.e[1])), "another one nearby"), c.ok(not stunned(c, c.e[4]), "not beyond the distance"), c.ok(not stunned(c, c.a), "not an ally")), wait=2.2)
case("rage_stun", {**STUN, "distance": "500", "delay": "0.8"}, lambda c: c.eq("starts after s", (stunned(c, c.e[0]) or (None,))[0], 0.8, 0.25), wait=2.7)
case("rage_stun", {**STUN, "distance": "500", "add": "0.5", "duration": "1.0", "max": "1.7"}, lambda c: c.eq("longer for every player, up to the maximum", (stunned(c, c.e[0]) or (0, None))[1], 1.7, 0.3), wait=2.5)
case("rage_uber", {"duration": "1.5"}, lambda c: (lambda u: c.eq("invulnerable s", u and u[1], 1.5, 0.3))(next((u for u in (c.cond(c.b, n) for n in (5, 51, 52, 57)) if u), None)), wait=2.2)
case("rage_cloneattack", {"amount": "1", "character": MIN}, lambda c: (c.ok(back(c, 0.9), "a dead player is a minion"), c.ok(c.at(c.b, "alive", 0.9) == "1", "the boss stays")), wait=1, pre=dead(0, 1))
case("rage_new_weapon", {"classname": "tf_weapon_compound_bow", "index": "1005", "weapon slot": "0", "clip": "1", "ammo": "7", "attributes": "2 ; 3.0"}, lambda c: c.ok("tf_weapon_compound_bow:1005:1/7" in (c.at(c.b, "weapons", 0.5) or ""), f"has the weapon with its ammo ({c.at(c.b, 'weapons', 0.5)})"), wait=0.8)
case("rage_overlay", {"path": "effects/tvscreen_noise002a", "duration": "1.2", "distance": "500"}, lambda c: (c.eq("overlay s", (c.span(c.e[0], "overlay", lambda v: "tvscreen" in v) or (0, None))[1], 1.2, 0.3), c.ok(not c.span(c.e[4], "overlay", lambda v: "tvscreen" in v), "not beyond the distance")), wait=1.8)
case("rage_explosive_dance", {"initial": "0.3", "delay": "0.1", "count": "6", "taunt": "false", "amount": "3", "damage": "100", "distance": "100", "magnitude": "200", "radius": "300"}, lambda c: (c.ok(bool(c.hits(c.e[0], by=False)), "hurts who is near"), c.ok(not c.hits(c.e[6], by=False), "not who is far"), c.ok(not c.hits(c.e[0], 0, 0.25, by=False), "not before the first delay")), wait=1.8)
case("rage_instant_teleport", {"stun": "0"}, lambda c: c.ok(c.moved(c.b, 0.4) > 60, f"goes to a player ({c.moved(c.b, 0.4):.0f} units)"), wait=0.6)
case("rage_random_slot", {"low": "901", "high": "904", "count": "2", "repeat": "false"}, lambda c: (lambda s: c.ok(len(s) == 2 and len(set(s)) == 2 and set(s) <= {901, 902, 903, 904}, f"two different ones of the four ({s})"))([s for _, s in c.slots()]))
case("rage_target_each", {"enemies": "true", "distance": "500", "low": "905", "high": "905", "miss_low": "906", "miss_high": "906"}, lambda c: (c.eq("once for every near enemy", sum(s == 905 for _, s in c.slots()), 3, 0), c.not_started(906)))
case("rage_target_each", {"enemies": "true", "distance": "50", "low": "905", "high": "905", "miss_low": "906", "miss_high": "906"}, lambda c: (c.started(906), c.not_started(905)))
case("rage_immune", {"conditions": "24", "duration": "1.5"}, lambda c: (c.ok(not c.cond(c.b, 24, 0.2, 0.6), "can't get the condition"), c.ok(bool(c.cond(c.b, 24, 1.8, 2)), "can when it is over")), do=["slot", "wait 0.3", "at_cond {b} 24 0.5", "wait 1.6", "at_cond {b} 24 0.5", "wait 0.6"])
passive("special_interval", {"mintime": "1.0", "maxtime": "1.0", "low": "907", "high": "907"}, lambda c: c.between("times", sum(s == 907 for _, s in c.slots()), 3, 5), do=["go", "wait 4.3"])
passive("special_dropprop", {"model": "models/props_halloween/halloween_gift.mdl", "duration": "9"}, lambda c: c.ok(any("halloween_gift" in i["model"] for i in c.info()), "a prop where they died"), do=["go", "px_hit {e0} {b} 9999", "wait 0.6", "px_info", "wait 0.2"])
