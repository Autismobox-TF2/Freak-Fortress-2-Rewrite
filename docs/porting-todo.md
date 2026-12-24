# Engine to-do list for porting old bosses

What Freak Fortress 2 Rewrite (FF2R) needs so that old bosses can be rewritten for it. New functionality goes into FF2R itself, not into the [compatibility layer](compatibility-layer.md).

Rules for this list:

- Add an item when a real boss needs it, and name the boss.
- Design each feature as an FF2R option or ability that any boss can use. It does not have to copy the old name or format.
- Remove an item in the pull request that finishes it, and document the feature in the same pull request.

## Reusable ability parts

Abilities are split into small parts that any boss can combine, as described in the boss repository's best practices. Parts for targets, freezing, delays and loadouts are in `ff2r_basic_abilities.sp`, and its opening comment lists them.

- [x] List the parts FF2R's bundled abilities already offer: [parts.json](parts.json), made by `tools/list_parts.py` from the plugins' opening comments. Run it again after changing one
- [x] Agree on shared argument names. Newer parts use `duration`, `distance` and `delay`, and pick players with `boss`, `target`, `enemies` and `allies`
- [ ] Let `rage_ability_management` set the aim distance and width for its "Aimed" flag. They are fixed at 10000 and 20
- [ ] When a port needs a one-off ability, add its missing parts here with the boss's name
- [ ] Medics reviving players from markers (`revive_markers`)
- [x] Lunges and slams (`saxton_lunge`, `saxton_slam`): `rage_lunge` and `rage_slam`, with `rage_touch` and `rage_strike` for the damage
- [x] A weapon that is taken away again after a while (`rage_timed_new_weapon`): `lifetime` of `rage_new_weapon`
- [ ] Holding on to walls and climbing them (`dynamic_parkour`)
- [ ] A disease that spreads by touch (`plague_passive`)
- [ ] Resistance to one kind of damage (`rage_vaccinator`, `special_resistance`)
- [ ] Building tools for bosses who are not Engineers (`rage_buildable`)
- [ ] A disguise as an enemy (`special_mimicer`)
- [ ] A limit on living minions for `rage_cloneattack`

## Features to add to FF2R

Old boss options with no FF2R equivalent found by the same key name. Before starting one, check whether FF2R already does it another way. The order is a guess. Re-order it once the boss list shows which ones are used.

- [ ] Round timer set per boss: `countdowntime`, `countdownhealth`, `countdownalive`, `countdownovertime`
- [ ] Control point rules set per boss: `pointtype`, `blockcap`
- [ ] `rocketjump`, `miniontimer`
- [ ] Who can get the boss, and when: `nofirst`, `noversus`, `donator`, `theme`
- [ ] `icon`
- [ ] Shield health that a plugin can read and set (old `FF2_SetClientShield`)
- [ ] Choosing a player's next boss from a plugin (old `FF2_SelectBoss`)

## Known bugs in the compatibility layer

Ported bosses do not use this code, so these come after the features above. They were found by reading the code. Only those marked **confirmed** have been reproduced on a server.

- [ ] **`FF2_SetClientGlow` ignores `time1`.** `FF2_SetClientGlow(client, 5.0)` shortens the glow by one second and does not add five. Fix: add `time1`, then let `time2` override it when it is 0 or more.
- [ ] **`FF2_ReportError` reads the wrong parameter.** It shares a handler with `FF2_LogError`, which takes the message from parameter 1. Here parameter 1 is the boss index and the message is parameter 2. Fix: give it its own handler.
- [ ] **`FF2_DoAbility` does nothing when the plugin name ends in `.smx`** and the config sets `plugin_name`. Old plugins pass `this_plugin_name`, which has that ending. Fix: strip it, as `FF2_HasAbility` does.
- [ ] **Boss index `-1` can resolve to a player who is not a boss**, because -1 is also the "no boss" value. Fix: make `FindClientOfBossIndex` return -1 for negative indexes, after checking its other callers.

## Not planned

- Adding missing old natives or forwards, or support for the 50DKP FF2 2.0 format. Those bosses are rewritten like any other.
- Loading two abilities with the same name in one boss. Give them different names while porting.
