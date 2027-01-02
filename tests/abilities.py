#!/usr/bin/env python3
"""Uses every ability with bots, and measures if it does what its settings say. See "Abilities" in tests/README.md.

Usage: python3 tests/abilities.py FOLDER [ability or number...] [--since origin/main] [--servers 2] [--share 1/6]
       python3 tests/abilities.py --list

FOLDER is where the server goes, the same one as for tests/run.py. Without names it tests everything, which takes
more than an hour. --since only tests the abilities of the plugins that changed since that commit. --servers 2 uses two
servers at the same time. --share 1/6 takes the first of six equal parts. --list needs no server. It shows which abilities have no case, and fails for a case that
passes when nothing happens, unless it has nothing=True.
A case that goes wrong gets three more tries from a clean start, because bots don't always stand still. An ability that
is broken fails all four. It names the cases that needed more than two, so that someone can make those steadier.
"""
import argparse
import json
import math
import os
import pathlib
import re
import shutil
import subprocess
import sys
import threading
import time
from concurrent.futures import ThreadPoolExecutor

import run

sys.path.insert(0, str(run.REPO / "tests/abilities"))
import cases
from measure import Ctx
from record import Event, Trace

FOLDER = run.REPO / "tests/abilities"
MAP = "arena_bosstest"
BOTS = 12
TIMEOUT = 40 * 60
TRIES = 1
CLASSES = cases.CLASSES
SETTINGS = run.SETTINGS.split("host_timescale")[0] + "mp_maxrounds 0\nmp_winlimit 0\nmp_teams_unbalance_limit 0\n"
ERROR_LOG = re.compile(r"^L [\d/]+ - [\d:]+: ")


