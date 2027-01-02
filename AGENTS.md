# Guide for agents

Freak Fortress 2: Overtime (FF2OT) is a SourceMod plugin for Team Fortress 2 in which one player is a boss defined by a config file. Read [CONTRIBUTING.md](CONTRIBUTING.md) before changing code. It applies to you too.

This is a fork of its own. You may change code from the original when that makes it cleaner or better, and it doesn't have to stay easy to merge. Old bosses must not break, and our bosses and ability plugins must also work on the original. See "A fork of its own" in `CONTRIBUTING.md`.

## Where things are

| Path | Contents |
| --- | --- |
| `addons/sourcemod/scripting/freak_fortress_2.sp` | Entry point. Includes everything in `freak_fortress_2/` |
| `addons/sourcemod/scripting/freak_fortress_2/core/` | The core, one file per area |
| `addons/sourcemod/scripting/ff2r_*_abilities.sp` | Bundled ability plugins. Each starts with a comment listing its abilities and arguments |
| `addons/sourcemod/scripting/include/ff2r.inc` | The API for ability plugins |
| `addons/sourcemod/configs/freak_fortress_2/` | Boss configs. `saxtonhale.cfg` is a good example |
| `addons/sourcemod/data/freak_fortress_2/characters.cfg` | Boss packs, which decide what loads |
| `tests/` | Automated tests on a TF2 server with bots. See `tests/README.md` |
| `docs/compatibility-layer.md` | How old FF2 bosses and plugins are supported |
| `docs/boss-selection.md` | Settings for who can opt out, and who gets a whitelist or a blacklist |
| `docs/targets.md` | The `"targets"` section: who an ability affects, around which spot, and how abilities read it |
| `docs/porting-todo.md` | Engine changes that ports need |
| `docs/testing-in-game.md` | How to play and record a change on your own computer |
| `docs/engine-notes.md` | Surprising behavior of TF2, SourceMod and bots that we can't fix |

## How a boss runs

1. `LoadCharacter` in `core/bosses.sp` reads the config when a map loads.
2. When a player becomes the boss, they get their own copy of the config. `FF2R_GetBossData` returns that copy, so writing to it does not affect other players or later rounds.
3. When an ability fires, the core calls `FF2R_OnAbility` only in the plugin named by `plugin_name`.
4. Abilities on slot 0 are the rage. Slots 1 to 3 run repeatedly while the boss is alive, and any number can be fired by another plugin with `FF2R_DoBossSlot`.
5. Slots 4 (a kill), 6 (a backstab) and 7 (a hit with the Market Gardener) are about one player. The core starts them with `Bosses_UseSlotOn`, which makes that player the target of the boss while the slot runs. Use it for every new slot that is about a player, or abilities for the target find nobody.

Two traps with kills and hits:

- During `player_death`, so in slot 4, `IsPlayerAlive` still says that the killed player is alive. Only their health is 0. What an ability gives them there is also cleaned up by the same death, unless the plugin keeps it on purpose.
- Never hurt a player or start a slot inside `TF2_OnTakeDamage`. With the plugin `tf_ontakedamage` that crashes the server. Call `SDKHook_UseHitSlot`, which waits until it is safe. `tools/check_code.py` looks for this.

## Rules

