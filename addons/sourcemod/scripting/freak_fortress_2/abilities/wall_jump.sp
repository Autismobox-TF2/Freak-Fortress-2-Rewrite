/*
	"special_wall_jump": jumps off walls, and stronger double jumps

	Goes in a plugin that has tf2attributes.sp

	void WallJump_PluginStart()
	void WallJump_MapStart()
	void WallJump_BossCreated(int client, BossData boss, bool setup)
	void WallJump_BossRemoved(int client)
	void WallJump_BossModifier(int client, ConfigData cfg)
	void WallJump_Disconnect(int client)
	void WallJump_RunCmd(int client)
	void WallJump_RunCmdPost(int client)
*/

#pragma semicolon 1
#pragma newdecls required

#define WALL_JUMP	"player/taunt_yeti_standee_engineer_kick.wav"
#define WALL_DENIED	"common/wpn_denyselect.wav"

static Handle SDKCanAirDash;
static ConVar CvarUnlag;
static ConVar CvarMaxUnlag;

static bool WallInLagComp;
static bool WallLagComped[MAXTF2PLAYERS];
static bool WallJumper[MAXTF2PLAYERS];
static int WallStale[MAXTF2PLAYERS];
static float WallSpeedMulti[MAXTF2PLAYERS] = {1.0, ...};
static float WallJumpMulti[MAXTF2PLAYERS] = {1.0, ...};
static float WallAirMulti[MAXTF2PLAYERS] = {1.0, ...};

void WallJump_PluginStart()
{
	CvarUnlag = FindConVar("sv_unlag");
	CvarMaxUnlag = FindConVar("sv_maxunlag");
	
	GameData gamedata = new GameData("ff2");
	
	StartPrepSDKCall(SDKCall_Player);
	PrepSDKCall_SetFromConf(gamedata, SDKConf_Signature, "CTFPlayer::CanAirDash");
	PrepSDKCall_SetReturnInfo(SDKType_Bool, SDKPass_Plain);
	SDKCanAirDash = EndPrepSDKCall();
	if(!SDKCanAirDash)
		LogError("[Gamedata] Could not find CTFPlayer::CanAirDash");
	
	DynamicDetour detour = DynamicDetour.FromConf(gamedata, "CTFPlayer::CanAirDash");
	if(detour)
	{
		if(!detour.Enable(Hook_Pre, CanAirDashPre))
			LogError("[Gamedata] Failed to enable pre detour: CTFPlayer::CanAirDash");
		
		if(!detour.Enable(Hook_Post, CanAirDashPost))
			LogError("[Gamedata] Failed to enable post detour: CTFPlayer::CanAirDash");
		
		delete detour;
	}
	
	delete gamedata;
}

void WallJump_MapStart()
{
	PrecacheSound(WALL_JUMP);
}

void WallJump_BossCreated(int client, BossData boss, bool setup)
{
	if(setup && FF2R_GetGamemodeType() == 2)
		return;
	
	if(!WallJumper[client] && SDKCanAirDash && SDKSetSpeed)
	{
		AbilityData ability = boss.GetAbility("special_wall_jump");
		if(ability.IsMyPlugin())
		{
			WallJumper[client] = true;
			PrintCenterText(client, "%t", "Boss Wall Jump");
			PrintToChat(client, "%t", "Boss Wall Jump");
		}
	}
}

void WallJump_BossRemoved(int client)
{
	WallJumper[client] = false;
	WallLagComped[client] = false;
}

void WallJump_BossModifier(int client, ConfigData cfg)
{
	if(cfg.GetBool("nopassive"))
		WallJumper[client] = false;
}

void WallJump_Disconnect(int client)
{
	WallAirMulti[client] = 1.0;
	WallJumpMulti[client] = 1.0;
	WallSpeedMulti[client] = 1.0;
}

void WallJump_RunCmd(int client)
{
	if(WallJumper[client] && IsPlayerAlive(client) && !(GetEntityFlags(client) & FL_ONGROUND) && CvarUnlag.BoolValue && GetEntProp(client, Prop_Data, "m_bLagCompensation") && !IsFakeClient(client))
	{
		WallInLagComp = true;
		SDKCall(SDKCanAirDash, client);
		WallInLagComp = false;
	}
	else
	{
		WallLagComped[client] = false;
	}
}

void WallJump_RunCmdPost(int client)
{
	if(WallStale[client] || WallSpeedMulti[client] != 1.0 || WallJumpMulti[client] != 1.0)
	{
		if(GetEntityFlags(client) & FL_ONGROUND)
		{
			JumperAttribRestore(client, "move speed bonus", 107, WallSpeedMulti[client]);
			JumperAttribRestore(client, "major increased jump height", 443, WallJumpMulti[client]);
			WallStale[client] = 0;
		}
	}
	
	if(WallAirMulti[client] != 1.0)
	{
		float value = WallAirMulti[client] * 0.95;
		if(value < 1.0)
			value = 1.0;
		
		JumperAttribApply(client, "increased air control", 610, WallAirMulti[client], value);
	}
}

