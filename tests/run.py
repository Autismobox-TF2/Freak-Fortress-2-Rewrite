#!/usr/bin/env python3
"""Tests FF2 Overtime on a TF2 server of its own. See tests/README.md.

Usage: python3 tests/run.py FOLDER [--minimal] [--compile]

FOLDER is where the server goes, about 4 GB. What is already there isn't downloaded again.
--minimal     without the optional plugins and extensions that the README recommends
--compile     only checks if the tests compile

It ends with exit code 0 when everything passed. The server can't be reached from outside, and stops after the tests.
"""
import argparse
import os
import pathlib
import re
import shutil
import stat
import subprocess
import sys
import tarfile
import threading
import time
import urllib.request
import zipfile

REPO = pathlib.Path(__file__).resolve().parent.parent
IMAGE = "ghcr.io/pterodactyl/games:source"  # Debian with the 32-bit libraries that a TF2 server needs
MAP = "arena_lumberyard"
TIMEOUT = 15 * 60
SOURCEMOD = "https://sm.alliedmods.net/smdrop/1.12/"
METAMOD = "https://mms.alliedmods.net/mmsdrop/1.12/"
DEPOTS = "https://github.com/SteamRE/DepotDownloader/releases/download/DepotDownloader_3.4.0/DepotDownloader-linux-x64.zip"

# What the README recommends: the library that shows it is loaded, and its files
GITHUB = "https://github.com/"
OPTIONAL = {
    "tf2attributes": {
        "plugins/tf2attributes.smx": GITHUB + "FlaminSarge/tf2attributes/releases/download/v1.7.5.2/tf2attributes.smx",
        "gamedata/tf2.attributes.txt": GITHUB + "FlaminSarge/tf2attributes/releases/download/v1.7.5.2/tf2.attributes.txt",
    },
    "tf_econ_data": {
        "plugins/tf_econ_data.smx": GITHUB + "nosoop/SM-TFEconData/releases/download/0.19.1.10/tf_econ_data.smx",
        "gamedata/tf2.econ_data.txt": GITHUB + "nosoop/SM-TFEconData/releases/download/0.19.1.10/tf2.econ_data.txt",
    },
    "nosoop_tf2utils": {
        "plugins/tf2utils.smx": GITHUB + "nosoop/SM-TFUtils/releases/download/1.5.1.2/tf2utils.smx",
        "gamedata/tf2.utils.nosoop.txt": GITHUB + "nosoop/SM-TFUtils/releases/download/1.5.1.2/tf2.utils.nosoop.txt",
    },
    "vscript": {"": GITHUB + "Mikusch/vscript-ext/releases/download/1.4.0/VScript-sm1.12-linux.tar.gz"},
}

# What FF2 says without the optional plugins, which is right
EXPECTED_MINIMAL = re.compile(r"\[\w+\.smx\] ('(tf2attributes|tf_econ_data)' is not loaded|\[!!!\] Could not set attribute using definition index \d+, use named attributes or add missing dependencies)$")

# Only for these tests. What every server with bots needs is in tests/bots.cfg
SETTINGS = """\
exec bots.cfg
hostname "FF2 Overtime tests"
sv_lan 1
rcon_password ""
sv_cheats 1
tf_bot_quota 0
host_timescale 3
tf_arena_preround_time 3
mp_bonusroundtime 3
"""


def get(url, path=None):
    request = urllib.request.Request(url, headers={"User-Agent": "Mozilla/5.0"})
    for attempt in range(5):
        try:
            with urllib.request.urlopen(request, timeout=60) as answer:
                data = answer.read()
            break
        except OSError as error:
            if attempt == 4:
                sys.exit(f"Could not download {url}: {error}")
    if path:
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_bytes(data)
    return data


def unpack(url, folder):
    archive = folder / url.rsplit("/", 1)[-1]
    get(url, archive)
    if archive.suffix == ".zip":
        with zipfile.ZipFile(archive) as file:
            file.extractall(folder)
    else:
        with tarfile.open(archive) as file:
            file.extractall(folder, filter="data")
    archive.unlink()


def download_game(server):
    """The game without the maps that the tests don't use, which are most of its size"""
    if (server / "srcds_linux").exists():
        return
    print("Downloading the TF2 server", flush=True)
    server.mkdir(parents=True, exist_ok=True)
    tool = server / "download"
    tool.mkdir(exist_ok=True)
    unpack(DEPOTS, tool)
    program = tool / "DepotDownloader"
    program.chmod(program.stat().st_mode | stat.S_IXUSR)
    files = tool / "files.txt"
    files.write_text(r"regex:^(?!tf[/\\]maps[/\\])(?!.*\.(dll|exe|pdb)$).*$" + "\n" + rf"regex:^tf[/\\]maps[/\\]{MAP}\.bsp$" + "\n")
    subprocess.run([program, "-app", "232250", "-os", "linux", "-dir", server, "-filelist", files, "-max-downloads", "16"], check=True, stdout=subprocess.DEVNULL)
    shutil.rmtree(tool)
    for name in ("srcds_linux", "srcds_run"):
        (server / name).chmod(0o755)


