# Guide for agents

Freak Fortress 2 Rewrite (FF2R) is a SourceMod plugin for Team Fortress 2 in which one player is a boss defined by a config file. Read [CONTRIBUTING.md](CONTRIBUTING.md) before changing code. It applies to you too.

## Where things are

| Path | Contents |
| --- | --- |
| `addons/sourcemod/scripting/freak_fortress_2.sp` | Entry point. Includes everything in `freak_fortress_2/` |
| `addons/sourcemod/scripting/freak_fortress_2/core/` | The core, one file per area |
| `addons/sourcemod/scripting/ff2r_*_abilities.sp` | Bundled ability plugins. Each starts with a comment listing its abilities and arguments |
| `addons/sourcemod/scripting/include/ff2r.inc` | The API for ability plugins |
| `addons/sourcemod/configs/freak_fortress_2/` | Boss configs. `saxtonhale.cfg` is a good example |
| `addons/sourcemod/data/freak_fortress_2/characters.cfg` | Boss packs, which decide what loads |
| `docs/compatibility-layer.md` | How old FF2 bosses and plugins are supported |
| `docs/porting-todo.md` | Engine changes that ports need |

## How a boss runs

1. `LoadCharacter` in `core/bosses.sp` reads the config when a map loads.
2. When a player becomes the boss, they get their own copy of the config. `FF2R_GetBossData` returns that copy, so writing to it does not affect other players or later rounds.
3. When an ability fires, the core calls `FF2R_OnAbility` only in the plugin named by `plugin_name`.
4. Abilities on slot 0 are the rage. Slots 1 to 3 run repeatedly while the boss is alive, and any number can be fired by another plugin with `FF2R_DoBossSlot`.

## Rules

- Open an issue first, then make the smallest pull request that solves it, with `Fixes #number` in its text. One bug or feature per pull request. See "Issues and pull requests" in `CONTRIBUTING.md`.
- Give every issue and pull request about something players can see a `## Proof` section with screenshots or a video from the game. See "Proof" in `CONTRIBUTING.md`.
- Give every issue and pull request one of the labels, and `compatibility` too when it is about old FF2 bosses and plugins. A pull request gets the same as its issue. An issue also gets a severity label, such as `severity: high`. See "Labels" in `CONTRIBUTING.md`.
- The code of every pull request is reviewed by someone other than its author, who leaves a comment with "Approved", "Changes requested" or "Not needed" and the commit. "Not needed" is only for a problem that can never happen. Don't review your own work, and never merge without the owner's approval. See "Code review" in `CONTRIBUTING.md`.
- Search the ability plugins before writing a new ability. Many old abilities already exist under the same name.
- Put a new ability in an ability plugin. Change the core only when a plugin cannot do the job.
- When a port needs an engine change, add it to `docs/porting-todo.md` with the boss's name. Do not work around it silently in the boss.
- Do not extend the compatibility layer. Add the functionality to FF2R itself.
- Start the body of everything you write on GitHub with 🤖 and say an agent wrote it. Keep the emoji out of titles, which start with a tag such as `[Porting]`. Never claim a human reviewed it unless one did. The rules are under "Titles" and "Working with agents" in `CONTRIBUTING.md`.
- Post nothing on the original project's repository until the owner has read and approved that exact text. See "Sending changes to the original project" in `CONTRIBUTING.md`.
- Check every boss ability, and every addition or change to a plugin, on a server before you call a pull request ready. Compiling is not a test, and "not tested" is not a result. See "Testing on a server" in `CONTRIBUTING.md`.
- This repository is public. Do not commit server addresses, credentials, or files from bosses that have not been approved for publishing.
