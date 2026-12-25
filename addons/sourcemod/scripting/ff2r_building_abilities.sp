/*
	Parts for sentry guns and other buildings.
	The other parts are in the other ff2r_..._abilities plugins. Together they build an ability, whichever plugin they are from.
	
	The "rage_target_..." abilities pick the boss's target, and other parts work on it.
	Abilities in the same slot activate in no particular order. Use different slots when the order matters.
	
	Parts that affect players have a setting for each group: "boss", "target", "enemies" and "allies".
	Groups that are left out are not affected. The boss is not one of the allies.
	"distance" is how close to the boss enemies and allies have to be. If left blank, there is no limit.
	
	"rage_sentry"	// Places or throws a Sentry Gun of the boss, which works at once
	{
		"slot"			"0"			// Ability slot
		"level"			"1"			// Level of the Sentry Gun
		"max"			"0"			// Most Sentry Guns the boss can have. The one furthest away moves here when there are more. 0 for no limit
		"speed"			"0.0"		// Speed at which it is thrown where the boss looks. 0 to place it in front of the boss
		"distance"		"80.0"		// How far in front of the boss it appears
		"health"		"0"			// Health it costs the boss. It never kills the boss
		"sound"			""			// Sound of the Sentry Gun when it appears
		"particle"		""			// Particle effect on the Sentry Gun
		"beam"			""			// Particle effect from the boss to the Sentry Gun, such as "dxhr_sniper_rail_blue"
		
		"plugin_name"	"ff2r_building_abilities"
	}
	
	"rage_sentry_boost"	// Gives the boss's own Sentry Guns ammo and levels
	{
		"slot"			"0"			// Ability slot
		"ammo"			"true"		// If to fill up their ammo
		"level"			"0"			// Level they get. Higher ones stay as they are. 0 to not change it
		"particle"		""			// Particle effect on each
		"duration"		"10.0"		// How long the particle effect lasts
		
		"plugin_name"	"ff2r_building_abilities"
	}
	
	"rage_sentry_level"	// Brings Sentry Guns down to a lower level
	{
		"slot"			"0"			// Ability slot
		"level"			"1"			// Level they get. Lower ones stay as they are
		"distance"		""			// Max distance from the boss. If left blank, there is no limit
		"particle"		""			// Particle effect on each
		
		"plugin_name"	"ff2r_building_abilities"
	}
	
	"special_sentry"	// Activates slots when the boss builds or shoots, for use with "rage_sentry"
	{
		"build low"		"-1"		// Lowest ability slot to activate when the boss takes out the construction PDA, which is put away again. -1 to not use it
		"build high"	"-1"		// Highest ability slot to activate then. If left blank, the same as the lowest
		"projectile"	""			// Kind of projectile that disappears and activates slots instead, such as "tf_projectile_pipe"
		"shoot low"		"-1"		// Lowest ability slot to activate for a projectile
		"shoot high"	"-1"		// Highest ability slot to activate then. If left blank, the same as the lowest
		
		"plugin_name"	"ff2r_building_abilities"
	}
	
	"rage_sentry_hijack"	// Takes over Sentry Guns, which fight for the boss for a while
	{
		"slot"			"0"			// Ability slot
		"distance"		"740.0"		// Max distance from the boss. If left blank, there is no limit
		"delay"			"4.0"		// Time before they change sides. They are off and can't be hurt meanwhile
		"duration"		"15.0"		// How long the boss has them. 0 for the rest of the round
		
		"plugin_name"	"ff2r_building_abilities"
	}
	
	"rage_bad_dispensers"	// Dispensers hurt enemies instead of healing them
	{
		"slot"			"0"			// Ability slot
		"duration"		"8.0"		// How long it lasts
		"damage"		"6.0"		// Damage of every hit, for each Dispenser
		"interval"		"0.1"		// Time between hits
		"color"			"0 ; 0 ; 0 ; 255"	// Color of the Dispensers
		
		"plugin_name"	"ff2r_building_abilities"
	}
	
	"rage_totem"	// Puts a Dispenser where the boss looks, which gives conditions to everyone near it until it is destroyed
	{
		"slot"			"0"			// Ability slot
		"health"		"450"		// Health of the Dispenser
		"duration"		"0.0"		// Time until it goes away (0=Never)
		"distance"		"1000.0"	// How far away the boss can put it
		"interval"		"0.5"		// Time between giving conditions
		"enemies"		"30 ; 0.6"	// Condition ; Duration for enemies
		"enemy distance"	"800.0"	// How near enemies have to be
		"allies"		"16 ; 1.0"	// Condition ; Duration for the boss and allies
		"ally distance"	"1200.0"	// How near they have to be
		
		"plugin_name"	"ff2r_building_abilities"
	}
*/

