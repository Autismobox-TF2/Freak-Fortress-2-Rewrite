# Contributing to the engine

This repository is Freak Fortress 2: Overtime, a fork of [Batfoxkid/Freak-Fortress-2-Rewrite](https://github.com/Batfoxkid/Freak-Fortress-2-Rewrite). It holds the core plugin and its bundled ability plugins. Ported bosses live in a separate archive repository.

## A fork of its own

The goal is that as many servers as possible use our work. So it must be as smooth as possible to switch to this fork, and just as smooth to use our bosses and ability plugins on the original.

- **Code from the original may change** when that makes it cleaner or simply better. It doesn't have to stay easy to merge with the original.
- **Old bosses must not break.** A boss that works today, on the original or on this fork, still works after your change. Only a fix may change how it plays, and then the pull request says so.
- **Our bosses and ability plugins also work on the original**, without changes to it. So they don't need a native, forward or file that only this fork's core has.

## What belongs here

- Fixes to the core plugin and the bundled ability plugins
- Reusable ability parts and other features that bosses can share, including ones old FF2 versions had
- Bug fixes to the compatibility layer, but not additions to it
- Documentation of the above

A new boss does not belong here. Neither does an ability that does several things for one boss: split it into parts first.

### One ability does one thing

The boss creator website shows every ability as a card, so an ability should do one thing well. A boss gets the rest by adding more abilities.

- **Don't add a second effect as a setting.** Flooding the map and changing how much damage weapons do are two abilities.
- **Use the shared target settings** in `freak_fortress_2/parts.sp` to choose who is hit. Something that decides who an ability works on, such as a limit on their health, goes in those settings and not in one ability. Don't make one ability for enemies and another for every player. An ability that uses them also has the `"targets"` section of [docs/targets.md](docs/targets.md), where "In the code" tells what to call.
- **Don't write an ability for the boss alone** if it could work on any player, such as a shield or a skin.
- **Don't tie an ability to a button.** `special_button` activates any ability, and so do the other triggers.
- **Use the shared `"where"` setting** to choose the place, such as where the boss looks, on the target or on every enemy. `GetPlaces` reads it, and the spots of `"targets"` too.
- **Use `FindFreeSpot`** in `freak_fortress_2/free_spot.sp` to teleport a player to another one. Bosses can be bigger than who they teleport to, and get stuck in a wall or under a ceiling without it. Keep the player where they are when it finds no room.
- **Don't add settings to repeat an ability.** `rage_repeat` repeats any ability.
- **Don't count on places in the game's memory that have no name.** A TF2 update can move them. When there is no other way, find the value by what is in it, like `FindFuse` in `freak_fortress_2/projectiles.sp`. Only when nothing recognizes it, use a fixed place, and add a test that fails when it is wrong to `tests/scripting/tests/projectiles.sp`.
- **Old settings keep working.** Move them below a line that says `// Old settings that still work` in the comment at the top of the plugin. The website then leaves them out of new cards.

## When you are new here

Everyone can help, with or without an agent. You need no rights on this repository. You test your change yourself, and everything you need for that is free.

1. **Open an issue first**, or pick an open one, and say that you want to work on it. For something new, such as an ability or a setting, wait for a yes from the owner before you build it. For a bug fix or documentation you don't have to wait.
2. **Fork this repository**, and make a branch from `main` for that one issue.
3. **Make the change, test it yourself and keep the proof.** After your last commit, run `python3 tools/test_pr.py`, which runs every test that GitHub runs. See "Making a change", "Testing on a server" and "Proof". A pull request without proof isn't reviewed.
4. **Open a pull request to `main` of this repository**, not of the original, and turn on "Allow edits by maintainers".
5. **Wait for the checks and the review.** On your first pull request, the checks start only after a maintainer allows them. A maintainer adds the labels.
6. **Solve every remark.** Only the owner merges.

Code and files have to be your own, or have a license that allows them here. Name where they came from in the pull request. An ability that does the same as one of an old plugin is written anew, not copied, and gets a line in [docs/old-plugin-credits.md](docs/old-plugin-credits.md).

Found a way to crash or take over a server, or to harm players? Don't open an issue. Report it with "Report a vulnerability" under the Security tab.

## Making a change

1. Look in [docs/porting-todo.md](docs/porting-todo.md) for an existing item.
2. Open an issue for the bug or the feature, unless there is one already. Then branch from `main` and make one small change that solves it. See "Issues and pull requests" below.
3. Do not break existing bosses. New config keys need a default that keeps today's behavior. Do not rename or remove natives or forwards. Check this for every change, and say the outcome in the pull request. See "Old bosses" below.
4. Update the documentation the change affects: the comments in `include/ff2r.inc` for the API, the comment at the top of the `.sp` file for ability arguments, and `docs/` for the compatibility layer.
5. Compile, then check everything you changed on a server. See "Testing on a server" below.
6. In the pull request, say what changed, which boss needed it or what it can be used for, and how you checked each part. See "Text of a pull request" below.
7. Wait for the code review, and solve what it finds. See "Code review" below.

## Issues and pull requests

Make pull requests as small as possible, and make them often.

- **An issue comes first.** Every pull request solves an issue that was opened before it, and says so with `Fixes #number`. This includes documentation and tools.
- **One pull request solves one issue.** Two bugs are two issues and two pull requests, even when they are in the same file.
- **Keep changes together only when they can't work or be tested apart.** Say why in the pull request.
- **Split a big feature into steps.** Each step gets its own issue and pull request, and `main` must work after each one.
- **Start from `main`.** If a change needs another open pull request or touches the same lines, start from that branch instead. Say so in the text, with the order to merge them in.

### Text of a pull request

Write for someone who hasn't seen the issue or the code. They should understand on the first read what changes and what it means for them. Use these parts, in this order:

1. The 🤖 line if an agent wrote it, then `Fixes #number`, and the pull requests that have to be merged first.
2. **`## Why`**: what goes wrong or is missing today, in one to three sentences.
3. **`## What changed`**: numbered steps, one change each.
4. **`## What changes from now on`**: what server owners, boss makers or contributors do differently after the merge, as steps if there are several. If nobody has to do anything, say so.
5. **`## Proof`**: what the table under "Proof" below asks for.
6. **`## Old bosses`**, **`## Texts for players`** and **`## Tested`**. See "Old bosses", "Texts that players read" and "Testing on a server" below.

Run `python3 tools/check_pr.py TEXT.md` on a file with your text before you open the pull request. It finds parts that are missing. A check on the pull request does the same, and runs again when you change the text.

How to write them:

- **Say what it was and what it is now.** "It now prints every description that changed", not only "prints descriptions".
- **Start with what someone notices or does.** Explain the name of a file, script or setting the first time, and leave out details of the code that nobody needs to judge the change.
- **One change per step, in short sentences.** Put steps that someone follows in the order they do them.
- **Say it when somebody has to do nothing.** That is an answer too.
- **Read it once more as someone new to it.** If you have to read a sentence twice, rewrite it.

This example comes from the [boss creator website](https://github.com/Autismobox-TF2/FF2-Boss-Creator), where every ability is a card that people add to their boss. Instead of this:

> - `check_cards` fails for a new card until someone looked at the values that it starts with. `--seen NAME` says that they are good, and puts them in `tools/starts.json`

write this:

> ## Why
>
> A new card starts with example values, and nobody had to check those. Once, that gave every new boss a third person view.
>
> ## What changed
>
> 1. **`tools/check_cards.mjs` now also checks start values.** It fails when a card is new, or when an existing card starts with other values than before. It names the card and the values.
> 2. **You approve them with `node tools/check_cards.mjs --seen NAME`**, with the name of the card that the check gives. They are saved in the new file `tools/starts.json`.
>
> ## What changes from now on
>
> In most pull requests, nothing. When yours adds a card, or changes what a card starts with:
>
> 1. The check fails and lists the start values.
> 2. Check if they make a good start, and change them if not.
> 3. Run the command from above, and commit `tools/starts.json`. The check then passes.

### Links to bosses

When an issue or pull request names a boss that doesn't come with Freak Fortress 2: Overtime, link the name to the forum thread of that boss the first time you name it, for example `[Bowser Jr.](https://forums.alliedmods.net/showthread.php?t=283948)`. Then everyone can see who the boss is and download it.

- **Link the version you mean.** Some bosses have several versions with different abilities.
- **No thread?** Link another public page where the boss can be found, such as its GitHub repository. If there is none, say so.
- **Never link a private repository**, because most readers can't open it.
- **Bosses that come with Freak Fortress 2: Overtime** need no link. They are in `addons/sourcemod/configs/freak_fortress_2/`.

### Proof

Every pull request has a `## Proof` section, also one by the owner or an agent of the owner. "I tested it and it works" is not proof. Someone who reads it has to see that it works.

| Your change | Proof |
| --- | --- |
| Every change | What `python3 tools/test_pr.py` prints at the end: every test, its result and the commit |
| A fix | The same moment without and with the change: a video or picture, or the output of a test that fails without the fix and passes with it |
| A new ability or setting | The output of its automated test, a video from the game, and the config of the boss in the video. One video may show several settings. For a setting with nothing to see, the output of a test or the log is enough. Also show that leaving the setting out changes nothing |
| Something players see or hear | A picture or video from the game, without and with the change. Something new only needs the new one |
| Something nobody sees, such as the core | The output of a test, or the lines of the server's log, without and with the change |
| The compatibility layer | The same, with an old plugin that you didn't change, and its name |
| A check, tool or workflow | Its output when all is well, and its output with a mistake that you put in on purpose |
| Only documents | The output of each command that you wrote down or changed. If there is none, say that only text changed |

- **An issue about a bug has proof too.** Show the problem.
- **Say which commit it shows.** When you change the code after that, test again and replace the proof. Commits that only merge the base branch in don't count.
- **Say which one is without and which is with the change.**
- **Pick what fits.** Use a screenshot when one moment shows it, and a short video when it is about movement, sound or timing.
- **Paste real output.** Never type or change it yourself. Shorten it only where you say so.
- **Recording is free** with [OBS](https://obsproject.com), or with the Snipping Tool of Windows 11. GitHub takes a video of at most 10 MB, as `.mp4`, `.mov` or `.webm`. "Record it" in [docs/testing-in-game.md](docs/testing-in-game.md) says how to keep it small and your name out of it.
- **An agent can't record the game?** Then the person it works for does that.
- **Record it in the game**, on a server that runs the code of that pull request. Do not use mock-ups or edited pictures. Cropping is fine.
- **Keep private things out of view.** Everyone can see these files, so check for player names, Steam IDs, chat and server addresses first.
- **Upload the files to GitHub.** Do not commit them. Drag them into the text on the website, or let the GitHub CLI do it: `gh pr edit 12 --body-file text.md --attach before.png --attach after.png`. Where the text says `![Without the change](before.png)`, the picture appears in that place. A video needs a line of its own.

### Code review

Someone other than the author reviews the code of every pull request before it is merged. That can be a person or another agent.

- **First ask whether the problem can happen.** If a boss, a plugin, a script or somebody on the server can cause it, the fix is needed, even if nobody has run into it yet. Say in the comment who could.
- **Read the whole change before you compile or run it**, also changes in `.github/`, `tools/` and `tests/`.
- **Look at the proof first.** Is it all there, does it show this change, and is it about the newest code? If not, ask for it, and say **Changes requested**.
- **Judge the code**, not only the text of the pull request. Read the whole change against its base branch, and look up how the code it calls really works.
- **Look for** faults players would notice, things that stay behind after a boss, a round or a map ends, old bosses that would change, and guides that don't match the code.
- **Leave one comment with the result.** It says **Approved**, **Changes requested** or **Not needed**, and names the commit that was reviewed. An agent's comment starts with the 🤖 line from "Working with agents".
- **When changes are needed**, say for each fault in which file it is, what goes wrong and how to fix it.
- **It is only "Not needed" when the problem can never happen.** Say why it can't, and advise to close the pull request and its issue.
- **Say what you only suspect.** If the code can't show whether something goes wrong, ask for a test.
- **Check that what it does is what its description says.** No check can see that, and the same goes for which settings work together.
- **Name every text for players that an agent wrote or changed**, or say that there is none. See "Texts that players read".
- **Every comment gets solved, however small.** The review says **Changes requested** until they all are. The author solves them without being asked again. When the pull request is already merged, they go in a new one.
- **An old boss that plays differently is a requested change** when there is a way to keep it as it was, such as a line in its config or a setting that keeps the old way when left out. The owner only chooses when there is no such way, or when the change is something the owner asked for.
- **Look again after new commits**, and leave a new comment. An approval counts only for the commit it names. The exception is a commit that only merges the base branch in: check that the pull request's own changes stayed the same, and leave the comment as it is.
- **An agent's approval is not the owner's.** A pull request is merged only when the review says "Approved" and the owner agrees.

## Titles

Start every issue and pull request title with one tag in brackets, for example `[Porting] Rewrite Demopan`. An issue about a bug gets `[Fix]` too:

| Tag | Use it for |
| --- | --- |
| `[Fix]` | Something broken that now works |
| `[Feature]` | New functionality or a reusable ability part |
| `[Porting]` | Rewriting an old boss or plugin for FF2OT |
| `[Compatibility]` | The compatibility layer, or keeping up with game and SourceMod updates |
| `[Docs]` | Documentation only |
| `[Extras]` | Anything else, such as tools and workflows |
| `[Question]` | Only a question, in an issue |

## Labels

Give every issue and pull request exactly one of these labels when you open it, whatever tag its title has:

| Label | Use it for |
| --- | --- |
| `bug` | Something in the game doesn't work as it should, or a fix for that |
| `enhancement` | Something new, or something that can do more than before, such as an ability or a setting |
| `documentation` | Only guides and other documents change |
| `tools` | Things around the game, such as scripts, checks and builds |
| `question` | Only a question, in an issue. It needs no severity |

Add `compatibility` as a second label when it is about old FF2 bosses and plugins that run through the compatibility layer.

- **A pull request gets the same labels as the issue it fixes**, except the severity.
- **When two labels fit, choose what the change is for.** A bug fix that also updates a guide is `bug`, and a script that needed a fix is `tools`.
- **If you can't add labels**, because you are not a member of the repository, a maintainer does it for you.
- **Don't make a new label** without asking the owner first.

With the GitHub CLI, add `--label bug` to `gh issue create` or `gh pr create`. An issue also needs its severity: `--label bug --label "severity: high"`.

### Severity

Every issue also gets one severity label. It says how much players or server owners notice. Pull requests don't get one.

| Label | What a player or server owner notices |
| --- | --- |
| `severity: critical` | Nobody can play on: the server crashes, or rounds don't start or end |
| `severity: high` | A boss or one of its abilities doesn't work, or a player gets stuck, with no way around it |
| `severity: medium` | Something works only partly or only in some cases, something smaller doesn't work, or there is a way around it |
| `severity: low` | The game plays as it should, but something looks, sounds or reads wrong, or there is an error in the log |

- **Choose by what happens when it goes wrong**, not by how often it happens or how hard it is to fix.
- **When an issue isn't a bug**, choose by what is missing until it is done. An ability that a boss can't do without is `high`, and one that a boss can be played without is `medium`. For documents and tools, it is `medium` when mistakes can get into the game because of it, and otherwise `low`.
- **When you doubt between two levels**, choose the higher one. Whoever looks at the issue next can lower it.

## Working with agents

Agents are welcome, under these rules. They apply to everyone.

- **Label it.** Anything an agent writes on GitHub, such as a pull request, issue or comment, starts its text with 🤖 and says an agent wrote it. Do not put the emoji in the title.
- **A human reviews everything.** Nothing an agent wrote is merged until a person has read it and understands it. Say "Reviewed by" only when that has happened, and name the person.
- **Leave out links to a conversation with an AI, and "Generated by" lines**, in texts and in commits. Some tools add them by themselves, so look before you post.
- **People talk to people.** Do not use a bot to answer someone, argue a review or hold a discussion for you. An agent may give you facts or a draft. The reply is yours to write.
- **You are responsible** for what your agent submits. Read and understand it before you ask for a review. A pull request from a fork stays a draft until then.
- **Name yourself as co-author.** Every commit your agent makes ends with the line `Co-authored-by: Your Name <ID+username@users.noreply.github.com>`, so GitHub lists you as a contributor too. Your own noreply address is in your [email settings](https://github.com/settings/emails). An agent that doesn't know it asks, and doesn't make one up.
- **Say only what happened.** An agent that didn't test or look something up says so.

Once a person has read the text, it starts with this line, written by that person or with their approval:

> 🤖 Written by an agent, but I (human) reviewed it before posting.

Pull requests to this repository and our other ones may open before that, also from a fork. Never open one at the original project, or anywhere else, that nobody has read. Until a person has read the text, it starts with:

> 🤖 Written by an agent. Not yet reviewed by a human.

## Documenting an ability

Every ability and every setting has a description in the comment at the top of its plugin. `tools/list_parts.py` turns those comments into [docs/parts.json](docs/parts.json), the list that the boss creator website reads.

When you add or change an ability:

1. Add it to the comment at the top of its plugin, with every setting the code reads. Give each setting an example value and a description. The example also tells the website what kind of value it is, so write a number such as `0.0` for a setting that is a number. Left empty, the website shows a text box:

   ```
   "rage_example"	// Heals players
   {
   	"slot"		"0"		// Ability slot
   	"amount"	"100.0"	// Health to give
   	"distance"	""		// Max distance of enemies and allies

   	"plugin_name"	"ff2r_status_abilities"
   }
   ```
2. Run `python3 tools/list_parts.py`, and commit `docs/parts.json` with your change.
3. Look at your lines in `docs/parts.json`, and check that the type of each setting is right.
4. Run `python3 tools/check_parts.py`. Every pull request runs it too, and it fails when:
   - an ability in the code isn't in the comment, or the other way around
   - the code reads a setting that the ability doesn't list
   - an ability or setting has no description, or one of more than 200 characters
   - `docs/parts.json` is out of date

The check reads the code as text, so it can miss a setting. When it can't tell which ability a setting belongs to, it accepts the setting if the comment has it anywhere. It also can't tell if a description is right or reads well. The reviewer looks at both.

A setting that works for every ability of a plugin can be explained once, above the first ability. The check then accepts that name for all abilities of that plugin, so still list it at an ability where it matters. An old name that still works gets a line of its own that starts with `//`. A setting that still works, but that new bosses shouldn't use, goes below the line `// Old settings that still work` at the end of its ability.

Name a setting like the other abilities do: look in [docs/parts.json](docs/parts.json) for a name that already means the same, such as `duration`, `distance`, `amount` and `delay`. Abilities don't all use the same units: health can be an amount or a fraction, and a chance a fraction or a percentage. Do it like the closest ability, and name the unit in the description when it isn't clear.

### Writing a description

Say directly what happens in the game, as short as you can.

- **Start an ability with what it does**, such as "Damages players" or "Pulls players to the boss". Don't go through its steps.
- **Keep a simple setting to a few words**, such as "Duration", "Explosion radius" or "Amount of clones to summon".
- **Use the words players use**, such as cooldown, multiplier, radius, crosshair and respawn.
- **Start a setting that is true or false with "If"**, such as "If to pull allies". Say what false does only when it isn't clear.
- **Put a limit, default or special value last, in its own short sentence.** The result comes before the condition: "No max range if left blank", "0 means no limit", "Below 0 pushes away".
- **Write a default from another setting as** `Uses "high" if left blank`. `tools/list_parts.py` finds the default by those words.
- **Don't explain after a colon**, and leave out what the names of the ability and the setting already say.
- **Write "sentry gun"** in small letters.

For more examples, read the descriptions in [docs/parts.json](docs/parts.json).

| Instead of | Write | Why |
| --- | --- | --- |
| Sentry Guns lose control: they turn around and fire rockets | Sentry guns start spinning around and firing rockets | Say what happens. Don't announce it and then explain it after a colon |
| Lightning that hits the closest enemy, then the closest one to them, and so on | Lightning that chains between enemies near each other | Name the effect instead of going through its steps |
| Damage of every jump, compared to the one before | Damage multiplier of consecutive jumps | Use the usual gaming word |
| The boss attacks by itself | The boss attacks automatically | Use the usual gaming word |
| If every second attack uses the other fist, with fists | If every second attack uses the other fist | Leave out what is already clear |
| Max distance from the boss. If left blank, there is no limit | Max distance from the boss. No max range if left blank | Put the result first, then the condition |
| If the rockets count as the boss's and hurt the Engineer's team. If false, they hurt the boss and the Engineer | If the rockets count as the boss's and hurt the Engineer's team. Hurt the boss and the engineer if false | Put the result first, then the condition |
| Most enemies it can hit, 0 for no limit | Most enemies it can hit. 0 means no limit | Give a special value its own short sentence |

These are descriptions for people who make bosses. An agent may write them, but not the texts that players see in the game.

## Texts that players read

A person writes every text that players read. An agent never writes, rewords, shortens, translates or corrects one, not even a typo.

This is about everything players see in the game: the phrases in `addons/sourcemod/translations/`, weapon changes, menus, chat, texts on the screen, and the names and descriptions of bosses and modifiers. It also covers texts in the code of a plugin, such as a default for when a config has none, and example texts in a guide, because people copy those into their boss.

- **An unclear or wrong text** goes on the list of texts for a person to write, or in an issue. Say where it is, what it says now and what is wrong with it. Don't suggest new words.
- **A change that needs a new text** says in the pull request which text is missing and what it has to tell the player. It is merged once a person has written the text.
- **Put in the words a person gave exactly as they are**, and say in the pull request who wrote them.
- **When code moves**, take its texts along unchanged.

Documentation, code comments, error logs and texts on GitHub are not part of this.

## Checking the code

`python3 tools/check_code.py` finds mistakes that compile fine and only show up on a server, such as hurting a player inside `TF2_OnTakeDamage`. Every pull request runs it too. The top of the file says what it looks for.

When you find such a mistake, add it there if a script can see it, instead of writing it in a guide.

`python3 tools/check_changes.py origin/main` compares your branch with `main`, and names everything old that is gone or different: natives, forwards, server settings, commands, abilities, defaults and phrases. Every pull request runs it. When it names something:

1. Keep the old name or value next to the new one, if you can.
2. Did you change it on purpose? Put the line that it prints in `tools/on_purpose.txt`, with ` # ` and the reason behind it, and explain it under "Old bosses" in the pull request.

It also warns about every new or changed text for players. Those come from a person, see "Texts that players read".

## Compiling

The commands here are for Linux. On Windows, run them in [WSL](https://learn.microsoft.com/windows/wsl/install). Python scripts in `tools/` also run on Windows itself, with `python` instead of `python3`.

Continuous integration compiles every pull request with SourceMod 1.12 and 1.13. The core and the default, menu and spell menu abilities are compiled without the optional includes too, and everything with them. Both must pass, so code there that uses an optional plugin must sit behind the same `#if defined` checks as the code around it. `ff2r_status_abilities`, `ff2r_power_abilities` and `ff2r_weapon_abilities` always need the optional includes. `.github/workflows/compile.yml` has the exact commands, and `.github/setup.sh` and `.github/optional.sh` fetch the includes.

The easiest way to compile all plugins and the tests on your own Linux machine is this. It downloads the compiler into the folder, and needs Python 3.12 or newer, but no Docker:

```bash
python3 tests/run.py ~/ff2-tests --compile
```

It uses SourceMod 1.12 with the optional includes. To compile in another way, download SourceMod from [sourcemod.net](https://www.sourcemod.net/downloads.php) and work in a copy of the repository, because the setup scripts edit version numbers in the source:

```bash
SM=/path/to/sourcemod/addons/sourcemod/scripting
export GITHUB_ENV=/dev/null PLUGIN_VERSION_REVISION=local
bash .github/setup.sh
bash .github/optional.sh
cd addons/sourcemod/scripting
$SM/spcomp64 -E -O2 -v2 -i include -i $SM/include freak_fortress_2.sp
$SM/spcomp64 -E -O2 -v2 -i include -i $SM/include ff2r_status_abilities.sp  # the plugin you changed
```

Skip `optional.sh` to check a plugin without the optional includes.

Merging to `main` runs the packaging workflow, which publishes a release. Put `[skip]` in the merge commit message when a change needs no release, such as a documentation change. The text of a release lists the title of every pull request merged since the release before it, including the ones merged with `[skip]`.

## Old bosses

A server owner must be able to update without changing or compiling anything. So check for every pull request whether something that works on `main` today would stop working, or work differently:

- old FF2 bosses and plugins that run through the compatibility layer
- boss configs made for FF2 Rewrite, from this fork, the original project or anyone else
- plugins compiled with an older `ff2r.inc`
- server settings, saved player preferences and VScript files

Look especially at changed defaults, at natives, forwards, settings and plugins that are renamed or removed, and at settings that start to do something they didn't do before.

- **Say the outcome in the pull request**, in a part called `## Old bosses`. If nothing changes, one sentence is enough. If something does, say what changes, who notices it and what they have to do.
- **Avoid a break when you can.** Keep the old name or behavior next to the new one, or make the new behavior a setting.
- **A fix can change old bosses too.** Say when only the bug itself goes away, and when a boss could have relied on it.
- **The reviewer checks this separately**, from the code and not from the text of the pull request. The review comment has its own line about old bosses. When something breaks, a clear warning comes first, right after the 🤖 line.
- **Only the owner decides to merge a pull request that breaks something**, after reading that warning.

## Automated tests

Every pull request also runs the [automated tests](tests/README.md). They start a TF2 server on GitHub and play a round with bots for every boss that comes with FF2 Overtime. That takes about four minutes.

- **They must pass** before a pull request is merged. The log says what failed.
- **When you fix a bug** that these tests could have found, add a test that fails without your fix.
- **When you add an ability or a setting**, add a test if bots can show that it works, such as health that goes up. Also test that leaving the setting out changes nothing. "Abilities" in [tests/README.md](tests/README.md) tells how, and it needs no server of your own.
- **When you change what a test checks on purpose**, change the test in the same pull request, and say so in its text.
- **They don't replace the checks below.** About 30 abilities aren't used in any of these tests, and the others only with the settings in `tests/abilities/`. The tests also don't look at anything a player sees.

## Testing on a server

**Check everything.** Every boss ability, and every addition or change to a plugin, is checked on a server before the pull request is ready. This includes each new setting, and each place where a fix was applied.

- Check the code of the branch itself. A test of another build that contains the same change is not enough.
- "Not tested" is not a result. Find a way to test it, or take that part out of the pull request.
- If only a person can judge something, such as how it feels to play, ask that as a question to the reviewer.
- Things around the change, such as downloading the files as a new player, don't have to be checked.

For each change:

- Turn on `ff2_debug 1` and check SourceMod's error log after each round.
- Play at least one full round with a boss that uses the change, and one with a default boss.
- For compatibility layer changes, test with an unmodified old plugin.

Also try what a boss maker or a player will do sooner or later:

- **Again and again.** Use the ability several times in one round, also while the last use still runs, and play at least three rounds. Nothing may stay behind after the round, the boss or the map.
- **Every setting** filled in, left empty and left out, and with 0, a number below 0 and a very high one. Then settings together, such as a delay with a duration.
- **Every target** it accepts: one enemy, all enemies, allies, the boss, and nobody at all.
- **Every trigger** that makes sense: the rage, a button, a timer, a kill and a hit.
- **At a bad moment**: when the boss or the target dies, leaves, changes class or is stunned or übercharged in the middle of it.
- **With more than one boss**, and with an ability that is on the boss twice with other settings.

Say under "Tested" which of these you tried. Leave out what can't apply to your change.

### Ways to test

- **`python3 tools/test_pr.py`** is required for every pull request. It runs everything that GitHub runs, on your last commit, and ends with the part for under "## Proof". It needs Linux or WSL, Git, Python 3.12 or newer, wget and Docker, and about 5 GB of disk space. It says what is missing. With only documents changed, it takes a minute and needs no Docker. Otherwise it takes 15 minutes to an hour, because it uses every ability of the plugins you changed, and all abilities when you changed the core. It says nothing during a test, so it doesn't hang. A check on the pull request fails when something in it failed, or when code changed after that commit. Then run it again. That also goes for a merge with `main` that changed the same file as you.
  - Can't you use Docker? Let GitHub run it: open the Actions tab of your fork, allow workflows, choose "Everything" and start it on your branch. The proof is on the page of that run.
  - The check only reads the text, so someone could type the result themselves, or change the checks in the same pull request. That's why GitHub runs the same tests again, and the review looks at every change in `tools/`, `tests/` and `.github/`.
- **A test in `tests/`** runs on GitHub, or on your computer with Docker. Good for everything that bots can show. See [tests/README.md](tests/README.md).
- **A server on your own computer, with bots and the game itself.** Needed for what only a player sees or hears. [docs/testing-in-game.md](docs/testing-in-game.md) goes from nothing to a video, step by step.

All of this is free: TF2, a TF2 server on your own computer and Docker. Nobody tests your change for you. If you can't test it, open an issue instead, so someone else can make it.

[docs/engine-notes.md](docs/engine-notes.md) lists surprising behavior of TF2, SourceMod and bots.

## Style

Match the file you are editing: tabs, braces on their own line, `if(` without a space, and `#pragma newdecls required`.
