#!/usr/bin/env python3
"""Writes docs/parts.json: every reusable ability part with its settings.

The list comes from the comment at the top of each addons/sourcemod/scripting/ff2r_*.sp.
The abilities that come with Batfoxkid's version stay as they are there, so their descriptions
are in tools/standard_parts instead.
Change those and run this script again. Do not edit the JSON file by hand.

Usage: python3 tools/list_parts.py [--check]
"""
import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SCRIPTS = ROOT / "addons/sourcemod/scripting"
STANDARD = ROOT / "tools/standard_parts"
OUTPUT = ROOT / "docs/parts.json"

ENTRY = re.compile(r'^"([^"]*)"\s*(?:"([^"]*)")?\s*(?://\s*(.*))?$')
OPTION = re.compile(r"^//\s*(-?\d+):\s*(.*)$")
INLINE_OPTION = re.compile(r"(-?\d+)\s*=\s*([^,)]+)")

# Settings that name a slot to activate
CASTS = re.compile(r"^((miss|cast|nocast|end)_)?(low|high)$")
# What the plugin does when a setting is missing
DEFAULT = re.compile(r'If left blank, ("[^"]+"|[\w ]+?) is used|\bdefaults? to ("[^"]+"|[\w.%-]+)', re.I)
GROUPS = ("boss", "target", "enemies", "allies")


def header(path):
    """The lines of the comment that opens a plugin."""
    described = STANDARD / f"{path.stem}.txt"
    if described.exists():
        return [line.strip() for line in described.read_text(encoding="utf-8").split("\n")]
    text = path.read_text(encoding="utf-8-sig").replace("\r", "")
    match = re.match(r"\s*/\*(.*?)\*/", text, re.S)
    return [line.strip() for line in match.group(1).split("\n")] if match else []


def setting_type(name, value, options):
    if name == "slot":
        return "slot"
    if CASTS.match(name):
        return "slot to activate"
    if value in ("true", "false"):
        return "boolean"
    if options:
        return "flags" if all(o["value"] & (o["value"] - 1) == 0 for o in options) and len(options) > 2 else "choice"
    if name == "distance" or re.fullmatch(r"-?\d+(\.\d+)?", value):
        return "number"
    if re.search(r"\bn\b", value) and re.fullmatch(r"[\dn\s.+*/^()-]+", value):
        return "formula"
    if name in GROUPS and ";" in value:
        return "conditions"
    if name == "attributes":
        return "attributes"
    if value.endswith(".mdl"):
        return "model"
    return "text"


def read_block(lines, index):
    """Reads settings until the closing brace. Returns them and the next line's index."""
    settings, last = [], None
    while index < len(lines):
        line = lines[index]
        index += 1
        if line == "}":
            break
        if line == "{":
            last["settings"], index = read_block(lines, index)
            last["type"] = "section"
            last.pop("example", None)
            continue
        option = OPTION.match(line)
        if option and last:
            last.setdefault("options", []).append({"value": int(option.group(1)), "text": option.group(2)})
            continue
        entry = ENTRY.match(line)
        if entry:
            last = {"name": entry.group(1), "example": entry.group(2) or "", "description": entry.group(3) or ""}
            settings.append(last)
    for setting in settings:
        if setting.get("type") == "section":
            continue
        if "options" not in setting:
            found = INLINE_OPTION.findall(setting["description"])
            found = [(v, t) for v, t in found if not t.strip().replace(".", "").isdigit()]
            if found:
                setting["options"] = [{"value": int(v), "text": t.strip()} for v, t in found]
        default = DEFAULT.search(setting["description"])
        if default:
            setting["default"] = default.group(1) or default.group(2)
        setting["type"] = setting_type(setting["name"], setting["example"], setting.get("options"))
    # The four groups of players take the same kind of value
    groups = [s for s in settings if s["name"] in GROUPS]
    for setting in groups:
        if not setting["example"]:
            setting["type"] = next(s["type"] for s in groups if s["example"])
    return settings, index


def single(name, source):
    """If the plugin looks this ability up by its exact name, so "special_x_2" would do nothing."""
    return f'GetAbility("{name}")' in source and not re.search(rf'StrContains\([^"\n]*"{name}"', source)


def read_plugin(path):
    parts, lines, index = [], header(path), 0
    source = path.read_text(encoding="utf-8-sig")
    while index < len(lines):
        entry = ENTRY.match(lines[index])
        index += 1
        if not entry:
            continue
        name, description = entry.group(1), [entry.group(3) or ""]
        while index < len(lines) and lines[index] != "{":
            description.append(lines[index].lstrip("/ "))
            index += 1
        settings, index = read_block(lines, index + 1)
        description = " ".join(d for d in description if d)

        if name.startswith("sound_"):
            # Sounds belong to the part above them
            if parts:
                parts[-1].setdefault("sounds", []).append({"name": name, "example": settings})
            continue
        if name == path.stem:
            continue  # Settings of the whole plugin, not a part

        plugin = next((s for s in settings if s["name"] == "plugin_name"), None)
        settings = [s for s in settings if s["name"] != "plugin_name"]
        part = {
            "name": name,
            "plugin": plugin["example"] if plugin else path.stem,
            "kind": "action" if name.startswith("rage_") else "passive",
            "description": description,
            "settings": settings,
        }
        if single(name, source):
            part["single"] = True  # A boss can have it once, under exactly this name
        if name == "rage_random_slot":
            part["pick"] = "count"  # Activates "count" of its slots, where other parts activate them all
        parts.append(part)
    return parts


def main():
    parts = []
    for path in sorted(SCRIPTS.glob("ff2r_*.sp")):
        parts += read_plugin(path)
    text = json.dumps({"format": 1, "parts": parts}, indent="\t", ensure_ascii=False) + "\n"
    if "--check" in sys.argv:
        if not OUTPUT.exists() or OUTPUT.read_text(encoding="utf-8") != text:
            sys.exit("docs/parts.json is out of date. Run: python3 tools/list_parts.py")
        return
    OUTPUT.write_text(text, encoding="utf-8")
    print(f"{len(parts)} parts")
    for part in parts:
        if not part["description"]:
            print(f"No description: {part['plugin']} {part['name']}")


if __name__ == "__main__":
    main()