static MRESReturn CanAirDashPre(int client, DHookReturn ret)
{
	if(WallJumper[client] && WallLagComped[client])
	{
		WallLagComped[client] = false;
		SetEntProp(client, Prop_Send, "m_iAirDash", GetEntProp(client, Prop_Send, "m_iAirDash") + 1);
	}
	return MRES_Ignored;
}

static MRESReturn CanAirDashPost(int client, DHookReturn ret)
{
	if(WallJumper[client])
	{
		if(JumperTestJump(client, ret.Value))
		{
			ret.Value = true;
			return MRES_Override;
		}
	}
	return MRES_Ignored;
}

static bool JumperTestJump(int client, bool success)
{
	BossData boss = FF2R_GetBossData(client);
	AbilityData ability;
	if(boss && (ability = boss.GetAbility("special_wall_jump")))
	{
		bool jumped;
		float gameTime = GetGameTime();
		
		if(WallInLagComp)
		{
			float correct = GetClientLatency(client, NetFlow_Outgoing) + GetEntPropFloat(client, Prop_Data, "m_fLerpTime");
			if(correct > 0.0)
			{
				float cap = CvarMaxUnlag.FloatValue;
				if(correct > cap)
					correct = cap;
				
				gameTime -= correct;
			}
		}
		
		if(ability.GetBool("walljumps", true) && ability.GetFloat("cooldown") < gameTime)
		{
			float pos[3];
			GetClientAbsOrigin(client, pos);
			
			static const float Mins[] = { -64.0, -64.0, 0.0 };
			static const float Maxs[] = { 64.0, 64.0, 64.0 };
			Handle trace = TR_TraceHullFilterEx(pos, pos, Mins, Maxs, MASK_SOLID, TraceRay_WorldOnly);
			if(trace)
			{
				if(TR_DidHit(trace))
				{
					jumped = true;
					
					if(WallInLagComp)
					{
						if(!success && !WallLagComped[client])
						{
							WallLagComped[client] = true;
							SetEntProp(client, Prop_Send, "m_iAirDash", GetEntProp(client, Prop_Send, "m_iAirDash") - 1);
						}
					}
					else
					{
						if(ability.GetBool("stale"))
							WallStale[client]++;
						
						ability.SetFloat("cooldown", gameTime + 0.2 + (WallStale[client] * 0.1));
						
						if(ability.GetBool("double", true))
						{
							SetEntProp(client, Prop_Send, "m_iAirDash", -1);
							EmitSoundToAll(WALL_JUMP, client, SNDCHAN_BODY, SNDLEVEL_DRYER, _, _, 90 + GetURandomInt() % 15, client, pos);
						}
						
						JumperAttribApply(client, "increased air control", 610, WallAirMulti[client], ability.GetFloat("wall_air", 1.0));
					}
					
					JumperAttribApply(client, "move speed bonus", 107, WallSpeedMulti[client], ability.GetFloat("wall_speed", 1.0));
					JumperAttribApply(client, "major increased jump height", 443, WallJumpMulti[client], ability.GetFloat("wall_jump", 1.0));
				}
				
				delete trace;
				
				if(jumped)
					return true;
			}
		}
		
		if(!jumped)
		{
			JumperAttribApply(client, "move speed bonus", 107, WallSpeedMulti[client], ability.GetFloat("double_speed", 1.0));
			JumperAttribApply(client, "major increased jump height", 443, WallJumpMulti[client], ability.GetFloat("double_jump", 1.0));
			
			if(!WallInLagComp)
				JumperAttribApply(client, "increased air control", 610, WallAirMulti[client], ability.GetFloat("double_air", 1.0));
		}
		else if(!WallInLagComp)
		{
			ClientCommand(client, "playgamesound " ... WALL_DENIED);
		}
	}
	else
	{
		WallJumper[client] = false;
	}
	return false;
}

static void JumperAttribApply(int client, const char[] name, int index, float &current, float multi)
{
	if(multi != current)
	{
		float value = 1.0;
		bool found = Attrib_Get(client, name, index, value);
		
		value *= multi / current;
		if(value > 1.01 || value < 0.99)
		{
			Attrib_Set(client, name, index, value);
		}
		else if(found)
		{
			Attrib_Remove(client, name, index);
		}
		
		current = multi;
		if(index == 107)
			SDKCall(SDKSetSpeed, client);
	}
}

static void JumperAttribRestore(int client, const char[] name, int index, float &current)
{
	if(current != 1.0)
	{
		float value = 1.0;
		bool found = Attrib_Get(client, name, index, value);
		
		value /= current;
		if(value > 1.01 || value < 0.99)
		{
			Attrib_Set(client, name, index, value);
		}
		else if(found)
		{
			Attrib_Remove(client, name, index);
		}
		
		current = 1.0;
		if(index == 107)
			SDKCall(SDKSetSpeed, client);
	}
}

static bool TraceRay_WorldOnly(int entity, int contentsMask)
{
	return entity == 0;
}
