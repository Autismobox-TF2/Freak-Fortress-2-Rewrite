#!/usr/bin/env python3
"""Runs every test that GitHub runs on a pull request, on your own computer. Run it after your last commit, and
paste what it prints at the end under "## Proof" in your pull request.

Usage: python3 tools/test_pr.py [FOLDER] [--servers 2]

FOLDER is where the TF2 server goes, about 5 GB. ~/ff2-tests when left out. What is already there isn't downloaded again.
--servers     how many servers use the abilities at the same time. Each needs two cores and 2 GB of memory. Left out, it
              takes what your computer can handle, up to 4

It needs Linux (on Windows: WSL), Git, Python 3.12 or newer, wget and Docker. Docker isn't needed when your pull
request only changes documents. That takes a minute. With other changes it takes 15 minutes to an hour, because a change
in the core or in something shared tests every ability. It tests a copy of your last commit, so you can go on with your
work meanwhile.
"""
import argparse
import os
import platform
import re
import shutil
import subprocess
import sys
import time
from datetime import date
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
MAIN = "https://github.com/Autismobox-TF2/Freak-Fortress-2-Overtime.git"
# The names that the checks have on GitHub. check_names() fails when GitHub has one that isn't here
COMPILE = {"Compile with SourceMod 1.12.x": "1.12", "Compile with SourceMod 1.13.X": "1.13"}
DESCRIPTIONS, COMPARE = "Descriptions and code", "Nothing old is gone"
TESTS = {"Tests, with recommended plugins": [], "Tests, without other plugins": ["--minimal"]}
ABILITIES, TEXT = "Abilities", "Text of the pull request"
NAMES = [DESCRIPTIONS, COMPARE, *COMPILE, *TESTS, ABILITIES, TEXT]
HELPERS = {"Look for changes to test", "Look for abilities to test", "${{ matrix.name }}", "Abilities, part ${{ matrix.part }}", "Tests"}


def git(*words, cwd=ROOT, check=True):
    done = subprocess.run(["git", *words], cwd=cwd, capture_output=True, text=True)
    if check and done.returncode:
        sys.exit(f"git {' '.join(words)} went wrong:\n{done.stderr}")
    return done.stdout.strip() if done.returncode == 0 else ""


# The steps of those checks that this script does too, and the ones that only get a computer at GitHub ready or keep logs
STEPS = {"Install Checkout", "Install Setup SP ${{ matrix.sm-version }}", "Get GitHub Env", "Install Misc", "Minimum Compile ${{ matrix.sm-version }}", "Install Optional Includes", "Full Compile ${{ matrix.sm-version }}", "Check the Packages",
         "Check Abilities and Settings", "Check Code", "Check That Nothing Is Gone", "Look at the Changed Files", "Run Tests", "Keep Logs", "Look at the Results", "Look for Cases That Prove Nothing", "Choose the Cases", "Use the Abilities"}


def check_names(root=ROOT):
    """So that a check, a step or a script that is added to GitHub can't be forgotten here"""
    known, mine = set(NAMES) | HELPERS, Path(__file__).read_text(encoding="utf-8")
    for path in sorted((root / ".github/workflows").glob("*.y*ml")):
        text = path.read_text(encoding="utf-8")
        start = re.search(r"""^["']?on["']?:.*(\n([ #-].*)?)*""", text, re.M)  # One line, a list or a part with settings
        if not start or not re.search(r"\bpull_request", re.sub("#.*", "", start[0])):
            continue
        for job in re.split(r"^  (?=[\w-]+:$)", text[text.index("\njobs:"):], flags=re.M)[1:]:
            name = re.search(r"^    name: (.+)$", job, re.M)
            name = name[1] if name else job.split(":")[0]
            names = [name.replace("${{ matrix.sm-version }}", v) for v in re.findall(r"'([^']+)'", re.search(r"sm-version: \[(.*)\]", job)[1])] if "matrix.sm-version }}" in name else [name]
            for one in names:
                if one not in known:
                    sys.exit(f'GitHub has a check "{one}" in {path.name} that tools/test_pr.py doesn\'t know. Add it here too')
            if name == TEXT:
                continue
            steps = [step[6:].splitlines()[0].strip() if step.startswith("name: ") else step.splitlines()[0].strip() for step in re.split(r"^ +- (?=\w+:)", job.partition("\n    steps:")[2], flags=re.M)[1:]]
            if strange := [step for step in steps if step not in STEPS] or ([] if steps else ["no steps found"]):
                sys.exit(f'"{name}" in {path.name} has a step that tools/test_pr.py doesn\'t know: {strange[0]}. Add it here too')
            if strange := [script for script in re.findall(r"(?:tools|tests)/\w+\.py|\.github/\w+\.sh", job) if script not in mine]:
                sys.exit(f"GitHub runs {strange[0]} in {path.name}, and tools/test_pr.py doesn't. Add it here too")


