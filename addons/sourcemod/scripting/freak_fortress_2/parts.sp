/*
	What the plugins with small parts have in common: groups of players, the boss's target and a few effects
*/

#pragma semicolon 1
#pragma newdecls required

#define NO_SLOT			-2147483647
#define NO_LIMIT		1000000.0

enum
{
	Group_Boss = 0,
	Group_Target,
	Group_Enemies,
	Group_Allies,
	
	Group_MAX
}

stock const char GroupNames[][] = { "boss", "target", "enemies", "allies" };

// The boss's target, 0 if there is none or it can't be used anymore
stock int GetTarget(int client)
{
	BossData boss = FF2R_GetBossData(client);
	int target = boss ? GetClientOfUserId(boss.GetInt("target userid")) : 0;
	return (target && IsClientInGame(target) && IsPlayerAlive(target)) ? target : 0;
}

// Every ability plugin sees the same target. 0 for none
stock void SetTarget(int client, int target)
{
	BossData boss = FF2R_GetBossData(client);
	if(boss)
		boss.SetInt("target userid", target ? GetClientUserId(target) : 0);
}

// If a part with "true" and "false" for each group should affect this one.
// The usual group only counts when the config doesn't choose any
stock bool IsChosen(ConfigData cfg, int group, int usual)
{
	char buffer[8];
	bool any;
	for(int i; i < Group_MAX; i++)
	{
		if(cfg.GetString(GroupNames[i], buffer, sizeof(buffer)) && cfg.GetBool(GroupNames[i], false))
			any = true;
	}
	
	return any ? cfg.GetBool(GroupNames[group], false) : (group == usual && !cfg.GetString(GroupNames[group], buffer, sizeof(buffer)));
}

// There is no limit when "distance" is left out or blank. GetFloat gives 0 for a blank value
stock float GetMaxDistance(ConfigData cfg)
{
	char buffer[16];
	return cfg.GetString("distance", buffer, sizeof(buffer)) ? StringToFloat(buffer) : NO_LIMIT;
}

// The living players of a group. "distance" limits enemies and allies, and so does "angle": how far they can be from where the boss looks
stock int GetGroup(int client, int group, ConfigData cfg, int players[MAXTF2PLAYERS])
{
	int count;
	switch(group)
	{
		case Group_Boss:
		{
			players[count++] = client;
		}
		case Group_Target:
		{
			int target = GetTarget(client);
			if(target)
				players[count++] = target;
		}
		default:
		{
			float distance = cfg ? GetMaxDistance(cfg) : NO_LIMIT;
			distance *= distance;
			float angle = cfg ? cfg.GetFloat("angle") : 0.0;
			
			float pos1[3], pos2[3];
			GetClientAbsOrigin(client, pos1);
			int team = GetClientTeam(client);
			
			for(int target = 1; target <= MaxClients; target++)
			{
				if(target == client || !IsClientInGame(target) || !IsPlayerAlive(target))
					continue;
				
				if((GetClientTeam(target) == team) != (group == Group_Allies))
					continue;
				
				GetClientAbsOrigin(target, pos2);
				if(GetVectorDistance(pos1, pos2, true) <= distance && (angle <= 0.0 || LooksAt(client, target, angle)))
					players[count++] = target;
			}
		}
	}
	return count;
}

// If a player looks at another one, less than this many degrees off, and nothing is in between
stock bool LooksAt(int client, int target, float angle)
{
	float pos1[3], pos2[3], ang[3], dir[3];
	GetClientEyePosition(client, pos1);
	GetClientEyePosition(target, pos2);
	GetClientEyeAngles(client, ang);
	GetAngleVectors(ang, dir, NULL_VECTOR, NULL_VECTOR);
	SubtractVectors(pos2, pos1, pos2);
	NormalizeVector(pos2, pos2);
	if(GetVectorDotProduct(dir, pos2) < Cosine(DegToRad(angle)))
		return false;
	
	GetClientEyePosition(target, pos2);
	Handle trace = TR_TraceRayFilterEx(pos1, pos2, MASK_SOLID_BRUSHONLY, RayType_EndPoint, TraceRay_NoPlayers);
	bool blocked = TR_DidHit(trace) && !TR_GetEntityIndex(trace);
	delete trace;
	return !blocked;
}