def download_sourcemod(server, minimal, only_compiler=False):
    """Always from scratch, so that nothing is left of an earlier run"""
    print("Downloading SourceMod", flush=True)
    tf = server / "tf"
    shutil.rmtree(tf / "addons", ignore_errors=True)
    tf.mkdir(parents=True, exist_ok=True)
    unpack(SOURCEMOD + get(SOURCEMOD + "sourcemod-latest-linux").decode().strip(), tf)
    sm = tf / "addons/sourcemod"
    if only_compiler:
        return sm
    unpack(METAMOD + get(METAMOD + "mmsource-latest-linux").decode().strip(), tf)
    libraries = []
    for library, files in ({} if minimal else OPTIONAL).items():
        libraries.append(library)
        for path, url in files.items():
            if path:
                get(url, sm / path)
            else:
                unpack(url, tf)
    (sm / "configs/ff2_test_libraries.txt").write_text("\n".join(libraries) + "\n")
    return sm


def download_includes(work):
    """Returns the output when a download fails. The scripts go on after one, so wget has to stop them"""
    settings = {**os.environ, "GITHUB_ENV": "/dev/null", "PLUGIN_VERSION_REVISION": "tests"}
    for script in ("setup.sh", "optional.sh"):
        done = subprocess.run(["bash", "-c", f'wget() {{ command wget "$@" || exit; }}; . .github/{script}'], cwd=work, env=settings, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True, errors="replace")
        if done.returncode:
            return f"{script} ended with exit code {done.returncode}\n{done.stdout[-3000:]}"
    return None


def include_rounds(folder):
    """Every boss in tests/configs/bosses has its steps in tests/scripting/tests/rounds, so a new test changes no other file"""
    steps = {path.stem for path in (folder / "rounds").glob("*.sp")}
    bosses = {path.stem for path in (REPO / "tests/configs/bosses").glob("*.cfg")}
    if steps != bosses:
        sys.exit("These need both a config in configs/bosses and a file in scripting/tests/rounds: " + ", ".join(sorted(steps ^ bosses)))
    for name in steps:
        if f"public void Steps_{name}()" not in (folder / f"rounds/{name}.sp").read_text():
            sys.exit(f"{name}.sp needs the function Steps_{name}")
    (folder / "rounds_all.sp").write_text("".join(f'#include "rounds/{name}.sp"\n' for name in sorted(steps)))


def compile_plugins(work, compiler, sources=None, change=None):
    """The plugins of this checkout, with the tests inside the core. Works in a copy, because setup.sh edits the source.

    Other tests can give sources of their own: {name of the plugin: file in this repository}, and change(work) for the copy"""
    for attempt in range(1, 5):
        # A new copy each time, because a failed download can leave half a file
        shutil.rmtree(work, ignore_errors=True)
        shutil.copytree(REPO, work, ignore=shutil.ignore_patterns(".git", "custom", "*.smx"))
        failed = download_includes(work)
        if not failed:
            break
        print(f"Downloading the includes failed, attempt {attempt} of 4:\n{failed}", flush=True)
        time.sleep(attempt * 10)
    else:
        sys.exit("Could not download the includes. This is about the network, not about the plugins")

    if change:
        change(work)
    scripting = work / "addons/sourcemod/scripting"
    tests = work / "tests/scripting"
    include_rounds(tests / "tests")
    out = work / "plugins"
    out.mkdir()
    sources = {name: work / path for name, path in (sources or {"freak_fortress_2": "tests/scripting/freak_fortress_2_tests.sp", "ff2_test_abilities": "tests/scripting/ff2_test_abilities.sp"}).items()}
    sources.update({path.stem: path for path in sorted(scripting.glob("ff2r_*_abilities.sp"))})
    failed = []
    for name, source in sources.items():
        print("Compiling", source.name, flush=True)
        done = subprocess.run([compiler, "-E", "-O2", "-v0", "-i", "include", "-i", ".", "-i", tests, "-i", compiler.parent / "include", "-o", out / f"{name}.smx", source], cwd=scripting, capture_output=True, text=True)
        if done.returncode:
            print(done.stdout + done.stderr)
            failed.append(source.name)
    if failed:
        sys.exit("Did not compile: " + ", ".join(failed))
    return out


