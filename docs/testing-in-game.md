# Testing in the game

A guide on how to play your own change on your own computer, and how to record it as proof for a pull request. You need TF2, about 15 GB of free space. Everything is free.

The server in this guide can only be joined from your own computer.

## 1. Make a server

1. Download [SteamCMD](https://developer.valvesoftware.com/wiki/SteamCMD) and put it in its own folder.
2. Open a command line in that folder, and install the TF2 server. Use `./steamcmd.sh` instead of `steamcmd` on Linux, and choose any empty folder:

   ```
   steamcmd +force_install_dir C:\tf2-server +login anonymous +app_update 232250 validate +quit
   ```
3. Put Metamod, SourceMod and FF2 on it with steps 2 to 7 of "Starting from a vanilla TF2 server" in the [readme](../README.md#installation).
4. Copy [`tests/bots.cfg`](../tests/bots.cfg) to `tf/cfg`. Make the file `tf/cfg/server.cfg` with one line: `exec bots.cfg`.
5. Start the server from its own folder. On Windows use `srcds.exe`, because `srcds_win64.exe` is slower and logs an error about a missing function:

   ```
   srcds.exe -console -game tf -insecure -ip 127.0.0.2 +sv_lan 1 +maxplayers 24 +map arena_lumberyard
   ```

   On Linux, start `./srcds_run` with the same settings.
6. Type `sm plugins list` in the server console. The list shows `Freak Fortress 2: Overtime`.

Never leave out `-insecure` when you test, and don't use this server to play with others.

## 2. Put your change on it

**A plugin.** Compile it, see "Compiling" in [CONTRIBUTING.md](../CONTRIBUTING.md). Copy the `.smx` file to `tf/addons/sourcemod/plugins`, over the old one, and restart the server.

**A boss from the [website](https://github.com/Autismobox-TF2/FF2-Boss-Creator).**

1. Press Export and unpack the zip. Everything is in one folder with the name of the boss.
2. Open that folder, and copy the folders inside it to your server's `tf` folder. Don't copy the folder around them.
3. Add the name of the boss's `.cfg` file, without `.cfg`, to the list of bosses, such as `"guide_test" ""`, in `tf/addons/sourcemod/data/freak_fortress_2/characters.cfg`.
4. Type `map arena_lumberyard` in the server console. The server now knows the boss.

Give a test boss its own name and description, so a video shows which boss it is.

## 3. Play it

1. Bots need a file to find their way. Type `sv_cheats 1` and then `nav_generate` in the server console. Wait until the map has changed, which takes from 15 seconds to some minutes.
2. The server can go to another map after that. Type `sv_cheats 0` and then `map arena_lumberyard`.
3. Start TF2, open its console, and type `connect 127.0.0.2`. Pick a team and a class.
4. Type `tf_bot_add 8` in the server console. The first round starts after about a minute and a half.
5. Become your own boss, with your name in the game instead of `NAME`. Type these in the server console:
   - For the next round: `ff2_addpoints NAME 5000`, then `ff2_override Guide Test`. Write the name of the boss without quotes here.
   - In the middle of a round: `ff2_makeboss NAME "Guide Test"`, with quotes.
6. `ff2_setcharge NAME 100` fills the Rage Meter, so you don't have to wait for it.
7. Play at least three rounds, and try what "Testing on a server" in [CONTRIBUTING.md](../CONTRIBUTING.md) lists.
8. Look in `tf/addons/sourcemod/logs`. A file that starts with `errors_` has what went wrong.

## 4. Record it

1. Your name is in the chat and the list of kills. Type `sm_rename NAME Tester` in the server console first.
2. Record with [OBS](https://obsproject.com) or with the Snipping Tool of Windows 11.
3. Show the cause and what it leads to, such as the full Rage Meter, the rage and the enemies it hits.
4. Keep it under 10 MB, which is the most that GitHub takes. 17 seconds at 1280 by 720 is already about that much, so 960 by 540 is a good size. This makes a video smaller with [ffmpeg](https://ffmpeg.org):

   ```
   ffmpeg -i film.mp4 -vf scale=960:-2 -c:v libx264 -crf 26 -pix_fmt yuv420p -an small.mp4
   ```

   Leave out `-an` when it is about a sound.
5. Look at the whole video before you upload it. Is a name, a chat message or an address in view?