// Activates the slots between two keys, either of which can be left out
stock void DoSlots(int client, ConfigData cfg, const char[] lowKey, const char[] highKey)
{
	int high = cfg.GetInt(highKey, cfg.GetInt(lowKey, NO_SLOT));
	if(high != NO_SLOT)
		FF2R_DoBossSlot(client, cfg.GetInt(lowKey, high), high);
}

// Above 1.0, a curve that rises quickly at first. Starts at 0.0 and ends at 1.0 either way
stock float CurveDistance(float part, float curve)
{
	if(curve <= 0.0 || curve == 1.0 || part >= 1.0)
		return part;
	
	return Pow(1.0 - Pow(1.0 - part, curve), 1.0 / curve);
}

// On the ground, or not far above it
stock bool NearGround(int client)
{
	if(GetEntityFlags(client) & FL_ONGROUND)
		return true;
	
	float pos[3], end[3];
	GetClientAbsOrigin(client, pos);
	end = pos;
	end[2] -= 80.0;
	Handle trace = TR_TraceRayFilterEx(pos, end, MASK_PLAYERSOLID, RayType_EndPoint, TraceRay_NoPlayers);
	bool hit = TR_DidHit(trace);
	delete trace;
	return hit;
}

stock void ShakeGround(const float pos[3], float radius)
{
	int entity = CreateEntityByName("env_shake");
	if(entity == -1)
		return;
	
	DispatchKeyValueFloat(entity, "amplitude", 16.0);
	DispatchKeyValueFloat(entity, "radius", radius);
	DispatchKeyValueFloat(entity, "duration", 5.0);
	DispatchKeyValueFloat(entity, "frequency", 255.0);
	DispatchKeyValue(entity, "spawnflags", "4");	// Players in midair too
	DispatchSpawn(entity);
	TeleportEntity(entity, pos);
	AcceptEntityInput(entity, "StartShake");
	KillLater(entity);
}

stock void PushAway(int client, const float from[3], float force)
{
	float vec[3];
	GetClientAbsOrigin(client, vec);
	SubtractVectors(vec, from, vec);
	vec[2] += 40.0;	// Off the ground, or players would stay where they are
	NormalizeVector(vec, vec);
	ScaleVector(vec, force);
	if(vec[2] < 300.0)
		vec[2] = 300.0;
	
	TeleportEntity(client, NULL_VECTOR, NULL_VECTOR, vec);
}

// FF2 triples hits up to 160 damage of most bosses. This is what a hit needs for the damage in the config
stock float ConfigDamage(int client, float damage)
{
	BossData boss = FF2R_GetBossData(client);
	return (boss && damage <= 160.0 && boss.GetBool("triple", false)) ? damage / 3.0 : damage;
}

stock bool TraceRay_NoPlayers(int entity, int mask)
{
	return entity > MaxClients || !entity;
}

// Leaves some time for the sound
stock void KillLater(int entity)
{
	SetVariantString("OnUser1 !self:Kill::5:1");
	AcceptEntityInput(entity, "AddOutput");
	AcceptEntityInput(entity, "FireUser1");
}

stock int AttachParticle(int client, const char[] effect, float duration, float height, const char[] attachment = "")
{
	int entity = CreateEntityByName("info_particle_system");
	if(entity == -1)
		return -1;
	
	float pos[3];
	GetEntPropVector(client, Prop_Data, "m_vecAbsOrigin", pos);
	pos[2] += height;
	TeleportEntity(entity, pos);
	
	DispatchKeyValue(entity, "effect_name", effect);
	DispatchSpawn(entity);
	
	// An entity takes what is attached to it along when it goes, and then this effect would stay on the players' screens
	if(client > MaxClients && IsEndlessEffect(effect))
	{
		ActivateEntity(entity);
		AcceptEntityInput(entity, "Start");
		WatchParticle(entity, client, duration, height, false);
		return entity;
	}
	
	SetVariantString("!activator");
	AcceptEntityInput(entity, "SetParent", client);
	
	if(attachment[0])
	{
		SetVariantString(attachment);
		AcceptEntityInput(entity, "SetParentAttachment", client);
	}
	
	ActivateEntity(entity);
	AcceptEntityInput(entity, "Start");
	
	if(IsEndlessEffect(effect))
	{
		WatchParticle(entity, client, duration, height, true);
	}
	else
	{
		char buffer[64];
		FormatEx(buffer, sizeof(buffer), "OnUser1 !self:Kill::%.1f:1", duration);
		SetVariantString(buffer);
		AcceptEntityInput(entity, "AddOutput");
		AcceptEntityInput(entity, "FireUser1");
	}
	return entity;
}