def install(server, sm, plugins):
    """The same files as a new install, and the test bosses"""
    tf = server / "tf"
    ours = REPO / "addons/sourcemod"
    for name in ("translations", "gamedata", "data", "configs"):
        shutil.copytree(ours / name, sm / name, dirs_exist_ok=True)
    shutil.copytree(REPO / "scripts", tf / "scripts", dirs_exist_ok=True)
    for pack in (REPO / "custom").iterdir():
        for name in ("models", "materials", "sound"):
            if (pack / name).is_dir():
                shutil.copytree(pack / name, tf / name, dirs_exist_ok=True)
    for path in plugins.iterdir():
        shutil.copy(path, sm / "plugins")

    bosses = sm / "configs/freak_fortress_2"
    for path in (bosses / "non-default").iterdir():
        path.rename(bosses / path.name)
    (bosses / "non-default").rmdir()
    shutil.copytree(REPO / "tests/configs/bosses", bosses, dirs_exist_ok=True)
    shutil.copy(REPO / "tests/configs/ff2_test_values.cfg", sm / "configs")

    names = "".join(f'\t\t"{path.stem}"\t""\n' for path in sorted(bosses.glob("*.cfg")))
    (sm / "data/freak_fortress_2/characters.cfg").write_text('"1"\n{\n\t"name"\t"Tests"\n\t"bosses"\n\t{\n' + names + "\t}\n}\n")
    shutil.copy(REPO / "tests/bots.cfg", tf / "cfg")
    (tf / "cfg/server.cfg").write_text(SETTINGS)
    # Two things of SourceMod that would only fill the error log here: looking for updates, and maps that weren't downloaded
    core = sm / "configs/core.cfg"
    core.write_text(re.sub(r'("DisableAutoUpdate"\s+)"no"', r'\1"yes"', core.read_text()))
    (sm / "plugins/nextmap.smx").unlink()
    (server / "steam_appid.txt").write_text("440\n")
    steam = server / ".steam/sdk32"
    steam.mkdir(parents=True, exist_ok=True)
    shutil.copy(server / "bin/steamclient.so", steam)


def run(server, sm):
    """On a network without a way out: the server can't be joined, and can't send anything"""
    print("Running the tests", flush=True)
    start = f"exec ./srcds_linux -game tf -console -insecure -nomaster -norestart -port 27015 +ip 0.0.0.0 +sv_lan 1 +exec bots.cfg +maxplayers 24 +map {MAP}"
    # TF2 doesn't start without any network
    subprocess.run(["docker", "network", "create", "--internal", "ff2-tests"], stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
    # The console only works in a terminal, which script pretends to be
    command = ["docker", "run", "--rm", "--name", "ff2-tests", "--network", "ff2-tests", "--security-opt", "seccomp=unconfined", "--user", f"{os.getuid()}:{os.getgid()}", "-e", "HOME=/server", "-e", "LD_LIBRARY_PATH=/server:/server/bin",
               "-v", f"{server}:/server", "-w", "/server", "--entrypoint", "script", IMAGE, "-qefc", start, "/dev/null"]
    process = subprocess.Popen(command, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, stdin=subprocess.DEVNULL)
    late = threading.Timer(TIMEOUT, subprocess.run, [["docker", "kill", "ff2-tests"]])
    late.start()
    with open(server / "console.log", "wb") as log:
        for line in process.stdout:
            log.write(line)
            if line.startswith(b"[TEST] "):
                print(line[7:].decode(errors="replace").rstrip(), flush=True)
    code = process.wait()
    late.cancel()
    subprocess.run(["docker", "network", "rm", "ff2-tests"], stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
    return code


def report(server, sm, code, minimal):
    path = sm / "logs/ff2_tests.log"
    lines = path.read_text(errors="replace").splitlines() if path.exists() else []
    passed = [line for line in lines if line.startswith("PASS ")]
    failed = [line for line in lines if line.startswith("FAIL ")]
    problems = [f"The tests of the {part} did not finish" for part in ("core", "abilities") if f"DONE {part}" not in lines]

    errors = []
    for log in sorted((sm / "logs").glob("errors_*.log")):
        for line in log.read_text(errors="replace").splitlines():
            text = re.sub(r"^L [\d/]+ - [\d:]+: ", "", line)
            if text and not text.startswith(("SourceMod error session started", "Info (map ", "Error log file session closed")) and not (minimal and EXPECTED_MINIMAL.match(text)):
                errors.append(text)

    if errors:
        different = list(dict.fromkeys(errors))  # An error in a timer can be there thousands of times
        print(f"\nSourceMod's error log, which has to stay empty ({len(errors)} lines, {len(different)} different):\n" + "\n".join(different[:100]))
    if problems:
        print(f"\nThe end of the console (exit code of the server: {code}):\n" + "\n".join((server / "console.log").read_text(errors="replace").splitlines()[-60:]))
    print("\n" + "\n".join(problems))
    names = {line[5:].split(": ", 2)[0] + ": " + line[5:].split(": ", 2)[1] for line in failed}
    print(f"{len(passed)} tests passed, {len(names)} failed, {len(errors)} lines in the error log")
    return not (failed or problems or errors)


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("folder", type=pathlib.Path)
    parser.add_argument("--minimal", action="store_true")
    parser.add_argument("--compile", action="store_true")
    options = parser.parse_args()
    server = options.folder.resolve()

    if not options.compile:
        download_game(server)
    sm = download_sourcemod(server, options.minimal, options.compile)
    plugins = compile_plugins(server / "build", sm / "scripting/spcomp64")
    if options.compile:
        return
    install(server, sm, plugins)
    sys.exit(0 if report(server, sm, run(server, sm), options.minimal) else 1)


if __name__ == "__main__":
    main()
