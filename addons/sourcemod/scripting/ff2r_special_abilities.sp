/*
	Small parts for unusual bosses: swallowing players, diving from the sky, late deaths and rage from other places. Combine them to build an ability.
	
	The groups "boss", "target", "enemies" and "allies" work as in "ff2r_basic_abilities".
	The target is shared: "rage_target_aim" picks it.
	
	
	"special_kill_streak"	// Activates slots when the boss kills enemies quickly after each other
	{
		"kills"			"3"			// How many kills
		"time"			"8.0"		// Longest time between two of them
		"low"			"10"		// Lowest slot to activate. If left blank, "high" is used
		"high"			"10"		// Highest slot to activate. If left blank, "low" is used
		
		"plugin_name"	"ff2r_special_abilities"
	}
	
	
	"special_rage_gain"	// The boss slowly gets rage, more when fewer enemies are left
	{
		"amount"		"2.0"		// Rage every second with one enemy left
		"players"		"5"			// It starts when this many enemies are left, with a small part of the amount
		
		"plugin_name"	"ff2r_special_abilities"
	}
	
	
	"rage_pierce"	// Hits of the boss take away what protects enemies, such as an ÜberCharge
	{
		"slot"			"0"			// Ability slot
		"duration"		"8.0"		// How long it lasts
		"conditions"	"5 ; 8 ; 14 ; 26 ; 42 ; 51 ; 52 ; 57 ; 58 ; 59 ; 60 ; 67 ; 68 ; 69 ; 70"	// Conditions to take away
		
		"plugin_name"	"ff2r_special_abilities"
	}
	
	
	"rage_swallow"	// The boss breathes in enemies, holds who it touches inside, and spits them out in the end
	{
		"slot"			"0"			// Ability slot
		"duration"		"5.0"		// How long it lasts. 0 until the same part with "end" is activated
		"end"			"false"		// If this ends it instead
		"radius"		"1000.0"	// How far away it pulls enemies
		"pull"			"750.0"		// Speed that enemies next to the boss gain ten times a second, less when further away
		"speed"			"1500.0"	// It doesn't make enemies faster than this
		"reach"			"48.0"		// How close they have to be to get swallowed
		"damage"		"7.0"		// Damage for every second inside, all at once in the end
		"max damage"	"120.0"		// The most damage it does
		"throw"			"900.0"		// Speed at which they come out, where they look
		"safe"			"5.0"		// Time after that in which the map can't hurt them. A pit brings them back to where they came out
		"overlay"		""			// Picture on their screens while inside
		"sound interval"	"5.0"	// Time between the sounds
		
		"plugin_name"	"ff2r_special_abilities"
	}
	
	"sound_swallow"
	{
		"ambient/wind/wind_hit2.wav"	""
	}
	
	
	"special_late_kill"	// Enemies don't die right away from the boss: they stand still for a while first
	{
		"delay"			"3.0"		// Time until they die
		"particle"		""			// Particle effect on them
		"hit duration"	"0.0"		// How long the particle effect shows on enemies who survive a hit
		"gib"			"true"		// If they fall apart
		"minimum"		"1.0"		// Every hit of the boss does its damage times a random number, from this
		"maximum"		"1.0"		// to this
		"crit chance"	"0.0"		// Chance of a crit with every hit, in percent
		
		"plugin_name"	"ff2r_special_abilities"
	}
	
	"sound_late_kill"	// The value is the class number of who dies (1=Scout, 2=Sniper, 3=Soldier, 4=Demoman, 5=Medic, 6=Heavy, 7=Pyro, 8=Spy, 9=Engineer)
	{
		"vo/scout_apexofjump01.mp3"	"1"
	}
	
	
	"rage_sky_dive"	// The boss falls from high above the map as a bomb it can steer, and comes back after the hit
	{
		"slot"			"0"			// Ability slot
		"height"		"5000.0"	// How high it starts, through ceilings
		"duration"		"10.0"		// Longest time until it hits
		"speed"			"600.0"		// Speed at the start
		"end speed"		"950.0"		// Speed at the end
		"angle"			"60.0"		// How far it can turn from straight down (0-90)
		"button"		"11"		// Button to hit (11=M2, 13=Reload, 25=M3)
		"arm"			"1.0"		// Time from the button to the hit
		"airblast"		"true"		// If an airblast makes it hit right away
		"safe"			"1.0"		// Time the boss can't be hurt after it is back
		"outline"		"true"		// If the boss sees enemies through walls
		"decoy"			""			// Model that stands where the boss was
		"decoy push"	"100.0"		// Speed at which it pushes enemies away
		"decoy radius"	"100.0"		// How close enemies have to be for that
		"text"			"Look to steer, ALT-FIRE to hit"	// Text shown to the boss. Can use "text_en", etc.
		"low"			"10"		// Lowest slot to activate at the hit, such as with "rage_strike". If left blank, "high" is used
		"high"			"10"		// Highest slot to activate at the hit. If left blank, "low" is used
		"end_low"		""			// Lowest slot to activate when the boss is back. If left blank, "end_high" is used
		"end_high"		""			// Highest slot to activate when the boss is back. If left blank, "end_low" is used
		
		"plugin_name"	"ff2r_special_abilities"
	}
	
	"sound_dive_arm"
	{
		"weapons/sentry_spot.wav"	""
	}
*/

