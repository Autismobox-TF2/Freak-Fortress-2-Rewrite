# Compatibility layer for old FF2 plugins

Freak Fortress 2 Rewrite (FF2R) can load boss configs and ability plugins ("subplugins") written for older FF2 versions. This document says what that layer does, where it differs from the old behavior, and what is missing. The work list is in [porting-todo.md](porting-todo.md).

How this was checked: by reading this repository at `f60b75d` against [Batfoxkid/FreakFortressBat](https://github.com/Batfoxkid/FreakFortressBat) `4090e7e` ("Bat"), [50DKP/FF2-Official](https://github.com/50DKP/FF2-Official) `131a2d5` ("50DKP") and [Steell/Freak-Fortress-2](https://github.com/Steell/Freak-Fortress-2) `9623ab6` ("Steell"). Nothing here has been confirmed on a live server yet.

**This covers only old plugins that have not been ported.** A finished port is written for FF2R's own API, `ff2r.inc`, and needs neither this layer nor the old include files.

## Where the code is

| File (under `addons/sourcemod/scripting/freak_fortress_2/core/`) | Role |
| --- | --- |
| `natives_old.sp` | Registers the old `FF2_*`, `FF2Data.*` and `VSH_*` natives, and the `freak_fortress_2` and `saxtonhale` library names |
| `forwards_old.sp` | Fires the old `FF2_On*` forwards |
| `bosses.sp`, `LoadCharacter` | Reads old and new boss configs, and rejects versions it does not support |
| `bosses.sp`, `UseAbility` | Runs old charge abilities (slots 1 to 3) and calls both the old and new ability forwards |
| `bosses.sp`, `EnableSubplugins` / `DisableSubplugins` | Loads and unloads the `plugins/freaks` folder |

## Which FF2 versions it targets

| Old version | Coverage |
| --- | --- |
| Bat (Unofficial FF2, 1.20 era) | Every native name is registered. Some behave differently, see below. |
| Steell (1.0x) | Every native name except `FF2_GetBossMax` |
| 50DKP repository head (the unfinished 2.0 rewrite) | Not targeted. It renamed natives and passes string argument names where the others pass numbers. |

A registered name does not mean identical behavior, and a plugin compiled against the 50DKP 2.0 include can load and still read wrong arguments.

## Boss configs

### Accepted as they are

- `"version"` missing, `"1"` or `"99"`. `"fversion"` missing or `"2"`.
- `"ability1"`, `"ability2"` and so on. Each section is renamed to its `"name"` value when loaded.
- `"weapon1"` and so on, using `"name"` as the weapon class.
- Slot from `"slot"` or `"arg0"`, plus `"buttonmode"` and `"life"`.
- `"companion"` given as a boss name or filename.
- `"map_only"` and `"map_exclude"`, next to the newer `"map_listing"`.
- Numbered sound lists (`"path1"`, `"time1"`, `"slot1"`, `"vo1"`), `"download"`, `"mod_download"`, `"mod_precache"` and `"mat_download"`.
- `n` and `x` as the player count in `health_formula` and `ragedamage`.

A config without `"fversion" "2"` is treated as a v1 boss. The server's `ff2_boss_triple`, `ff2_boss_crits`, `ff2_boss_healing` and `ff2_boss_knockback` cvars then fill in keys the config leaves out.

### Rejected

`"version" "2"` (50DKP 2.0) and any other version, and `"fversion"` other than 2. The server log names the reason. A plugin can override this check by returning `Plugin_Handled` from `FF2R_OnBossPrecache`.

### Different or ignored

- **Two abilities with the same name:** sections are keyed by ability name, so only one of them survives. Give them different names if the plugin matches by prefix, which most default abilities do (`rage_new_weapon` and `rage_new_weapon_2`).
- **Order:** abilities and weapons run in hash map order, not in the order `ability1`, `ability2`. Do not rely on order.
- **Weapon attributes:** unless `"override"` is set, FF2R adds attributes `2 ; 3.1`, and `275 ; 1` for ordinary weapons. Check a weapon's damage after porting.
- **Models:** only `.mdl`, `.dx90.vtx`, `.vvd` and `.phy` are sent to players. Old `.dx80.vtx` and `.sw.vtx` files are not sent, unless the config lists them by full name under `"download"`.
- **Boss keys that Bat reads and FF2R does not:** `nofirst`, `noversus`, `theme`, `donator`, `pointtype`, `countdowntime`, `countdownhealth`, `countdownalive`, `countdownovertime`, `rocketjump`, `miniontimer`, `blockcap`, `healing_over`, `healing_lives`, `icon`. They are ignored without a warning.

## Old plugins

### Loading

Plugins in `plugins/freaks` (the `ff2_plugin_subplugins` cvar) load when the first boss is created. The loader then renames the files to `.ff2`, and also accepts files that already have that extension.

Compiling an unported plugin from source, for example to see how the original behaves, needs the old include files. This repository does not ship them. Use the ones from FreakFortressBat (GPL-3.0). An already compiled `.smx` does not need them. `freak_fortress_2_subplugin.inc` provides `OnPluginStart2` and `FF2_OnAbility2`.

### Natives that differ from Bat

| Native | What happens in FF2R |
| --- | --- |
| `FF2_SetClientGlow` | **Bug.** Ignores `time1`. `FF2_SetClientGlow(client, 5.0)` shortens the glow by one second and does not add five. |
| `FF2_ReportError` | **Bug.** Shares its handler with `FF2_LogError`, which reads the message from parameter 1. In `FF2_ReportError`, parameter 1 is the boss index and the message is parameter 2. |
| `FF2_DoAbility` | **Bug.** Does not strip `.smx` from the plugin name. When the config sets `plugin_name` and the caller passes `this_plugin_name`, nothing happens. |
| Most natives taking a boss index | **Bug.** Index `-1` can resolve to a player who is not a boss, because that is also the "no boss" value. Bat returns -1 from `FF2_GetBossUserId(-1)`. |
| `FF2_SelectBoss` | Stub, always returns false |
| `FF2_SetClientShield` | Stub, does nothing |
| `FF2_GetClientShield` | Returns 100 for a Demo shield or Razorback and -1 otherwise. There is no partial shield health. |
| `FF2_IsBossVsBoss` | Always returns true. In Bat it is true only in Boss vs Boss. |
| `FF2_GetSpecialKV` | Re-reads the config file and closes the handle on the next frame. Changes to it are lost, and it must not be stored. |
| `FF2_SetFF2flags` | Only stores the minion, HUD, talking, pickup and wearable flags. The rest are ignored. |
| `FF2_GetFF2flags` | Calculated from current state. `FF2FLAG_USEBOSSTIMER`, `CLASSHELPED` and `HASONGIVED` are always on. |
| `FF2_GetAbilityArgument*`, `FF2_GetArgNamed*` | Ignore the plugin name and look up by ability name only |
| `FF2_GetFF2Version`, `FF2_GetForkVersion` | Return 1.11.0 and 2.0.0 |

### Natives that do not exist

A plugin that needs one of these will not load, unless it marks the native as optional.

- **Steell:** `FF2_GetBossMax`
- **50DKP 2.0:** `FF2_RegisterSubplugin`, `FF2_UnregisterSubplugin`, `FF2_GetBossKV`, `FF2_GetBossRageDistance`, `FF2_SetClientDamage`, `FF2_UseAbility`, `FF2_GetFF2Flags`, `FF2_SetFF2Flags`, `FF2_FindSound`, `FF2_SetSoundFlags`, `FF2_ClearSoundFlags`, `FF2_CheckSoundFlags`

### Forwards

These fire: `FF2_PreAbility`, `FF2_OnAbility`, `FF2_OnMusic`, `FF2_OnMusic2`, `FF2_OnMusicEx`, `FF2_OnMusicPerBoss`, `FF2_OnTriggerHurt`, `FF2_OnSpecialSelected`, `FF2_OnAddQueuePoints`, `FF2_OnLoadCharacterSet`, `FF2_OnLoseLife`, `FF2_OnAlivePlayersChanged`, `FF2_OnBackStabbed`.

- `FF2_OnAbility` passes four values: boss, plugin, ability, status. That matches Bat's code. The 50DKP 2.0 version passes slot and status, so a plugin written for it reads the status as the slot.
- `FF2_OnDifficulty` (Bat) never fires. The FF2R equivalent is `FF2R_OnBossModifier`.
- `VSH_OnDoJump`, `VSH_OnDoRage` and `VSH_OnDoWeighdown` never fire.
- 50DKP 2.0's `FF2_OnRage`, `FF2_OnSuperJump`, `FF2_OnWeighdown`, `FF2_OnBossSelected` and `FF2_OnParseUnknownVariable` never fire.

### Old ability plugins

FF2R does not include `default_abilities`, `ffbat_defaults`, `ff2_dynamic_defaults` or `ff2_1st_set_abilities`. A config that names one of them needs that plugin installed, or its abilities converted. FF2R's own abilities use named arguments, not `arg1`, so changing only `plugin_name` is not enough.

| Old ability | FF2R ability in `ff2r_default_abilities` |
| --- | --- |
| `rage_stun`, `rage_stunsg`, `rage_uber`, `rage_new_weapon`, `rage_overlay`, `rage_cloneattack`, `rage_tradespam`, `rage_instant_teleport`, `rage_explosive_dance`, `rage_matrix_attack` | Same name |
| `special_democharge`, `special_noanims`, `special_dropprop`, `special_dissolve`, `special_cbs_multimelee`, `spawn_many_objects_on_kill`, `spawn_many_objects_on_death` | Same name |
| `dynamic_jump`, `dynamic_teleport` | `special_mobility` |
| `dynamic_weighdown` | `special_weighdown` |
| `model_projectile_replace` | `special_projectile_model` |
| `rage_cbs_bowrage` | No ability with this name. Try `rage_new_weapon`. |

The arguments of each FF2R ability are documented in the comment at the top of its `.sp` file.