def needed(workflow, files):
    """Looks at the changed files in the same way as the workflow does"""
    text = (ROOT / f".github/workflows/{workflow}.yml").read_text(encoding="utf-8")
    option, pattern = re.search(r"grep -(q|qv)E '([^']+)'", text).groups()
    return any(bool(re.search(pattern, file)) != (option == "qv") for file in files)


def missing_tools(docker):
    if platform.system() != "Linux":
        yield "Linux. On Windows, install WSL: https://learn.microsoft.com/windows/wsl/install"
    if sys.version_info < (3, 12):
        yield f"Python 3.12 or newer. This is {platform.python_version()}"
    for tool in ("wget", "bash"):
        if not shutil.which(tool):
            yield tool
    if docker and not shutil.which("docker"):
        yield "Docker: https://docs.docker.com/engine/install/"
    elif docker and subprocess.run(["docker", "info"], capture_output=True).returncode:
        yield "a running Docker that you can use without sudo: https://docs.docker.com/engine/install/linux-postinstall/"


def compile_all(copy, folder, version):
    """The same steps as compile.yml, in a copy because they change files"""
    sys.path.insert(0, str(copy / "tests"))
    import run
    work, tools = folder / "work", folder / "sourcemod"
    for path in (work, tools):
        shutil.rmtree(path, ignore_errors=True)
    shutil.copytree(copy, work, ignore=shutil.ignore_patterns(".git"))
    tools.mkdir()
    base = run.SOURCEMOD.replace("1.12", version)
    build = run.get(base + "sourcemod-latest-linux").decode().strip()
    run.unpack(base + build, tools)
    scripting = tools / "addons/sourcemod/scripting"
    (tools / "bin").mkdir()
    compiler = tools / "bin/spcomp"
    compiler.write_text(f'#!/bin/sh\nexec "{scripting}/spcomp64" -i "{scripting}/include" "$@"\n')
    compiler.chmod(0o755)
    settings = {**os.environ, "GITHUB_ENV": "/dev/null", "PATH": f"{tools / 'bin'}:{os.environ['PATH']}", "PLUGIN_VERSION_REVISION": git("rev-list", "--count", "HEAD", cwd=copy)}
    print(build, flush=True)
    for command in ("bash .github/setup.sh", "cd addons/sourcemod/scripting && bash ../../../.github/compile_minimum.sh", "bash .github/optional.sh",
                    "cd addons/sourcemod/scripting && bash ../../../.github/compile.sh", "bash .github/check_packages.sh"):
        print(">", command, flush=True)
        subprocess.run(["bash", "-c", command], cwd=work, env=settings, check=True)
    shutil.rmtree(work)
    shutil.rmtree(tools)