#include <sourcemod>
#include <sdkhooks>
#include <sdktools>
#include <tf2_stocks>
#include <cfgmap>
#undef REQUIRE_PLUGIN
#include <ff2r>

#pragma semicolon 1
#pragma newdecls required

#define PLUGIN_VERSION	"Custom"

#define MAXTF2PLAYERS	MAXPLAYERS+1

#include "freak_fortress_2/parts.sp"
#include "freak_fortress_2/subplugin.sp"
#include "freak_fortress_2/tf2tools.sp"

int BossLife[MAXTF2PLAYERS];	// Changes whenever a boss is removed, so old effects can tell

bool HasKillStreak[MAXTF2PLAYERS];
int StreakKills[MAXTF2PLAYERS];
float StreakAt[MAXTF2PLAYERS];

bool HasRageGain[MAXTF2PLAYERS];
float RageGainAt[MAXTF2PLAYERS];

float PierceUntil[MAXTF2PLAYERS];
char PierceAbility[MAXTF2PLAYERS][64];

float SwallowUntil[MAXTF2PLAYERS];	// 0.0 when this boss doesn't breathe in
float SwallowPullAt[MAXTF2PLAYERS];
float SwallowSoundAt[MAXTF2PLAYERS];
float SwallowPos[MAXTF2PLAYERS][3];	// Last place where the boss stood, which has room for a player
char SwallowAbility[MAXTF2PLAYERS][64];
int SwallowedBy[MAXTF2PLAYERS];
float SwallowedSince[MAXTF2PLAYERS];
float SafeUntil[MAXTF2PLAYERS];
float SafePos[MAXTF2PLAYERS][3];
Handle CollideTimer[MAXTF2PLAYERS];

bool HasLateKill[MAXTF2PLAYERS];
int DoomedBy[MAXTF2PLAYERS];
float DoomedAt[MAXTF2PLAYERS];
bool DoomedGib[MAXTF2PLAYERS];
float DoomShownUntil[MAXTF2PLAYERS];

float DiveSince[MAXTF2PLAYERS];	// 0.0 when the boss is not diving
float DiveHitAt[MAXTF2PLAYERS];
bool DiveArmed[MAXTF2PLAYERS];
bool DiveHeld[MAXTF2PLAYERS];
float DiveTextAt[MAXTF2PLAYERS];
float DiveBack[MAXTF2PLAYERS][3];
float DivePos[MAXTF2PLAYERS][3];
int DiveDecoy[MAXTF2PLAYERS] = { INVALID_ENT_REFERENCE, ... };
char DiveAbility[MAXTF2PLAYERS][64];
Handle DiveSafeTimer[MAXTF2PLAYERS];
Handle SyncText;

public Plugin myinfo =
{
	name		=	"Freak Fortress 2: Rewrite - Special Abilities",
	author		=	"Autismobox",
	description	=	"Small parts for unusual bosses",
	version		=	PLUGIN_VERSION,
	url			=	"https://github.com/Autismobox-TF2/Freak-Fortress-2-Rewrite"
}