- Working for someone who isn't a member of this repository? Read "When you are new here" in `CONTRIBUTING.md` first.
- Open an issue first, then make the smallest pull request that solves it, with `Fixes #number` in its text. One bug or feature per pull request. See "Issues and pull requests" in `CONTRIBUTING.md`.
- Write the text of a pull request in steps that someone new to it understands on the first read: why, what changed, and what changes from now on. See "Text of a pull request" in `CONTRIBUTING.md`. `python3 tools/check_pr.py TEXT.md` checks the text before you open it, and a check on the pull request does it again.
- When an issue or pull request names a boss that doesn't come with Freak Fortress 2: Overtime, link its name to its forum thread. See "Links to bosses" in `CONTRIBUTING.md`.
- Give every pull request a `## Proof` section. The table under "Proof" in `CONTRIBUTING.md` says what counts for each kind of change. Run `python3 tools/test_pr.py` after the last commit, and paste what it prints at the end. No Docker, or Steam is blocked? Then start the workflow "Everything" on your branch, which runs it on GitHub. Paste real output, never output from memory. Ask the person you work for to record what you can't. An issue about a bug shows the problem.
- Give every issue and pull request one of the labels, and `compatibility` too when it is about old FF2 bosses and plugins. A pull request gets the same as its issue. An issue also gets a severity label, such as `severity: high`. See "Labels" in `CONTRIBUTING.md`.
- The code of every pull request is reviewed by someone other than its author, who leaves a comment with "Approved", "Changes requested" or "Not needed" and the commit. "Not needed" is only for a problem that can never happen. Don't review your own work, and never merge without the owner's approval. See "Code review" in `CONTRIBUTING.md`.
- Search the ability plugins before writing a new ability. Many old abilities already exist under the same name.
- Never write, reword or correct a text that players read, such as a phrase, a menu, a weapon change or a boss description. A person writes those. Report what is unclear or missing instead. See "Texts that players read" in `CONTRIBUTING.md`.
- Put a new ability in an ability plugin. Change the core only when a plugin cannot do the job.
- Put it in the plugin named after what it does, such as `ff2r_movement_abilities`. `docs/porting-todo.md` lists them.
- Leave the plugins that Batfoxkid's version comes with (default, menu) as they are there, apart from bug fixes. When a boss needs another setting in one of them, make an ability in our own plugins.
- When an ability moves to another plugin, add it to the table in `core/moved.sp`, so that bosses that name the old plugin keep working.
- Our plugins must also work on Batfoxkid's version, so they can't need a native or forward that only this fork has.
- Describe every new or changed ability and setting in the opening comment of its plugin, in the style of "Writing a description" in `CONTRIBUTING.md`. Then run `python3 tools/list_parts.py`, `python3 tools/check_parts.py` and `python3 tools/check_code.py`. Don't change a description only to get past the check: read the code and write what the setting does.
- When you fix a bug that the automated tests in `tests/` could have found, add a test for it. Also add a case to `tests/abilities/` for a new ability or setting when bots can show that it works, see "Abilities" in `tests/README.md`. Never change or remove a test only to make it pass.
- When a port needs an engine change, add it to `docs/porting-todo.md` with the boss's name. Do not work around it silently in the boss.
- Do not extend the compatibility layer. Add the functionality to FF2OT itself.
- Check for every pull request whether it would break old bosses, configs or plugins, and say the outcome in its text. Avoid a break when you can, and call it out clearly when you can't. `python3 tools/check_changes.py` names everything that is gone or different next to `main`, such as natives, server settings, defaults and phrases. Every pull request runs it. Only what you changed on purpose goes in `tools/on_purpose.txt`, with the reason. A review checks this separately. See "Old bosses" in `CONTRIBUTING.md`.
- Start the body of everything you write on GitHub with 🤖 and say an agent wrote it. Keep the emoji out of titles, which start with a tag such as `[Porting]`. Never claim a human reviewed it unless one did. The rules are under "Titles" and "Working with agents" in `CONTRIBUTING.md`.
- End every commit with `Co-authored-by: Name <address>` for the human you work for, with the name and noreply address of their GitHub account. Ask for it when you don't know it. See "Working with agents" in `CONTRIBUTING.md`.
- Check every boss ability, and every addition or change to a plugin, on a server before you call a pull request ready. Compiling is not a test, the automated tests only check what bots can show, and "not tested" is not a result. Don't open a pull request for something that nobody tested. See "Testing on a server" in `CONTRIBUTING.md`.
- This repository is public. Do not commit server addresses, credentials, or files from bosses that have not been approved for publishing.
- Leave "Generated by Claude Code" lines and links to Claude conversations out of pull requests, issues, comments and commit messages, also when your tools add them by default.