#include <sourcemod>
#include <sdkhooks>
#include <sdktools>
#include <tf2_stocks>
#include <cfgmap>
#undef REQUIRE_EXTENSIONS
#undef REQUIRE_PLUGIN
#include <ff2r>

#pragma semicolon 1
#pragma newdecls required

#define PLUGIN_VERSION	"Custom"

#define MAXTF2PLAYERS	MAXPLAYERS+1

#include "freak_fortress_2/parts.sp"
#include "freak_fortress_2/subplugin.sp"
#include "freak_fortress_2/tf2tools.sp"

// A Sentry Gun that changes sides
enum struct Hijack
{
	int ref;
	int client;	// Userid of the boss
	int life;
	float nextAt;
	float duration;
	bool taken;
	int builder;	// Userid of the Engineer
	int team;
	int skin;
}

ArrayList HijackList;

int BossLife[MAXTF2PLAYERS];	// Changes whenever a boss is removed, so old effects can tell

char SentryProjectile[MAXPLAYERS + 1][64];

float DispensersUntil;	// 0.0 when Dispensers are normal
float DispensersAt;
int DispensersBoss;	// Userid
float DispensersDamage;
float DispensersInterval;

public Plugin myinfo =
{
	name		=	"Freak Fortress 2: Rewrite - Building Abilities",
	author		=	"Autismobox",
	description	=	"Parts for sentry guns and other buildings",
	version		=	PLUGIN_VERSION,
	url			=	"https://github.com/Autismobox-TF2/Freak-Fortress-2-Rewrite"
};

public void OnPluginStart()
{
	HijackList = new ArrayList(sizeof(Hijack));

	HookEvent("teamplay_round_start", OnRoundStart, EventHookMode_PostNoCopy);

	TF2Tools_PluginStart();

	for(int client = 1; client <= MaxClients; client++)
	{
		if(IsClientInGame(client))
			OnClientPutInServer(client);
	}

	Subplugin_PluginStart();
}

void FF2R_PluginLoaded()
{
	for(int client = 1; client <= MaxClients; client++)
	{
		if(IsClientInGame(client))
		{
			BossData cfg = FF2R_GetBossData(client);
			if(cfg)
				FF2R_OnBossCreated(client, cfg, false);
		}
	}
}

public void OnMapEnd()
{
	HijackList.Clear();

	DispensersUntil = 0.0;
}

public void OnClientPutInServer(int client)
{

}

void OnRoundStart(Event event, const char[] name, bool dontBroadcast)
{
	ClearAll();
}

public void FF2R_OnBossCreated(int client, BossData cfg, bool setup)
{
	AbilityData ability;

	SDKUnhook(client, SDKHook_WeaponSwitchPost, OnSentryWeaponSwitch);
	SentryProjectile[client][0] = 0;
	ability = cfg.GetAbility("special_sentry");
	if(ability.IsMyPlugin())
	{
		ability.GetString("projectile", SentryProjectile[client], sizeof(SentryProjectile[]));
		if(ability.GetInt("build low", -1) != -1)
			SDKHook(client, SDKHook_WeaponSwitchPost, OnSentryWeaponSwitch);
	}
}

public void FF2R_OnBossRemoved(int client)
{
	BossLife[client]++;
	SentryProjectile[client][0] = 0;
	SDKUnhook(client, SDKHook_WeaponSwitchPost, OnSentryWeaponSwitch);
}

