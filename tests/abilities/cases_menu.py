import itertools
from cases import case, passive
RL, M3 = 8192, 33554432
SP = lambda low, **kw: {"name": kw.pop("name", f"SPELL{low}"), "delay": kw.pop("delay", "0"), "cooldown": kw.pop("cooldown", "0"), "low": str(low), "high": str(low), **{k: v for k, v in kw.items()}}
MANA = {"name": "MP", "start": "50", "maximum": "100", "ontick": "0"}
def menu(spells, manas=None, **kw): return {"tickrate": "0.1", "hud": "true", "y": "0.72", "manas": {"5": {**MANA, **(manas or {})}}, "spells": {str(i): s for i, s in enumerate(spells)}, **{k.replace("_", " "): v for k, v in kw.items()}}
def P(b=M3, s=0.12): return f"at_press {{b}} {b} {s}"
import re
def presses(c, slot): return [t for t, s in c.slots() if s == slot]
def mana(c, t=0.5, name="MP"):
    """The amount the text shows at a moment"""
    out = None
    for e in c.tr.find("MANA", 0, c.t + t):
        if e.rest.split()[0] == str(c.b) and e.rest.split()[1] == "5": out = float(e.rest.split()[2])
    return out
B = {"button": "special"}  # Bots reload by themselves
passive("special_spell_menu", menu([SP(901, cost={"5": "20"}, **B)]), lambda c: (c.eq("casts", len([s for _, s in c.slots(-9) if s == 901]), 2, 0), c.ok(any("SPELL901" in t for t in c.texts(-2)), f"text on the screen {[t for t in c.texts(-2) if 'MP' in t][:1]}"), c.ok(any(",0.72 " in t for t in c.texts(-2)), "at its height"), c.eq("mana left", mana(c, 2.5), 10, 1)), do=["wait 0.6", "go", P(), "wait 0.6", P(), "wait 0.6", P(), "wait 0.7", "px_mana {b} 5", "wait 0.2"])
passive("special_spell_menu", menu([SP(902, cooldown="1.5", **B)]), lambda c: (lambda p: c.ok(p and all(y - x > 1.45 for x, y in zip(p, p[1:])), f"at least 1.5 s between casts: {p}"))(presses(c, 902)), do=["wait 0.6", "go", P(), "wait 0.6", P(), "wait 1.4", P(), "wait 0.6"])
passive("special_spell_menu", menu([SP(903, delay="4", **B)]), lambda c: (c.not_started(903)), do=["wait 0.6", "go", P(), "wait 0.6"], nothing=True)
passive("special_spell_menu", menu([SP(904, **B)], jarate="2.0"), lambda c: (c.ok(len([t for t in presses(c, 904) if t < 1.6]) == 0, "none after Jarate"), c.ok(any(t > 2 for t in presses(c, 904)), "casts after")), do=["wait 0.6", "go", "at_cond {b} 24 0.3", "wait 0.4", P(), "wait 2.6", P(), "wait 0.5"])
passive("special_spell_menu", menu([SP(905, mode="0", **B), SP(906, mode="1", **B)]), lambda c: (c.ok([k for k, _ in itertools.groupby(s for _, s in c.slots() if s in (905, 906))] == [905, 906, 905], f"spells by mode {[s for _, s in c.slots()]}"), c.ok([s for _, s in c.slots() if s in (907, 908)] == [908, 907], "slot of the new mode")), do=["wait 0.6", "go", P(), "wait 0.6", "at_slot {b} 990", "wait 0.3", P(), "wait 0.6", "at_slot {b} 990", "wait 0.3", P(), "wait 0.6"], extra={"rage_menu_mode": {"slot": "990", "mode": "-1", "modes": "2", "low": "907"}})
passive("special_spell_menu", menu([SP(905, mode="0", **B), SP(906, mode="1 ; 2", **B)]), lambda c: c.ok({s for _, s in c.slots() if s in (905, 906)} == {906}, f"goes to a mode by number {[s for _, s in c.slots()]}"), do=["wait 0.6", "go", "at_slot {b} 990", "wait 0.3", P(), "wait 0.6"], extra={"rage_menu_mode": {"slot": "990", "mode": "2"}})
passive("special_spell_menu", menu([SP(909, **B)]), lambda c: (c.eq("mana times 0.5 and 7 more", mana(c, 0.6), 32, 1)), do=["wait 0.6", "go", "at_slot {b} 991", "wait 0.3", "px_mana {b} 5", "wait 0.2"], extra={"rage_mana": {"slot": "991", "mana": "5", "multiply": "0.5", "add": "7"}})
# Every way to gain mana, each alone
GAIN = {"ontick": ("0.2", ["wait 1"], 1.0, 2.0, 0.6), "onkill": ("7", ["px_hit {e0} {b} 9999", "wait 0.6"], 0.5, 7, 0.1), "onhurt": ("0.01", ["px_hit {b} {e0} 1000 2", "wait 0.6"], 0.5, 10, 0.6), "ondamage": ("0.05", ["px_hit {e0} {b} 100", "wait 0.6"], 0.5, 5, 0.5), "onhit": ("3", ["px_hit {e0} {b} 100", "wait 0.6"], 0.5, 3, 0.1)}
for key, (value, do, at, want, tol) in GAIN.items():
    passive("special_spell_menu", menu([SP(910, **B)], {key: value}), lambda c, key=key, want=want, tol=tol: c.eq(key, (mana(c, 9) or 0) - (mana(c, 0.1) or 0), want, tol), do=["wait 0.6", "go", "px_mana {b} 5"] + do + ["px_mana {b} 5", "wait 0.2"])