public void OnPluginStart()
{
	SyncText = CreateHudSynchronizer();
	
	HookEvent("player_death", OnPlayerDeath);
	HookEvent("object_deflected", OnAirblast);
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

public void OnPluginEnd()
{
	ClearAll();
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

public void OnMapEnd()
{
	for(int client = 1; client <= MaxClients; client++)
	{
		ForgetClient(client);
	}
}

public void OnClientPutInServer(int client)
{
	SDKHook(client, SDKHook_OnTakeDamage, PlayerTakeDamage);
	SDKHook(client, SDKHook_OnTakeDamageAlive, PlayerTakeDamageAlive);
}

public void OnClientDisconnect(int client)
{
	for(int target = 1; target <= MaxClients; target++)
	{
		if(SwallowedBy[target] == client && target != client)
			SpitOut(target);
	}
	
	ForgetClient(client);
}

void ForgetClient(int client)
{
	delete CollideTimer[client];
	delete DiveSafeTimer[client];
	SwallowUntil[client] = 0.0;
	SwallowedBy[client] = 0;
	SafeUntil[client] = 0.0;
	DoomedBy[client] = 0;
	DoomShownUntil[client] = 0.0;
	DiveSince[client] = 0.0;
	PierceUntil[client] = 0.0;
	
	int entity = EntRefToEntIndex(DiveDecoy[client]);
	if(entity != INVALID_ENT_REFERENCE)
		RemoveEntity(entity);
	
	DiveDecoy[client] = INVALID_ENT_REFERENCE;
}

// Ends everything that is going on
void ClearAll()
{
	for(int client = 1; client <= MaxClients; client++)
	{
		if(IsClientInGame(client))
		{
			if(SwallowUntil[client])
				EndSwallow(client);
			
			if(DiveSince[client])
				EndDive(client, false);
		}
		
		DoomedBy[client] = 0;
	}
}

void OnRoundStart(Event event, const char[] name, bool dontBroadcast)
{
	ClearAll();
}

void OnPlayerDeath(Event event, const char[] name, bool dontBroadcast)
{
	int client = GetClientOfUserId(event.GetInt("userid"));
	if(!client || (event.GetInt("death_flags") & TF_DEATHFLAG_DEADRINGER))
		return;
	
	DoomedBy[client] = 0;
	if(SwallowedBy[client])
		SpitOut(client);
	
	if(SwallowUntil[client])
		EndSwallow(client);
	
	if(DiveSince[client])
		EndDive(client, false);
	
	int attacker = GetClientOfUserId(event.GetInt("attacker"));
	if(attacker && attacker != client && HasKillStreak[attacker] && GetClientTeam(attacker) != GetClientTeam(client))
		CountKill(attacker);
}

public void FF2R_OnBossCreated(int client, BossData cfg, bool setup)
{
	HasKillStreak[client] = cfg.GetAbility("special_kill_streak").IsMyPlugin();
	StreakKills[client] = 0;
	
	HasRageGain[client] = cfg.GetAbility("special_rage_gain").IsMyPlugin();
	RageGainAt[client] = 0.0;
	
	HasLateKill[client] = cfg.GetAbility("special_late_kill").IsMyPlugin();
}

public void FF2R_OnBossRemoved(int client)
{
	BossLife[client]++;
	HasKillStreak[client] = false;
	HasRageGain[client] = false;
	HasLateKill[client] = false;
	PierceUntil[client] = 0.0;
	
	if(SwallowUntil[client])
		EndSwallow(client);
	
	if(DiveSince[client])
		EndDive(client, false);
	
	for(int target = 1; target <= MaxClients; target++)
	{
		if(DoomedBy[target] == client)
			FinishDoom(target);
	}
}

public void FF2R_OnAbility(int client, const char[] ability, AbilityData cfg)
{
	if(!StrContains(ability, "rage_pierce", false))
	{
		PierceUntil[client] = GetGameTime() + cfg.GetFloat("duration", 8.0);
		strcopy(PierceAbility[client], sizeof(PierceAbility[]), ability);
	}
	else if(!StrContains(ability, "rage_swallow", false))
	{
		if(cfg.GetBool("end", false))
		{
			if(SwallowUntil[client])
				EndSwallow(client);
		}
		else
		{
			StartSwallow(client, ability, cfg);
		}
	}
	else if(!StrContains(ability, "rage_sky_dive", false))
	{
		StartDive(client, ability, cfg);
	}
}

public void OnGameFrame()
{
	float time = GetGameTime();
	for(int client = 1; client <= MaxClients; client++)
	{
		if(DoomedBy[client] && time >= DoomedAt[client])
			FinishDoom(client);
		
		if(SwallowUntil[client])
			RunSwallow(client, time);
	}
}

public Action OnPlayerRunCmd(int client, int &buttons, int &impulse, float vel[3])
{
	if(!SwallowedBy[client])
		return Plugin_Continue;
	
	buttons = 0;
	vel[0] = 0.0;
	vel[1] = 0.0;
	return Plugin_Changed;
}

public void OnPlayerRunCmdPost(int client, int buttons)
{
	if(DiveSince[client])
		RunDive(client, buttons);
	
	if(HasRageGain[client])
		GainRage(client);
}

// The settings of an ability that goes on, or null when it is not there anymore
AbilityData GetSettings(int client, const char[] ability)
{
	BossData boss = FF2R_GetBossData(client);
	return boss ? boss.GetAbility(ability) : null;
}

int CountEnemies(int client)
{
	int count, team = GetClientTeam(client);
	for(int target = 1; target <= MaxClients; target++)
	{
		if(IsClientInGame(target) && IsPlayerAlive(target) && GetClientTeam(target) != team)
			count++;
	}
	return count;
}

Action PlayerTakeDamage(int victim, int &attacker, int &inflictor, float &damage, int &damagetype, int &weapon, float damageForce[3], float damagePosition[3], int damagecustom)
{
	if(DiveSince[victim] || SwallowedBy[victim])
		return Plugin_Handled;
	
	bool player = attacker > 0 && attacker <= MaxClients;
	if(!player)
	{
		if(SafeUntil[victim] > GetGameTime())
		{
			// Back out of a pit
			if(!(damagetype & DMG_FALL))
				TeleportEntity(victim, SafePos[victim], NULL_VECTOR, {0.0, 0.0, 0.0});
			
			return Plugin_Handled;
		}
		return Plugin_Continue;
	}
	
	if(attacker == victim || GetClientTeam(attacker) == GetClientTeam(victim))
		return Plugin_Continue;
	
	if(PierceUntil[attacker] > GetGameTime())
		Pierce(attacker, victim);
	
	if(HasLateKill[attacker] && !DoomedBy[victim])
	{
		AbilityData cfg = GetSettings(attacker, "special_late_kill");
		if(cfg)
		{
			damage *= GetRandomFloat(cfg.GetFloat("minimum", 1.0), cfg.GetFloat("maximum", 1.0));
			if(GetURandomFloat() * 100.0 < cfg.GetFloat("crit chance"))
				damagetype |= DMG_CRIT;
			
			return Plugin_Changed;
		}
	}
	return Plugin_Continue;
}

// Here the damage is what it takes from the health
Action PlayerTakeDamageAlive(int victim, int &attacker, int &inflictor, float &damage, int &damagetype, int &weapon, float damageForce[3], float damagePosition[3], int damagecustom)
{
	if(DoomedBy[victim])
		return Plugin_Handled;
	
	if(attacker < 1 || attacker > MaxClients || attacker == victim || !HasLateKill[attacker] || GetClientTeam(attacker) == GetClientTeam(victim))
		return Plugin_Continue;
	
	AbilityData cfg = GetSettings(attacker, "special_late_kill");
	if(!cfg)
		return Plugin_Continue;
	
	if(damage < float(GetClientHealth(victim)))
	{
		ShowDoom(victim, cfg, cfg.GetFloat("hit duration"));
		return Plugin_Continue;
	}
	
	StartDoom(attacker, victim, cfg);
	damage = 0.0;
	return Plugin_Handled;
}

/*
	Kill streaks, rage and piercing
*/

void CountKill(int client)
{
	AbilityData cfg = GetSettings(client, "special_kill_streak");
	if(!cfg)
		return;
	
	float time = GetGameTime();
	if(time > StreakAt[client] + cfg.GetFloat("time", 8.0))
		StreakKills[client] = 0;
	
	StreakAt[client] = time;
	if(++StreakKills[client] < cfg.GetInt("kills", 3))
		return;
	
	StreakKills[client] = 0;
	DoSlots(client, cfg, "low", "high");
}

void GainRage(int client)
{
	float time = GetGameTime();
	if(time < RageGainAt[client])
		return;
	
	RageGainAt[client] = time + 1.0;
	
	RoundState state = GameRules_GetRoundState();
	if(!IsPlayerAlive(client) || (state != RoundState_RoundRunning && state != RoundState_Stalemate))
		return;
	
	BossData boss = FF2R_GetBossData(client);
	AbilityData cfg = GetSettings(client, "special_rage_gain");
	if(!cfg)
		return;
	
	int players = cfg.GetInt("players", 5);
	int left = CountEnemies(client);
	if(players < 1 || !left || left > players)
		return;
	
	float rage = boss.GetFloat("charge0") + cfg.GetFloat("amount", 2.0) * float(players - left + 1) / float(players);
	boss.SetFloat("charge0", rage > boss.RageMax ? boss.RageMax : rage);
}

void Pierce(int client, int victim)
{
	char list[256];
	AbilityData cfg = GetSettings(client, PierceAbility[client]);
	if(!cfg)
		return;
	
	if(!cfg.GetString("conditions", list, sizeof(list)))
		strcopy(list, sizeof(list), "5 ; 8 ; 14 ; 26 ; 42 ; 51 ; 52 ; 57 ; 58 ; 59 ; 60 ; 67 ; 68 ; 69 ; 70");
	
	char buffers[32][8];
	int count = ExplodeString(list, ";", buffers, sizeof(buffers), sizeof(buffers[]));
	for(int i; i < count; i++)
	{
		TFCond condition = view_as<TFCond>(StringToInt(buffers[i]));
		if(TF2_IsPlayerInCondition(victim, condition))
			TF2Tools_RemoveCondition(victim, condition);
	}
}

/*
	Swallowing
*/

void StartSwallow(int client, const char[] ability, ConfigData cfg)
{
	float time = GetGameTime();
	float duration = cfg.GetFloat("duration", 5.0);
	SwallowUntil[client] = time + (duration > 0.0 ? duration : 9999.0);
	SwallowPullAt[client] = time;
	SwallowSoundAt[client] = time;
	GetClientAbsOrigin(client, SwallowPos[client]);
	strcopy(SwallowAbility[client], sizeof(SwallowAbility[]), ability);
}

void RunSwallow(int client, float time)
{
	AbilityData cfg = GetSettings(client, SwallowAbility[client]);
	if(!cfg || !IsPlayerAlive(client) || time >= SwallowUntil[client])
	{
		EndSwallow(client);
		return;
	}
	
	if(!(GetEntityFlags(client) & FL_DUCKING))
		GetClientAbsOrigin(client, SwallowPos[client]);
	
	if(time >= SwallowSoundAt[client])
	{
		SwallowSoundAt[client] = time + cfg.GetFloat("sound interval", 5.0);
		
		char slot[12];
		IntToString(cfg.GetInt("slot"), slot, sizeof(slot));
		if(!FF2R_EmitBossSoundToAll("sound_swallow", client, slot, client, _, SNDLEVEL_TRAFFIC))
			FF2R_EmitBossSoundToAll("sound_swallow", client, _, client, _, SNDLEVEL_TRAFFIC);
	}
	
	bool pull = time >= SwallowPullAt[client];
	if(pull)
		SwallowPullAt[client] = time + 0.1;
	
	float reach = cfg.GetFloat("reach", 48.0);
	float radius = cfg.GetFloat("radius", 1000.0);
	float strength = cfg.GetFloat("pull", 750.0);
	float limit = cfg.GetFloat("speed", 1500.0);
	
	float pos[3], other[3], vec[3], vel[3];
	GetClientAbsOrigin(client, pos);
	int team = GetClientTeam(client);
	for(int target = 1; target <= MaxClients; target++)
	{
		if(!IsClientInGame(target) || !IsPlayerAlive(target))
			continue;
		
		if(SwallowedBy[target] == client)
		{
			TeleportEntity(target, pos, NULL_VECTOR, {0.0, 0.0, 0.0});
			continue;
		}
		
		if(SwallowedBy[target] || GetClientTeam(target) == team || DoomedBy[target])
			continue;
		
		GetClientAbsOrigin(target, other);
		SubtractVectors(pos, other, vec);
		if(FloatAbs(vec[2]) < 83.0 && SquareRoot(vec[0] * vec[0] + vec[1] * vec[1]) <= reach)
		{
			Swallow(client, target, cfg);
			continue;
		}
		
		if(!pull)
			continue;
		
		vec[2] += 20.0;
		float distance = NormalizeVector(vec, vec);
		if(distance >= radius)
			continue;
		
		GetEntPropVector(target, Prop_Data, "m_vecVelocity", vel);
		float before = GetVectorLength(vel);
		ScaleVector(vec, strength * (1.0 - distance / radius));
		AddVectors(vel, vec, vel);
		float after = GetVectorLength(vel);
		if(after > before && after > limit)
			ScaleVector(vel, limit / after);
		
		TeleportEntity(target, NULL_VECTOR, NULL_VECTOR, vel);
	}
}

void Swallow(int client, int target, ConfigData cfg)
{
	SwallowedBy[target] = client;
	SwallowedSince[target] = GetGameTime();
	delete CollideTimer[target];
	
	SetEntityMoveType(target, MOVETYPE_NONE);
	SetEntProp(target, Prop_Send, "m_CollisionGroup", 2);	// Only triggers
	TF2Tools_AddCondition(target, TFCond_StealthedUserBuffFade, 9999.0, client);
	
	char overlay[PLATFORM_MAX_PATH];
	if(cfg.GetString("overlay", overlay, sizeof(overlay)))
	{
		SetVariantString(overlay);
		AcceptEntityInput(target, "SetScriptOverlayMaterial", target, target);
	}
}

void EndSwallow(int client)
{
	SwallowUntil[client] = 0.0;
	for(int target = 1; target <= MaxClients; target++)
	{
		if(SwallowedBy[target] == client)
			SpitOut(target);
	}
}

void SpitOut(int target)
{
	int client = SwallowedBy[target];
	SwallowedBy[target] = 0;
	if(!IsClientInGame(target))
		return;
	
	SetVariantString("");
	AcceptEntityInput(target, "SetScriptOverlayMaterial", target, target);
	TF2Tools_RemoveCondition(target, TFCond_StealthedUserBuffFade);
	
	if(!IsPlayerAlive(target))
		return;
	
	SetEntityMoveType(target, MOVETYPE_WALK);
	delete CollideTimer[target];
	CollideTimer[target] = CreateTimer(1.0, Timer_Collide, target);
	
	AbilityData cfg = IsClientInGame(client) ? GetSettings(client, SwallowAbility[client]) : null;
	float ang[3], vel[3];
	GetClientEyeAngles(target, ang);
	ang[0] = 0.0;
	GetAngleVectors(ang, vel, NULL_VECTOR, NULL_VECTOR);
	ScaleVector(vel, cfg ? cfg.GetFloat("throw", 900.0) : 300.0);
	vel[2] = 450.0;
	TeleportEntity(target, SwallowPos[client], NULL_VECTOR, vel);
	SafePos[target] = SwallowPos[client];
	
	if(!cfg)
		return;
	
	SafeUntil[target] = GetGameTime() + cfg.GetFloat("safe", 5.0);
	
	float damage = cfg.GetFloat("damage", 7.0) * (GetGameTime() - SwallowedSince[target]);
	float maximum = cfg.GetFloat("max damage", 120.0);
	if(damage > maximum)
		damage = maximum;
	
	if(damage > 0.0)
		SDKHooks_TakeDamage(target, client, client, ConfigDamage(client, damage), DMG_GENERIC|DMG_PREVENT_PHYSICS_FORCE);
}

Action Timer_Collide(Handle timer, int client)
{
	CollideTimer[client] = null;
	if(IsClientInGame(client) && IsPlayerAlive(client))
		SetEntProp(client, Prop_Send, "m_CollisionGroup", 5);	// Players
	
	return Plugin_Continue;
}

/*
	Late deaths
*/

void StartDoom(int client, int victim, ConfigData cfg)
{
	float delay = cfg.GetFloat("delay", 3.0);
	DoomedBy[victim] = client;
	DoomedAt[victim] = GetGameTime() + delay;
	DoomedGib[victim] = cfg.GetBool("gib", true);
	
	TF2Tools_RemoveCondition(victim, TFCond_OnFire);
	TF2Tools_RemoveCondition(victim, TFCond_Bleeding);
	TF2_StunPlayer(victim, delay + 0.2, 0.0, TF_STUNFLAG_BONKSTUCK|TF_STUNFLAG_NOSOUNDOREFFECT, client);
	ShowDoom(victim, cfg, delay + 0.1);
	
	char class[4];
	IntToString(view_as<int>(TF2_GetPlayerClass(victim)), class, sizeof(class));
	FF2R_EmitBossSoundToAll("sound_late_kill", client, class, victim, _, SNDLEVEL_TRAFFIC);
}

void ShowDoom(int victim, ConfigData cfg, float duration)
{
	float time = GetGameTime();
	char particle[64];
	if(duration <= 0.0 || time < DoomShownUntil[victim] || !cfg.GetString("particle", particle, sizeof(particle)))
		return;
	
	DoomShownUntil[victim] = time + duration;
	AttachParticle(victim, particle, duration, 70.0);
}

void FinishDoom(int victim)
{
	int client = DoomedBy[victim];
	DoomedBy[victim] = 0;
	if(!IsClientInGame(victim) || !IsPlayerAlive(victim))
		return;
	
	if(!IsClientInGame(client))
	{
		ForcePlayerSuicide(victim);
		return;
	}
	
	TF2Tools_RemoveCondition(victim, TFCond_Ubercharged);
	TF2Tools_RemoveCondition(victim, TFCond_Bonked);
	TF2Tools_RemoveCondition(victim, TFCond_DefenseBuffMmmph);
	TF2Tools_RemoveCondition(victim, TFCond_DefenseBuffed);
	
	// Without the settings, or the hit would only doom them again
	bool late = HasLateKill[client];
	HasLateKill[client] = false;
	SDKHooks_TakeDamage(victim, client, client, 9000.0, DMG_GENERIC|DMG_PREVENT_PHYSICS_FORCE|(DoomedGib[victim] ? DMG_ALWAYSGIB : DMG_NEVERGIB));
	HasLateKill[client] = late;
}

/*
	Diving from the sky
*/

void StartDive(int client, const char[] ability, ConfigData cfg)
{
	if(DiveSince[client])
		return;
	
	if(SwallowUntil[client])
		EndSwallow(client);
	
	float time = GetGameTime();
	delete DiveSafeTimer[client];
	DiveSince[client] = time;
	DiveHitAt[client] = time + cfg.GetFloat("duration", 10.0);
	DiveArmed[client] = false;
	DiveHeld[client] = true;
	DiveTextAt[client] = 0.0;
	strcopy(DiveAbility[client], sizeof(DiveAbility[]), ability);
	
	float ang[3];
	GetClientAbsOrigin(client, DiveBack[client]);
	GetClientEyeAngles(client, ang);
	DivePos[client] = DiveBack[client];
	DivePos[client][2] += cfg.GetFloat("height", 5000.0);
	
	char model[PLATFORM_MAX_PATH];
	if(cfg.GetString("decoy", model, sizeof(model)) && PrecacheModel(model))
	{
		int entity = CreateEntityByName("prop_dynamic_override");
		if(entity != -1)
		{
			ang[0] = 0.0;
			DispatchKeyValue(entity, "model", model);
			DispatchKeyValue(entity, "solid", "0");
			TeleportEntity(entity, DiveBack[client], ang);
			DispatchSpawn(entity);
			DiveDecoy[client] = EntIndexToEntRef(entity);
		}
	}
	
	SetEntityMoveType(client, MOVETYPE_NONE);
	SetEntProp(client, Prop_Send, "m_CollisionGroup", 1);	// Debris
	ShowViewModel(client, false);
	
	ang[0] = 89.0;
	TeleportEntity(client, DivePos[client], ang, {0.0, 0.0, 0.0});
	
	if(cfg.GetBool("outline", true))
		OutlineEnemies(client, true);
}

void RunDive(int client, int buttons)
{
	AbilityData cfg = GetSettings(client, DiveAbility[client]);
	if(!cfg)
	{
		EndDive(client, false);
		return;
	}
	
	float time = GetGameTime();
	if(time >= DiveHitAt[client])
	{
		EndDive(client, true);
		return;
	}
	
	// Steer
	float ang[3], vec[3];
	GetClientEyeAngles(client, ang);
	float lowest = 90.0 - cfg.GetFloat("angle", 60.0);
	bool wrong = ang[0] < lowest;
	if(wrong)
		ang[0] = lowest;
	
	float duration = cfg.GetFloat("duration", 10.0);
	float part = duration > 0.0 ? (time - DiveSince[client]) / duration : 1.0;
	float start = cfg.GetFloat("speed", 600.0);
	GetAngleVectors(ang, vec, NULL_VECTOR, NULL_VECTOR);
	ScaleVector(vec, (start + (cfg.GetFloat("end speed", 950.0) - start) * (part > 1.0 ? 1.0 : part)) * GetTickInterval());
	AddVectors(DivePos[client], vec, DivePos[client]);
	if(wrong)
		TeleportEntity(client, DivePos[client], ang, {0.0, 0.0, 0.0});
	else
		TeleportEntity(client, DivePos[client], NULL_VECTOR, {0.0, 0.0, 0.0});
	
	// Arm it
	bool held = view_as<bool>(buttons & (1 << cfg.GetInt("button", 11)));
	float arm = cfg.GetFloat("arm", 1.0);
	if(!DiveArmed[client] && ((held && !DiveHeld[client]) || time >= DiveHitAt[client] - arm))
	{
		DiveArmed[client] = true;
		DiveHitAt[client] = time + arm;
		FF2R_EmitBossSoundToAll("sound_dive_arm", client, _, client, _, SNDLEVEL_TRAFFIC);
	}
	DiveHeld[client] = held;
	
	if(time >= DiveTextAt[client])
	{
		DiveTextAt[client] = time + 0.2;
		PushFromDecoy(client, cfg);
		ShowDiveText(client, cfg);
	}
}

void ShowDiveText(int client, ConfigData cfg)
{
	char lang[8], key[16], text[256];
	GetLanguageInfo(GetClientLanguage(client), lang, sizeof(lang));
	FormatEx(key, sizeof(key), "text_%s", lang);
	if(!cfg.GetString(key, text, sizeof(text)) && !cfg.GetString("text", text, sizeof(text)) && !cfg.GetString("text_en", text, sizeof(text)))
		return;
	
	SetHudTextParams(-1.0, 0.68, 0.35, DiveArmed[client] ? 255 : 64, DiveArmed[client] ? 64 : 255, 64, 255, _, _, 0.01, 0.1);
	ShowSyncHudText(client, SyncText, "%s", text);
}

void PushFromDecoy(int client, ConfigData cfg)
{
	float force = cfg.GetFloat("decoy push", 100.0);
	float radius = cfg.GetFloat("decoy radius", 100.0);
	if(force <= 0.0 || EntRefToEntIndex(DiveDecoy[client]) == INVALID_ENT_REFERENCE)
		return;
	
	float pos[3], vec[3];
	int team = GetClientTeam(client);
	for(int target = 1; target <= MaxClients; target++)
	{
		if(!IsClientInGame(target) || !IsPlayerAlive(target) || GetClientTeam(target) == team)
			continue;
		
		GetClientAbsOrigin(target, pos);
		if(GetVectorDistance(pos, DiveBack[client]) >= radius)
			continue;
		
		SubtractVectors(pos, DiveBack[client], vec);
		vec[2] = 0.0;
		NormalizeVector(vec, vec);
		ScaleVector(vec, force);
		vec[2] = 300.0;
		TeleportEntity(target, NULL_VECTOR, NULL_VECTOR, vec);
	}
}

void EndDive(int client, bool hit)
{
	AbilityData cfg = GetSettings(client, DiveAbility[client]);
	if(hit && cfg)
		DoSlots(client, cfg, "low", "high");
	
	DiveSince[client] = 0.0;
	
	int entity = EntRefToEntIndex(DiveDecoy[client]);
	if(entity != INVALID_ENT_REFERENCE)
		RemoveEntity(entity);
	
	DiveDecoy[client] = INVALID_ENT_REFERENCE;
	
	if(!cfg || cfg.GetBool("outline", true))
		OutlineEnemies(client, false);
	
	ShowViewModel(client, true);
	if(!IsPlayerAlive(client))
		return;
	
	float ang[3];
	GetClientEyeAngles(client, ang);
	ang[0] = 0.0;
	SetEntityMoveType(client, MOVETYPE_WALK);
	SetEntProp(client, Prop_Send, "m_CollisionGroup", 5);
	SetEntProp(client, Prop_Send, "m_bDucked", true);	// Crouched, someone can stand in the way
	SetEntityFlags(client, GetEntityFlags(client)|FL_DUCKING);
	TeleportEntity(client, DiveBack[client], ang, {0.0, 0.0, 0.0});
	
	if(!cfg)
		return;
	
	float safe = cfg.GetFloat("safe", 1.0);
	if(safe > 0.0)
		TF2Tools_AddCondition(client, TFCond_UberchargedHidden, safe, client);
	
	if(hit)
		DoSlots(client, cfg, "end_low", "end_high");
}

void OnAirblast(Event event, const char[] name, bool dontBroadcast)
{
	// 0 is a player, others are projectiles
	if(event.GetInt("weaponid"))
		return;
	
	int client = GetClientOfUserId(event.GetInt("ownerid"));
	if(!client || !DiveSince[client])
		return;
	
	AbilityData cfg = GetSettings(client, DiveAbility[client]);
	if(cfg && cfg.GetBool("airblast", true))
		DiveHitAt[client] = 0.0;
}

void ShowViewModel(int client, bool show)
{
	int entity = GetEntPropEnt(client, Prop_Send, "m_hViewModel");
	if(entity == -1)
		return;
	
	int effects = GetEntProp(entity, Prop_Send, "m_fEffects");
	SetEntProp(entity, Prop_Send, "m_fEffects", show ? (effects & ~32) : (effects|32));
}

void OutlineEnemies(int client, bool show)
{
	int count, last, team = GetClientTeam(client);
	for(int target = 1; target <= MaxClients; target++)
	{
		if(!IsClientInGame(target) || !IsPlayerAlive(target) || GetClientTeam(target) == team)
			continue;
		
		count++;
		last = target;
		SetEntProp(target, Prop_Send, "m_bGlowEnabled", show && !TF2_IsPlayerInCondition(target, TFCond_Cloaked));
	}
	
	// The last enemy keeps the outline of the end of the round
	if(!show && count == 1)
		SetEntProp(last, Prop_Send, "m_bGlowEnabled", true);
}