public void FF2R_OnAbility(int client, const char[] ability, AbilityData cfg)
{
	if(!StrContains(ability, "rage_sentry_level", false))
		Rage_SentryLevel(client, cfg);
	else if(!StrContains(ability, "rage_sentry_hijack", false))
		Rage_SentryHijack(client, cfg);
	else if(!StrContains(ability, "rage_sentry_boost", false))
		Rage_SentryBoost(client, cfg);
	else if(!StrContains(ability, "rage_sentry", false))
		Rage_Sentry(client, cfg);

	if(!StrContains(ability, "rage_bad_dispensers", false))
		Rage_BadDispensers(client, cfg);

	if(!StrContains(ability, "rage_totem", false))
		Rage_Totem(client, ability, cfg);
}

public void OnLibraryAdded(const char[] name)
{
	Subplugin_LibraryAdded(name);
	TF2Tools_LibraryAdded(name);
}

public void OnLibraryRemoved(const char[] name)
{
	Subplugin_LibraryRemoved(name);
	TF2Tools_LibraryRemoved(name);
}

// Ends everything that is going on
void ClearAll()
{
	HijackList.Clear();

	if(DispensersUntil)
		EndDispensers();
}

public void OnGameFrame()
{
	if(HijackList.Length)
		RunHijacks();

	float time = GetGameTime();

	if(DispensersUntil && time >= DispensersAt)
		RunDispensers(time);
}

bool TraceRay_World(int entity, int mask)
{
	return !entity;
}

public void OnEntityCreated(int entity, const char[] classname)
{
	if(!StrContains(classname, "tf_projectile_"))
		SDKHook(entity, SDKHook_SpawnPost, OnSentryProjectile);
}

void Rage_SentryLevel(int client, ConfigData cfg)
{
	static const char Models[][] = { "models/buildables/sentry1.mdl", "models/buildables/sentry2.mdl" };
	static const int Health[] = { 150, 180 };
	static const int Shells[] = { 150, 200 };
	
	int level = cfg.GetInt("level", 1);
	if(level < 1 || level > 2)
		level = 1;
	
	char particle[64];
	bool effect = cfg.GetString("particle", particle, sizeof(particle)) > 0;
	
	float pos1[3], pos2[3];
	GetClientAbsOrigin(client, pos1);
	float distance = cfg.GetFloat("distance", NO_LIMIT);
	int team = GetClientTeam(client);
	
	int entity = -1;
	while((entity = FindEntityByClassname(entity, "obj_sentrygun")) != -1)
	{
		if(GetEntProp(entity, Prop_Send, "m_iTeamNum") == team || GetEntProp(entity, Prop_Send, "m_bCarried") || GetEntProp(entity, Prop_Send, "m_bPlacing") || GetEntProp(entity, Prop_Send, "m_bMiniBuilding"))
			continue;
		
		if(GetEntProp(entity, Prop_Send, "m_iUpgradeLevel") <= level)
			continue;
		
		GetEntPropVector(entity, Prop_Data, "m_vecAbsOrigin", pos2);
		if(GetVectorDistance(pos1, pos2) > distance)
			continue;
		
		int index = level - 1;
		SetEntityModel(entity, Models[index]);
		SetEntProp(entity, Prop_Send, "m_iUpgradeLevel", level);
		SetEntProp(entity, Prop_Send, "m_iHighestUpgradeLevel", level);
		SetEntProp(entity, Prop_Send, "m_iUpgradeMetal", 0);
		SetEntProp(entity, Prop_Send, "m_iMaxHealth", Health[index]);
		if(GetEntProp(entity, Prop_Send, "m_iHealth") > Health[index])
			SetEntProp(entity, Prop_Send, "m_iHealth", Health[index]);
		
		SetEntProp(entity, Prop_Send, "m_iAmmoRockets", 0);
		if(GetEntProp(entity, Prop_Send, "m_iAmmoShells") > Shells[index])
			SetEntProp(entity, Prop_Send, "m_iAmmoShells", Shells[index]);
		
		if(effect)
			AttachParticle(entity, particle, 3.0, 40.0);
	}
}

bool IsSentryOf(int entity, int client)
{
	return GetEntPropEnt(entity, Prop_Send, "m_hBuilder") == client && !GetEntProp(entity, Prop_Send, "m_bCarried") && !GetEntProp(entity, Prop_Send, "m_bPlacing");
}

