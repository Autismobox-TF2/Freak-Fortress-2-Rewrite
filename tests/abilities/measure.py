"""What a test of one part can look at. Every measurement adds a line, and one that is wrong fails the test."""
import math
import re


def near(a, b, tol=None):
    return abs(a - b) <= (tol if tol is not None else max(1.5, abs(b) * 0.08))


class Ctx:
    def __init__(self, trace, boss, enemies, ally, name, end):
        self.tr, self.b, self.e, self.a, self.name, self.end = trace, boss, enemies, ally, name, end
        starts = [e.time for e in trace.find("ABILITY", 0, end) if e.rest.startswith(f"{boss} {name} ")]
        notes = [e.time for e in trace.find("NOTE", 0, end) if e.rest.strip() in ("GO", "GO2")]
        self.uses = starts
        self.t = starts[0] if starts else notes[0] if notes else (trace.events[0].time if trace.events else 0)
        self.log = []
        self.fails = []

    # -- results
    def ok(self, right, text):
        self.log.append(("" if right else "WRONG: ") + text)
        if not right:
            self.fails.append(text)
        return right

    def text_at(self, word, x=None, y=None, start=-3):
        """If a text with this word is at this place. The game sends places as whole numbers, so they are a bit off"""
        for t in self.texts(start):
            m = re.search(r"(-?\d\.\d+),(-?\d\.\d+) ", t)
            if m and word in t and (x is None or abs(float(m[1]) - x) < 0.016) and (y is None or abs(float(m[2]) - y) < 0.016):
                return True
        return False

    def skip(self, text):
        """For what a bot can't show. The real client has to look at it"""
        self.log.append("NOT MEASURED: " + text)
        return True

    def eq(self, what, measured, wanted, tol=None):
        if measured is None:
            return self.ok(False, f"{what}: nothing measured, should be {wanted}")
        return self.ok(near(measured, wanted, tol), f"{what} {measured:.4g} (config {wanted:g})")

    def between(self, what, measured, low, high):
        return self.ok(measured is not None and low <= measured <= high, f"{what} {measured if measured is None else round(measured, 2)} (should be {low:g} to {high:g})")

    # -- reading
    def at(self, c, key, after=0.0):
        return self.tr.at(c, key, self.t + after)

    def num(self, c, key, after=0.0):
        v = self.at(c, key, after)
        return float(v) if v not in (None, "", "?") else None

    def pos(self, c, after=0.0):
        m = self.at(c, "move", after)
        return m[:3] if m else None

    def moved(self, c, after, start=-0.03):
        a, b = self.pos(c, start), self.pos(c, after)
        return math.dist(a, b) if a and b else 0.0

    def dist(self, a, b, after=0.0):
        return self.tr.distance(a, b, self.t + after)

    def vels(self, c, start, end):
        return [v[3:] for _, v in self.tr.between(c, "move", self.t + start, self.t + end)[1:]]

    def speed(self, c, start, end):
        return max((math.hypot(*v[:2]) for v in self.vels(c, start, end)), default=0.0)

    def up(self, c, start, end):
        return max((v[2] for v in self.vels(c, start, end)), default=0.0)

    def down(self, c, start, end):
        return min((v[2] for v in self.vels(c, start, end)), default=0.0)

    def heights(self, c, start, end):
        z = [v[2] for _, v in self.tr.between(c, "move", self.t + start, self.t + end)]
        return max(z) - z[0] if z else 0.0

    def hits(self, v=None, start=-0.05, end=99.0, by=True):
        return self.tr.damage(self.t + start, self.t + end, attacker=self.b if by is True else by or None, victim=v)

    def dmg(self, v, start=-0.05, end=99.0, by=True):
        return [h["damage"] for h in self.hits(v, start, end, by)]

    def cond(self, c, n, start=0.0, within=1.5):
        """(begin after the start, length or None when it never ended)"""
        s = self.tr.span(c, "cond", lambda v: str(n) in v.split(","), self.t + start, self.end, within)
        return (s[0] - self.t, s[1] - s[0] if s[1] else None) if s else None

    def span(self, c, key, test, start=0.0, within=1.5):
        s = self.tr.span(c, key, test, self.t + start, self.end, within)
        return (s[0] - self.t, s[1] - s[0] if s[1] else None) if s else None

    def new(self, name="", start=-0.05, end=99.0, owner=None):
        return self.tr.new(self.t + start, self.t + end, name, owner)

    def slots(self, start=-0.01, end=99.0):
        """[(time after start, slot)] of the marks that other parts started"""
        out = []
        for e in self.tr.find("ABILITY", self.t + start, self.t + end):
            c, name, slot = e.rest.split(" ")
            if int(c) == self.b and name.startswith("rage_charge_m"):
                out.append((round(e.time - self.t, 2), int(slot)))
        return out

    def info(self, start=0.0, end=99.0, name=""):
        out = []
        for e in self.tr.find("INFO", self.t + start, self.t + end):
            m = re.match(r"(\d+) (\S+) color=(\S+) scale=(\S+) skin=(\S+) speed=(\S+) owner=(\S+) team=(\S+) hp=(\S+) pos=(\S+) ang=(\S+)(?: crit=(?P<crit>\S+))? model=(?P<model>.*)$", e.rest)
            if m and m[2].startswith(name):
                out.append({"entity": int(m[1]), "class": m[2], "color": m[3], "scale": float(m[4]), "skin": int(m[5]), "speed": float(m[6]), "owner": int(m[7]), "team": int(m[8]), "hp": int(m[9]),
                            "pos": tuple(float(x) for x in m[10].split(",")), "ang": tuple(float(x) for x in m[11].split(",")), "model": m["model"], "crit": m["crit"], "time": e.time - self.t})
        return out

    def beams(self, start=-0.05, end=99.0):
        out = []
        for e in self.tr.find("BEAM", self.t + start, self.t + end):
            m = re.match(r"(\S+) color=(\S+) width=(\S+) life=(\S+) from=(\S+) to=(\S+) ents=(\S+) count=(\d+)", e.rest)
            out.append({"kind": m[1], "color": m[2], "width": float(m[3]), "life": float(m[4]), "from": tuple(map(float, m[5].split(","))), "to": tuple(map(float, m[6].split(","))), "ents": tuple(map(int, m[7].split(","))), "time": e.time - self.t})
        return out

    def texts(self, start=-0.05, end=99.0):
        return [e.rest for e in self.tr.find("TEXT", self.t + start, self.t + end)] + [e.rest for e in self.tr.find("ENTITY", self.t + start, self.t + end) if " game_text" in e.rest]

    def sounds(self, start=-0.05, end=99.0):
        return [e.rest.split(" ", 4)[-1] for e in self.tr.find("SOUND", self.t + start, self.t + end)]

    def effects(self, start=-0.05, end=99.0):
        return [r["effect"] for r in self.new("", start, end) if r["effect"] not in ("-", "")] + [e.rest.split(" ", 1)[-1] for e in self.tr.find("PARTICLE", self.t + start, self.t + end)]

    def sentry(self, entity=None):
        """States of the only Sentry Gun, or of this one"""
        gone = {int(e.rest.split()[0]) for e in self.tr.find("GONE", 0, self.t)}
        for e, states in self.tr.buildings.items():
            if entity is None and e in gone and states[-1][0] < self.t:
                continue
            if (entity is None and states[0][1]["class"] == "obj_sentrygun") or e == entity:
                return [(t - self.t, s) for t, s in states]
        return []

    def dead(self, c, start=-0.05, end=99.0):
        return any(int(e.rest.split()[0]) == c for e in self.tr.find("DEATH", self.t + start, self.t + end))

    def span_held(self, c):
        """While someone can't move"""
        return self.span(c, "movetype", lambda v: v == "0")

    # -- the usual checks
    def eq_cond(self, c, n, length, tol=0.35, who=""):
        s = self.cond(c, n)
        if not s:
            return self.ok(False, f"condition {n}{who} missing")
        if length is None:
            return self.ok(True, f"condition {n}{who}")
        return self.eq(f"condition {n}{who} s", s[1], length, tol)

    def no_cond(self, c, n, text="", start=0.0):
        return self.ok(self.cond(c, n, start, 99) is None, f"no condition {n} {text}")

    def eq_hit(self, v, damage, tol=None, what="damage", start=-0.05, end=99.0):
        d = self.dmg(v, start, end)
        return self.eq(what, d[0] if d else None, damage, tol)

    def no_hit(self, v, text="", start=-0.05, end=99.0):
        d = self.dmg(v, start, end)
        return self.ok(not d, f"no damage {text}" + (f", but {d[0]:g}" if d else ""))

    def started(self, *slots):
        got = [s for _, s in self.slots()]
        return self.ok(all(s in got for s in slots), f"started slot {', '.join(map(str, slots))}" + ("" if all(s in got for s in slots) else f", but got {got[:8]}"))

    def not_started(self, *slots):
        got = [s for _, s in self.slots()]
        return self.ok(not any(s in got for s in slots), f"slot {', '.join(map(str, slots))} not started" + (f", but got {got[:8]}" if any(s in got for s in slots) else ""))

    def when(self, slot, after, tol=0.25):
        got = [t for t, s in self.slots() if s == slot]
        return self.eq(f"slot {slot} after s", got[0] if got else None, after, tol)

    def groups(self, test, text, yes=(), no=()):
        """A part that reaches some players and not others"""
        for c, who in yes:
            self.ok(bool(test(c)), f"{text}: {who}")
        for c, who in no:
            self.ok(not test(c), f"{text} not: {who}")

    def sounds_like(self, part, start=0, end=99):
        return any(part in s.lower() for s in self.sounds(start, end))

    def eq_hit_boss(self, damage, tol=2):
        d = [h["damage"] for h in self.tr.damage(self.t, self.end, victim=self.b)]
        return self.eq("damage to the boss", d[0] if d else None, damage, tol)
