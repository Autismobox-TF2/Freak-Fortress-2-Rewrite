# Automated tests

These tests run the plugins of this repository on a real TF2 server, with bots. GitHub runs them for every pull request, and every Saturday to notice TF2 updates that break something. Nobody can join the server, and it stops by itself after the tests.

They run twice: once with the plugins and extensions that the README recommends, and once without them.

## What is tested

| File in `scripting/tests/` | What it checks |
| --- | --- |
| `server.sp` | Every plugin runs, and every boss config in the repository loads |
| `formulas.sp` | Health and damage formulas |
| `configs.sp` | Reading and changing boss configs, moved abilities, and which maps FF2 runs on |
| `helpers.sp` | Small functions that many parts of the core use |
| `rounds.sp` | A whole round for every boss: health, class, model, weapons, damage, rage, kills and the end of the round |
| `rounds/` | One thing in a round with a boss of its own from `configs/bosses/`, such as several lives |
| `targets.sp` | Every setting of the `"targets"` section of abilities and of `rage_target_each`, also with a delay, with the bots of a round as targets |
| `targets_random.sp` | 10,000 random combinations of those settings, compared with a second calculation made from `docs/targets.md`. The ones about the enemy under the crosshair run after everyone has been still for a moment |
| `projectiles.sp` | The time of grenades and the damage of rockets and pipes, which a TF2 update can move |

`scripting/ff2_test_abilities.sp` tests what ability plugins share in `parts.sp`, `free_spot.sp` and `projectiles.sp`. It also counts how often the abilities of a boss are used, for `rounds.sp`.

SourceMod's error log has to stay empty too. A test run fails when any plugin logs an error, even if every check passes.

## What isn't tested

Passing tests don't replace "Testing on a server" in [CONTRIBUTING.md](../CONTRIBUTING.md).

- **About 30 abilities** that have no case in `abilities/` yet. `python3 tests/abilities.py --list` names them.
- **Anything a player sees or hears**, such as models, menus, texts and sounds. Bots don't have a screen.
- **Bosses from other repositories**, and old FF2 plugins that run through the compatibility layer.

## Abilities

`abilities.py` uses the abilities with bots, and measures if they do what their settings say: how long a stun lasts, who is hit, how much damage it does, how fast the boss flies. It has over 1,000 cases for more than 230 abilities. On GitHub, up to eight servers each take a part. Each needs about 12 minutes, and together they take longer when other checks are waiting for a server too. A pull request only tests the abilities of the plugins it changes, and every Saturday it is all of them. The check is called "Abilities".

Run only the ones you need on your own computer, with the same folder as the other tests:

```bash
python3 tests/abilities.py ~/ff2-tests rage_heal rage_stun
```

`--since origin/main` instead of names takes the abilities that your branch changes, like GitHub does.

A case is a line in one of the files in `abilities/`, with the settings of the ability and what has to happen:

```python
case("rage_heal", {"boss": "true", "amount": "500"}, lambda c: c.eq("heals", c.num(c.b, "hp", 0.3) - c.num(c.b, "hp", -0.05), 500), pre=["at_health {b} 3000"])
```

- `c.b` is the boss, `c.a` an ally and `c.e` the enemies, from near to far. They stand 150, 300, 450 units away, and so on.
- `c.num` and `c.at` give what a player had at a time after the ability started. `measure.py` has everything that can be measured.
- `pre` are commands before the ability starts, and `do` is what happens instead of only starting it. `scripting/ff2_ability_cases.sp` has the commands.
- `passive` is for an ability that works all the time.
- `nothing=True` is for a case about what must not happen, such as no damage too far away. It also passes when the ability is broken, so an ability needs another case that shows what it does. `python3 tests/abilities.py --list` finds cases that prove nothing, and needs no server.
- Put a new ability in the file it fits in. Also test a setting left out, and who must not be reached.

They run on `map/arena_bosstest.bsp`, an open floor made for these tests. Texts are sent to bots only here, because the plugin skips bots.

## Running them yourself

You need Linux with Docker and Python 3.12 or newer, and about 5 GB of disk space.

```bash
python3 tests/run.py ~/ff2-tests
```

The first time, it downloads a TF2 server into that folder. After that it only downloads SourceMod and the other plugins again. Add `--minimal` to test without the recommended plugins, or `--compile` to only check if the tests compile, which needs no Docker.

Never put these plugins on a server where people play: the core with the tests in it starts the tests by itself, and stops the server when it is done.

## Testing with bots on your own server

[`bots.cfg`](bots.cfg) has the settings that a server needs to run without players, and why. These tests use it too. Copy it to `tf/cfg`, and put `exec bots.cfg` in `tf/cfg/server.cfg`. A new server doesn't have that file yet, so make it. [docs/testing-in-game.md](../docs/testing-in-game.md) has all steps.

## When a test fails

The end of the output lists what failed, such as `FAIL round: demopan: team that won: expected 2, found 3`. On GitHub, the logs of the server are under "Artifacts" on the page of the test run.

Is the test wrong, or the plugin? Read what the code is meant to do before you change a test. Don't change or remove a test only to make it pass.

## Adding a test

When you fix a bug that these tests could have found, add a test for it. Check that it fails without your fix.

When you add an ability or a setting, add a test if bots can show that it works. Also test that leaving the setting out changes nothing.

A test is a function with checks. Add it to the file it fits in, and to the list at the top of that file:

```sourcepawn
Test_Run("helpers: limits", Helpers_Limits);

static void Helpers_Limits()
{
	CheckInt(Clamp(50, 1, 10), 10, "a value above the highest");
}
```

The text says what is checked, and only shows up when the check fails. `Check`, `CheckInt`, `CheckFloat` and `CheckString` are in `harness.sp`.

- **Core functions and variables** can be used in a test, unless they are `static`. The core and the tests are compiled as one plugin.
- **Something that takes a while**, such as a round, is a list of steps in `rounds.sp`. A step is called every frame until it returns `true`.
- **A boss that comes with FF2** is tested as soon as its config is in `configs/freak_fortress_2/`. You don't have to add anything.
- **Something that needs its own boss**, such as one ability, is two new files with the same name: the boss in `configs/bosses/` and its steps in `scripting/tests/rounds/`. Copy `ff2_test_ammo`. Nothing else has to change, so tests of different branches don't get in each other's way, also not with their slots.
