/*
	"special_wall_jump": where the boss can jump in the air
*/

#pragma semicolon 1
#pragma newdecls required

static Handle CanAirDash;

public void Steps_ff2_test_wall_jump()
{
	AddStep(Step_WallJumpFind);
	AddStep(Step_WallJumpOn);
	AddStep(Step_WallJumpOff);
	AddStep(Step_WallJumpAway);
}

static bool OnlyWorld(int entity, int mask)
{
	return !entity;
}

// Puts the boss in the air next to the closest wall, or far from every wall
static bool PlaceBoss(bool wall)
{
	float pos[3];
	GetClientAbsOrigin(Boss, pos);
	pos[2] += 10.0;
	if(PlaceBossNear(pos, wall))
		return true;
	
	// The middle of an arena has more room than where the boss starts
	int entity = -1;
	while((entity = FindEntityByClassname(entity, "team_control_point")) != -1)
	{
		GetEntPropVector(entity, Prop_Data, "m_vecAbsOrigin", pos);
		pos[2] += 60.0;
		if(PlaceBossNear(pos, wall))
			return true;
	}
	return false;
}

static bool PlaceBossNear(const float pos[3], bool wall)
{
	static const float Mins[] = {-64.0, -64.0, 0.0};
	static const float Maxs[] = {64.0, 64.0, 64.0};
	
	float ang[3], end[3];
	for(int distance = 20; distance < 1500; distance += 20)
	{
		for(int i; i < 16; i++)
		{
			ang[1] = i * 22.5;
			GetAngleVectors(ang, end, NULL_VECTOR, NULL_VECTOR);
			ScaleVector(end, float(distance));
			AddVectors(pos, end, end);
			
			// Nothing between, and room for the boss
			TR_TraceHullFilter(pos, end, {-40.0, -40.0, 0.0}, {40.0, 40.0, 85.0}, MASK_PLAYERSOLID, OnlyWorld);
			if(TR_DidHit())
				continue;
			
			TR_TraceHullFilter(end, end, Mins, Maxs, MASK_SOLID, OnlyWorld);
			if(TR_DidHit() == wall)
			{
				TeleportEntity(Boss, end, NULL_VECTOR, {0.0, 0.0, 0.0});
				return true;
			}
		}
	}
	return false;
}

static bool CanJump()
{
	// Another jump so soon isn't allowed
	Client(Boss).Cfg.SetFloat("special_wall_jump.cooldown", 0.0);
	return SDKCall(CanAirDash, Boss);
}

static bool Step_WallJumpFind()
{
	GameData gamedata = new GameData("ff2");
	StartPrepSDKCall(SDKCall_Player);
	PrepSDKCall_SetFromConf(gamedata, SDKConf_Signature, "CTFPlayer::CanAirDash");
	PrepSDKCall_SetReturnInfo(SDKType_Bool, SDKPass_Plain);
	CanAirDash = EndPrepSDKCall();
	delete gamedata;
	Check(CanAirDash != null, "CTFPlayer::CanAirDash");
	return true;
}

static bool Step_WallJumpOn()
{
	if(CanAirDash)
	{
		Check(PlaceBoss(true), "a wall near the boss");
		Check(CanJump(), "no jump off a wall");
	}
	return true;
}

static bool Step_WallJumpOff()
{
	if(CanAirDash)
	{
		Client(Boss).Cfg.Set("special_wall_jump.walljumps", "false");
		Check(!CanJump(), "a jump off a wall with \"walljumps\" off");
		Client(Boss).Cfg.Set("special_wall_jump.walljumps", "true");
		Check(CanJump(), "no jump off a wall after \"walljumps\" is on again");
	}
	return true;
}

static bool Step_WallJumpAway()
{
	if(CanAirDash)
	{
		Check(PlaceBoss(false), "a place without a wall");
		Check(!CanJump(), "a jump without a wall");
	}
	delete CanAirDash;
	return true;
}
