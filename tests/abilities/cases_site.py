"""Abilities that had no case yet, for the test of what the boss creator site exports"""
import math
from cases import case, passive
from cases_menu import MINION
hp = lambda c, p, t: c.num(p, "hp", t) or 0
lost = lambda c, p, t: hp(c, p, -0.03) - hp(c, p, t)
V = "at_do {b} voicemenu 0 0"
case("rage_hammer", {"enemies": "false", "target": "true", "damage": "500", "radius": "60", "push": "500", "push distance": "500"}, lambda c: (c.between("the target loses", lost(c, c.e[0], 2.8), 450, 550), c.ok(lost(c, c.e[3], 2.8) < 5, "not who is far away"), c.ok(max(c.speed(c.e[1], 0, 2.8), c.up(c.e[1], 0, 2.8)) > 150, f"pushes who is near ({c.speed(c.e[1], 0, 2.8):.0f})")), wait=3, pre=["px_target {b} {e0}", "wait 0.1"])
case("rage_slap", {"enemies": "false", "nearest enemy": "true"}, lambda c: (c.ok(max(c.speed(c.e[0], 0, 0.6), c.up(c.e[0], 0, 0.6)) > 100, f"thrown {c.speed(c.e[0], 0, 0.6):.0f} {c.up(c.e[0], 0, 0.6):.0f}"), c.ok(c.speed(c.e[2], 0, 0.6) < 30, "not others")), wait=1)
case("rage_slap", {"enemies": "true", "distance": "400"}, lambda c: (c.ok(max(c.speed(c.e[1], 0, 0.6), c.up(c.e[1], 0, 0.6)) > 100, "near ones"), c.ok(c.speed(c.e[4], 0, 0.6) < 30, "not far ones")), wait=1)
def gone(c):
    before, after = c.info(start=-3, end=0, name="obj_sentrygun"), c.info(start=0.3, name="obj_sentrygun")
    c.ok(bool(before), "a Sentry gun stands"); c.ok(not after, "and is gone")
for b in ("false", "true"):
    case("rage_sentry_remove", {"break": b}, gone, do=["at_sentry {b} 90", "wait 0.6", "px_info", "wait 0.3", "slot", "wait 0.6", "px_info", "wait 0.3"], stage="1300 1400")
