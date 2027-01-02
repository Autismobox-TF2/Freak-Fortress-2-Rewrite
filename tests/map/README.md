# Boss testing map

`arena_bosstest` is a small TF2 map for testing bosses, with bots or with a person in the game. It works with FF2 like any other arena map. The tests in this folder's parent use it.

An agent made it for this project, with TF2's own map tools. It has the same license as the rest of this repository. No files of TF2 are in it: it uses TF2's sky, water and capture point from the game, and has its own plain grey materials. The reflections in it are made by the map tools.

## Use it

1. Copy `arena_bosstest.bsp` to `tf/maps`.
2. `changelevel arena_bosstest`

Move the boss from the server console. The first living player on BLU counts as the boss.

| Command | What it does |
| --- | --- |
| `script BossTest.Go("spot_wall")` | Puts the boss on a named place |
| `script BossTest.Studio()` | Puts the boss in the evenly lit camera room |
| `script BossTest.Dark()` | Puts the boss in the dark camera room, for glows and particles |
| `script BossTest.Arena()` | Puts everyone back on their spawn points |
| `script BossTest.Where()` | Prints everyone's team, place and health |

## Named places

All are `info_target` entities, except the spawn points.

| Name | Place |
| --- | --- |
| `boss_spot_01` to `16`, `bot_spot_01` to `32` | The BLU and RED spawn points |
| `range_0100` to `range_2000` | Every 100 units from `boss_spot_01`, also marked on the floor. Every 500 units the line is wider |
| `spot_open` | Open floor under the sky |
| `spot_wall`, `spot_climb` | In front of the 512 high wall. The other walls are 64, 128 and 256 high |
| `spot_ledge` | On the 384 high tower |
| `spot_tunnel` | In a tunnel that is 96 high |
| `spot_pool` | At the bottom of the pool, 192 deep |
| `spot_closed_room` | In a room with a roof and one doorway |
| `spot_point` | On the capture point |
| `cam_target_boss`, `dark_cam_target_boss` | Where the boss stands in the camera rooms |
| `cam_front`, `cam_side`, `cam_back`, `cam_face`, `cam_giant` | The cameras. The dark room has the same ones, starting with `dark_`. Coordinates are in `cameras.txt` |

## Change it

`build.py` writes the map source, `arena_bosstest.vmf`, which also opens in Hammer. Change the script, not the `.vmf`, because the next build overwrites it.

1. `./compile.sh "<Team Fortress 2 folder>"` in Git Bash. It needs Python and TF2 on Windows, and writes nothing into the game's folder.
2. Open the map in TF2, run `buildcubemaps`, and copy the changed `.bsp` back here. Without this step, shiny materials reflect the sky, also in the camera rooms.
3. `./pack.sh "<Team Fortress 2 folder>"` makes the file about six times smaller.