int CreateSentry(int client, int level)
{
	int entity = CreateEntityByName("obj_sentrygun");
	if(entity == -1)
		return -1;
	
	int team = GetClientTeam(client);
	SetEntProp(entity, Prop_Send, "m_iUpgradeLevel", level);
	SetEntProp(entity, Prop_Send, "m_iHighestUpgradeLevel", level);
	SetEntProp(entity, Prop_Data, "m_spawnflags", 4);
	SetEntProp(entity, Prop_Send, "m_bBuilding", 0);
	SetEntProp(entity, Prop_Send, "m_nSkin", team - 2);
	SetEntProp(entity, Prop_Send, "m_iTeamNum", team);
	DispatchSpawn(entity);
	ActivateEntity(entity);	// Without this it never starts to work
	SetVariantInt(team);
	AcceptEntityInput(entity, "SetTeam");
	SetEntPropEnt(entity, Prop_Send, "m_hBuilder", client);
	return entity;
}

void Rage_Sentry(int client, ConfigData cfg)
{
	static const float Mins[] = { -20.0, -20.0, 0.0 };
	static const float Maxs[] = { 20.0, 20.0, 66.0 };
	
	float eyes[3], pos[3], ang[3], vel[3];
	GetClientEyePosition(client, eyes);
	GetClientEyeAngles(client, ang);
	ang[0] = 0.0;
	ang[2] = 0.0;
	GetAngleVectors(ang, vel, NULL_VECTOR, NULL_VECTOR);
	
	float speed = cfg.GetFloat("speed");
	float distance = cfg.GetFloat("distance", 80.0);
	pos = vel;
	ScaleVector(pos, distance);
	
	// Up to the first wall, from a place where the boss surely fits
	float start[3];
	GetClientAbsOrigin(client, start);
	start[2] += 18.0;
	AddVectors(start, pos, pos);
	TR_TraceHullFilter(start, pos, Mins, Maxs, MASK_PLAYERSOLID, TraceRay_World);
	TR_GetEndPosition(pos);
	if(speed <= 0.0)
	{
		start = pos;
		pos[2] -= 200.0;
		TR_TraceHullFilter(start, pos, Mins, Maxs, MASK_PLAYERSOLID, TraceRay_World);
		TR_GetEndPosition(pos);
	}
	
	int level = cfg.GetInt("level", 1);
	if(level < 1 || level > 3)
		level = 1;
	
	int count, furthest = -1;
	float most;
	int entity = -1;
	while((entity = FindEntityByClassname(entity, "obj_sentrygun")) != -1)
	{
		if(!IsSentryOf(entity, client))
			continue;
		
		count++;
		float pos2[3];
		GetEntPropVector(entity, Prop_Data, "m_vecAbsOrigin", pos2);
		float away = GetVectorDistance(eyes, pos2);
		if(furthest == -1 || away > most)
		{
			most = away;
			furthest = entity;
		}
	}
	
	int max = cfg.GetInt("max");
	entity = (max > 0 && count >= max) ? furthest : CreateSentry(client, level);
	if(entity == -1)
		return;
	
	if(speed > 0.0)
	{
		ScaleVector(vel, speed);
		SetEntityMoveType(entity, MOVETYPE_FLYGRAVITY);
		TeleportEntity(entity, pos, ang, vel);
	}
	else
	{
		TeleportEntity(entity, pos, ang, {0.0, 0.0, 0.0});
	}
	
	int cost = cfg.GetInt("health");
	if(cost > 0)
	{
		int health = GetClientHealth(client) - cost;
		SetEntityHealth(client, health < 1 ? 1 : health);
	}
	
	char buffer[PLATFORM_MAX_PATH];
	if(cfg.GetString("sound", buffer, sizeof(buffer)))
	{
		PrecacheSound(buffer);
		EmitSoundToAll(buffer, entity);
	}
	
	if(cfg.GetString("particle", buffer, sizeof(buffer)))
		AttachParticle(entity, buffer, 3.0, 40.0);
	
	if(cfg.GetString("beam", buffer, sizeof(buffer)))
	{
		eyes[2] -= 20.0;
		pos[2] += 30.0;
		ShowBeam(buffer, eyes, pos);
	}
}