// Effects of taunts and hats are made to last, and players keep seeing them when only the entity is removed
stock bool IsEndlessEffect(const char[] effect)
{
	return !StrContains(effect, "utaunt_") || !StrContains(effect, "unusual_") || !StrContains(effect, "superrare_") || !StrContains(effect, "community_sparkle");
}

enum struct EndlessEffect
{
	int Entity;		// Reference
	int Parent;		// Reference
	float Until;
	float Height;
	bool Attached;		// Otherwise it is moved along
	RoundState State;	// When it began
}

stock ArrayList EndlessEffects;
stock bool EndlessRunning;

// Ends an endless effect in time: before its player or entity is gone, when the player dies and when the round ends
stock void WatchParticle(int entity, int parent, float duration, float height, bool attached)
{
	if(!EndlessEffects)
	{
		EndlessEffects = new ArrayList(sizeof(EndlessEffect));
		HookEvent("player_disconnect", OnEndlessDisconnect, EventHookMode_Pre);
	}
	
	// A new round removes particle entities at once, but leaves this class alone
	DispatchKeyValue(entity, "classname", "info_target");
	
	EndlessEffect effect;
	effect.Entity = EntIndexToEntRef(entity);
	effect.Parent = EntIndexToEntRef(parent);
	effect.Until = GetGameTime() + duration;
	effect.Height = height;
	effect.Attached = attached;
	effect.State = GameRules_GetRoundState();
	EndlessEffects.PushArray(effect);
	
	if(!EndlessRunning)
	{
		EndlessRunning = true;
		RequestFrame(Frame_EndlessEffects);
	}
}

stock void Frame_EndlessEffects()
{
	RoundState state = GameRules_GetRoundState();
	for(int i = EndlessEffects.Length - 1; i >= 0; i--)
	{
		EndlessEffect effect;
		EndlessEffects.GetArray(i, effect);
		
		int entity = EntRefToEntIndex(effect.Entity);
		if(entity == INVALID_ENT_REFERENCE)
		{
			EndlessEffects.Erase(i);
			continue;
		}
		
		int parent = EntRefToEntIndex(effect.Parent);
		if(parent == INVALID_ENT_REFERENCE || (parent <= MaxClients && !IsPlayerAlive(parent)) || GetGameTime() > effect.Until || IsRoundOver(effect.State, state))
		{
			EndParticle(entity);
			continue;
		}
		
		if(!effect.Attached)
		{
			float pos[3];
			GetEntPropVector(parent, Prop_Data, "m_vecAbsOrigin", pos);
			pos[2] += effect.Height;
			TeleportEntity(entity, pos);
		}
	}
	
	EndlessRunning = EndlessEffects.Length > 0;
	if(EndlessRunning)
		RequestFrame(Frame_EndlessEffects);
}

// If the round in which something began at one state is over at the other
stock bool IsRoundOver(RoundState before, RoundState now)
{
	if(now == RoundState_TeamWin)
		return before != RoundState_TeamWin;
	
	bool starting = now == RoundState_StartGame || now == RoundState_Preround;
	return starting && before != RoundState_StartGame && before != RoundState_Preround;
}

