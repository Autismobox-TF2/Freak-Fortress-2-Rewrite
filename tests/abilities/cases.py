"""Collects the test cases of the parts, and writes the bosses that they need."""
import collections
import json
import os

CASES = []
HERE = os.path.dirname(os.path.abspath(__file__))
PARTS = {p["name"]: p for p in json.load(open(f"{HERE}/../../docs/parts.json", encoding="utf-8"))["parts"]}
STAGE = "150 300 450 600 750 900 1050 1200 1350"
CLASSES = "scout sniper soldier demoman medic heavy pyro spy engineer".split()
MELEE = {"scout": ("tf_weapon_bat", "190"), "sniper": ("tf_weapon_club", "193"), "soldier": ("tf_weapon_shovel", "196"), "demoman": ("tf_weapon_bottle", "191"), "medic": ("tf_weapon_bonesaw", "198"), "pyro": ("tf_weapon_fireaxe", "192"), "engineer": ("tf_weapon_wrench", "197")}
MARKS = [*range(901, 925)]


def base(name):
    """The part that an ability name belongs to: the longest one it starts with."""
    return max((p for p in PARTS if name.startswith(p)), key=len, default=None)


def _add(kind, part, settings, check, **kw):
    """With nothing=True, a case is about what must not happen. It passes when nothing happens at all, so it can't be the only one of an ability"""
    assert part in PARTS, part
    known = {s["name"] for s in PARTS[part]["settings"]}
    wrong = [k for k in settings if k not in known and k != "slot"]
    assert not wrong, f"{part} has no setting {', '.join(wrong)}"
    CASES.append({"kind": kind, "part": part, "settings": settings, "check": check, "id": len(CASES), **kw})


def case(part, settings, check, wait=1.0, do=None, stage=STAGE, pre=(), post=(), second=None, extra=None, boss_kind=None, wall=False, open=False, weak=False, from_go=False, nothing=False, **more):
    _add("action", part, settings, check, do=list(do) if do else ["slot", f"wait {wait}"], stage=stage, pre=list(pre), post=list(post), second=second, extra=extra or {}, boss_kind=boss_kind, wall=wall, open=open, weak=weak,
         from_go=from_go, cls="soldier", extra_boss={}, from_created=False, ends_round=False, alone=False, nothing=nothing, **more)


def passive(part, settings, check, do=("wait 1",), stage=STAGE, pre=(), post=(), extra=None, extra_boss=None, cls="soldier", weak=False, alone=False, from_created=False, ends_round=False, boss_kind=None, wall=False, open=False, nothing=False, **more):
    _add("passive", part, settings, check, do=list(do), stage=stage, pre=list(pre), post=list(post), second=None, extra=extra or {}, boss_kind=boss_kind, wall=wall, open=open, weak=weak, from_go=False,
         cls=cls, extra_boss=extra_boss or {}, from_created=from_created, ends_round=ends_round, alone=alone, nothing=nothing, **more)


def section(name, items, depth=1):
    tab = "\t" * depth
    out = [f'{tab}"{name}"', tab + "{"]
    for k, v in items.items():
        if isinstance(v, dict):
            out.append(section(k, v, depth + 1))
        else:
            out.append(f'{tab}\t"{k}"\t\t"{v}"')
    return "\n".join(out + [tab + "}"])


def with_plugin(name, items):
    part = base(name)
    return {**items, "plugin_name": items.get("plugin_name") or PARTS[part]["plugin"]}