void ShowBeam(const char[] name, const float from[3], const float to[3])
{
	int target = CreateEntityByName("info_particle_system");
	if(target == -1)
		return;
	
	int source = CreateEntityByName("info_particle_system");
	if(source == -1)
	{
		RemoveEntity(target);
		return;
	}
	
	char buffer[32];
	FormatEx(buffer, sizeof(buffer), "ff2r_beam_%d", target);
	DispatchKeyValue(target, "targetname", buffer);
	TeleportEntity(target, to);
	DispatchSpawn(target);
	
	DispatchKeyValue(source, "effect_name", name);
	DispatchKeyValue(source, "cpoint1", buffer);
	TeleportEntity(source, from);
	DispatchSpawn(source);
	ActivateEntity(source);
	AcceptEntityInput(source, "Start");
	
	static const char Remove[] = "OnUser1 !self:Kill::1.0:1";
	SetVariantString(Remove);
	AcceptEntityInput(source, "AddOutput");
	AcceptEntityInput(source, "FireUser1");
	SetVariantString(Remove);
	AcceptEntityInput(target, "AddOutput");
	AcceptEntityInput(target, "FireUser1");
}

void Rage_SentryBoost(int client, ConfigData cfg)
{
	static const int Shells[] = { 150, 200, 200 };
	
	bool ammo = cfg.GetBool("ammo", true);
	int level = cfg.GetInt("level");
	if(level > 3)
		level = 3;
	
	float duration = cfg.GetFloat("duration", 10.0);
	char particle[64];
	bool effect = cfg.GetString("particle", particle, sizeof(particle)) > 0;
	
	int entity = -1;
	while((entity = FindEntityByClassname(entity, "obj_sentrygun")) != -1)
	{
		if(!IsSentryOf(entity, client))
			continue;
		
		bool upgraded;
		int current = GetEntProp(entity, Prop_Send, "m_iUpgradeLevel");
		if(level > current && !GetEntProp(entity, Prop_Send, "m_bMiniBuilding"))
		{
			static const char Models[][] = { "models/buildables/sentry2.mdl", "models/buildables/sentry3.mdl" };
			static const int Health[] = { 180, 216 };
			
			current = level;
			PrecacheModel(Models[level - 2]);
			SetEntityModel(entity, Models[level - 2]);
			SetEntProp(entity, Prop_Send, "m_iUpgradeLevel", level);
			SetEntProp(entity, Prop_Send, "m_iHighestUpgradeLevel", level);
			SetEntProp(entity, Prop_Send, "m_iUpgradeMetal", 0);
			SetEntProp(entity, Prop_Send, "m_iMaxHealth", Health[level - 2]);
			SetEntProp(entity, Prop_Send, "m_iHealth", Health[level - 2]);
			upgraded = true;
		}
		
		if(ammo)
		{
			SetEntProp(entity, Prop_Send, "m_iAmmoShells", Shells[current - 1]);
			if(current == 3)
				SetEntProp(entity, Prop_Send, "m_iAmmoRockets", 20);
		}
		
		if(effect)
			AttachParticle(entity, particle, duration, 0.0);
		
		if(upgraded)
		{
			// Other abilities can wait for a Sentry Gun to be upgraded
			Event event = CreateEvent("player_upgradedobject", true);
			if(event)
			{
				event.SetInt("userid", GetClientUserId(client));
				event.SetInt("object", 2);
				event.SetInt("index", entity);
				event.SetBool("isbuilder", true);
				event.Fire();
			}
		}
	}
}

void DoSentrySlots(int client, const char[] lowKey, const char[] highKey)
{
	BossData boss = FF2R_GetBossData(client);
	if(!boss)
		return;
	
	AbilityData cfg = boss.GetAbility("special_sentry");
	if(!cfg.IsMyPlugin())
		return;
	
	int low = cfg.GetInt(lowKey, -1);
	if(low != -1)
		FF2R_DoBossSlot(client, low, cfg.GetInt(highKey, low));
}

void OnSentryWeaponSwitch(int client, int weapon)
{
	char classname[64];
	if(weapon == -1 || !IsValidEntity(weapon) || !GetEntityClassname(weapon, classname, sizeof(classname)) || !StrEqual(classname, "tf_weapon_pda_engineer_build"))
		return;
	
	RequestFrame(Frame_SentryBuild, GetClientUserId(client));
}