stock void OnEndlessDisconnect(Event event, const char[] name, bool dontBroadcast)
{
	int client = GetClientOfUserId(event.GetInt("userid"));
	if(!client)
		return;
	
	int parent = EntIndexToEntRef(client);
	for(int i = EndlessEffects.Length - 1; i >= 0; i--)
	{
		if(EndlessEffects.Get(i, EndlessEffect::Parent) != parent)
			continue;
		
		int entity = EntRefToEntIndex(EndlessEffects.Get(i, EndlessEffect::Entity));
		if(entity == INVALID_ENT_REFERENCE)
			continue;
		
		AcceptEntityInput(entity, "ClearParent");
		EndParticle(entity);
	}
}

// Removes a particle entity, also when its effect is endless
stock void RemoveParticle(int entity)
{
	if(entity == INVALID_ENT_REFERENCE)
		return;
	
	char effect[64];
	GetEntPropString(entity, Prop_Data, "m_iszEffectName", effect, sizeof(effect));
	if(IsEndlessEffect(effect))
	{
		EndParticle(entity);
	}
	else
	{
		RemoveEntity(entity);
	}
}

// Ends an effect that would stay on the players' screens. A game client only forgets such an effect when its entity is
// removed after it was out of sight for about 8 seconds, so it goes far below the map first
stock void EndParticle(int entity)
{
	int ref = EntIndexToEntRef(entity);
	int at = EndlessEffects ? EndlessEffects.FindValue(ref, EndlessEffect::Entity) : -1;
	if(at != -1)
		EndlessEffects.Erase(at);
	
	// Outputs still work after this plugin is gone, but a new round forgets them. The timers are for that
	static const char steps[][] = { "Stop:", "ClearParent:", "AddOutput:origin 0 0 -15000", "Kill:" };
	static const float times[] = { 0.0, 1.0, 1.1, 14.0 };
	
	char buffer[96];
	for(int i; i < sizeof(steps); i++)
	{
		FormatEx(buffer, sizeof(buffer), "OnUser2 !self:%s:%.1f:1", steps[i], times[i]);
		SetVariantString(buffer);
		AcceptEntityInput(entity, "AddOutput");
	}
	AcceptEntityInput(entity, "FireUser2");
	
	CreateTimer(1.2, Timer_HideParticle, ref, TIMER_FLAG_NO_MAPCHANGE);
	CreateTimer(14.5, Timer_KillParticle, ref, TIMER_FLAG_NO_MAPCHANGE);
}

stock Action Timer_HideParticle(Handle timer, int ref)
{
	int entity = EntRefToEntIndex(ref);
	if(entity != INVALID_ENT_REFERENCE)
	{
		AcceptEntityInput(entity, "ClearParent");
		TeleportEntity(entity, {0.0, 0.0, -15000.0});
	}
	return Plugin_Continue;
}

stock Action Timer_KillParticle(Handle timer, int ref)
{
	int entity = EntRefToEntIndex(ref);
	if(entity != INVALID_ENT_REFERENCE)
		RemoveEntity(entity);
	return Plugin_Continue;
}

// Reads "red ; green ; blue ; alpha"
stock bool GetColor(ConfigData cfg, int color[4])
{
	char buffer[64], buffers[4][8];
	if(!cfg.GetString("color", buffer, sizeof(buffer)))
		return false;
	
	int count = ExplodeString(buffer, ";", buffers, sizeof(buffers), sizeof(buffers[]));
	for(int i; i < 4; i++)
	{
		color[i] = i < count ? StringToInt(buffers[i]) : 255;
	}
	return true;
}

// A particle that is removed together with the entity it follows
stock void FollowParticle(int parent, const char[] effect)
{
	int entity = CreateEntityByName("info_particle_system");
	if(entity == -1)
		return;
	
	float pos[3];
	GetEntPropVector(parent, Prop_Data, "m_vecAbsOrigin", pos);
	TeleportEntity(entity, pos);
	
	DispatchKeyValue(entity, "effect_name", effect);
	DispatchSpawn(entity);
	
	if(IsEndlessEffect(effect))
	{
		ActivateEntity(entity);
		AcceptEntityInput(entity, "Start");
		WatchParticle(entity, parent, 600.0, 0.0, false);
		return;
	}
	
	SetVariantString("!activator");
	AcceptEntityInput(entity, "SetParent", parent);
	
	ActivateEntity(entity);
	AcceptEntityInput(entity, "Start");
}