def death(key, steps):
    """steps: [(what happens, commands, gain)]"""
    do = ["wait 0.6", "px_target {b} {e8}", "at_slot {b} 992", "wait 0.8", "go", "px_mana {b} 5"]
    for _, cmds, _ in steps: do += cmds + ["wait 0.6", "px_mana {b} 5", "wait 0.1"]
    def f(c):
        v = [float(e.rest.split()[2]) for e in c.tr.find("MANA", c.t - 0.05, c.end)]
        for (what, _, want), a, b in zip(steps, v, v[1:]): c.eq(f"{key} when {what}", b - a, want, 0.1)
        c.ok(len(v) == len(steps) + 1, "all measured")
    passive("special_spell_menu", menu([SP(911, **B)], {key: "5", "start": "10"}), f, do=do, extra={"rage_target_boss": {"slot": "992", "character": {"name": "Second Boss", "class": "scout", "health_formula": "777"}}})
STEPS = lambda enemy, alone, ally, boss: [("the boss kills an enemy", ["px_hit {e0} {b} 9999"], enemy), ("an enemy dies by themselves", ["px_kill {e1}"], alone), ("a teammate dies", ["px_kill {a}"], ally), ("another boss dies", ["px_kill {e8}"], boss)]
death("ondeath", STEPS(5, 5, 5, 5))
death("onallydeath", STEPS(0, 0, 5, 5))
death("onbossdeath", STEPS(0, 0, 0, 5))
# Engine PR 123: a minion with a boss config of its own is no boss
MB = {"rage_target_boss": {"slot": "992", "character": {"name": "Second Boss", "class": "scout", "health_formula": "777"}}, "rage_target_boss_b": {"slot": "993", "minion": "true", "character": {"name": "Minion Boss", "class": "scout", "health_formula": "777"}}}
def minion_mana(c):
    v = [float(e.rest.split()[2]) for e in c.tr.find("MANA", c.t - 0.05, c.end)]
    c.ok(c.at(c.e[6], "minion", 0) == "1" and c.at(c.e[7], "minion", 0) == "1" and c.at(c.e[8], "minion", 0) == "0", f"minions with a boss config: {c.at(c.e[6], 'boss', 0)}, {c.at(c.e[7], 'boss', 0)}; real boss: {c.at(c.e[8], 'boss', 0)}")
    c.ok(len(v) == 4, "all measured") and [c.eq(what, b - a, want, 0.1) for (what, want), a, b in zip((("a minion dies by itself", 0), ("an enemy kills a minion", 0), ("the real boss dies", 5)), v, v[1:])]