def duration(seconds):
    return f"{seconds:.0f} s" if seconds < 100 else f"{seconds / 60:.0f} min"


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("folder", type=Path, nargs="?", default=Path.home() / "ff2-tests")
    parser.add_argument("--servers", type=int)
    parser.add_argument("--compile", nargs=2, help=argparse.SUPPRESS)  # Used by this script itself
    options = parser.parse_args()
    folder = options.folder.resolve()
    if options.compile:
        compile_all(ROOT, Path(options.compile[0]), options.compile[1])
        return

    check_names()
    if folder == ROOT or ROOT in folder.parents:
        sys.exit("Choose a folder outside this repository")
    if changed := git("status", "--porcelain"):
        sys.exit(f"Commit these files first, or take them away. Only what is in a commit gets tested:\n{changed}")
    commit = git("rev-parse", "HEAD")
    git("fetch", "--no-tags", MAIN, "main")
    main_now = git("rev-parse", "FETCH_HEAD")
    base = git("merge-base", main_now, commit)
    files = git("diff", "--name-only", base, commit).splitlines()
    if not files:
        sys.exit("This branch has no changes compared with main")
    if behind := int(git("rev-list", "--count", f"{base}..{main_now}")):
        print(f"main has {behind} newer commits than your branch. GitHub tests your change together with those. Merge main first if you want the same")
    server_tests = needed("tests", files)
    plan = subprocess.run([sys.executable, "tests/abilities.py", "--since", base, "--plan"], cwd=ROOT, capture_output=True, text=True)
    if plan.returncode:
        sys.exit(f"tests/abilities.py went wrong:\n{plan.stdout}{plan.stderr}")
    abilities = "parts=[]" not in plan.stdout
    if missing := list(missing_tools(server_tests or abilities)):
        sys.exit("Install this first:\n- " + "\n- ".join(missing))
    memory = os.sysconf("SC_PAGE_SIZE") * os.sysconf("SC_PHYS_PAGES") / 1e9
    servers = options.servers or max(1, min(4, len(os.sched_getaffinity(0)) // 2, int(memory // 2)))

    logs = folder / "test_pr"
    shutil.rmtree(logs, ignore_errors=True)
    logs.mkdir(parents=True)
    copy = folder / "commit"
    shutil.rmtree(copy, ignore_errors=True)
    git("worktree", "prune")
    git("worktree", "add", "--detach", str(copy), commit)
    python = [sys.executable, "-u"]
    steps = [(DESCRIPTIONS, [[*python, "tools/check_parts.py"], [*python, "tools/check_code.py"], [*python, "tests/abilities.py", "--list"]], True),
             (COMPARE, [[*python, "tools/check_changes.py", base]], True),
             *((name, [[*python, "tools/test_pr.py", "--compile", str(folder), version]], True) for name, version in COMPILE.items()),
             *((name, [[*python, "tests/run.py", str(folder / "server"), *words]], server_tests) for name, words in TESTS.items()),
             (ABILITIES, [[*python, "tests/abilities.py", str(folder / "server"), "--since", base, "--servers", str(servers)]], abilities)]
    rows, failed = [], []
    print(f"This takes {'15 minutes to an hour' if abilities else '15 minutes' if server_tests else 'a minute'}. Each test says nothing until it is done", flush=True)
    try:
        for name, commands, wanted in steps:
            if not wanted:
                rows.append((name, "not needed", "nothing changed that it tests"))
                continue
            log = logs / (re.sub(r"\W+", "-", name.lower()).strip("-") + ".log")
            print(f"{name} ...", flush=True)
            began, right = time.time(), True
            with open(log, "w", encoding="utf-8") as file:
                for command in commands:
                    right &= subprocess.run(command, cwd=copy, stdout=file, stderr=subprocess.STDOUT).returncode == 0
            text = log.read_text(encoding="utf-8", errors="replace")
            counts = re.findall(r"^\d+ (?:tests passed|of \d+ cases passed).*$", text, re.M)
            note = duration(time.time() - began) + (", " + counts[-1].rstrip(":") if counts else "")
            rows.append((name, "passed" if right else "failed", note))
            print(f"    {rows[-1][1]}, {note}", flush=True)
            if not right:
                failed.append(name)
                print("\n".join(text.splitlines()[-40:]) + f"\n    Everything it said: {log}", flush=True)
    finally:
        git("worktree", "remove", "--force", str(copy), check=False)
    rows.append((TEXT, "only on GitHub", "it reads the text that this goes in"))

    ran = sum(result != "not needed" for _, result, _ in rows) - 1
    proof = "\n".join(["### test_pr", "", f"Commit {commit}, compared with main at {base[:10]}, on {date.today()} with {platform.system()} {platform.machine()}.", "",
                       "| Test | Result | Details |", "| --- | --- | --- |", *(f"| {' | '.join(row)} |" for row in rows), "", f"**{ran - len(failed)} of {ran} passed**"])
    (folder / "proof.md").write_text(proof + "\n", encoding="utf-8")
    print(f'\nPaste this under "## Proof" in your pull request. It is also in {folder / "proof.md"}\n\n{proof}')
    if failed:
        sys.exit(f"\nSolve these first, commit, and run this again: {', '.join(failed)}")


if __name__ == "__main__":
    main()
