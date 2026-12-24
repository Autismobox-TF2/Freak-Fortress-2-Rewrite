# Engine to-do list for porting old bosses

Changes to Freak Fortress 2 Rewrite that would let more old bosses run. The details behind each item are in [compatibility-layer.md](compatibility-layer.md).

Rules for this list:

- Add an item when a real boss needs it, and name the boss.
- Remove an item in the pull request that finishes it, and update `compatibility-layer.md` in the same pull request.
- Items under "Fix" were found by reading the code. Reproduce each one on a server before closing it.

## Fix: the layer does the wrong thing

- [ ] `FF2_SetClientGlow`: add `time1` to the glow, then let `time2` override it when it is 0 or more.
- [ ] `FF2_ReportError`: give it its own handler that takes the boss index first and the message second.
- [ ] `FF2_DoAbility`: strip `.smx` from the plugin name, as `FF2_HasAbility` already does.
- [ ] Boss index `-1`: make `FindClientOfBossIndex` return -1 for negative indexes. Check its other callers first.
- [ ] `DisableSubplugins` looks for `freaks\`. Plugin paths on Linux should use `/`, so old plugins probably never unload there. Test on Linux, then accept both.

## Add: missing, and an old plugin may need it

- [ ] `FF2_GetBossMax`. Without it, Steell-era plugins that use it fail to load.
- [ ] `FF2_OnDifficulty`, or a documented way to convert it to `FF2R_OnBossModifier`.
- [ ] `FF2_SelectBoss`, now a stub.
- [ ] `FF2_IsBossVsBoss` returning the real state. Find out why it always returns true before changing it.
- [ ] `VSH_OnDoJump`, `VSH_OnDoRage` and `VSH_OnDoWeighdown`.
- [ ] Shield health for `FF2_SetClientShield` and `FF2_GetClientShield`.

## Add: old boss options that are ignored

Ordered by a guess at how much they change a fight. Re-order once the boss list shows which ones are used.

- [ ] `countdowntime`, `countdownhealth`, `countdownalive`, `countdownovertime` (round timer)
- [ ] `pointtype`, `blockcap` (control point rules)
- [ ] `healing_over`, `healing_lives`
- [ ] `rocketjump`, `miniontimer`
- [ ] `nofirst`, `noversus`, `donator`, `theme` (who can get the boss, and when)
- [ ] `icon`
- [ ] Log a warning when a config uses a known old key that FF2R ignores

## Undecided

- [ ] **50DKP 2.0 bosses:** support its natives and `"version" "2"`, or convert those bosses by hand. Decide once the boss list shows how many there are.
- [ ] **Two abilities with the same name in one boss:** keep both when loading, or rename them while porting.
- [ ] **Old default ability plugins:** convert every config to FF2R abilities, or keep the old plugins installed next to them.
- [ ] **Upstream:** send fixes to [Batfoxkid/Freak-Fortress-2-Rewrite](https://github.com/Batfoxkid/Freak-Fortress-2-Rewrite), or keep them in this fork.