case("rage_countdown", {"text": "UNTIL %d", "end text": "NOWEND", "duration": "3", "type": "center"}, lambda c: [c.ok(any(w in t for t in c.texts()), w) for w in ("UNTIL 2", "UNTIL 1", "NOWEND")], wait=3.8)
case("rage_countdown", {"text": "HUD %d", "duration": "3", "type": "hud", "x": "0.3", "y": "0.4", "enemies": "false", "boss": "true"}, lambda c: (c.ok(any("HUD 1" in t for t in c.texts()), "the text"), c.ok(c.text_at("HUD", 0.3, 0.4), "at its place")), wait=3.4)
case("rage_flash", {"duration": "3", "size": "0.5", "brightness": "99", "boss": "true"}, lambda c: (lambda g: (c.eq("flashes", len(g), 2, 0), c.ok(all(e.rest.startswith("0.50 99 ") for e in g), f"size and brightness {[e.rest for e in g]}"), c.ok(all(math.dist([float(x) for x in e.rest.split()[2].split(",")], c.pos(c.b)) < 20 for e in g), "at the boss")))(c.tr.find("GLOW", c.t, c.end)), wait=3.4)
case("rage_next_voice", {"calls": "1", "duration": "4", "low": "901", "high": "902"}, lambda c: (c.started(901, 902), c.eq("times", len([s for _, s in c.slots() if s == 901]), 1, 0)), do=["slot", "wait 0.3", V, "wait 1.5", V, "wait 0.5"])
case("rage_next_voice", {"calls": "2", "duration": "1", "low": "903"}, lambda c: c.not_started(903), do=["slot", "wait 1.4", V, "wait 0.5"], nothing=True)
case("rage_sentry_buster", {"magnitude": "200", "radius": "300"}, lambda c: (c.ok(bool(c.dmg(c.e[0], by=False)), f"hurts who is near {c.dmg(c.e[0], by=False)[:2]}"), c.ok(not c.dmg(c.e[5], by=False), "not who is far away")), wait=5)
# A new minion is safe until it walks. The round ends with the boss, so how long the stun lasts can't be measured
def minion(c): return next((p for p in (c.a, c.e[7]) if c.at(p, "alive", 0) == "1" and c.at(p, "minion", 0) == "1"), None)
MASTER = dict(do=["px_kill {e7}", "wait 0.3", "at_slot {b} 993", "wait 2.3", "at_press {e7} 8 0.3", "at_press {a} 8 0.3", "wait 0.5", "go", "px_kill {b}", "wait 0.6"], ends_round=True, extra={"rage_minions": {"slot": "993", "amount": "1", "die on boss death": "false", "character": MINION}})
passive("special_minion_master", {"stun on death": "2"}, lambda c: c.ok(minion(c) and c.cond(minion(c), 15, within=0.3), "the minion is stunned when the boss dies"), **MASTER)
passive("special_minion_master", {"stun on death": "0"}, lambda c: (c.ok(minion(c), "a minion"), c.ok(not (minion(c) and c.cond(minion(c), 15, within=0.5)), "not stunned")), nothing=True, **MASTER)
passive("special_danmaku_waves", {"time": "3", "maxwaves": "2", "revivepersonal": "1", "reviveshared": "0"}, lambda c: (c.ok(c.at(c.e[0], "alive", 0.4) == "0", "a dead player"), c.ok(c.new("entity_revive_marker"), "leaves a marker"), c.ok(c.at(c.e[0], "alive", 3.4) == "1", "comes back after the wave"), c.ok(bool(c.tr.find("WIN", c.t + 3.4, c.end)), "the last wave ends the round")), do=["go", "px_hit {e0} {b} 9999", "wait 7"], post=["nextround"], ends_round=True)
passive("special_danmaku_waves", {"time": "3", "maxwaves": "2", "revivepersonal": "1", "reviveshared": "0", "revivewave": "false", "revivemarkers": "false"}, lambda c: (c.ok(c.at(c.e[0], "alive", 0.4) == "0" and c.at(c.e[0], "alive", 3.4) == "0", "stays dead after the wave"), c.ok(not c.new("entity_revive_marker"), "no marker"), c.ok(bool(c.tr.find("WIN", c.t + 3.4, c.end)), "the last wave ends the round")), do=["go", "px_hit {e0} {b} 9999", "wait 7"], post=["nextround"], ends_round=True)
passive("special_respawn", {"lives": "3", "delay": "3", "needs teammate": "true"}, lambda c: c.ok(bool(c.tr.find("WIN", c.t, c.end)), "the round ends when everyone is dead"), do=["go", "px_killall {b}", "wait 1.5"], ends_round=True)
passive("special_respawn", {"lives": "3", "delay": "3", "needs teammate": "false"}, lambda c: (c.ok(not c.tr.find("WIN", c.t, c.end), "the round goes on when everyone is dead"), c.ok(c.at(c.e[0], "alive", 4.2) == "1", "comes back")), do=["go", "px_killall {b}", "wait 4.5"], ends_round=True, nothing=True)
from cases_cards import LOOK
from cases_minion import MIN
from cases_weapon import FIX, FX
AIM = {"target": "false", "aimed enemy": "true"}
case("rage_target_boss", {**AIM, "minion": "false", "character": {**MIN, "name": "Second Boss"}}, lambda c: (c.ok(c.at(c.e[2], "boss", 0.8) == "Second Boss", f"the aimed enemy is now {c.at(c.e[2], 'boss', 0.8)}"), c.ok(c.at(c.e[0], "boss", 0.8) != "Second Boss", "not others")), wait=1, **LOOK(2))
case("rage_target_copy_weapons", {**AIM, "melee": "false", "class": "true"}, lambda c: (c.eq("class of the boss, a Heavy like the aimed enemy", c.num(c.b, "class", 0.6), 6, 0), c.ok("minigun" in (c.at(c.b, "weapons", 0.6) or "") and "fists" not in (c.at(c.b, "weapons", 0.6) or ""), f"all weapons but the melee one: {c.at(c.b, 'weapons', 0.6)}")), wait=1, pre=LOOK(1)["pre"], post=["at_look {b} 0", *FIX], extra=FX)
case("rage_steal_conditions", {**AIM, "conditions": "30", "duration": "1.0"}, lambda c: (c.eq_cond(c.b, 30, 1.0, 0.2), c.ok("30" not in (c.at(c.e[2], "cond", 0.3) or "").split(","), "taken from the aimed enemy")), wait=1.6, pre=LOOK(2)["pre"] + ["at_cond {e2} 30 20", "wait 0.1"], post=LOOK(2).get("post", []))
case("rage_target_sound", {**AIM, "count": "2"}, lambda c: c.ok(any("explode1" in e.rest and int(e.rest.split()[0]) == c.e[2] for e in c.tr.find("SOUND", c.t - 0.05, c.end)), "sound from the aimed enemy"), wait=0.6, boss_kind="sounds", **LOOK(2))
case("rage_speed", {"boss": "", "enemies": "", "nearest enemy": "100", "distance": "1000", "duration": "1.5"}, lambda c: (c.eq("speed of the nearest", c.speed(c.e[0], 0.5, 1.0), 100, 20), c.ok(c.speed(c.e[1], 0.5, 1.0) > 150, "others walk normally")), do=["slot", "at_press {e0} 8 1.2 0", "at_press {e1} 8 1.2 0", "wait 1.8"], stage="700 900")
case("rage_target_sound", {"count": "2"}, lambda c: c.ok(any("explode1" in e.rest and int(e.rest.split()[0]) == c.e[1] for e in c.tr.find("SOUND", c.t - 0.05, c.end)), "sound from the target"), wait=0.6, pre=["px_target {b} {e1}"], boss_kind="sounds")
case("rage_target_sound", {"count": "2"}, lambda c: c.ok(any("explode1" in e.rest and int(e.rest.split()[0]) == c.e[1] for e in c.tr.find("SOUND", c.t - 0.05, c.end)), "sound from the target"), wait=0.6, pre=["px_target {b} {e1}"], boss_kind="sounds")
case("rage_target_sound", {"count": "2"}, lambda c: c.ok(any("explode1" in e.rest and int(e.rest.split()[0]) == c.e[1] for e in c.tr.find("SOUND", c.t - 0.05, c.end)), "sound from the target"), wait=0.6, pre=["px_target {b} {e1}"], boss_kind="sounds")
case("rage_target_sound", {"count": "2"}, lambda c: c.ok(any("explode1" in e.rest and int(e.rest.split()[0]) == c.e[1] for e in c.tr.find("SOUND", c.t - 0.05, c.end)), "sound from the target"), wait=0.6, pre=["px_target {b} {e1}"], boss_kind="sounds")
