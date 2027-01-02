// Helpers for arena_bosstest. Run them from the server console, for example:
//   script BossTest.Studio()
// BLU is treated as the boss team, which is FF2 Rewrite's default.
::BossTest <- {
	function Alive(team)
	{
		local list = []
		for (local i = 1; i <= MaxClients().tointeger(); i++)
		{
			local p = PlayerInstanceFromIndex(i)
			if (p && p.GetTeam() == team && NetProps.GetPropInt(p, "m_lifeState") == 0)
				list.append(p)
		}
		return list
	}

	function Put(player, spotName)
	{
		local spot = Entities.FindByName(null, spotName)
		if (!spot)
			return false
		player.SetAbsOrigin(spot.GetOrigin())
		player.SnapEyeAngles(spot.GetAbsAngles())
		player.SetAbsVelocity(Vector(0, 0, 0))
		return true
	}

	// Move the first living boss to the lit or the dark camera room.
	function Studio() { return ToSpot("cam_target_boss") }
	function Dark() { return ToSpot("dark_cam_target_boss") }
	// Any other named place, for example Go("spot_wall") or Go("range_0500").
	function Go(name) { return ToSpot(name) }
	function ToSpot(name)
	{
		local bosses = Alive(3)
		return bosses.len() > 0 && Put(bosses[0], name)
	}

	// Put everyone back on the fixed places, in player order.
	function Arena()
	{
		foreach (i, p in Alive(3))
			Put(p, format("boss_spot_%02d", i + 1))
		foreach (i, p in Alive(2))
			Put(p, format("bot_spot_%02d", i + 1))
	}

	// Print where every living player stands.
	function Where()
	{
		foreach (team in [2, 3])
			foreach (p in Alive(team))
				printl(format("[bosstest] team=%d player=%d pos=%s health=%d", team, p.entindex(), p.GetOrigin().ToKVString(), p.GetHealth()))
	}
}
printl("[bosstest] helpers loaded")