void Frame_SentryBuild(int userid)
{
	int client = GetClientOfUserId(userid);
	if(!client || !IsPlayerAlive(client))
		return;
	
	int weapon = GetEntPropEnt(client, Prop_Send, "m_hLastWeapon");
	if(weapon == -1 || weapon == GetEntPropEnt(client, Prop_Send, "m_hActiveWeapon"))
		weapon = GetPlayerWeaponSlot(client, TFWeaponSlot_Melee);
	
	char classname[64];
	if(weapon != -1 && GetEntityClassname(weapon, classname, sizeof(classname)))
		FakeClientCommand(client, "use %s", classname);
	
	DoSentrySlots(client, "build low", "build high");
}

void OnSentryProjectile(int entity)
{
	int client = GetEntPropEnt(entity, Prop_Send, "m_hOwnerEntity");
	if(client < 1 || client > MaxClients || !SentryProjectile[client][0])
		return;
	
	char classname[64];
	if(GetEntityClassname(entity, classname, sizeof(classname)) && StrEqual(classname, SentryProjectile[client], false))
	{
		// Grenades no longer have an owner in the next frame
		DataPack pack = new DataPack();
		pack.WriteCell(EntIndexToEntRef(entity));
		pack.WriteCell(GetClientUserId(client));
		RequestFrame(Frame_SentryShoot, pack);
	}
}

void Frame_SentryShoot(DataPack pack)
{
	pack.Reset();
	int entity = EntRefToEntIndex(pack.ReadCell());
	int client = GetClientOfUserId(pack.ReadCell());
	delete pack;
	
	// Close to an enemy it has already exploded
	if(entity != INVALID_ENT_REFERENCE)
		RemoveEntity(entity);
	
	if(client && IsPlayerAlive(client))
		DoSentrySlots(client, "shoot low", "shoot high");
}

void Rage_SentryHijack(int client, ConfigData cfg)
{
	float pos1[3], pos2[3];
	GetClientAbsOrigin(client, pos1);
	float distance = cfg.GetFloat("distance", NO_LIMIT);
	int team = GetClientTeam(client);
	
	int entity = -1;
	while((entity = FindEntityByClassname(entity, "obj_sentrygun")) != -1)
	{
		if(GetEntProp(entity, Prop_Send, "m_iTeamNum") == team || GetEntProp(entity, Prop_Send, "m_bPlacing") || GetEntProp(entity, Prop_Send, "m_bCarried"))
			continue;
		
		GetEntPropVector(entity, Prop_Data, "m_vecAbsOrigin", pos2);
		if(GetVectorDistance(pos1, pos2) > distance || HijackList.FindValue(EntIndexToEntRef(entity), Hijack::ref) != -1)
			continue;
		
		SetEntProp(entity, Prop_Data, "m_takedamage", 0);
		SetEntProp(entity, Prop_Send, "m_bDisabled", true);
		
		Hijack hijack;
		hijack.ref = EntIndexToEntRef(entity);
		hijack.client = GetClientUserId(client);
		hijack.life = BossLife[client];
		hijack.nextAt = GetGameTime() + cfg.GetFloat("delay", 4.0);
		hijack.duration = cfg.GetFloat("duration", 15.0);
		HijackList.PushArray(hijack);
	}
}

void RunHijacks()
{
	float time = GetGameTime();
	Hijack hijack;
	for(int i = HijackList.Length - 1; i >= 0; i--)
	{
		HijackList.GetArray(i, hijack);
		int entity = EntRefToEntIndex(hijack.ref);
		if(entity == INVALID_ENT_REFERENCE)
		{
			HijackList.Erase(i);
			continue;
		}
		
		int client = GetClientOfUserId(hijack.client);
		bool gone = !client || hijack.life != BossLife[client] || !IsPlayerAlive(client);
		if(!gone && (!hijack.nextAt || time < hijack.nextAt))
			continue;
		
		if(!hijack.taken)
		{
			SetEntProp(entity, Prop_Data, "m_takedamage", 2);
			SetEntProp(entity, Prop_Send, "m_bDisabled", false);
			
			int builder = GetEntPropEnt(entity, Prop_Send, "m_hBuilder");
			if(gone || builder < 1 || builder > MaxClients)
			{
				HijackList.Erase(i);
				continue;
			}
			
			hijack.taken = true;
			hijack.builder = GetClientUserId(builder);
			hijack.team = GetEntProp(entity, Prop_Send, "m_iTeamNum");
			hijack.skin = GetEntProp(entity, Prop_Send, "m_nSkin");
			hijack.nextAt = hijack.duration > 0.0 ? time + hijack.duration : 0.0;
			
			int team = GetClientTeam(client);
			GiveSentry(entity, client, team, team - 2);
			HijackList.SetArray(i, hijack);
			continue;
		}
		
		// Back to the Engineer, or to nobody when they left
		HijackList.Erase(i);
		int builder = GetClientOfUserId(hijack.builder);
		if(builder)
		{
			GiveSentry(entity, builder, hijack.team, hijack.skin);
		}
		else
		{
			RemoveEntity(entity);
		}
	}
}