passive("special_spell_menu", menu([SP(911, **B)], {"onbossdeath": "5", "start": "10"}), minion_mana, do=["wait 0.6"] + [x for e, s in ((8, 992), (7, 993), (6, 993)) for x in (f"px_target {{b}} {{e{e}}}", f"at_slot {{b}} {s}", "wait 0.8")] + ["go", "px_mana {b} 5", "px_kill {e7}", "wait 0.6", "px_mana {b} 5", "wait 0.1", "px_hit {e6} {e0} 9999", "wait 0.6", "px_mana {b} 5", "wait 0.1", "px_kill {e8}", "wait 0.6", "px_mana {b} 5", "wait 0.1"], extra=MB)
passive("special_spell_menu", menu([SP(911, **B)], {"ondeath": "5", "onkill": "0"}), lambda c: c.eq("a faked death gives", (mana(c, 9) or 0) - (mana(c, 0.1) or 0), 0, 0.1), do=["wait 0.6", "go", "px_mana {b} 5", "px_deadringer {e8} {b}", "wait 0.8", "px_mana {b} 5", "wait 0.2"], nothing=True)
passive("special_spell_menu", menu([SP(912, **B)], {"start": "95", "ontick": "1", "full": "921", "maximum": "100"}), lambda c: (c.eq("times the full slot starts", len([1 for t, s in c.slots(-3) if s == 921]), 1, 0), c.eq("most mana", mana(c, 9), 100, 0.1)), do=["go", "wait 2", "px_mana {b} 5", "wait 0.2"])
passive("special_spell_menu", menu([SP(904, cost={"5": "20"}, **B), SP(905, button="reload", **{"global cooldown": "2"})]), lambda c: (c.started(905), c.ok(bool(presses(c, 904)) and presses(c, 904)[0] - presses(c, 905)[0] > 1.9, f"the other spell only after the shared cooldown {c.slots()}")), do=["wait 0.6", "go", P(RL), "wait 0.5", P(), "wait 2", P(), "wait 0.5", P(), "wait 0.5"])
FL = {"4": ("needs a dead player", ["px_kill {e7}"]), "32": ("needs the ground", None), "1": ("blocked by a sapper", None), "16": ("needs the last life", None)}
MINION = {"name": "Test Minion", "class": "scout", "model": "models/bots/scout/bot_scout.mdl", "health_formula": "777", "tf_weapon_bat": {"index": "0"}}
passive("special_spell_menu", menu([SP(906, flags="4", **B)]), lambda c: c.ok(presses(c, 906) and presses(c, 906)[0] > 0.6, f"summons only with a dead player, or a teammate who isn't a minion yet {presses(c, 906)}"), do=["wait 0.4", "at_slot {b} 993", "wait 1.2", "go", P(), "wait 0.6", "px_kill {e7}", "wait 0.5", P(), "wait 0.5"], extra={"rage_minions": {"slot": "993", "amount": "1", "character": MINION}})
passive("special_spell_menu", menu([SP(907, flags="32", **B)]), lambda c: c.ok(presses(c, 907) and presses(c, 907)[0] < 0.5 and not any(0.8 < t < 1.4 for t in presses(c, 907)), "only on the ground"), do=["wait 0.6", "go", P(), "wait 0.6", "at_float {b} 200 0.8", "wait 0.2", P(), "wait 0.7"])
passive("special_spell_menu", menu([SP(908, flags="1", **B)]), lambda c: c.ok(presses(c, 908) and presses(c, 908)[0] < 0.5 and not any(0.8 < t < 1.5 for t in presses(c, 908)), "not while sapped"), do=["wait 0.6", "go", P(), "wait 0.6", "at_cond {b} 50 3", "wait 0.2", P(), "wait 0.7"])