class Server:
    """Sends commands to the console of the server, and reads what ff2_ability_cases.sp writes while it writes it"""

    def __init__(self, folder, sm, name):
        self.folder, self.sm, self.name = folder, sm, name
        self.trace, self.lines, self.seen, self.state = Trace(), [], threading.Condition(), {}
        self.count, self.errors_read = 0, 0
        start = f"exec ./srcds_linux -game tf -console -insecure -nomaster -norestart -port 27015 +ip 0.0.0.0 +sv_lan 1 +exec bots.cfg +maxplayers 24 +map {MAP}"
        subprocess.run(["docker", "network", "create", "--internal", name], stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
        command = ["docker", "run", "--rm", "-i", "--name", name, "--network", name, "--security-opt", "seccomp=unconfined", "--user", f"{os.getuid()}:{os.getgid()}", "-e", "HOME=/server", "-e", "LD_LIBRARY_PATH=/server:/server/bin",
                   "-v", f"{folder}:/server", "-w", "/server", "--entrypoint", "script", run.IMAGE, "-qefc", start, "/dev/null"]
        self.process = subprocess.Popen(command, stdin=subprocess.PIPE, stdout=open(folder / "console.log", "wb"), stderr=subprocess.STDOUT)
        threading.Thread(target=self.read, daemon=True).start()

    def read(self):
        path, rest = self.sm / "logs/ff2_ability_cases.log", ""
        while not path.exists():
            time.sleep(0.2)
        with open(path, encoding="utf-8", errors="replace") as file:
            while self.process.poll() is None:
                new = file.read()
                if not new:
                    if path.stat().st_size < file.tell():  # The plugin started again, with an empty file
                        file.seek(0)
                    time.sleep(0.01)
                    continue
                *lines, rest = (rest + new).split("\n")
                with self.seen:
                    for line in lines:
                        self.add(line)
                    self.seen.notify_all()

    def add(self, line):
        parts = line.split(" ", 2)
        if len(parts) > 2 and parts[1] == "SYNC":
            word, *rest = parts[2].split(" ")
            self.trace.now = float(parts[0])
            if word.startswith("NOTE"):
                self.trace.events.append(Event(float(parts[0]), "NOTE", word[4:]))
            self.state = {**dict(p.split("=", 1) for p in rest), "word": word, "time": float(parts[0])}
        else:
            self.trace.feed(line)
        self.lines.append(line)

    def send(self, *commands):
        self.process.stdin.write("".join(c + "\n" for c in commands).encode())
        self.process.stdin.flush()

    def sync(self, limit=15):
        """Waits until everything that happened so far is read. Gives the state of the round, or nothing if the server doesn't answer"""
        self.count += 1
        word = f"s{self.count}"
        self.send(f"at_sync {word}")
        end = time.time() + limit
        with self.seen:
            while self.state.get("word") != word:
                if not self.seen.wait(max(0.01, end - time.time())) or time.time() > end:
                    return {}
        return self.state

    def wait(self, seconds):
        """Waits this long in the time of the game"""
        state = self.sync()
        if not state:
            raise TimeoutError("the server does not answer")
        until, limit = state["time"] + seconds, time.time() + seconds * 3 + 20
        while state["time"] < until:
            time.sleep(min(0.5, max(0.03, (until - state["time"]) * 0.9)))
            state = self.sync() or state
            if time.time() > limit:
                raise TimeoutError("the game stands still")

    def fresh(self):
        with self.seen:
            self.trace, self.lines = Trace(), []
        return self.trace

    def errors(self):
        """What is new in SourceMod's error log"""
        lines = [ERROR_LOG.sub("", line) for path in sorted((self.sm / "logs").glob("errors_*.log")) for line in path.read_text(errors="replace").splitlines()]
        new, self.errors_read = lines[self.errors_read:], len(lines)
        return list(dict.fromkeys(line for line in new if line and not line.startswith(("SourceMod error session started", "Info (map ", "Error log file session closed"))))

    def start(self):
        """Loads the plugins in the right order, and adds the bots"""
        for _ in range(60):
            state = self.sync(3)
            if state or self.process.poll() is not None:
                break
        else:
            raise TimeoutError("the server did not start")
        self.send("sv_cheats 1", "tf_bot_kick all")
        time.sleep(1)
        # Plugins see the buttons of a player in the order they were loaded, so this one has to come before the abilities
        for plugin in ("ff2_ability_cases", *sorted(p.stem for p in (self.sm / "plugins").glob("ff2r_*.smx"))):
            self.send(f"sm plugins unload {plugin}", f"sm plugins load {plugin}")
        time.sleep(2)
        for i in range(BOTS):
            self.send(f"bot -team {'blue' if i == 0 else 'red'} -class soldier")
            time.sleep(0.15)
        self.send("mp_waitingforplayers_cancel 1", "at_puppets 1")

    def stop(self):
        subprocess.run(["docker", "kill", self.name], stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
        self.process.wait()
        subprocess.run(["docker", "network", "rm", self.name], stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)


class Runner:
    """Puts everyone in place for a case, does its steps and looks at what happened"""
    def __init__(self, server):
        self.s = server
        self.b = self.a = self.k = 0
        self.e = []
        self.boss = None

    def do(self, *commands):
        self.s.send(*commands)

    def roles(self, cls):
        """Everyone alive, on the right team and as the right class, and no boss at all"""
        with self.s.seen:
            self.s.lines = []
        self.do(f"px_setup {CLASSES.index(cls) + 1}")
        self.s.sync()
        found = [l for l in self.s.lines if " ROLES" in l]
        ids = [int(x) for x in found[-1].split()[2:]] if found else []
        if len(ids) < 12:
            raise RuntimeError(f"only {len(ids)} bots")
        self.b, self.a, self.k, *self.e = ids
        self.boss = None

    def round(self, limit=150):
        end = time.time() + limit
        self.do("host_timescale 10")
        while time.time() < end:
            state = self.s.sync()
            if state and state["round"] == "7" and state["waiting"] == "0" and int(state["red"]) >= 3:
                self.do("host_timescale 1")
                return True
            time.sleep(0.3)
        self.do("host_timescale 1")
        return False

    def become(self, boss):
        self.do(f'ff2_makeboss "#{self.userid}" "{boss.title}" 3')
        self.s.wait(0.25)
        t = self.s.trace
        got = t.at(self.b, "boss", t.now)
        if got != boss.title:
            raise RuntimeError(f"could not become {boss.title}, is {got}")
        self.boss = boss

    def stage(self, c, first=False):
        names = f"{self.b}"
        self.do("at_puppets 1", "at_clear", *(f"at_look {client} 0" for client in (self.a, *self.e)))
        self.do(f"px_ally {self.a} {self.b}")  # Or the ally is staged as an enemy
        self.do(f"at_stage {names} {c['stage']}", f"at_look {names} 0")
        self.do(f"px_ally {self.a} {self.b}", "px_melee")
        self.do("px_health " + ("0" if c["weak"] else "3000"))
        self.do(f"px_calm {self.b}")
        self.s.wait(0.5 if first else 0.3)
        if c["wall"]:
            self.do(f"at_wall {self.b} 0")
            self.s.wait(0.2)

    def fill(self, command):
        names = {"title": getattr(self.boss, "title", ""), "ub": getattr(self, "userid", 0), "b": self.b, "a": self.a, "k": self.k, **{f"e{i}": e for i, e in enumerate(self.e)}}
        return re.sub(r"\{(\w+)\}", lambda m: str(names[m[1]]), command)

    def steps(self, steps, c):
        for step in steps:
            if step.startswith("wait "):
                self.s.wait(float(step[5:]))
            elif step.startswith("until "):  # Seconds of the game since the ability started
                self.s.sync(); t = self.s.trace; began = next((e.time for e in t.find("ABILITY", 0, 1e12) if e.rest.startswith(f"{self.b} {c['name']} ")), t.now)
                self.s.wait(max(0.1, began + float(step[6:]) - t.now))
            elif step == "nextround":
                for _ in range(60):
                    if (self.s.sync() or {}).get("round") != "7": break
                    self.s.wait(0.5)
                self.s.wait(2); self.round(); self.do("at_puppets 1", "px_say ROUND"); self.boss = None
            elif step == "slot":
                self.do(f"at_slot {self.b} {c['slot']}")
            elif step == "slot2":
                self.do(f"at_slot {self.b} {c['slot2']}")
            elif step in ("go", "go2"):
                self.do("px_say " + step.upper())
            elif step == "aimsentry":
                self.do(f"at_look {self.b} 0", f"px_face {self.b} 0 0")
            else:
                self.do(self.fill(step))

    def alive(self):
        t = self.s.trace
        return bool(self.boss) and t.at(self.b, "alive", t.now) == "1" and t.at(self.b, "boss", t.now) == self.boss.title

    def run(self, c):
        boss = c["boss"]
        state = self.s.sync()
        if not state:
            raise TimeoutError("the server does not answer")
        if state["round"] != "7":
            self.boss = None
            if not self.round():
                raise RuntimeError("no round started")
        fresh = self.boss is not boss or not self.alive()
        if fresh or c.get("dirty"):
            self.roles(boss.cls)
            self.s.fresh()
            self.do("at_record 0", "at_record 1", "at_names")
            self.s.sync()
            self.userid = self.ids().get(self.b, self.b)
            if c["from_created"]:
                self.stage(c, True)
                self.s.fresh()
                self.do("at_record 0", "at_record 1")
            self.become(boss)
        else:
            self.s.fresh()
            self.do("at_record 0", "at_record 1")
        if not c["from_created"]:
            self.stage(c, fresh)
        if c["alone"] or c["ends_round"]:
            self.do(f"px_kill {self.a}")
            self.s.wait(0.1)
        self.steps(c["pre"], c)
        self.s.sync()
        self.steps(c["do"], c)
        self.s.sync()
        t = self.s.trace
        t.keeper = self.k
        self.do("at_record 0")
        name = c["name"] if c["kind"] == "action" and not c["from_go"] else "-"
        x = Ctx(t, self.b, self.e, self.a, name, t.now)
        if c["from_created"]:
            x.t = next((e.time for e in t.events if e.kind == "CREATED"), x.t)
        if c["nothing"]:  # Nothing happened because of the ability, and not because a step went wrong
            for command, kind in (("px_hit", "HIT"), ("at_press", "PRESS")):
                wanted = sum(step.startswith(command + " ") for step in [*c["pre"], *c["do"]])
                if len(t.find(kind, 0, 1e12)) < wanted:
                    x.ok(False, f"{command} did not work")
        if name != "-" and not x.uses:
            x.ok(False, "the ability did not start")
        try:
            c["check"](x)
        except Exception as error:
            x.ok(False, f"the check broke: {type(error).__name__}: {error}")
        self.steps(c["post"], c)
        if c["ends_round"]:
            self.boss = None
        return x

    def ids(self):
        out = {}
        for e in self.s.trace.find("USERID", 0, 1e12):
            client, user = e.rest.split()
            out[int(client)] = int(user)
        return out


# What has to be different for bots: plugin, in which function, what is there and what it has to be
FOR_BOTS = (
    # Plugins don't send texts and shakes to bots, and nobody would get one here
    ("ff2r_effect_abilities", "void ShowText(", "if(IsFakeClient(target))", "if(IsClientSourceTV(target))"),
    ("ff2r_effect_abilities", "Action OnFootstep(", "!IsClientInGame(target) || IsFakeClient(target) ||", "!IsClientInGame(target) ||"),
    ("ff2r_effect_abilities", "Action OnFootstep(", "USERMSG_BLOCKHOOKS", "0"),
    # A bot casts a spell of its menu at a random moment, which would mix with the buttons that a case presses
    ("ff2r_spellmenu_abilities", "Action Timer_MenuTick(", "IsFakeClient(client) && GetURandomFloat() < 0.1", "IsFakeClient(client) && GetURandomFloat() < 0.0"),
)


def prepare(work):
    """Makes those changes, only in the copy that gets compiled"""
    for plugin, function, old, new in FOR_BOTS:
        path = work / f"addons/sourcemod/scripting/{plugin}.sp"
        text = path.read_text(encoding="utf-8-sig")
        start = text.find("\n" + function)
        place = text.find(old, start)
        if start < 0 or not 0 <= place < text.index("\n}", start):
            sys.exit(f"{function.split()[-1][:-1]} in {plugin}.sp changed. Change FOR_BOTS in tests/abilities.py too")
        path.write_text(text[:place] + new + text[place + len(old):], encoding="utf-8")


def compile_and_install(folder):
    run.download_game(folder)
    sm = run.download_sourcemod(folder, False)
    plugins = run.compile_plugins(folder / "build", sm / "scripting/spcomp64", {"freak_fortress_2": "addons/sourcemod/scripting/freak_fortress_2.sp", "ff2_ability_cases": "tests/scripting/ff2_ability_cases.sp"}, prepare)
    run.install(folder, sm, plugins)
    return sm


def install_cases(folder, sm, bosses):
    """A boss for every group of cases, and the map: an open floor with a wall, without anything in the way"""
    tf, configs, data = folder / "tf", sm / "configs/freak_fortress_2", sm / "data/freak_fortress_2"
    shutil.copy(run.REPO / f"tests/map/{MAP}.bsp", tf / "maps")
    (tf / "cfg/sourcemod/map-cfg").mkdir(parents=True, exist_ok=True)
    shutil.copy(run.REPO / f"tests/map/{MAP}.cfg", tf / "cfg/sourcemod/map-cfg")
    (tf / "cfg/server.cfg").write_text(SETTINGS)
    shutil.rmtree(configs)
    configs.mkdir()
    for boss in bosses:
        (configs / f"{boss.file}.cfg").write_text(boss.config())
    names = "".join(f'\t\t"{boss.file}"\t""\n' for boss in bosses)
    (data / "characters.cfg").write_text('"1"\n{\n\t"name"\t"Tests"\n\t"bosses"\n\t{\n' + names + "\t}\n}\n")
    # Weapons that are stronger against bosses would change every measured hit
    for path in data.glob("weapons*.cfg"):
        path.write_text(re.sub(r'("damage vs bosses"\s+)"[^"]*"', r'\1"1.0"', path.read_text(encoding="utf-8")), encoding="utf-8")


def copy_server(folder, copy):
    """Another server that shares the files of the game, so it takes little space"""
    shutil.rmtree(copy, ignore_errors=True)
    ours = {"build", "abilities", "console.log", *(path.name for path in folder.glob("server?*") if path.is_dir())}
    own = {folder / "tf/addons", folder / "tf/cfg"}
    shutil.copytree(folder, copy, copy_function=os.link, symlinks=True, ignore=lambda where, names: [n for n in names if pathlib.Path(where) == folder and n in ours or pathlib.Path(where) / n in own])
    for path in own:
        shutil.copytree(path, copy / path.relative_to(folder))
    return copy


def passes_with_nothing(c):
    """If a case is right when everyone stands still, and the ability does nothing at all"""
    t, boss, ally, keeper, enemies = Trace(), 1, 2, 3, list(range(4, 13))
    for i in (boss, ally, keeper, *enemies):
        t.feed(f"0.0 PLAYER {i} team {3 if i in (boss, ally) else 2}")
        kind = enemies.index(i) if i in enemies else CLASSES.index("soldier")
        melee, number = cases.MELEE.get(CLASSES[kind], ("tf_weapon_fists", "5"))
        known = {"alive": 1, "class": kind + 1, "hp": 3000, "maxhp": 3000, "lives": 1, "rage": "0.0", "boss": c["boss"].title if i == boss else "-", "speed": 300, "cond": "", "glow": 0, "scale": "1.00", "movetype": 2, "gravity": "1.00",
                 "model": "models/player/soldier.mdl", "weapons": " ".join([*["tf_weapon_shotgun:10:6/32"] * (1 if i == boss else 2), f"{melee}:{number}:-1/0"]), "active": f"{melee}:{number}", "overlay": "", "color": "255,255,255,255,0", "fog": -1, "skin": "0:0:0",
                 "meters": "cloak 50 uber 0 charge 0 hype 0 rage 0 metal 200", "attack": 1, "fov": 0, "blocked": 0, "ground": 1, "minion": int(i == ally), "target": 0}
        for key, value in known.items():
            t.feed(f"0.0 PLAYER {i} {key} {value}")
        t.feed(f"0.0 MOVE {i} {150 * (i - 1)} 0 0 0 0 0")
        t.feed(f"0.0 ANGLES {i} 0 0 0")
    t.feed("1.0 NOTE GO")
    name = c["name"] if c["kind"] == "action" and not c["from_go"] else "-"
    if name != "-":
        t.feed(f"1.0 ABILITY {boss} {name} {c['slot']}")
    t.now, t.keeper = 10.0, keeper
    x = Ctx(t, boss, enemies, ally, name, t.now)
    try:
        c["check"](x)
    except Exception:  # It looks for something that isn't there, so it can't pass
        return False
    return not x.fails


def show_list():
    """What has a case, and which cases prove nothing"""
    cases.bosses(cases.CASES)
    wrong, proven = [], set()
    for c in cases.CASES:
        empty = passes_with_nothing(c)
        if not empty:
            proven.add(c["part"])
        if empty != c["nothing"]:
            wrong.append(f"{c['part']} ({c['id']}) with {json.dumps(c['settings'], ensure_ascii=False)[:200]} " + ("passes when nothing happens. Measure what it does, or add nothing=True if it is about what must not happen" if empty else "has nothing=True, but fails when nothing happens. Remove it"))
    have = {c["part"] for c in cases.CASES}
    wrong += [f"{part} only has cases that pass when nothing happens" for part in sorted(have - proven)]
    print(f"{len(cases.CASES)} cases for {len(have)} of {len(cases.PARTS)} abilities. Without: {', '.join(sorted(set(cases.PARTS) - have))}")
    sys.exit("\n".join(["", "These cases prove nothing:", *wrong]) if wrong else 0)


SCRIPTING = run.REPO / "addons/sourcemod/scripting"
# The abilities are in the plugins, and these decide how all of them get tested
SHARED = re.compile(r"(tests/(abilities(/|\.py)|map/|scripting/ff2_ability_cases|run\.py|bots\.cfg)|\.github/(setup|optional)\.sh|\.github/workflows/abilities\.yml|addons/)")


def included(path, seen):
    """This file, and every file of this repository that it includes"""
    if path not in seen and path.exists():
        seen.add(path)
        for name in re.findall(r'^\s*#(?:try)?include\s+["<]([^">]+)[">]', path.read_text(encoding="utf-8-sig"), re.M):
            name += "" if name.endswith((".sp", ".inc")) else ".inc"
            for folder in (path.parent, SCRIPTING, SCRIPTING / "include"):
                included(folder / name, seen)
    return seen


def touched(files):
    """The cases that use a plugin that one of these files is part of. All of them for what every plugin uses"""
    files = [file for file in files if not file.endswith(".md")]
    parts_of = {path.stem: {str(f.resolve().relative_to(run.REPO)) for f in included(path, set())} for path in SCRIPTING.glob("ff2r_*.sp")}
    of_plugins = set.union(*parts_of.values())
    if any(SHARED.match(file) and file not in of_plugins and not file.startswith("addons/sourcemod/translations/") for file in files):
        return cases.CASES
    plugins = {plugin for plugin, its in parts_of.items() if its & set(files)}
    return [c for c in cases.CASES if plugins & {cases.PARTS[cases.base(name)]["plugin"] for name in (c["part"], *c["extra"], *([c["second"][0]] if c["second"] else []))}]


def play(folder, sm, bosses, results, name):
    """Does the cases of these bosses on one server. Gives how many it did, and what went wrong"""
    install_cases(folder, sm, bosses)
    server = Server(folder, sm, name)
    end, failed, done = time.time() + max(TIMEOUT, sum(len(boss.cases) for boss in bosses) * 300), [], 0
    try:
        server.start()
        runner = Runner(server)
        for c in [dict(c) for boss in bosses for c in boss.cases] * 15:
            if time.time() > end or server.process.poll() is not None:
                failed.append("The server stopped" if server.process.poll() is not None else "It took too long")
                break
            server.errors()
            began, problem, x, errors = time.time(), "", None, []
            for attempt in range(TRIES):
                try:
                    x, problem = runner.run(c), ""
                except (TimeoutError, RuntimeError, IndexError, KeyError, BrokenPipeError) as error:
                    problem = f"{type(error).__name__}: {error}"
                errors += server.errors()
                if x and not problem and not x.fails or errors:
                    break
                c["dirty"] = True  # Another try, from a clean start
                runner.boss = None
            done += 1
            wrong = [*(x.fails if x else []), *([problem] if problem else []), *errors]
            settings = json.dumps(c["settings"], ensure_ascii=False)
            with open(results / "results.jsonl", "a", encoding="utf-8") as file:
                file.write(json.dumps({"id": c["id"], "part": c["part"], "settings": c["settings"], "wrong": wrong, "measured": x.log if x else [], "tries": attempt + 1, "seconds": round(time.time() - began, 1)}, ensure_ascii=False) + "\n")
            if done % 50 == 0:
                print(f"{name}: {done} cases done", flush=True)
            if not wrong and attempt > 1:
                print(f"{c['part']} ({c['id']}) needed {attempt + 1} tries", flush=True)
            if wrong:
                failed.append(f"{c['part']} ({c['id']}) with {settings}: " + "; ".join(wrong))
                print("FAIL", failed[-1][:600], "\n     measured:", "; ".join(x.log if x else [])[:1500], flush=True)
                (results / f"{c['id']}.log").write_text("\n".join(server.lines), encoding="utf-8")
    finally:
        server.stop()
    return done, failed


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("folder", type=pathlib.Path, nargs="?")
    parser.add_argument("only", nargs="*", default=[], help="abilities or numbers of cases")
    parser.add_argument("--share", default="1/1")
    parser.add_argument("--servers", type=int, default=1)
    parser.add_argument("--since")
    parser.add_argument("--list", action="store_true")
    parser.add_argument("--plan", action="store_true", help=argparse.SUPPRESS)  # Only says how many parts there are, for GitHub
    options = parser.parse_args()
    for path in sorted(FOLDER.glob("cases_*.py")):
        __import__(path.stem)

    if options.list:
        show_list()
    if options.plan:  # There is no folder then
        options.only = [str(options.folder), *options.only] if options.folder else []
    unknown = [name for name in options.only if name not in cases.PARTS and not name.isdigit()]
    if unknown:
        sys.exit(f"There is no ability {', '.join(unknown)}")
    wanted = cases.CASES
    if options.since:
        wanted = touched(subprocess.run(["git", "diff", "--name-only", options.since, "HEAD"], cwd=run.REPO, capture_output=True, text=True, check=True).stdout.splitlines())
    wanted = [c for c in wanted if not options.only or c["part"] in options.only or str(c["id"]) in options.only]
    if not wanted and not options.since:
        sys.exit("No case has these names or numbers")
    bosses = cases.bosses(wanted)
    if options.plan:
        count = min(8, len(bosses), math.ceil(len(wanted) / 130))
        print(f"parts={json.dumps([f'{i + 1}/{count}' for i in range(count)])}")
        return
    share, shares = map(int, options.share.split("/"))
    bosses = bosses[share - 1::shares]
    total = sum(len(boss.cases) for boss in bosses)
    servers = max(1, min(options.servers, len(bosses)))
    print(f"{total} cases with {len(bosses)} bosses on {servers} server{'s' if servers > 1 else ''}", flush=True)
    if options.since and not total:
        return

    folder = options.folder.resolve()
    sm = compile_and_install(folder)
    results = folder / "abilities"
    shutil.rmtree(results, ignore_errors=True)
    results.mkdir()
    folders = [folder, *(copy_server(folder, folder / f"server{i}") for i in range(2, servers + 1))]
    with ThreadPoolExecutor(servers) as pool:
        plays = [pool.submit(play, each, each / sm.relative_to(folder), bosses[i::servers], results, f"ff2-tests-{i + 1}") for i, each in enumerate(folders)]
    done, failed = sum(p.result()[0] for p in plays), [line for p in plays for line in p.result()[1]]
    for copy in folders[1:]:
        shutil.copy(copy / "console.log", folder / f"console-{copy.name}.log")
        shutil.rmtree(copy)
    print(f"\n{done - len([f for f in failed if '(' in f])} of {total} cases passed" + ("" if not failed else f", {len(failed)} went wrong:\n" + "\n".join(f[:600] for f in failed)))
    sys.exit(1 if failed or done < total else 0)


if __name__ == "__main__":
    main()
