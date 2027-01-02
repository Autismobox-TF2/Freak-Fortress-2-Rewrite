"""Two special_mobility abilities on one boss, each with its own button"""
from cases import passive
M2, R, M3 = 1 << 11, 1 << 13, 1 << 25
JUMP = {"options": "1", "button": "11", "charge": "0.4", "cooldown": "1", "delay": "0", "upward": "600", "forward": "1"}
TELE = {"options": "2", "button": "13", "charge": "0.4", "cooldown": "1", "delay": "0", "stun": "0", "targets": "2"}
P = "special_mobility"
near = lambda c, t: min(c.dist(c.b, e, t) for e in c.e[:3])
FAR = "900 1100 1300"
def both(c):
    c.ok(c.up(c.b, 0.3, 1.2) > 400, f"alt-fire jumps ({c.up(c.b, 0.3, 1.2):.0f} up)")
    c.ok(near(c, 1.2) > 500, f"alt-fire doesn't teleport ({near(c, 1.2):.0f} units from the closest enemy)")
    c.ok(near(c, 3.6) < 120, f"reload teleports to an enemy ({near(c, 3.6):.0f} units)")
    c.ok(c.up(c.b, 2.5, 3.6) < 300, f"reload doesn't jump ({c.up(c.b, 2.5, 3.6):.0f} up)")
def texts(c):
    c.log.append(f"texts: {sorted(set(c.texts(-3)))[:12]}")
STEPS = ["wait 0.7", "go", "at_press {b} %d 0.6 -45" % M2, "wait 2.5", "at_press {b} %d 0.6 0" % R, "wait 1.3"]
passive(P, JUMP, lambda c: (both(c), texts(c)), extra={P + "_teleport": TELE}, do=STEPS, stage=FAR)
passive(P, TELE, both, extra={P + "_2": {**JUMP, "cooldown": "30"}}, do=STEPS, stage=FAR)
passive(P, JUMP, lambda c: (c.ok(c.up(c.b, 0.3, 1.2) > 400, "one alone still jumps"), c.ok(near(c, 3.6) > 500, "and reload does nothing")), do=STEPS, stage=FAR)
passive(P, {**TELE, "button": "11"}, lambda c: (c.ok(near(c, 1.2) < 120, f"one alone still teleports ({near(c, 1.2):.0f})"),), do=STEPS[:4], stage=FAR)
passive(P, {**JUMP, "options": "3"}, lambda c: (c.ok(near(c, 1.2) < 120, "both on one button teleports at a full charge"),), do=STEPS[:4], stage=FAR)
passive(P, {**JUMP, "options": "3", "charge": "3"}, lambda c: (c.ok(c.up(c.b, 0.3, 1.2) > 400, "and jumps with less"), c.ok(near(c, 1.2) > 500, "no teleport")), do=STEPS[:4], stage=FAR)
def pit(c):
    # In a pit it goes to any enemy, not to the one where the boss looks
    c.ok(c.up(c.b, 0.1, 0.7) > 1500, f"in a pit, alt-fire jumps far at once ({c.up(c.b, 0.1, 0.7):.0f} up)")
    c.ok(c.at(c.b, "move", 0.7)[2] - c.at(c.b, "move", 1.3)[2] > 200, "and reload teleports back to a player on the ground")
passive(P, {**JUMP, "delay": "60"}, pit, extra={P + "_teleport": {**TELE, "delay": "60"}}, do=["wait 0.5", "go", "px_world {b} 50", "wait 0.1", "at_press {b} %d 0.15 -45" % M2, "wait 0.6", "at_press {b} %d 0.15 0" % R, "wait 0.9"], stage=FAR)
passive(P, {**JUMP, "delay": "60"}, lambda c: (c.ok(c.up(c.b, 0.3, 1.2) < 300, "the jump waits for its delay"), c.ok(near(c, 3.6) < 120, "the teleport doesn't")), extra={P + "_teleport": TELE}, do=STEPS, stage=FAR)
passive(P, JUMP, lambda c: (c.ok(c.up(c.b, 0.3, 1.2) > 400, "the first one works"), c.ok(near(c, 3.6) < 120, "the second one works"), c.ok(c.up(c.b, 4.0, 5.5) < 300, "a third one does nothing")),
        extra={P + "_2": TELE, P + "_3": {**JUMP, "button": "25"}}, do=STEPS + ["at_press {b} %d 0.6 -45" % M3, "wait 1.3"], stage=FAR)
