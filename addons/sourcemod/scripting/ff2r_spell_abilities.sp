/*
	Spells, projectiles and other magic.
	The slots work like those in ff2r_basic_abilities, so these parts can be combined with the ones there.
	
	"rage_spell"	// Casts one of the Halloween spells where the boss looks
	{
		"slot"			"0"			// Ability slot
		"spell"			"fireball"	// Spell (fireball, bats, orb, meteor, monoculus, skeletons, pumpkins, teleport), or the classname of a projectile
		"speed"			"1100.0"	// Speed
		"crit"			"0.05"		// Chance of a critical hit (0.0 to 1.0)
		"count"			"1"			// Number of spells
		"interval"		"0.2"		// Time between them
		"spread"		"0.0"		// How many degrees they can be off
		
		"plugin_name"	"ff2r_spell_abilities"
	}
	
	"rage_projectile"	// Shoots something where the boss looks, or lets it rain down
	{
		"slot"			"0"			// Ability slot
		"classname"		"tf_projectile_rocket"	// What to shoot
		"model"			""			// Model. The normal one if left blank
		"particle"		""			// Particle effect that follows it
		"speed"			"1100.0"	// Speed
		"damage"		"100.0"		// Damage of a rocket. Critical hits do three times as much
		"crit"			"0.0"		// Chance of a critical hit (0.0 to 1.0)
		"stun"			"0.0"		// How long players are stunned when they are hit
		"blast"			"0.0"		// Damage to every enemy near the place where it ends
		"radius"		"150.0"		// How near they have to be
		"count"			"1"			// Number of projectiles
		"interval"		"0.2"		// Time between them. All at once if 0.0
		"spread"		"0.0"		// How many degrees they can be off
		"height"		"0.0"		// Above 0.0, they fall down from this height above the boss
		"area"			"600.0"		// How far from the boss they can start when they fall
		"sound"			"weapons/rocket_shoot.wav"	// Sound of every shot. No sound if left blank
		
		"plugin_name"	"ff2r_spell_abilities"
	}
	
	"rage_prop"	// Puts a model where the boss stands, for a while
	{
		"slot"			"0"			// Ability slot
		"model"			"models/props_manor/gravestone_02.mdl"	// Model
		"animation"		""			// Animation it plays
		"animation air"	""			// Animation when the boss is in midair. If left blank, "animation" is used
		"skin"			"0"			// Skin
		"scale"			"1.0"		// Size
		"color"			"255 ; 255 ; 255 ; 255"	// Red, green, blue and alpha
		"height"		"0.0"		// Height above the ground
		"duration"		"10.0"		// Duration
		
		"plugin_name"	"ff2r_spell_abilities"
	}
	
	"rage_life"	// Gives the boss extra lives
	{
		"slot"			"0"			// Ability slot
		"lives"			"1"			// Lives to add
		"maximum"		"2"			// The most lives the boss can have this way
		"delay"			"0.0"		// Time before the life is added
		"increase"		"0.0"		// How much longer the delay gets after every use
		"text"			"Extra life ready"	// Shown to the boss when the life is added
		
		"plugin_name"	"ff2r_spell_abilities"
	}
	
	"rage_feign"	// The next hit looks like it kills the boss, who turns invisible instead
	{
		"slot"			"0"			// Ability slot
		"duration"		"5.0"		// How long the boss is invisible
		"damage"		"0.1"		// Damage taken by that hit and while invisible, multiplied
		"delay"			"1.5"		// Time after it before the boss can attack
		
		"plugin_name"	"ff2r_spell_abilities"
	}
	
	"special_footsteps"	// Other sounds when the boss walks. List them in "sound_footstep"
	{
		"level"			"75"		// How far away they can be heard (75=Normal, 90=Far, 150=Everywhere)
		
		"plugin_name"	"ff2r_spell_abilities"
	}
	
	"special_flight"	// The boss flies up while a button is held, as long as there is fuel
	{
		"button"		"1"			// Button (1=Jump, 11=M2, 13=Reload, 25=M3)
		"lift"			"1000.0"	// Upward speed added every second. Normal gravity takes away 800
		"duration"		"3.0"		// How long a full tank lasts
		"refill"		"10.0"		// How long it takes to fill an empty tank
		"delay"			"3.0"		// Time after flying before it fills up again
		"start"			"1.0"		// How full the tank is at the start (0.0 to 1.0)
		"text"			"Fuel: %d%% (JUMP)"	// Shown to the boss. Can use "text_en", etc.
		"y"				"0.8"		// Vertical position of the text
		"sound"			"weapons/flame_thrower_dg_loop.wav"	// Sound while flying
		"end sound"		"weapons/flame_thrower_end.wav"		// Sound after flying
		
		"plugin_name"	"ff2r_spell_abilities"
	}
	
	"rage_beam"	// The boss fires a beam where it looks, which goes through players but not through walls
	{
		"slot"			"0"			// Ability slot
		"delay"			"1.5"		// Time before it starts
		"duration"		"5.0"		// How long it lasts
		"interval"		"0.1"		// Time between hits
		"damage"		"50.0"		// Damage of every hit, close to the boss
		"far damage"	"25.0"		// Damage of every hit at the end of the beam. If left blank, the same
		"buildings"		"50.0"		// Damage to buildings, close to the boss
		"far buildings"	""			// Damage to buildings at the end of the beam. If left blank, the same
		"distance"		"3000.0"	// How far it reaches
		"radius"		"25.0"		// Half of how wide it is
		"height"		"0.0"		// How far above the eyes it starts. Below 0 for lower
		"color"			"255 ; 60 ; 60 ; 200"	// Red, green, blue and alpha
		"particle"		""			// Particle effect while it charges
		
		"plugin_name"	"ff2r_spell_abilities"
	}
	
	"sound_beam_charge"
	{
		"weapons/cow_mangler_over_charge.wav"	""
	}
	
	"sound_beam_start"
	{
		"weapons/cow_mangler_over_charge_shot.wav"	""
	}
	
	"sound_beam_end"
	{
		"weapons/cow_mangler_reload_final.wav"	""
	}
	
	"special_black_hole"	// The boss's rockets leave a black hole that pulls enemies in
	{
		"duration"		"3.0"		// How long it stays
		"radius"		"200.0"		// How far it reaches
		"damage"		"20.0"		// Damage every 0.1 seconds
		"pull"			"200.0"		// Pulling speed. Below 0 to push away
		"limit"			"10"		// The most black holes at the same time
		"particle"		"eb_tp_vortex01"	// Particle effect
		
		"plugin_name"	"ff2r_spell_abilities"
	}
	
	"special_water"	// Activates slots again and again while the boss is in water
	{
		"interval"		"1.0"		// Time between them
		"depth"			"1"			// How deep the boss has to be (1=Feet, 2=Half, 3=Under water)
		"damage"		"0.0"		// Damage the boss takes every time
		"low"			"10"		// Lowest slot to activate. If left blank, "high" is used
		"high"			"10"		// Highest slot to activate. If left blank, "low" is used
		
		"plugin_name"	"ff2r_spell_abilities"
	}
	
	"special_sense"	// Activates slots when an enemy nearby does something dangerous. That enemy becomes the target
	{
		"decloak"		"800.0"		// How near a Spy who becomes visible has to be. 0 to leave it out, also below
		"sentry"		"800.0"		// How near an Engineer who builds a sentry gun has to be
		"uber"			"800.0"		// How near a player who becomes invulnerable has to be
		"banner"		"800.0"		// How near a Soldier who uses a banner or a charging Demoman has to be
		"aim"			"2000.0"	// How near a Sniper who aims at the boss through a scope has to be
		"cooldown"		"10.0"		// Time before the same player counts again
		"low"			"10"		// Lowest slot to activate. If left blank, "high" is used
		"high"			"10"		// Highest slot to activate. If left blank, "low" is used
		
		"plugin_name"	"ff2r_spell_abilities"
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
#define MAXENTITIES		2048

#include "freak_fortress_2/subplugin.sp"
#include "freak_fortress_2/tf2tools.sp"
#include "freak_fortress_2/parts.sp"

int BossLife[MAXTF2PLAYERS];	// Changes whenever a boss is removed, so old timers can tell

// What to do when one of our projectiles hits or ends
bool IsRocket[MAXENTITIES + 1];
bool IsShot[MAXENTITIES + 1];
float ShotStun[MAXENTITIES + 1];
float ShotBlast[MAXENTITIES + 1];
float ShotRadius[MAXENTITIES + 1];

int LifeUses[MAXTF2PLAYERS];

bool FeignReady[MAXTF2PLAYERS];
char FeignAbility[MAXTF2PLAYERS][64];
float FeignUntil[MAXTF2PLAYERS];	// 0.0 when the boss isn't playing dead
float FeignDamage[MAXTF2PLAYERS];

int FootstepLevel[MAXTF2PLAYERS];
bool InFootstep;

bool HasFlight[MAXTF2PLAYERS];
bool Flying[MAXTF2PLAYERS];
float Fuel[MAXTF2PLAYERS];
float FuelAt[MAXTF2PLAYERS];	// When it can fill up again
float FlightAt[MAXTF2PLAYERS];	// When it was last checked
float FlightTextAt[MAXTF2PLAYERS];
Handle SyncFlight;

char BeamAbility[MAXTF2PLAYERS][64];
float BeamAt[MAXTF2PLAYERS];	// Next hit, 0.0 when there is no beam
float BeamUntil[MAXTF2PLAYERS];
bool BeamStarted[MAXTF2PLAYERS];
int BeamSprite;

bool HasBlackHole[MAXTF2PLAYERS];
int BlackHoles[MAXTF2PLAYERS];

bool HasWater[MAXTF2PLAYERS];
float WaterAt[MAXTF2PLAYERS];

bool HasSense[MAXTF2PLAYERS];
float SenseAt[MAXTF2PLAYERS];
float SensedUntil[MAXTF2PLAYERS][MAXTF2PLAYERS];	// Boss, then the enemy

public Plugin myinfo =
{
	name		=	"Freak Fortress 2: Rewrite - Spell Abilities",
	author		=	"Autismobox",
	description	=	"Spells, projectiles and other magic",
	version		=	PLUGIN_VERSION,
	url			=	"https://github.com/Autismobox-TF2/Freak-Fortress-2-Rewrite"
}

public void OnPluginStart()
{
	SyncFlight = CreateHudSynchronizer();
	AddNormalSoundHook(OnNormalSound);
	HookEvent("player_builtobject", OnBuild);
	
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
	for(int client = 1; client <= MaxClients; client++)
	{
		if(IsClientInGame(client) && FF2R_GetBossData(client))
			FF2R_OnBossRemoved(client);
	}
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

public void OnMapStart()
{
	BeamSprite = PrecacheModel("materials/sprites/laserbeam.vmt");
	PrecacheSound("weapons/rocket_shoot.wav");
	PrecacheSound("weapons/flame_thrower_dg_loop.wav");
	PrecacheSound("weapons/flame_thrower_end.wav");
	PrecacheSound("player/spy_uncloak_feigndeath.wav");
}

public void OnClientPutInServer(int client)
{
	SDKHook(client, SDKHook_OnTakeDamageAlive, PlayerTakeDamage);
	SDKHook(client, SDKHook_OnTakeDamageAlivePost, PlayerTookDamage);
}

public void OnClientDisconnect(int client)
{
	ForgetBoss(client);
}

public void FF2R_OnBossCreated(int client, BossData cfg, bool setup)
{
	AbilityData ability = cfg.GetAbility("special_footsteps");
	FootstepLevel[client] = ability.IsMyPlugin() ? ability.GetInt("level", SNDLEVEL_NORMAL) : 0;
	
	ability = cfg.GetAbility("special_flight");
	HasFlight[client] = ability.IsMyPlugin();
	if(HasFlight[client])
	{
		Fuel[client] = ability.GetFloat("start", 1.0);
		FuelAt[client] = 0.0;
		FlightAt[client] = 0.0;
	}
	
	HasBlackHole[client] = cfg.GetAbility("special_black_hole").IsMyPlugin();
	HasWater[client] = cfg.GetAbility("special_water").IsMyPlugin();
	WaterAt[client] = 0.0;
	HasSense[client] = cfg.GetAbility("special_sense").IsMyPlugin();
	SenseAt[client] = 0.0;
	
	if(setup)
		LifeUses[client] = 0;
}

public void FF2R_OnBossRemoved(int client)
{
	StopFlying(client);
	if(FeignUntil[client])
		EndFeign(client);
	
	ForgetBoss(client);
}

void ForgetBoss(int client)
{
	BossLife[client]++;
	LifeUses[client] = 0;
	FeignReady[client] = false;
	FeignUntil[client] = 0.0;
	FootstepLevel[client] = 0;
	HasFlight[client] = false;
	Flying[client] = false;
	BeamAt[client] = 0.0;
	HasBlackHole[client] = false;
	BlackHoles[client] = 0;
	HasWater[client] = false;
	HasSense[client] = false;
	for(int target; target < sizeof(SensedUntil[]); target++)
	{
		SensedUntil[client][target] = 0.0;
	}
}

public void FF2R_OnAbility(int client, const char[] ability, AbilityData cfg)
{
	if(!StrContains(ability, "rage_spell", false))
	{
		Shoot(client, ability, cfg, true);
	}
	else if(!StrContains(ability, "rage_projectile", false))
	{
		Shoot(client, ability, cfg, false);
	}
	else if(!StrContains(ability, "rage_prop", false))
	{
		Rage_Prop(client, cfg);
	}
	else if(!StrContains(ability, "rage_life", false))
	{
		Rage_Life(client, ability, cfg);
	}
	else if(!StrContains(ability, "rage_beam", false))
	{
		Rage_Beam(client, ability, cfg);
	}
	else if(!StrContains(ability, "rage_feign", false))
	{
		if(!FeignUntil[client])
		{
			strcopy(FeignAbility[client], sizeof(FeignAbility[]), ability);
			FeignReady[client] = true;
		}
	}
}

public void OnPlayerRunCmdPost(int client, int buttons)
{
	if(FeignUntil[client] && (GetGameTime() >= FeignUntil[client] || !IsPlayerAlive(client)))
		EndFeign(client);
	
	if(HasFlight[client])
		Fly(client, buttons);
	
	if(BeamAt[client] && GetGameTime() >= BeamAt[client])
		Beam(client);
	
	if(HasWater[client])
		CheckWater(client);
	
	if(HasSense[client])
		CheckAim(client);
}

// Starts a series of shots
void Shoot(int client, const char[] ability, ConfigData cfg, bool spell)
{
	int count = cfg.GetInt("count", 1);
	float interval = cfg.GetFloat("interval", 0.2);
	if(count > 1 && interval > 0.0)
	{
		DataPack pack;
		CreateDataTimer(interval, Timer_Shoot, pack, TIMER_REPEAT|TIMER_FLAG_NO_MAPCHANGE);
		pack.WriteCell(GetClientUserId(client));
		pack.WriteCell(BossLife[client]);
		pack.WriteCell(spell);
		pack.WriteString(ability);
		pack.WriteCell(count - 1);
		count = 1;
	}
	
	for(int i; i < count; i++)
	{
		ShootOnce(client, cfg, spell);
	}
}

Action Timer_Shoot(Handle timer, DataPack pack)
{
	pack.Reset();
	int client = GetClientOfUserId(pack.ReadCell());
	if(!client || pack.ReadCell() != BossLife[client] || !IsPlayerAlive(client))
		return Plugin_Stop;
	
	bool spell = pack.ReadCell();
	char ability[64];
	pack.ReadString(ability, sizeof(ability));
	
	DataPackPos pos = pack.Position;
	int left = pack.ReadCell();
	
	BossData boss = FF2R_GetBossData(client);
	AbilityData cfg;
	if(boss)
		cfg = boss.GetAbility(ability);
	
	if(!cfg || left < 1)
		return Plugin_Stop;
	
	ShootOnce(client, cfg, spell);
	if(left < 2)
		return Plugin_Stop;
	
	pack.Position = pos;
	pack.WriteCell(left - 1);
	return Plugin_Continue;
}

void ShootOnce(int client, ConfigData cfg, bool spell)
{
	char classname[64], buffer[PLATFORM_MAX_PATH];
	if(spell)
	{
		cfg.GetString("spell", buffer, sizeof(buffer), "fireball");
		GetSpellClassname(buffer, classname, sizeof(classname));
	}
	else
	{
		cfg.GetString("classname", classname, sizeof(classname), "tf_projectile_rocket");
	}
	
	int entity = CreateEntityByName(classname);
	if(entity == -1)
	{
		LogError("[Boss] There is no spell or projectile called '%s'", classname);
		return;
	}
	
	float pos[3], ang[3], vel[3];
	float height = spell ? 0.0 : cfg.GetFloat("height");
	if(height > 0.0)
	{
		float area = cfg.GetFloat("area", 600.0);
		GetClientAbsOrigin(client, pos);
		pos[0] += GetRandomFloat(-area, area);
		pos[1] += GetRandomFloat(-area, area);
		pos[2] += height;
		ang[0] = GetRandomFloat(50.0, 89.5);
		ang[1] = GetRandomFloat(-180.0, 180.0);
	}
	else
	{
		float spread = cfg.GetFloat("spread");
		GetClientEyePosition(client, pos);
		GetClientEyeAngles(client, ang);
		ang[0] += GetRandomFloat(-spread, spread);
		ang[1] += GetRandomFloat(-spread, spread);
	}
	
	GetAngleVectors(ang, vel, NULL_VECTOR, NULL_VECTOR);
	ScaleVector(vel, cfg.GetFloat("speed", 1100.0));
	
	int team = GetClientTeam(client);
	SetEntPropEnt(entity, Prop_Send, "m_hOwnerEntity", client);
	SetEntProp(entity, Prop_Send, "m_iTeamNum", team);
	SetEntProp(entity, Prop_Send, "m_nSkin", team - 2);
	if(HasEntProp(entity, Prop_Send, "m_bCritical"))
		SetEntProp(entity, Prop_Send, "m_bCritical", GetURandomFloat() < cfg.GetFloat("crit", spell ? 0.05 : 0.0));
	
	if(!spell && StrEqual(classname, "tf_projectile_rocket"))
		SetEntDataFloat(entity, FindSendPropInfo("CTFProjectile_Rocket", "m_iDeflected") + 4, cfg.GetFloat("damage", 100.0), true);
	
	TeleportEntity(entity, pos, ang);
	DispatchSpawn(entity);
	TeleportEntity(entity, NULL_VECTOR, NULL_VECTOR, vel);
	
	if(spell)
		return;
	
	if(entity <= MAXENTITIES)
	{
		IsShot[entity] = true;
		ShotStun[entity] = cfg.GetFloat("stun");
		ShotBlast[entity] = cfg.GetFloat("blast");
		ShotRadius[entity] = cfg.GetFloat("radius", 150.0);
	}
	
	if(cfg.GetString("model", buffer, sizeof(buffer)) && PrecacheModel(buffer))
		SetEntityModel(entity, buffer);
	
	if(cfg.GetString("particle", buffer, sizeof(buffer)))
		FollowParticle(entity, buffer);
	
	cfg.GetString("sound", buffer, sizeof(buffer), "weapons/rocket_shoot.wav");
	if(buffer[0])
	{
		PrecacheSound(buffer);
		EmitSoundToAll(buffer, height > 0.0 ? entity : client, SNDCHAN_STATIC, SNDLEVEL_TRAFFIC);
	}
}

void GetSpellClassname(const char[] spell, char[] classname, int length)
{
	static const char Spells[][][] =
	{
		{ "fireball", "tf_projectile_spellfireball" },
		{ "bats", "tf_projectile_spellbats" },
		{ "orb", "tf_projectile_lightningorb" },
		{ "meteor", "tf_projectile_spellmeteorshower" },
		{ "monoculus", "tf_projectile_spellspawnboss" },
		{ "skeletons", "tf_projectile_spellspawnhorde" },
		{ "pumpkins", "tf_projectile_spellmirv" },
		{ "teleport", "tf_projectile_spelltransposeteleport" }
	};
	
	for(int i; i < sizeof(Spells); i++)
	{
		if(StrEqual(spell, Spells[i][0], false))
		{
			strcopy(classname, length, Spells[i][1]);
			return;
		}
	}
	
	strcopy(classname, length, spell);
}

public void OnEntityCreated(int entity, const char[] classname)
{
	if(entity > 0 && entity <= MAXENTITIES)
	{
		IsShot[entity] = false;
		IsRocket[entity] = StrEqual(classname, "tf_projectile_rocket");
	}
}

public void OnEntityDestroyed(int entity)
{
	if(entity <= MaxClients || entity > MAXENTITIES)
		return;
	
	if(IsRocket[entity])
	{
		IsRocket[entity] = false;
		BlackHole(entity);
	}
	
	if(!IsShot[entity])
		return;
	
	IsShot[entity] = false;
	if(ShotBlast[entity] <= 0.0)
		return;
	
	int client = GetEntPropEnt(entity, Prop_Send, "m_hOwnerEntity");
	if(client < 1 || client > MaxClients || !IsClientInGame(client) || !IsPlayerAlive(client))
		return;
	
	float pos1[3], pos2[3];
	GetEntPropVector(entity, Prop_Data, "m_vecAbsOrigin", pos1);
	int team = GetClientTeam(client);
	for(int target = 1; target <= MaxClients; target++)
	{
		if(!IsClientInGame(target) || !IsPlayerAlive(target) || GetClientTeam(target) == team)
			continue;
		
		GetClientAbsOrigin(target, pos2);
		if(GetVectorDistance(pos1, pos2) <= ShotRadius[entity])
			SDKHooks_TakeDamage(target, client, client, ShotBlast[entity], DMG_BLAST|DMG_PREVENT_PHYSICS_FORCE);
	}
}

void PlayerTookDamage(int victim, int attacker, int inflictor, float damage, int damagetype, int weapon, const float damageForce[3], const float damagePosition[3], int damagecustom)
{
	if(inflictor > MaxClients && inflictor <= MAXENTITIES && IsShot[inflictor] && ShotStun[inflictor] > 0.0 && IsPlayerAlive(victim))
		TF2Tools_StunPlayer(victim, ShotStun[inflictor], 0.0, TF_STUNFLAGS_NORMALBONK, attacker);
}

void Rage_Prop(int client, ConfigData cfg)
{
	char model[PLATFORM_MAX_PATH], buffer[64];
	if(!cfg.GetString("model", model, sizeof(model)) || !PrecacheModel(model))
		return;
	
	int entity = CreateEntityByName("prop_dynamic_override");
	if(entity == -1)
		return;
	
	float pos[3], ang[3];
	GetClientAbsOrigin(client, pos);
	GetClientEyeAngles(client, ang);
	ang[0] = 0.0;
	pos[2] += cfg.GetFloat("height");
	
	bool ground = view_as<bool>(GetEntityFlags(client) & FL_ONGROUND);
	
	DispatchKeyValue(entity, "model", model);
	DispatchKeyValue(entity, "solid", "0");
	DispatchKeyValueFloat(entity, "modelscale", cfg.GetFloat("scale", 1.0));
	DispatchSpawn(entity);
	SetEntProp(entity, Prop_Send, "m_nSkin", cfg.GetInt("skin"));
	TeleportEntity(entity, pos, ang);
	
	if((!ground && cfg.GetString("animation air", buffer, sizeof(buffer))) || cfg.GetString("animation", buffer, sizeof(buffer)))
	{
		SetVariantString(buffer);
		AcceptEntityInput(entity, "SetAnimation");
	}
	
	if(cfg.GetString("color", buffer, sizeof(buffer)))
	{
		char buffers[4][8];
		int color[4] = { 255, ... };
		int count = ExplodeString(buffer, ";", buffers, sizeof(buffers), sizeof(buffers[]));
		for(int i; i < count; i++)
		{
			color[i] = StringToInt(buffers[i]);
		}
		SetEntityRenderMode(entity, RENDER_TRANSCOLOR);
		SetEntityRenderColor(entity, color[0], color[1], color[2], color[3]);
	}
	
	FormatEx(buffer, sizeof(buffer), "OnUser1 !self:Kill::%.1f:1", cfg.GetFloat("duration", 10.0));
	SetVariantString(buffer);
	AcceptEntityInput(entity, "AddOutput");
	AcceptEntityInput(entity, "FireUser1");
}

void Rage_Life(int client, const char[] ability, ConfigData cfg)
{
	float delay = cfg.GetFloat("delay") + cfg.GetFloat("increase") * LifeUses[client];
	LifeUses[client]++;
	
	DataPack pack;
	CreateDataTimer(delay, Timer_Life, pack, TIMER_FLAG_NO_MAPCHANGE);
	pack.WriteCell(GetClientUserId(client));
	pack.WriteCell(BossLife[client]);
	pack.WriteString(ability);
}

Action Timer_Life(Handle timer, DataPack pack)
{
	pack.Reset();
	int client = GetClientOfUserId(pack.ReadCell());
	if(!client || pack.ReadCell() != BossLife[client] || !IsPlayerAlive(client))
		return Plugin_Continue;
	
	char buffer[128];
	pack.ReadString(buffer, sizeof(buffer));
	
	BossData boss = FF2R_GetBossData(client);
	AbilityData cfg;
	if(boss)
		cfg = boss.GetAbility(buffer);
	
	if(!cfg)
		return Plugin_Continue;
	
	int lives = boss.Lives + cfg.GetInt("lives", 1);
	int maximum = cfg.GetInt("maximum", 2);
	if(lives > maximum)
		lives = maximum;
	
	if(lives <= boss.Lives)
		return Plugin_Continue;
	
	boss.Lives = lives;
	if(boss.MaxLives < lives)
		boss.MaxLives = lives;
	
	if(cfg.GetString("text", buffer, sizeof(buffer)))
		PrintHintText(client, "%s", buffer);
	
	return Plugin_Continue;
}

Action PlayerTakeDamage(int victim, int &attacker, int &inflictor, float &damage, int &damagetype, int &weapon, float damageForce[3], float damagePosition[3], int damagecustom)
{
	if(FeignReady[victim] && damage > 0.0)
	{
		FeignReady[victim] = false;
		StartFeign(victim);
	}
	
	if(!FeignUntil[victim])
		return Plugin_Continue;
	
	damage *= FeignDamage[victim];
	return Plugin_Changed;
}

void StartFeign(int client)
{
	BossData boss = FF2R_GetBossData(client);
	AbilityData cfg;
	if(boss)
		cfg = boss.GetAbility(FeignAbility[client]);
	
	if(!cfg)
		return;
	
	float duration = cfg.GetFloat("duration", 5.0);
	FeignUntil[client] = GetGameTime() + duration;
	FeignDamage[client] = cfg.GetFloat("damage", 0.1);
	
	int entity = CreateEntityByName("tf_ragdoll");
	if(entity != -1)
	{
		float pos[3], vel[3];
		GetClientAbsOrigin(client, pos);
		GetEntPropVector(client, Prop_Data, "m_vecVelocity", vel);
		TeleportEntity(entity, pos);
		SetEntPropVector(entity, Prop_Send, "m_vecRagdollOrigin", pos);
		SetEntPropVector(entity, Prop_Send, "m_vecRagdollVelocity", vel);
		if(HasEntProp(entity, Prop_Send, "m_iPlayerIndex"))
			SetEntProp(entity, Prop_Send, "m_iPlayerIndex", client);
		else
			SetEntPropEnt(entity, Prop_Send, "m_hPlayer", client);
		
		SetEntProp(entity, Prop_Send, "m_iTeam", GetClientTeam(client));
		SetEntProp(entity, Prop_Send, "m_iClass", view_as<int>(TF2_GetPlayerClass(client)));
		SetEntProp(entity, Prop_Send, "m_nForceBone", 1);
		DispatchSpawn(entity);
		
		SetVariantString("OnUser1 !self:Kill::15:1");
		AcceptEntityInput(entity, "AddOutput");
		AcceptEntityInput(entity, "FireUser1");
	}
	
	TF2Tools_RemoveCondition(client, TFCond_OnFire);
	TF2Tools_RemoveCondition(client, TFCond_Bleeding);
	TF2Tools_RemoveCondition(client, TFCond_MarkedForDeath);
	TF2Tools_AddCondition(client, TFCond_StealthedUserBuffFade, duration);
	DelayAttacks(client, duration + cfg.GetFloat("delay", 1.5));
}

void EndFeign(int client)
{
	FeignUntil[client] = 0.0;
	if(IsClientInGame(client) && IsPlayerAlive(client))
	{
		TF2Tools_RemoveCondition(client, TFCond_StealthedUserBuffFade);
		EmitSoundToAll("player/spy_uncloak_feigndeath.wav", client, _, SNDLEVEL_TRAFFIC);
	}
}

void DelayAttacks(int client, float duration)
{
	float time = GetGameTime() + duration;
	for(int slot; slot <= TFWeaponSlot_Melee; slot++)
	{
		int weapon = GetPlayerWeaponSlot(client, slot);
		if(weapon != -1)
		{
			SetEntPropFloat(weapon, Prop_Send, "m_flNextPrimaryAttack", time);
			SetEntPropFloat(weapon, Prop_Send, "m_flNextSecondaryAttack", time);
		}
	}
}

Action OnNormalSound(int clients[MAXPLAYERS], int &numClients, char sample[PLATFORM_MAX_PATH], int &entity, int &channel, float &volume, int &level, int &pitch, int &flags, char soundEntry[PLATFORM_MAX_PATH], int &seed)
{
	if(InFootstep || entity < 1 || entity > MaxClients || !FootstepLevel[entity] || StrContains(sample, "player/footsteps/", false) == -1)
		return Plugin_Continue;
	
	InFootstep = true;
	bool played = FF2R_EmitBossSoundToAll("sound_footstep", entity, _, entity, SNDCHAN_BODY, FootstepLevel[entity]);
	InFootstep = false;
	return played ? Plugin_Stop : Plugin_Continue;
}

void Fly(int client, int buttons)
{
	BossData boss = FF2R_GetBossData(client);
	AbilityData cfg;
	if(boss && IsPlayerAlive(client))
		cfg = boss.GetAbility("special_flight");
	
	if(!cfg)
	{
		StopFlying(client);
		return;
	}
	
	float time = GetGameTime();
	float passed = FlightAt[client] ? time - FlightAt[client] : 0.0;
	FlightAt[client] = time;
	if(passed > 0.1)
		passed = 0.1;
	
	if((buttons & (1 << cfg.GetInt("button", 1))) && Fuel[client] > 0.0 && GetEntityMoveType(client) == MOVETYPE_WALK && !TF2_IsPlayerInCondition(client, TFCond_Dazed))
	{
		float duration = cfg.GetFloat("duration", 3.0);
		Fuel[client] -= duration > 0.0 ? passed / duration : 1.0;
		if(Fuel[client] < 0.0)
			Fuel[client] = 0.0;
		
		FuelAt[client] = time + cfg.GetFloat("delay", 3.0);
		
		float vel[3];
		GetEntPropVector(client, Prop_Data, "m_vecVelocity", vel);
		vel[2] += cfg.GetFloat("lift", 1000.0) * passed;
		if((GetEntityFlags(client) & FL_ONGROUND) && vel[2] < 300.0)
			vel[2] = 300.0;	// Less doesn't get a player off the ground
		
		TeleportEntity(client, NULL_VECTOR, NULL_VECTOR, vel);
		
		if(!Flying[client])
		{
			Flying[client] = true;
			PlayFlightSound(client, cfg, "sound", "weapons/flame_thrower_dg_loop.wav");
		}
	}
	else
	{
		if(Flying[client])
		{
			StopFlying(client);
			PlayFlightSound(client, cfg, "end sound", "weapons/flame_thrower_end.wav");
		}
		
		if(Fuel[client] < 1.0 && time >= FuelAt[client])
		{
			float refill = cfg.GetFloat("refill", 10.0);
			Fuel[client] += refill > 0.0 ? passed / refill : 1.0;
			if(Fuel[client] > 1.0)
				Fuel[client] = 1.0;
		}
	}
	
	if(time < FlightTextAt[client] || (buttons & IN_SCORE) || !FF2R_GetClientHud(client))
		return;
	
	FlightTextAt[client] = time + 0.1;
	
	char lang[8], key[16], text[64], number[8];
	GetLanguageInfo(GetClientLanguage(client), lang, sizeof(lang));
	FormatEx(key, sizeof(key), "text_%s", lang);
	if(!cfg.GetString(key, text, sizeof(text)) && !cfg.GetString("text", text, sizeof(text)) && !cfg.GetString("text_en", text, sizeof(text)))
		return;
	
	IntToString(RoundToFloor(Fuel[client] * 100.0), number, sizeof(number));
	ReplaceStringEx(text, sizeof(text), "%d", number);
	ReplaceString(text, sizeof(text), "%%", "%");
	
	int low = RoundToFloor(Fuel[client] * 255.0);
	SetHudTextParams(-1.0, cfg.GetFloat("y", 0.8), 0.25, 255, low, low, 255, _, _, 0.01, 0.1);
	ShowSyncHudText(client, SyncFlight, "%s", text);
}

void PlayFlightSound(int client, ConfigData cfg, const char[] key, const char[] usual)
{
	char sound[PLATFORM_MAX_PATH];
	cfg.GetString(key, sound, sizeof(sound), usual);
	if(sound[0])
	{
		PrecacheSound(sound);
		EmitSoundToAll(sound, client, SNDCHAN_STATIC, SNDLEVEL_TRAFFIC);
	}
}

void StopFlying(int client)
{
	if(!Flying[client])
		return;
	
	Flying[client] = false;
	
	char sound[PLATFORM_MAX_PATH] = "weapons/flame_thrower_dg_loop.wav";
	BossData boss = FF2R_GetBossData(client);
	if(boss)
	{
		AbilityData cfg = boss.GetAbility("special_flight");
		if(cfg)
			cfg.GetString("sound", sound, sizeof(sound), sound);
	}
	StopSound(client, SNDCHAN_STATIC, sound);
}

void Rage_Beam(int client, const char[] ability, ConfigData cfg)
{
	float delay = cfg.GetFloat("delay", 1.5);
	strcopy(BeamAbility[client], sizeof(BeamAbility[]), ability);
	BeamStarted[client] = false;
	BeamAt[client] = GetGameTime() + delay;
	BeamUntil[client] = BeamAt[client] + cfg.GetFloat("duration", 5.0);
	
	if(delay <= 0.0)
		return;
	
	FF2R_EmitBossSoundToAll("sound_beam_charge", client, _, client, SNDCHAN_STATIC, SNDLEVEL_TRAFFIC);
	
	char effect[64];
	if(cfg.GetString("particle", effect, sizeof(effect)))
		AttachParticle(client, effect, delay, 60.0);
}

void Beam(int client)
{
	BossData boss = FF2R_GetBossData(client);
	AbilityData cfg;
	if(boss && IsPlayerAlive(client))
		cfg = boss.GetAbility(BeamAbility[client]);
	
	float time = GetGameTime();
	if(!cfg || time >= BeamUntil[client])
	{
		BeamAt[client] = 0.0;
		if(cfg)
			FF2R_EmitBossSoundToAll("sound_beam_end", client, _, client, SNDCHAN_STATIC, SNDLEVEL_TRAFFIC);
		
		return;
	}
	
	if(!BeamStarted[client])
	{
		BeamStarted[client] = true;
		FF2R_EmitBossSoundToAll("sound_beam_start", client, _, client, SNDCHAN_STATIC, SNDLEVEL_TRAFFIC);
	}
	
	float interval = cfg.GetFloat("interval", 0.1);
	if(interval < 0.05)
		interval = 0.05;
	
	BeamAt[client] = time + interval;
	
	float pos[3], ang[3], end[3];
	GetClientEyePosition(client, pos);
	GetClientEyeAngles(client, ang);
	pos[2] += cfg.GetFloat("height");
	
	float distance = cfg.GetFloat("distance", 3000.0);
	float radius = cfg.GetFloat("radius", 25.0);
	GetAngleVectors(ang, ang, NULL_VECTOR, NULL_VECTOR);
	end = ang;
	ScaleVector(end, distance);
	AddVectors(pos, end, end);
	
	Handle trace = TR_TraceRayFilterEx(pos, end, MASK_SOLID_BRUSHONLY, RayType_EndPoint, TraceRay_NoPlayers);
	if(TR_DidHit(trace))
		TR_GetEndPosition(end, trace);
	delete trace;
	
	float length = GetVectorDistance(pos, end);
	float near = cfg.GetFloat("damage", 50.0);
	float far = cfg.GetFloat("far damage", near);
	int team = GetClientTeam(client);
	for(int target = 1; target <= MaxClients; target++)
	{
		if(target == client || !IsClientInGame(target) || !IsPlayerAlive(target) || GetClientTeam(target) == team)
			continue;
		
		float part = BeamHits(target, pos, ang, length, radius);
		if(part >= 0.0)
			SDKHooks_TakeDamage(target, client, client, near + (far - near) * part / distance, DMG_ENERGYBEAM|DMG_PREVENT_PHYSICS_FORCE);
	}
	
	near = cfg.GetFloat("buildings", 50.0);
	far = cfg.GetFloat("far buildings", near);
	if(near > 0.0 || far > 0.0)
	{
		int entity = -1;
		while((entity = FindEntityByClassname(entity, "obj_*")) != -1)
		{
			if(GetEntProp(entity, Prop_Send, "m_iTeamNum") == team)
				continue;
			
			float part = BeamHits(entity, pos, ang, length, radius);
			if(part >= 0.0)
				SDKHooks_TakeDamage(entity, client, client, near + (far - near) * part / distance, DMG_ENERGYBEAM);
		}
	}
	
	int color[4] = { 255, 60, 60, 200 };
	GetColor(cfg, color);
	
	pos[2] -= 10.0;	// Not in the boss's own view
	float width = radius * 2.0;
	if(width > 100.0)
		width = 100.0;
	else if(width < 2.0)
		width = 2.0;
	
	TE_SetupBeamPoints(pos, end, BeamSprite, 0, 0, 0, interval + 0.05, width, width, 0, 0.0, color, 3);
	TE_SendToAll();
	color = { 255, 255, 255, 255 };
	TE_SetupBeamPoints(pos, end, BeamSprite, 0, 0, 0, interval + 0.05, width * 0.4, width * 0.4, 0, 0.0, color, 3);
	TE_SendToAll();
}

// How far along the beam something is hit, -1.0 if it isn't
float BeamHits(int entity, const float start[3], const float dir[3], float length, float radius)
{
	float pos[3], mins[3], maxs[3], vec[3];
	GetEntPropVector(entity, Prop_Data, "m_vecAbsOrigin", pos);
	GetEntPropVector(entity, Prop_Send, "m_vecMins", mins);
	GetEntPropVector(entity, Prop_Send, "m_vecMaxs", maxs);
	
	// The point of the beam that is nearest to the middle
	for(int i; i < 3; i++)
	{
		vec[i] = pos[i] + (mins[i] + maxs[i]) / 2.0 - start[i];
	}
	
	float part = GetVectorDotProduct(vec, dir);
	if(part < 0.0)
		part = 0.0;
	else if(part > length)
		part = length;
	
	for(int i; i < 3; i++)
	{
		float point = start[i] + dir[i] * part - pos[i];
		if(point < mins[i] - radius || point > maxs[i] + radius)
			return -1.0;
	}
	return part;
}

void BlackHole(int rocket)
{
	int client = GetEntPropEnt(rocket, Prop_Send, "m_hOwnerEntity");
	if(client < 1 || client > MaxClients || !IsClientInGame(client) || !HasBlackHole[client] || !IsPlayerAlive(client))
		return;
	
	AbilityData cfg = FF2R_GetBossData(client).GetAbility("special_black_hole");
	if(!cfg || BlackHoles[client] >= cfg.GetInt("limit", 10))
		return;
	
	float pos[3];
	GetEntPropVector(rocket, Prop_Data, "m_vecAbsOrigin", pos);
	float duration = cfg.GetFloat("duration", 3.0);
	
	char effect[64];
	cfg.GetString("particle", effect, sizeof(effect), "eb_tp_vortex01");
	if(effect[0])
	{
		int entity = CreateEntityByName("info_particle_system");
		if(entity != -1)
		{
			TeleportEntity(entity, pos);
			DispatchKeyValue(entity, "effect_name", effect);
			DispatchSpawn(entity);
			ActivateEntity(entity);
			AcceptEntityInput(entity, "Start");
			
			FormatEx(effect, sizeof(effect), "OnUser1 !self:Kill::%.1f:1", duration);
			SetVariantString(effect);
			AcceptEntityInput(entity, "AddOutput");
			AcceptEntityInput(entity, "FireUser1");
		}
	}
	
	BlackHoles[client]++;
	
	DataPack pack;
	CreateDataTimer(0.1, Timer_BlackHole, pack, TIMER_REPEAT|TIMER_FLAG_NO_MAPCHANGE);
	pack.WriteCell(GetClientUserId(client));
	pack.WriteCell(BossLife[client]);
	pack.WriteFloat(GetGameTime() + duration);
	pack.WriteFloat(pos[0]);
	pack.WriteFloat(pos[1]);
	pack.WriteFloat(pos[2]);
}

Action Timer_BlackHole(Handle timer, DataPack pack)
{
	pack.Reset();
	int client = GetClientOfUserId(pack.ReadCell());
	if(!client || pack.ReadCell() != BossLife[client] || !HasBlackHole[client])
		return Plugin_Stop;
	
	AbilityData cfg = FF2R_GetBossData(client).GetAbility("special_black_hole");
	if(!cfg || !IsPlayerAlive(client) || GetGameTime() >= pack.ReadFloat())
	{
		BlackHoles[client]--;
		return Plugin_Stop;
	}
	
	float pos1[3], pos2[3];
	pos1[0] = pack.ReadFloat();
	pos1[1] = pack.ReadFloat();
	pos1[2] = pack.ReadFloat();
	
	float radius = cfg.GetFloat("radius", 200.0);
	float damage = cfg.GetFloat("damage", 20.0);
	float pull = cfg.GetFloat("pull", 200.0);
	int team = GetClientTeam(client);
	for(int target = 1; target <= MaxClients; target++)
	{
		if(!IsClientInGame(target) || !IsPlayerAlive(target) || GetClientTeam(target) == team)
			continue;
		
		GetClientAbsOrigin(target, pos2);
		if(GetVectorDistance(pos1, pos2) > radius)
			continue;
		
		float vec[3], vel[3];
		SubtractVectors(pos1, pos2, vec);
		NormalizeVector(vec, vec);
		ScaleVector(vec, pull);
		GetEntPropVector(target, Prop_Data, "m_vecVelocity", vel);
		AddVectors(vel, vec, vel);
		TeleportEntity(target, NULL_VECTOR, NULL_VECTOR, vel);
		
		if(damage > 0.0)
			SDKHooks_TakeDamage(target, client, client, damage, DMG_SHOCK|DMG_PREVENT_PHYSICS_FORCE);
	}
	return Plugin_Continue;
}

void CheckWater(int client)
{
	float time = GetGameTime();
	if(time < WaterAt[client] || !IsPlayerAlive(client) || !GetEntProp(client, Prop_Send, "m_nWaterLevel"))
		return;
	
	AbilityData cfg = FF2R_GetBossData(client).GetAbility("special_water");
	if(!cfg || GetEntProp(client, Prop_Send, "m_nWaterLevel") < cfg.GetInt("depth", 1))
		return;
	
	WaterAt[client] = time + cfg.GetFloat("interval", 1.0);
	DoSlots(client, cfg, "low", "high");
	
	float damage = cfg.GetFloat("damage");
	if(damage > 0.0)
		SDKHooks_TakeDamage(client, 0, 0, damage, DMG_DROWN|DMG_PREVENT_PHYSICS_FORCE);
}

public void TF2_OnConditionAdded(int client, TFCond condition)
{
	switch(condition)
	{
		case TFCond_Ubercharged:
		{
			Sense(client, "uber");
		}
		case TFCond_Charging:
		{
			Sense(client, "banner");
		}
		case TFCond_Buffed, TFCond_DefenseBuffed, TFCond_RegenBuffed:
		{
			if(TF2_GetPlayerClass(client) == TFClass_Soldier && GetEntProp(client, Prop_Send, "m_bRageDraining"))
				Sense(client, "banner");
		}
	}
}

public void TF2_OnConditionRemoved(int client, TFCond condition)
{
	if(condition == TFCond_Cloaked && IsPlayerAlive(client))
		Sense(client, "decloak");
}

void OnBuild(Event event, const char[] name, bool dontBroadcast)
{
	int client = GetClientOfUserId(event.GetInt("userid"));
	if(client && event.GetInt("object") == view_as<int>(TFObject_Sentry))
		Sense(client, "sentry");
}

// Warns every boss that is near enough
void Sense(int target, const char[] what, int only = 0)
{
	int team = GetClientTeam(target);
	for(int client = 1; client <= MaxClients; client++)
	{
		if(!HasSense[client] || (only && client != only) || GetGameTime() < SensedUntil[client][target] || !IsClientInGame(client) || !IsPlayerAlive(client) || GetClientTeam(client) == team)
			continue;
		
		AbilityData cfg = FF2R_GetBossData(client).GetAbility("special_sense");
		if(!cfg)
			continue;
		
		float pos1[3], pos2[3];
		GetClientAbsOrigin(client, pos1);
		GetClientAbsOrigin(target, pos2);
		if(GetVectorDistance(pos1, pos2) > cfg.GetFloat(what))
			continue;
		
		SensedUntil[client][target] = GetGameTime() + cfg.GetFloat("cooldown", 10.0);
		SetTarget(client, target);
		DoSlots(client, cfg, "low", "high");
	}
}

void CheckAim(int client)
{
	if(GetGameTime() < SenseAt[client] || !IsPlayerAlive(client))
		return;
	
	SenseAt[client] = GetGameTime() + 0.2;
	
	for(int target = 1; target <= MaxClients; target++)
	{
		if(target != client && IsClientInGame(target) && IsPlayerAlive(target) && TF2_IsPlayerInCondition(target, TFCond_Zoomed) && GetClientAimTarget(target, true) == client)
			Sense(target, "aim", client);
	}
}