void GiveSentry(int entity, int client, int team, int skin)
{
	AcceptEntityInput(entity, "SetBuilder", client);
	SetEntPropEnt(entity, Prop_Send, "m_hBuilder", client);
	SetEntProp(entity, Prop_Send, "m_iTeamNum", team);
	SetEntProp(entity, Prop_Send, "m_nSkin", skin);
}

void Rage_BadDispensers(int client, ConfigData cfg)
{
	float time = GetGameTime();
	DispensersBoss = GetClientUserId(client);
	DispensersUntil = time + cfg.GetFloat("duration", 8.0);
	DispensersAt = time;
	DispensersDamage = cfg.GetFloat("damage", 6.0);
	DispensersInterval = cfg.GetFloat("interval", 0.1);
	
	int color[4] = { 0, 0, 0, 255 };
	GetColor(cfg, color);
	ColorDispensers(color);
}

void ColorDispensers(const int color[4])
{
	int entity = -1;
	while((entity = FindEntityByClassname(entity, "obj_dispenser")) != -1)
	{
		SetEntityRenderMode(entity, RENDER_TRANSCOLOR);
		SetEntityRenderColor(entity, color[0], color[1], color[2], color[3]);
	}
}

void EndDispensers()
{
	DispensersUntil = 0.0;
	ColorDispensers({255, 255, 255, 255});
}

void RunDispensers(float time)
{
	int client = GetClientOfUserId(DispensersBoss);
	if(!client || !IsPlayerAlive(client) || time >= DispensersUntil)
	{
		EndDispensers();
		return;
	}
	
	DispensersAt = time + DispensersInterval;
	int team = GetClientTeam(client);
	int healers[MAXTF2PLAYERS];	// Every healer who isn't a Medic is a Dispenser
	for(int target = 1; target <= MaxClients; target++)
	{
		if(!IsClientInGame(target) || !IsPlayerAlive(target))
			continue;
		
		healers[target] += GetEntProp(target, Prop_Send, "m_nNumHealers");
		int weapon = TF2_GetPlayerClass(target) == TFClass_Medic ? GetPlayerWeaponSlot(target, TFWeaponSlot_Secondary) : -1;
		if(weapon != -1 && HasEntProp(weapon, Prop_Send, "m_hHealingTarget"))
		{
			int patient = GetEntPropEnt(weapon, Prop_Send, "m_hHealingTarget");
			if(patient > 0 && patient <= MaxClients)
				healers[patient]--;
		}
	}
	
	for(int target = 1; target <= MaxClients; target++)
	{
		if(healers[target] > 0 && IsClientInGame(target) && IsPlayerAlive(target) && GetClientTeam(target) != team)
			SDKHooks_TakeDamage(target, client, client, ConfigDamage(client, DispensersDamage * float(healers[target])), DMG_GENERIC|DMG_PREVENT_PHYSICS_FORCE);
	}
}

