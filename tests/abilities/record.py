"""Reads what ff2_ability_cases.sp writes: who changed, when and how."""
import bisect
import collections
import math
import re

Event = collections.namedtuple("Event", "time kind rest")


class Trace:
    def __init__(self):
        self.events = []
        self.history = collections.defaultdict(lambda: ([], []))  # (client, key) -> times, values
        self.buildings = collections.defaultdict(list)            # entity -> [(time, {key: value})]
        self.entities = {}                                        # entity -> newest record
        self.created = []
        self.now = 0.0
        self.keeper = 0

    def feed(self, line):
        time, _, rest = line.partition(" ")
        kind, _, rest = rest.partition(" ")
        try:
            time = float(time)
        except ValueError:
            return
        self.now = time
        event = Event(time, kind, rest)
        self.events.append(event)
        if kind == "PLAYER":
            client, key, value = (rest + " ").split(" ", 2)
            self._add(int(client), key, time, value.strip())
        elif kind in ("MOVE", "ANGLES"):
            client, *numbers = rest.split()
            self._add(int(client), kind.lower(), time, tuple(float(n) for n in numbers))
        elif kind == "BUILDING":
            entity, name, *parts = rest.split()
            self.buildings[int(entity)].append((time, {"class": name, **dict(p.split("=", 1) for p in parts)}))
        elif kind == "ENTITY":
            found = re.match(r"(\d+) (\S+) owner=(-?\d+) team=(-?\d+) parent=(-?\d+) speed=(\S+) pos=(\S+) name=(.*?) effect=(\S+) model=(.*)$", rest)
            if found:
                record = {"entity": int(found[1]), "class": found[2], "owner": int(found[3]), "team": int(found[4]), "parent": int(found[5]), "speed": float(found[6]),
                          "pos": tuple(float(n) for n in found[7].split(",")), "name": found[8], "effect": found[9], "model": found[10], "time": time, "end": None}
                self.created.append(record)
                self.entities[record["entity"]] = record
        elif kind == "GONE":
            record = self.entities.pop(int(rest), None)
            if record:
                record["end"] = time

    def _add(self, client, key, time, value):
        times, values = self.history[client, key]
        times.append(time)
        values.append(value)

    def at(self, client, key, time, default=None):
        times, values = self.history.get((client, key), ((), ()))
        place = bisect.bisect_right(times, time)
        return values[place - 1] if place else default

    def between(self, client, key, start, end):
        """[(time, value)], with what it was at the start first."""
        times, values = self.history.get((client, key), ((), ()))
        low, high = bisect.bisect_right(times, start), bisect.bisect_right(times, end)
        return ([(start, values[low - 1])] if low else []) + list(zip(times[low:high], values[low:high]))

    def find(self, kind, start, end):
        return [e for e in self.events if e.kind == kind and start <= e.time <= end]

    def new(self, start, end, name="", owner=None):
        return [r for r in self.created if start <= r["time"] <= end and r["class"].startswith(name) and (owner is None or r["owner"] == owner)]

    def alive(self, client, time):
        return self.at(client, "alive", time) == "1"

    def clients(self):
        return sorted({c for c, k in self.history if k == "team"})

    def distance(self, one, two, time):
        a, b = self.at(one, "move", time), self.at(two, "move", time)
        return math.dist(a[:3], b[:3]) if a and b else 0.0

    def group(self, boss, group, time, distance=None):
        """The living players of a group. Those close to the limit are left out, they could be either side."""
        if group == "boss":
            return [boss]
        team = self.at(boss, "team", time)
        found = [c for c in self.clients() if c != boss and c != self.keeper and self.alive(c, time) and (self.at(c, "team", time) == team) == (group == "allies")]
        if distance is not None:
            found = [c for c in found if self.distance(c, boss, time) <= distance - 30]
        return found

    def conditions(self, client, time):
        return set(filter(None, (self.at(client, "cond", time) or "").split(",")))

    def span(self, client, key, test, start, end, within=1.0):
        """When a value first passes a test after the start, and when it no longer does: (begin, finish). finish is None if it still does."""
        begin = None
        for time, value in self.between(client, key, start, end):
            if begin is None:
                if test(value):
                    if time > start + within:
                        return None
                    begin = time
            elif not test(value):
                return begin, time
        return (begin, None) if begin is not None else None

    def damage(self, start, end, attacker=None, victim=None):
        found = []
        for e in self.find("DAMAGE", start, end):
            v, a, amount, kind, custom, index, name = e.rest.split(" ", 6)
            if (attacker is None or int(a) == attacker) and (victim is None or int(v) == victim):
                found.append({"time": e.time, "victim": int(v), "attacker": int(a), "damage": float(amount), "type": int(kind), "custom": int(custom), "weapon": int(index), "by": name})
        return found
