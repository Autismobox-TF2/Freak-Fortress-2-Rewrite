# Contributing to the engine

This repository is a fork of [Batfoxkid/Freak-Fortress-2-Rewrite](https://github.com/Batfoxkid/Freak-Fortress-2-Rewrite). It holds the core plugin and its bundled ability plugins. Ported bosses live in a separate archive repository.

## What belongs here

- Fixes to the core plugin and the bundled ability plugins
- Reusable ability parts and other features that bosses can share, including ones old FF2 versions had
- Bug fixes to the compatibility layer, but not additions to it
- Documentation of the above

A new boss does not belong here. Neither does an ability that does several things for one boss: split it into parts first.

## Making a change

1. Look in [docs/porting-todo.md](docs/porting-todo.md) for an existing item.
2. Open an issue for the bug or the feature, unless there is one already. Then branch from `main` and make one small change that solves it. See "Issues and pull requests" below.
3. Do not break existing bosses. New config keys need a default that keeps today's behavior. Do not rename or remove natives or forwards.
4. Update the documentation the change affects: the comments in `include/ff2r.inc` for the API, the comment at the top of the `.sp` file for ability arguments, and `docs/` for the compatibility layer.
5. Compile, then check everything you changed on a server. See "Testing on a server" below.
6. In the pull request, say what changed, which boss needed it, and how you checked each part.
7. Wait for the code review, and solve what it finds. See "Code review" below.

## Issues and pull requests

Make pull requests as small as possible, and make them often.

- **An issue comes first.** Every pull request solves an issue that was opened before it, and says so with `Fixes #number`. This includes documentation and tools.
- **One pull request solves one issue.** Two bugs are two issues and two pull requests, even when they are in the same file.
- **Keep changes together only when they can't work or be tested apart.** Say why in the pull request.
- **Split a big feature into steps.** Each step gets its own issue and pull request, and `main` must work after each one.
- **Start from `main`.** If a change needs another open pull request or touches the same lines, start from that branch instead. Say so in the text, with the order to merge them in.

### Proof

When a change is about something players can see, such as text on the screen, a menu, a model, a color or an effect, the issue and the pull request both have a `## Proof` section.

- **In the issue**, show the problem.
- **In the pull request**, show the same moment without and with the change, and say which is which.
- **Pick what fits.** Use a screenshot when one moment shows it, and a short video when it is about movement or timing.
- **Record it in the game**, on a server that runs the code of that pull request. Do not use mock-ups or edited pictures. Cropping is fine.
- **Keep private things out of view.** Everyone can see these files, so check for player names, Steam IDs, chat and server addresses first.
- **Upload the files to GitHub.** Do not commit them. Drag them into the text on the website, or let the GitHub CLI do it: `gh pr edit 12 --body-file text.md --attach before.png --attach after.png`. Where the text says `![Without the change](before.png)`, the picture appears in that place. A video needs a line of its own.

If you can't record it yet, keep the section and say what is still missing. If nothing can be seen, leave the section out and describe the test as usual.

### Code review

Someone other than the author reviews the code of every pull request before it is merged. That can be a person or another agent.

- **First ask who runs into it.** Look for a real boss, plugin or server where the problem happens. A fault that only a made-up test can show is not worth a pull request. A setting or command that players, server owners or boss makers are told to use does count, even if no boss uses it yet.
- **Judge the code**, not only the text of the pull request. Read the whole change against its base branch, and look up how the code it calls really works.
- **Look for** faults players would notice, things that stay behind after a boss, a round or a map ends, old bosses that would change, and guides that don't match the code.
- **Leave one comment with the result.** It says **Approved**, **Changes requested** or **Not needed**, and names the commit that was reviewed. An agent's comment starts with the 🤖 line from "Working with agents".
- **When changes are needed**, say for each fault in which file it is, what goes wrong and how to fix it. Keep remarks that don't block the pull request apart from the faults.
- **When it is not needed**, say where you looked and why nobody runs into it, and advise to close the pull request and its issue. Don't approve it because the code is right.
- **Say what you only suspect.** If the code can't show whether something goes wrong, ask for a test.
- **Look again after new commits**, and leave a new comment. An approval counts only for the commit it names. The exception is a commit that only merges the base branch in: check that the pull request's own changes stayed the same, and leave the comment as it is.
- **An agent's approval is not the owner's.** A pull request is merged only when the review says "Approved" and the owner agrees.

## Titles

Start every issue and pull request title with one tag in brackets, for example `[Porting] Rewrite Demopan`:

| Tag | Use it for |
| --- | --- |
| `[Fix]` | Something broken that now works |
| `[Feature]` | New functionality or a reusable ability part |
| `[Porting]` | Rewriting an old boss or plugin for FF2R |
| `[Compatibility]` | The compatibility layer, or keeping up with game and SourceMod updates |
| `[Docs]` | Documentation only |
| `[Extras]` | Anything else, such as tools and workflows |

## Labels

Give every issue and pull request exactly one of these labels when you open it, whatever tag its title has:

| Label | Use it for |
| --- | --- |
| `bug` | Something in the game doesn't work as it should, or a fix for that |
| `enhancement` | Something new, or something that can do more than before, such as an ability or a setting |
| `documentation` | Only guides and other documents change |
| `tools` | Things around the game, such as scripts, checks and builds |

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
- **People talk to people.** Do not use a bot to answer someone, argue a review or hold a discussion for you. An agent may give you facts or a draft. The reply is yours to write.
- **You are responsible** for what your agent submits.

Once a person has read the text, it starts with this line, written by that person or with their approval:

> 🤖 Written by an agent, but I (human) reviewed it before posting.

Only pull requests in our own repositories may open before that. Until the review, they start with:

> 🤖 Written by an agent. Not yet reviewed by a human.

## Sending changes to the original project

Work is merged into this fork's `main` first. An agent posts nothing on [Batfoxkid's repository](https://github.com/Batfoxkid/Freak-Fortress-2-Rewrite) without the project owner's approval of that exact text.

For a bug report:

1. Reproduce the bug on a server. Do not report a bug found only by reading the code.
2. The agent writes the whole issue, using that repository's bug report template, and shows it to the owner.
3. The owner reads it and approves it, or asks for changes. Each issue is approved separately.
4. Only then is it posted, with this opening:

> 🤖 Written by an agent, but I (human) reviewed it before posting.

The owner answers any replies. Pull requests to that repository wait until its maintainer has said that agent-written code is welcome.

To keep changes easy to send, keep each one small and do not reformat code you are not changing.

## Compiling

Continuous integration compiles every pull request to `main` with SourceMod 1.12 and 1.13, first without the optional includes and then with them. Both must pass, so code that uses an optional plugin must sit behind the same `#if defined` checks as the code around it. `.github/workflows/compile.yml` has the exact commands, and `.github/setup.sh` and `.github/optional.sh` fetch the includes.

To compile on your own Linux machine, download SourceMod from [sourcemod.net](https://www.sourcemod.net/downloads.php) and work in a copy of the repository, because the setup scripts edit version numbers in the source:

```bash
SM=/path/to/sourcemod/addons/sourcemod/scripting
export GITHUB_ENV=/dev/null PLUGIN_VERSION_REVISION=local
bash .github/setup.sh
bash .github/optional.sh
cd addons/sourcemod/scripting
$SM/spcomp64 -E -O2 -v2 -i include -i $SM/include freak_fortress_2.sp
```

Skip `optional.sh` to check the build without the optional includes.

Merging to `main` runs the packaging workflow, which publishes a release. Put `[skip]` in the merge commit message when a change needs no release, such as a documentation change.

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

## Style

Match the file you are editing: tabs, braces on their own line, `if(` without a space, and `#pragma newdecls required`.