void Rage_Totem(int client, const char[] ability, ConfigData cfg)
{
	float pos[3], ang[3], end[3];
	GetClientEyePosition(client, pos);
	GetClientEyeAngles(client, ang);
	GetAngleVectors(ang, end, NULL_VECTOR, NULL_VECTOR);
	ScaleVector(end, cfg.GetFloat("distance", 1000.0));
	AddVectors(pos, end, end);
	
	Handle trace = TR_TraceRayFilterEx(pos, end, MASK_SOLID, RayType_EndPoint, TraceRay_NoPlayers);
	TR_GetEndPosition(end, trace);
	if(TR_DidHit(trace))
	{
		// Off a wall, so it isn't inside of it
		float normal[3];
		TR_GetPlaneNormal(trace, normal);
		if(normal[2] < 0.7)
		{
			ScaleVector(normal, 40.0);
			AddVectors(end, normal, end);
		}
	}
	delete trace;
	
	pos = end;
	pos[2] -= 4000.0;
	trace = TR_TraceRayFilterEx(end, pos, MASK_SOLID, RayType_EndPoint, TraceRay_NoPlayers);
	TR_GetEndPosition(pos, trace);
	delete trace;
	
	int entity = CreateEntityByName("obj_dispenser");
	if(entity == -1)
		return;
	
	int team = GetClientTeam(client);
	ang[0] = 0.0;
	ang[2] = 0.0;
	DispatchKeyValueVector(entity, "origin", pos);
	DispatchKeyValueVector(entity, "angles", ang);
	SetEntProp(entity, Prop_Send, "m_bBuilding", true);
	DispatchSpawn(entity);
	SetVariantInt(team);
	AcceptEntityInput(entity, "SetTeam");
	SetEntProp(entity, Prop_Send, "m_nSkin", team - 2);
	ActivateEntity(entity);
	SetEntPropEnt(entity, Prop_Send, "m_hBuilder", client);
	SetVariantInt(cfg.GetInt("health", 450));
	AcceptEntityInput(entity, "SetHealth");
	
	float duration = cfg.GetFloat("duration");
	if(duration > 0.0)
	{
		char buffer[64];
		FormatEx(buffer, sizeof(buffer), "OnUser1 !self:RemoveHealth:9999:%.1f:1", duration);
		SetVariantString(buffer);
		AcceptEntityInput(entity, "AddOutput");
		AcceptEntityInput(entity, "FireUser1");
	}
	
	float interval = cfg.GetFloat("interval", 0.5);
	DataPack pack;
	CreateDataTimer(interval > 0.1 ? interval : 0.1, Timer_Totem, pack, TIMER_FLAG_NO_MAPCHANGE|TIMER_REPEAT);
	pack.WriteCell(EntIndexToEntRef(entity));
	pack.WriteCell(GetClientUserId(client));
	pack.WriteCell(BossLife[client]);
	pack.WriteString(ability);
}

Action Timer_Totem(Handle timer, DataPack pack)
{
	pack.Reset();
	int entity = EntRefToEntIndex(pack.ReadCell());
	int client = GetClientOfUserId(pack.ReadCell());
	if(entity == INVALID_ENT_REFERENCE || !client || pack.ReadCell() != BossLife[client])
		return Plugin_Stop;
	
	char ability[64];
	pack.ReadString(ability, sizeof(ability));
	BossData boss = FF2R_GetBossData(client);
	AbilityData cfg;
	if(boss)
		cfg = boss.GetAbility(ability);
	
	if(!cfg)
		return Plugin_Stop;
	
	int team = GetClientTeam(client);
	float pos1[3], pos2[3];
	GetEntPropVector(entity, Prop_Data, "m_vecAbsOrigin", pos1);
	for(int side; side < 2; side++)
	{
		char list[128], buffers[32][8];
		if(!cfg.GetString(side ? "allies" : "enemies", list, sizeof(list)))
			continue;
		
		int count = ExplodeString(list, ";", buffers, sizeof(buffers), sizeof(buffers[]));
		float distance = cfg.GetFloat(side ? "ally distance" : "enemy distance", 800.0);
		for(int target = 1; target <= MaxClients; target++)
		{
			if(!IsClientInGame(target) || !IsPlayerAlive(target) || (GetClientTeam(target) == team) != view_as<bool>(side))
				continue;
			
			GetClientAbsOrigin(target, pos2);
			if(GetVectorDistance(pos1, pos2) > distance)
				continue;
			
			for(int i; i + 1 < count; i += 2)
			{
				TF2Tools_AddCondition(target, view_as<TFCond>(StringToInt(buffers[i])), StringToFloat(buffers[i + 1]), client);
			}
		}
	}
	return Plugin_Continue;
}