class Boss:
    def __init__(self, number, kind, cls):
        self.title, self.kind, self.cls = f"PT {number}", kind, cls
        self.file, self.abilities, self.weapons, self.cases, self.next, self.sounds = f"pt_{number}", {}, {}, [], 100, {}

    def fits(self, c):
        """If the abilities that come with a case don't clash with those of another"""
        slots = {a.get("slot"): n for n, a in self.abilities.items() if n in self.extras}
        for n, a in c["extra"].items():
            if n in self.abilities and self.abilities[n] != with_plugin(n, a):
                return False
            if n not in self.abilities and a.get("slot") in slots:
                return False
        if c["part"] == "rage_target_sound" and self.sounds:  # A sound has one slot
            return False
        return self.kind == c["boss_kind"]

    extras = ()

    def add(self, c):
        self.extras = set(self.extras) | set(c["extra"])
        n = len(self.cases)
        c["name"], c["boss"] = c["part"], self
        if c["kind"] == "action":
            c["name"] = c["part"] if c["part"] == "rage_danmaku_teleport" else f"{c['part']}_{chr(97 + n // 26)}{chr(97 + n % 26)}"  # The plugin looks for that exact name
        settings = dict(c["settings"])
        if c["kind"] == "action":
            c["slot"] = int(settings.get("slot", self.next))
            settings["slot"] = str(c["slot"])
            self.next += 1
        self.abilities[c["name"]] = with_plugin(c["part"], settings)
        if c["part"] == "rage_target_sound":
            self.sounds.setdefault("sound_target", {})["weapons/explode1.wav"] = str(c["slot"])
        if c["second"]:
            part, more = c["second"]
            c["slot2"] = self.next
            self.abilities[f"{part}_{chr(97 + n // 26)}{chr(97 + n % 26)}_2"] = with_plugin(part, {**more, "slot": str(self.next)})
            self.next += 1
        for name, a in c["extra"].items():
            self.abilities[name] = with_plugin(name, a)
        self.weapons.update(c["extra_boss"])
        self.cases.append(c)

    def config(self):
        melee, index = MELEE[self.cls]
        items = {"name": self.title, "class": self.cls, "health_formula": "30000", "ragedamage": "1900", "maxspeed": "340", "triple": "0", "crits": "0", "sound_block_vo": "0", "fversion": "2"}
        if self.kind == "lives":
            items["lives"] = "3"
        if self.cls == "soldier":
            items["tf_weapon_shotgun_soldier"] = {"index": "10", "clip": "6", "ammo": "32"}
        items.update(self.weapons)
        items[melee] = {"index": index}
        for s in MARKS:
            items[f"rage_charge_m{s}"] = {"slot": str(s), "amount": "0", "plugin_name": PARTS["rage_charge"]["plugin"]}
        items.update(self.abilities)
        if self.kind == "sounds":
            items.update({"sound_danmaku_teleport": {"weapons/explode4.wav": ""}, "sound_teleport_aim": {"weapons/explode5.wav": ""}, "sound_hold_button": {"weapons/explode3.wav": ""}, "sound_hold_button_loop": {"weapons/explode5.wav": ""}, "sound_action_jump": {"weapons/explode3.wav": ""}, "sound_action_attack": {"weapons/explode4.wav": ""},
                          "sound_action_kill": {"weapons/explode5.wav": ""}, "sound_slow_time": {"weapons/explode2.wav": ""}, "sound_slow_time_end": {"weapons/explode6.wav": ""}, "sound_picture": {"weapons/explode7.wav": ""}, "sound_hammer_hit": {"weapons/explode5.wav": ""}, "sound_hammer_miss": {"weapons/explode7.wav": ""}, "sound_hold_end": {"weapons/explode4.wav": ""},
                          "sound_bgm": {"ui/gamestartup1.mp3": {"time": "60"}}})
        for k, v in self.sounds.items():
            items[k] = v
        return section("character", items, 0) + "\n"


def bosses(cases):
    """Actions share a boss where they can. A passive part, and what works without its slot, has a boss of its own."""
    out, open_ = [], collections.defaultdict(list)
    for c in cases:
        single = c["kind"] == "passive" or c["from_go"] or "slot" in c["settings"] or any(n.startswith("special_") for n in c["extra"])
        place = None
        if not single:
            place = next((b for b in open_[c["boss_kind"]] if b.fits(c) and len(b.cases) < 25), None)
        if place is None:
            place = Boss(len(out) + 1, c["boss_kind"], c["cls"])
            out.append(place)
            if not single:
                open_[c["boss_kind"]].append(place)
        place.add(c)
    return out
