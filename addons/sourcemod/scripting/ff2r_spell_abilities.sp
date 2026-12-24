/*
	Spells, flight and other magic.
	The slots work like those in ff2r_basic_abilities, so these parts can be combined with the ones there.
	
	"rage_spell"	// Casts one of the Halloween spells where the boss looks
	{
		"slot"			"0"			// Ability slot
		"spell"			"fireball"	// Spell (fireball, bats, orb, meteor, monoculus, skeletons, pumpkins, teleport), "random", or the classname of a projectile. More than one is a random one each time, such as "fireball ; bats"
		"speed"			"1100.0"	// Speed
		"crit"			"0.05"		// Chance of a critical hit (0.0 to 1.0)
		"count"			"1"			// Number of spells
		"interval"		"0.2"		// Time between them
		"spread"		"0.0"		// How many degrees they can be off
		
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
	
	
	"rage_time_stop"	// Time stands still for enemies, projectiles and buildings. Use "rage_overlay" for a look
	{
		"slot"			"0"			// Ability slot
		"duration"		"4.0"		// Duration
		"distance"		"0.0"		// How near they have to be (0=Everywhere)
		"enemies"		"true"		// If to stop enemies
		"allies"		"false"		// If to stop allies
		"projectiles"	"true"		// If to stop projectiles, also those that are fired in the meantime
		"buildings"		"true"		// If to stop buildings
		"conditions"	""			// Players with any of these conditions aren't stopped
		"damage"		"later"		// What happens to damage on stopped players: "later" (all of it at the end), "none" or "normal"
		"max damage"	"0.0"		// Most damage a player can get at the end (0=No limit)
		"turn"			"false"		// If projectiles fly to where the boss looks at the end, and are on the boss's side
		"low"			"10"		// Lowest slot to activate at the end. If left blank, "high" is used
		"high"			"10"		// Highest slot to activate at the end. If left blank, "low" is used
		
		"plugin_name"	"ff2r_spell_abilities"
	}
	
	"sound_time_stop"
	{
		"misc/halloween/strongman_bell_01.wav"	""
	}
	
	"sound_time_start"
	{
		"misc/halloween/clock_tick.wav"	""
	}
	
	
	"rage_place"	// Remembers places, and brings the boss back to them. All of them start where the boss spawned
	{
		"slot"			"0"			// Ability slot
		"action"		"go"		// What to do: "mark" the place where the boss stands, "go" to it, or pick the "next" one
		"places"		"1"			// Number of places the boss can pick from, up to 10
		"keep speed"	"false"		// If the boss keeps moving after "go"
		
		"plugin_name"	"ff2r_spell_abilities"
	}
	
	
	"rage_drown"	// Enemies can't breathe, as if they are under water
	{
		"slot"			"0"			// Ability slot
		"duration"		"15.0"		// Duration
		"boss"			"false"		// If to affect the boss
		"target"		"false"		// If to affect the target
		"enemies"		"true"		// If to affect enemies
		"allies"		"false"		// If to affect allies
		"distance"		"1000.0"	// Max distance of enemies and allies
		
		"plugin_name"	"ff2r_spell_abilities"
	}
	
	
	"rage_gaze"	// Activates slots for every enemy who looks at the boss, with that enemy as the target
	{
		"slot"			"0"			// Ability slot
		"duration"		"15.0"		// Duration
		"angle"			"45.0"		// How far from the boss they can look, in degrees
		"distance"		"0.0"		// How near they have to be (0=No limit)
		"reverse"		"false"		// If it's about the enemies who the boss looks at instead
		"cooldown"		"6.0"		// Time before the same enemy counts again
		"low"			"10"		// Lowest slot to activate. If left blank, "high" is used
		"high"			"10"		// Highest slot to activate. If left blank, "low" is used
		
		"plugin_name"	"ff2r_spell_abilities"
	}
	
	
	"rage_friendly_fire"	// Everyone can hurt their own teammates for a while
	{
		"slot"			"0"			// Ability slot
		"duration"		"10.0"		// Duration
		
		"plugin_name"	"ff2r_spell_abilities"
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
		
		"plugin_name"	"ff2r_spell_abilities"
	}
	
	
	"special_arms"	// Other arms in the boss's own view
	{
		"model"			"models/weapons/c_models/c_scout_arms.mdl"	// Model of the arms
		
		"plugin_name"	"ff2r_spell_abilities"
	}
	
	
	"rage_dice"	// Picks one of some slots at random. With "special_rerolls", the boss can roll again before it counts
	{
		"slot"			"0"			// Ability slot
		"low"			"10"		// Lowest slot to pick from
		"high"			"15"		// Highest slot to pick from
		"names"			"Snake eyes ; Nothing ; Full house"	// Name of each slot, from the lowest to the highest. Shown to the boss
		"enemies"		"false"		// If every enemy gets a roll of their own, with that enemy as the target. The boss can't roll those again
		"allies"		"false"		// Same for allies of the boss. For the boss too, use a second "rage_dice"
		
		"plugin_name"	"ff2r_spell_abilities"
	}
	
	
	"special_rerolls"	// The boss sees what a "rage_dice" rolled, and can roll again
	{
		"start"			"2"			// Rerolls at the start
		"maximum"		"5"			// Most rerolls to have
		"damage"		"1000.0"	// Damage to deal for another one (0=None)
		"button"		"13"		// Button to roll again (11=M2, 13=Reload, 25=M3)
		"time"			"4.0"		// Time to decide. After that, the roll counts
		"cooldown"		"10.0"		// Time between two rerolls
		"text"			"{result}. Press RELOAD to roll again ({left} left)"	// Shown to the boss. Can use "text_en", etc.
		"sound"			""			// Sound of rolling again
		
		"plugin_name"	"ff2r_spell_abilities"
	}
	
	
	"rage_mark"	// Marks enemies at random, such as with a card suit. What happens to them depends on their mark
	{
		"slot"			"0"			// Ability slot
		"duration"		"20.0"		// How long the marks stay, 0 for the rest of the round
		"marks"			"2"			// Number of different marks, up to 8
		"particles"		"superrare_burning1 ; superrare_burning2"	// Particle effect of each mark
		"texts"			"You're worth a lot ; You take more damage"	// Text for the marked player, one for each mark
		"damage"		"1.0 ; 2.0"	// Damage they take from the boss's team, multiplied, one for each mark
		"blasts"		"100.0 ; 0.0"	// Damage of an explosion when they die, one for each mark. It hurts other enemies
		"blast radius"	"300.0"		// Size of that explosion
		"low"			"10"		// Slot to activate when a player with the first mark dies. The next mark has the slot after that, and so on
		"alive"			""			// Same, but activated every second for each player who is alive with that mark, as the target
		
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

#include "freak_fortress_2/subplugin.sp"
#include "freak_fortress_2/tf2tools.sp"
#include "freak_fortress_2/parts.sp"

int BossLife[MAXTF2PLAYERS];	// Changes whenever a boss is removed, so old timers can tell

bool FeignReady[MAXTF2PLAYERS];
char FeignAbility[MAXTF2PLAYERS][64];
float FeignUntil[MAXTF2PLAYERS];	// 0.0 when the boss isn't playing dead
float FeignDamage[MAXTF2PLAYERS];

bool HasFlight[MAXTF2PLAYERS];
bool Flying[MAXTF2PLAYERS];
float Fuel[MAXTF2PLAYERS];
float FuelAt[MAXTF2PLAYERS];	// When it can fill up again
float FlightAt[MAXTF2PLAYERS];	// When it was last checked
float FlightTextAt[MAXTF2PLAYERS];
Handle SyncFlight;

bool HasWater[MAXTF2PLAYERS];
float WaterAt[MAXTF2PLAYERS];

bool HasSense[MAXTF2PLAYERS];
float SenseAt[MAXTF2PLAYERS];
float SensedUntil[MAXTF2PLAYERS][MAXTF2PLAYERS];	// Boss, then the enemy

int StopBy;	// Boss who stopped the time, 0 when it goes on
int StopLife;
float StopUntil;
char StopAbility[64];
bool Stopped[MAXTF2PLAYERS];
MoveType StoppedMove[MAXTF2PLAYERS];
float StoppedVel[MAXTF2PLAYERS][3];
float StoredDamage[MAXTF2PLAYERS];
int StoredBy[MAXTF2PLAYERS];
int StoredType[MAXTF2PLAYERS];
ArrayList StoppedThings;	// Reference, move type, velocity

#define MAXPLACES	10
float Places[MAXTF2PLAYERS][MAXPLACES][3];
int Place[MAXTF2PLAYERS];
bool HasPlaces[MAXTF2PLAYERS];

float DrownUntil[MAXTF2PLAYERS];

float GazeUntil[MAXTF2PLAYERS];
float GazeAt[MAXTF2PLAYERS];
char GazeAbility[MAXTF2PLAYERS][64];
float GazedUntil[MAXTF2PLAYERS][MAXTF2PLAYERS];	// Boss, then the enemy

char DiceAbility[MAXTF2PLAYERS][64];	// Empty when no roll waits for the boss
int DiceSlot[MAXTF2PLAYERS];
float DiceUntil[MAXTF2PLAYERS];
bool HasRerolls[MAXTF2PLAYERS];
int Rerolls[MAXTF2PLAYERS];
float RerollAt[MAXTF2PLAYERS];
float RerollDamage[MAXTF2PLAYERS];
bool RerollHeld[MAXTF2PLAYERS];
Handle SyncDice;

#define MAXMARKS	8
int Mark[MAXTF2PLAYERS];	// 0 for none
int MarkBy[MAXTF2PLAYERS];	// Boss who gave the mark
float MarkUntil[MAXTF2PLAYERS];
float MarkDamage[MAXTF2PLAYERS];
int MarkEffect[MAXTF2PLAYERS] = {INVALID_ENT_REFERENCE, ...};
char MarkAbility[MAXTF2PLAYERS][64];	// Of the boss
float MarkAt[MAXTF2PLAYERS];	// Of the boss

ConVar CvarFriendlyFire;
Handle FriendlyTimer;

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

public Plugin myinfo =
{
	name		=	"Freak Fortress 2: Rewrite - Spell Abilities",
	author		=	"Autismobox",
	description	=	"Spells, flight and other magic",
	version		=	PLUGIN_VERSION,
	url			=	"https://github.com/Autismobox-TF2/Freak-Fortress-2-Rewrite"
}

public void OnPluginStart()
{
	SyncFlight = CreateHudSynchronizer();
	SyncDice = CreateHudSynchronizer();
	StoppedThings = new ArrayList(5);
	CvarFriendlyFire = FindConVar("mp_friendlyfire");
	HookEvent("teamplay_round_win", OnRoundEnd, EventHookMode_PostNoCopy);
	HookEvent("teamplay_round_start", OnRoundEnd, EventHookMode_PostNoCopy);
	HookEvent("player_builtobject", OnBuild);
	HookEvent("player_death", OnPlayerDeath);
	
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
	StartTime();
	EndFriendlyFire();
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
	StopBy = 0;
	StoppedThings.Clear();
	PrecacheSound("weapons/flame_thrower_dg_loop.wav");
	PrecacheSound("weapons/flame_thrower_end.wav");
	PrecacheSound("player/spy_uncloak_feigndeath.wav");
	PrecacheSound("items/pumpkin_explode3.wav");
}

public void OnClientPutInServer(int client)
{
	SDKHook(client, SDKHook_OnTakeDamageAlive, PlayerTakeDamage);
	SDKHook(client, SDKHook_PreThink, PlayerPreThink);
	SDKHook(client, SDKHook_WeaponEquip, PlayerEquipWeapon);
}

public void OnClientDisconnect(int client)
{
	if(StopBy == client)
		StartTime();
	
	Stopped[client] = false;
	StoredDamage[client] = 0.0;
	DrownUntil[client] = 0.0;
	EndMark(client);
	ForgetBoss(client);
}

public void FF2R_OnBossCreated(int client, BossData cfg, bool setup)
{
	AbilityData ability = cfg.GetAbility("special_flight");
	HasFlight[client] = ability.IsMyPlugin();
	if(HasFlight[client])
	{
		Fuel[client] = ability.GetFloat("start", 1.0);
		FuelAt[client] = 0.0;
		FlightAt[client] = 0.0;
	}
	
	if(!setup || !HasPlaces[client])
	{
		// Every place starts where the boss is
		HasPlaces[client] = true;
		Place[client] = 0;
		for(int i; i < MAXPLACES; i++)
		{
			GetClientAbsOrigin(client, Places[client][i]);
		}
	}
	
	HasWater[client] = cfg.GetAbility("special_water").IsMyPlugin();
	WaterAt[client] = 0.0;
	HasSense[client] = cfg.GetAbility("special_sense").IsMyPlugin();
	SenseAt[client] = 0.0;
	
	ability = cfg.GetAbility("special_rerolls");
	bool had = HasRerolls[client];
	HasRerolls[client] = ability.IsMyPlugin();
	if(HasRerolls[client] && (!setup || !had))
	{
		Rerolls[client] = ability.GetInt("start", 2);
		RerollDamage[client] = 0.0;
		RerollAt[client] = 0.0;
	}
}

public void FF2R_OnBossRemoved(int client)
{
	StopFlying(client);
	if(FeignUntil[client])
		EndFeign(client);
	
	if(StopBy == client)
		StartTime();
	
	ForgetBoss(client);
}

void ForgetBoss(int client)
{
	BossLife[client]++;
	FeignReady[client] = false;
	FeignUntil[client] = 0.0;
	HasFlight[client] = false;
	Flying[client] = false;
	HasWater[client] = false;
	HasSense[client] = false;
	HasPlaces[client] = false;
	GazeUntil[client] = 0.0;
	HasRerolls[client] = false;
	DiceAbility[client][0] = 0;
	MarkAbility[client][0] = 0;
	for(int target = 1; target <= MaxClients; target++)
	{
		if(MarkBy[target] == client)
			EndMark(target);
	}
	for(int target; target < sizeof(SensedUntil[]); target++)
	{
		GazedUntil[client][target] = 0.0;
		SensedUntil[client][target] = 0.0;
	}
}

public void FF2R_OnAbility(int client, const char[] ability, AbilityData cfg)
{
	if(!StrContains(ability, "rage_spell", false))
	{
		Rage_Spell(client, ability, cfg);
	}
	else if(!StrContains(ability, "rage_feign", false))
	{
		if(!FeignUntil[client])
		{
			strcopy(FeignAbility[client], sizeof(FeignAbility[]), ability);
			FeignReady[client] = true;
		}
	}
	else if(!StrContains(ability, "rage_time_stop", false))
	{
		StopTime(client, ability, cfg);
	}
	else if(!StrContains(ability, "rage_place", false))
	{
		Rage_Place(client, ability, cfg);
	}
	else if(!StrContains(ability, "rage_drown", false))
	{
		float until = GetGameTime() + cfg.GetFloat("duration", 15.0);
		int players[MAXTF2PLAYERS];
		for(int group; group < Group_MAX; group++)
		{
			if(!IsChosen(cfg, group, Group_Enemies))
				continue;
			
			int count = GetGroup(client, group, cfg, players);
			for(int i; i < count; i++)
			{
				if(DrownUntil[players[i]] < until)
					DrownUntil[players[i]] = until;
			}
		}
	}
	else if(!StrContains(ability, "rage_friendly_fire", false))
	{
		if(FriendlyTimer || !CvarFriendlyFire.BoolValue)	// Leave it alone when it is always on
		{
			delete FriendlyTimer;
			SetFriendlyFire(true);
			FriendlyTimer = CreateTimer(cfg.GetFloat("duration", 10.0), Timer_FriendlyFire);
		}
	}
	else if(!StrContains(ability, "rage_totem", false))
	{
		Rage_Totem(client, ability, cfg);
	}
	else if(!StrContains(ability, "rage_dice", false))
	{
		Rage_Dice(client, ability, cfg);
	}
	else if(!StrContains(ability, "rage_mark", false))
	{
		Rage_Mark(client, ability, cfg);
	}
	else if(!StrContains(ability, "rage_gaze", false))
	{
		strcopy(GazeAbility[client], sizeof(GazeAbility[]), ability);
		GazeUntil[client] = GetGameTime() + cfg.GetFloat("duration", 15.0);
	}
}

public void OnPlayerRunCmdPost(int client, int buttons)
{
	if(FeignUntil[client] && (GetGameTime() >= FeignUntil[client] || !IsPlayerAlive(client)))
		EndFeign(client);
	
	if(HasFlight[client])
		Fly(client, buttons);
	
	if(HasWater[client])
		CheckWater(client);
	
	if(HasSense[client])
		CheckAim(client);
	
	if(GazeUntil[client])
		CheckGaze(client);
	
	if(DiceAbility[client][0])
		CheckDice(client, buttons);
	
	if(Mark[client] && MarkUntil[client] && GetGameTime() >= MarkUntil[client])
		EndMark(client);
	
	if(MarkAbility[client][0])
		CheckMarks(client);
}

// Gets one part of a list such as "a ; b ; c"
bool GetListPart(ConfigData cfg, const char[] key, int part, char[] buffer, int length)
{
	char list[1024], parts[16][128];
	buffer[0] = 0;
	if(!cfg.GetString(key, list, sizeof(list)))
		return false;
	
	int count = ExplodeString(list, ";", parts, sizeof(parts), sizeof(parts[]));
	if(part < 0 || part >= count)
		return false;
	
	strcopy(buffer, length, parts[part]);
	TrimString(buffer);
	return view_as<bool>(buffer[0]);
}

void Rage_Dice(int client, const char[] ability, ConfigData cfg)
{
	int low = cfg.GetInt("low", cfg.GetInt("high", 10));
	int high = cfg.GetInt("high", low);
	bool everyone;
	
	for(int group = Group_Enemies; group <= Group_Allies; group++)
	{
		if(!cfg.GetBool(GroupNames[group], false))
			continue;
		
		everyone = true;
		int before = GetTarget(client);
		int players[MAXTF2PLAYERS];
		int count = GetGroup(client, group, cfg, players);
		for(int i; i < count; i++)
		{
			if(!IsPlayerAlive(players[i]))	// A roll before this one can kill
				continue;
			
			int slot = GetRandomInt(low, high);
			char name[128];
			if(GetListPart(cfg, "names", slot - low, name, sizeof(name)))
				PrintToChat(players[i], "%s", name);
			
			SetTarget(client, players[i]);
			FF2R_DoBossSlot(client, slot, slot);
		}
		SetTarget(client, before);
	}
	
	if(everyone)
		return;
	
	if(DiceAbility[client][0])	// The roll before this one counts now
		EndDice(client);
	
	strcopy(DiceAbility[client], sizeof(DiceAbility[]), ability);
	DiceSlot[client] = GetRandomInt(low, high);
	
	AbilityData rerolls = GetRerolls(client);
	if(!rerolls || Rerolls[client] < 1 || GetGameTime() < RerollAt[client])
	{
		EndDice(client);
		return;
	}
	
	DiceUntil[client] = GetGameTime() + rerolls.GetFloat("time", 4.0);
	RerollHeld[client] = true;	// The button has to be pressed again when it is also the one that rolled
	ShowDice(client, cfg, rerolls);
}

AbilityData GetRerolls(int client)
{
	BossData boss = FF2R_GetBossData(client);
	if(!boss)
		return null;
	
	AbilityData cfg = boss.GetAbility("special_rerolls");
	return cfg.IsMyPlugin() ? cfg : null;
}

void ShowDice(int client, ConfigData cfg, ConfigData rerolls)
{
	char text[256], buffer[128];
	GetLanguageInfo(GetClientLanguage(client), buffer, sizeof(buffer));
	Format(buffer, sizeof(buffer), "text_%s", buffer);
	if(!rerolls.GetString(buffer, text, sizeof(text)))
		rerolls.GetString("text", text, sizeof(text), "{result}. Press RELOAD to roll again ({left} left)");
	
	ReplaceString(text, sizeof(text), "\\n", "\n");
	
	int low = cfg.GetInt("low", cfg.GetInt("high", 10));
	if(!GetListPart(cfg, "names", DiceSlot[client] - low, buffer, sizeof(buffer)))
		IntToString(DiceSlot[client] - low + 1, buffer, sizeof(buffer));
	
	ReplaceString(text, sizeof(text), "{result}", buffer);
	IntToString(Rerolls[client], buffer, sizeof(buffer));
	ReplaceString(text, sizeof(text), "{left}", buffer);
	
	SetHudTextParams(-1.0, 0.3, DiceUntil[client] - GetGameTime(), 255, 200, 60, 255);
	ShowSyncHudText(client, SyncDice, "%s", text);
}

void CheckDice(int client, int buttons)
{
	BossData boss = FF2R_GetBossData(client);
	AbilityData cfg = boss ? boss.GetAbility(DiceAbility[client]) : null;
	AbilityData rerolls = GetRerolls(client);
	if(!cfg || !rerolls || !IsPlayerAlive(client))
	{
		DiceAbility[client][0] = 0;
		return;
	}
	
	bool held = view_as<bool>(buttons & (1 << rerolls.GetInt("button", 13)));
	if(held && !RerollHeld[client] && Rerolls[client] > 0)
	{
		Rerolls[client]--;
		RerollAt[client] = GetGameTime() + rerolls.GetFloat("cooldown", 10.0);
		
		int low = cfg.GetInt("low", cfg.GetInt("high", 10));
		DiceSlot[client] = GetRandomInt(low, cfg.GetInt("high", low));
		
		char sound[PLATFORM_MAX_PATH];
		if(rerolls.GetString("sound", sound, sizeof(sound)))
		{
			PrecacheSound(sound);
			EmitSoundToClient(client, sound);
		}
		
		EndDice(client);
		return;
	}
	
	RerollHeld[client] = held;
	if(GetGameTime() >= DiceUntil[client])
		EndDice(client);
}

// The roll counts
void EndDice(int client)
{
	BossData boss = FF2R_GetBossData(client);
	AbilityData cfg = boss ? boss.GetAbility(DiceAbility[client]) : null;
	DiceAbility[client][0] = 0;
	ClearSyncHud(client, SyncDice);
	if(!cfg)
		return;
	
	int low = cfg.GetInt("low", cfg.GetInt("high", 10));
	char name[128];
	if(GetListPart(cfg, "names", DiceSlot[client] - low, name, sizeof(name)))
		PrintToChat(client, "%s", name);
	
	FF2R_DoBossSlot(client, DiceSlot[client], DiceSlot[client]);
}

void GainRerolls(int client, float damage)
{
	AbilityData cfg = GetRerolls(client);
	float needed = cfg ? cfg.GetFloat("damage", 1000.0) : 0.0;
	if(needed <= 0.0)
		return;
	
	int maximum = cfg.GetInt("maximum", 5);
	RerollDamage[client] += damage;
	while(RerollDamage[client] >= needed)
	{
		RerollDamage[client] -= needed;
		if(Rerolls[client] < maximum)
			Rerolls[client]++;
	}
}

void Rage_Mark(int client, const char[] ability, ConfigData cfg)
{
	strcopy(MarkAbility[client], sizeof(MarkAbility[]), ability);
	MarkAt[client] = GetGameTime() + 1.0;
	
	int marks = cfg.GetInt("marks", 2);
	if(marks > MAXMARKS)
		marks = MAXMARKS;
	
	float duration = cfg.GetFloat("duration", 20.0);
	int players[MAXTF2PLAYERS];
	int count = GetGroup(client, Group_Enemies, cfg, players);
	char buffer[128];
	for(int i; i < count; i++)
	{
		int target = players[i];
		EndMark(target);
		Mark[target] = GetRandomInt(1, marks);
		MarkBy[target] = client;
		MarkUntil[target] = duration > 0.0 ? GetGameTime() + duration : 0.0;
		MarkDamage[target] = GetListPart(cfg, "damage", Mark[target] - 1, buffer, sizeof(buffer)) ? StringToFloat(buffer) : 1.0;
		
		if(GetListPart(cfg, "texts", Mark[target] - 1, buffer, sizeof(buffer)))
			PrintToChat(target, "%s", buffer);
		
		if(GetListPart(cfg, "particles", Mark[target] - 1, buffer, sizeof(buffer)))
			MarkEffect[target] = MarkParticle(target, buffer);
	}
}

int MarkParticle(int client, const char[] effect)
{
	int entity = CreateEntityByName("info_particle_system");
	if(entity == -1)
		return INVALID_ENT_REFERENCE;
	
	float pos[3];
	GetClientAbsOrigin(client, pos);
	TeleportEntity(entity, pos);
	DispatchKeyValue(entity, "effect_name", effect);
	DispatchSpawn(entity);
	SetVariantString("!activator");
	AcceptEntityInput(entity, "SetParent", client);
	ActivateEntity(entity);
	AcceptEntityInput(entity, "Start");
	return EntIndexToEntRef(entity);
}

void EndMark(int client)
{
	Mark[client] = 0;
	MarkBy[client] = 0;
	if(MarkEffect[client] != INVALID_ENT_REFERENCE)
	{
		int entity = EntRefToEntIndex(MarkEffect[client]);
		if(entity != -1)
			RemoveEntity(entity);
		
		MarkEffect[client] = INVALID_ENT_REFERENCE;
	}
}

// Every second, activates the "alive" slots
void CheckMarks(int client)
{
	if(GetGameTime() < MarkAt[client])
		return;
	
	MarkAt[client] = GetGameTime() + 1.0;
	
	BossData boss = FF2R_GetBossData(client);
	AbilityData cfg = boss ? boss.GetAbility(MarkAbility[client]) : null;
	int low = cfg ? cfg.GetInt("alive", NO_SLOT) : NO_SLOT;
	if(low == NO_SLOT)
		return;
	
	int before = GetTarget(client);
	for(int target = 1; target <= MaxClients; target++)
	{
		if(Mark[target] && MarkBy[target] == client && IsClientInGame(target) && IsPlayerAlive(target))
		{
			SetTarget(client, target);
			FF2R_DoBossSlot(client, low + Mark[target] - 1, low + Mark[target] - 1);
		}
	}
	SetTarget(client, before);
}

void OnPlayerDeath(Event event, const char[] name, bool dontBroadcast)
{
	int victim = GetClientOfUserId(event.GetInt("userid"));
	if(!victim || !Mark[victim] || (event.GetInt("death_flags") & TF_DEATHFLAG_DEADRINGER))
		return;
	
	int mark = Mark[victim];
	int client = MarkBy[victim];
	EndMark(victim);
	
	BossData boss = FF2R_GetBossData(client);
	AbilityData cfg = boss ? boss.GetAbility(MarkAbility[client]) : null;
	if(!cfg)
		return;
	
	char buffer[128];
	if(GetListPart(cfg, "blasts", mark - 1, buffer, sizeof(buffer)) && StringToFloat(buffer) > 0.0)
		MarkBlast(client, victim, StringToFloat(buffer), cfg.GetFloat("blast radius", 300.0));
	
	int low = cfg.GetInt("low", NO_SLOT);
	if(low != NO_SLOT)
		FF2R_DoBossSlot(client, low + mark - 1, low + mark - 1);
}

// The body of a marked player blows up
void MarkBlast(int client, int victim, float damage, float radius)
{
	float pos1[3], pos2[3];
	GetClientAbsOrigin(victim, pos1);
	
	int entity = CreateEntityByName("info_particle_system");
	if(entity != -1)
	{
		TeleportEntity(entity, pos1);
		DispatchKeyValue(entity, "effect_name", "mvm_tank_destroy");
		DispatchSpawn(entity);
		ActivateEntity(entity);
		AcceptEntityInput(entity, "Start");
		SetVariantString("OnUser1 !self:Kill::5.0:1");
		AcceptEntityInput(entity, "AddOutput");
		AcceptEntityInput(entity, "FireUser1");
	}
	EmitSoundToAll("items/pumpkin_explode3.wav", victim);
	
	int players[MAXTF2PLAYERS];
	int count = GetGroup(client, Group_Enemies, null, players);
	for(int i; i < count; i++)
	{
		if(players[i] == victim || !IsPlayerAlive(players[i]))	// One blast can set off the next
			continue;
		
		GetClientAbsOrigin(players[i], pos2);
		if(GetVectorDistance(pos1, pos2) <= radius)
			SDKHooks_TakeDamage(players[i], client, client, damage, DMG_BLAST|DMG_ALWAYSGIB);
	}
}

public void OnGameFrame()
{
	if(!StopBy)
		return;
	
	if(GetGameTime() >= StopUntil || StopLife != BossLife[StopBy] || !IsClientInGame(StopBy) || !IsPlayerAlive(StopBy))
	{
		StartTime();
		return;
	}
	
	AbilityData cfg = GetStopConfig();
	if(cfg && cfg.GetBool("projectiles", true))
		StopThings("tf_projectile_*", cfg);
}

AbilityData GetStopConfig()
{
	BossData boss = FF2R_GetBossData(StopBy);
	AbilityData cfg;
	if(boss)
		cfg = boss.GetAbility(StopAbility);
	
	return cfg;
}

void StopTime(int client, const char[] ability, ConfigData cfg)
{
	if(StopBy)
		StartTime();
	
	StopBy = client;
	StopLife = BossLife[client];
	StopUntil = GetGameTime() + cfg.GetFloat("duration", 4.0);
	strcopy(StopAbility, sizeof(StopAbility), ability);
	
	char buffer[128], buffers[32][8];
	int conditions;
	if(cfg.GetString("conditions", buffer, sizeof(buffer)))
		conditions = ExplodeString(buffer, ";", buffers, sizeof(buffers), sizeof(buffers[]));
	
	float distance = cfg.GetFloat("distance");
	int players[MAXTF2PLAYERS];
	for(int group = Group_Enemies; group <= Group_Allies; group++)
	{
		if(!IsChosen(cfg, group, Group_Enemies))
			continue;
		
		int count = GetGroup(client, group, distance > 0.0 ? cfg : null, players);
		for(int i; i < count; i++)
		{
			int target = players[i];
			bool skip = target == client;
			for(int a; a < conditions && !skip; a++)
			{
				skip = TF2_IsPlayerInCondition(target, view_as<TFCond>(StringToInt(buffers[a])));
			}
			
			if(skip)
				continue;
			
			Stopped[target] = true;
			StoredDamage[target] = 0.0;
			StoppedMove[target] = GetEntityMoveType(target);
			GetEntPropVector(target, Prop_Data, "m_vecVelocity", StoppedVel[target]);
			TeleportEntity(target, NULL_VECTOR, NULL_VECTOR, {0.0, 0.0, 0.0});
			SetEntityMoveType(target, MOVETYPE_NONE);
			SetEntityFlags(target, GetEntityFlags(target) | FL_FROZEN);
		}
	}
	
	if(cfg.GetBool("buildings", true))
		StopThings("obj_*", cfg);
	
	FF2R_EmitBossSoundToAll("sound_time_stop", client);
}

// Stops everything of a kind that isn't stopped yet
void StopThings(const char[] classname, ConfigData cfg)
{
	float distance = cfg.GetFloat("distance");
	float pos1[3], pos2[3];
	GetClientAbsOrigin(StopBy, pos1);
	
	int entity = -1;
	while((entity = FindEntityByClassname(entity, classname)) != -1)
	{
		int ref = EntIndexToEntRef(entity);
		if(StoppedThings.FindValue(ref) != -1)
			continue;
		
		if(distance > 0.0)
		{
			GetEntPropVector(entity, Prop_Data, "m_vecAbsOrigin", pos2);
			if(GetVectorDistance(pos1, pos2) > distance)
				continue;
		}
		
		any data[5];
		data[0] = ref;
		if(classname[0] == 'o')
		{
			if(GetEntProp(entity, Prop_Send, "m_bDisabled"))
				continue;	// Something else turned it off
			
			data[1] = -1;
			SetEntProp(entity, Prop_Send, "m_bDisabled", true);
		}
		else
		{
			float vel[3];
			GetEntPropVector(entity, Prop_Data, "m_vecAbsVelocity", vel);
			data[1] = GetEntityMoveType(entity);
			data[2] = vel[0];
			data[3] = vel[1];
			data[4] = vel[2];
			if(data[1] == MOVETYPE_VPHYSICS)
				AcceptEntityInput(entity, "DisableMotion");
			else
				SetEntityMoveType(entity, MOVETYPE_NONE);
		}
		StoppedThings.PushArray(data);
	}
}

void StartTime()
{
	if(!StopBy)
		return;
	
	int client = StopBy;
	AbilityData cfg = GetStopConfig();
	StopBy = 0;
	
	bool turn = cfg && cfg.GetBool("turn", false) && IsClientInGame(client) && IsPlayerAlive(client);
	float limit = cfg ? cfg.GetFloat("max damage") : 0.0;
	
	float goal[3];
	if(turn)
	{
		float ang[3];
		GetClientEyePosition(client, goal);
		GetClientEyeAngles(client, ang);
		TR_TraceRayFilter(goal, ang, MASK_SHOT, RayType_Infinite, TraceRay_NotSelf, client);
		TR_GetEndPosition(goal);
	}
	
	any data[5];
	int length = StoppedThings.Length;
	for(int i; i < length; i++)
	{
		StoppedThings.GetArray(i, data);
		int entity = EntRefToEntIndex(data[0]);
		if(entity == INVALID_ENT_REFERENCE)
			continue;
		
		if(data[1] == -1)
		{
			SetEntProp(entity, Prop_Send, "m_bDisabled", false);
			continue;
		}
		
		float vel[3];
		vel[0] = data[2];
		vel[1] = data[3];
		vel[2] = data[4];
		if(data[1] == MOVETYPE_VPHYSICS)
			AcceptEntityInput(entity, "EnableMotion");
		else
			SetEntityMoveType(entity, data[1]);
		
		if(turn)
		{
			float pos[3], ang[3];
			float speed = GetVectorLength(vel);
			GetEntPropVector(entity, Prop_Data, "m_vecAbsOrigin", pos);
			SubtractVectors(goal, pos, vel);
			NormalizeVector(vel, vel);
			GetVectorAngles(vel, ang);
			ScaleVector(vel, speed);
			
			int team = GetClientTeam(client);
			SetEntProp(entity, Prop_Send, "m_iTeamNum", team);
			SetEntPropEnt(entity, Prop_Send, "m_hOwnerEntity", client);
			if(HasEntProp(entity, Prop_Send, "m_hThrower"))
				SetEntPropEnt(entity, Prop_Send, "m_hThrower", client);
			
			TeleportEntity(entity, NULL_VECTOR, ang, vel);
		}
		else
		{
			TeleportEntity(entity, NULL_VECTOR, NULL_VECTOR, vel);
		}
	}
	StoppedThings.Clear();
	
	for(int target = 1; target <= MaxClients; target++)
	{
		if(!Stopped[target])
			continue;
		
		Stopped[target] = false;
		if(!IsClientInGame(target))
			continue;
		
		SetEntityFlags(target, GetEntityFlags(target) & ~FL_FROZEN);
		if(!IsPlayerAlive(target))
			continue;
		
		if(GetEntityMoveType(target) == MOVETYPE_NONE)
			SetEntityMoveType(target, StoppedMove[target] == MOVETYPE_NONE ? MOVETYPE_WALK : StoppedMove[target]);
		
		TeleportEntity(target, NULL_VECTOR, NULL_VECTOR, StoppedVel[target]);
		
		float damage = StoredDamage[target];
		StoredDamage[target] = 0.0;
		if(damage > 0.0)
		{
			if(limit > 0.0 && damage > limit)
				damage = limit;
			
			int attacker = GetClientOfUserId(StoredBy[target]);
			SDKHooks_TakeDamage(target, attacker, attacker, damage, StoredType[target] | DMG_PREVENT_PHYSICS_FORCE);
		}
	}
	
	if(IsClientInGame(client))
	{
		FF2R_EmitBossSoundToAll("sound_time_start", client);
		if(cfg && IsPlayerAlive(client))
			DoSlots(client, cfg, "low", "high");
	}
}

bool TraceRay_NotSelf(int entity, int mask, int client)
{
	return entity != client;
}

void Rage_Place(int client, const char[] ability, ConfigData cfg)
{
	char action[16];
	cfg.GetString("action", action, sizeof(action), "go");
	if(StrEqual(action, "mark", false))
	{
		GetClientAbsOrigin(client, Places[client][Place[client]]);
	}
	else if(StrEqual(action, "next", false))
	{
		int places = cfg.GetInt("places", 1);
		if(places > MAXPLACES)
			places = MAXPLACES;
		
		Place[client] = Place[client] + 1 < places ? Place[client] + 1 : 0;
	}
	else if(StrEqual(action, "go", false))
	{
		float vel[3];
		if(cfg.GetBool("keep speed", false))
			GetEntPropVector(client, Prop_Data, "m_vecVelocity", vel);
		
		TeleportEntity(client, Places[client][Place[client]], NULL_VECTOR, vel);
	}
	else
	{
		LogError("[Boss] '%s' has no action called '%s'", ability, action);
	}
}

void PlayerPreThink(int client)
{
	if(!DrownUntil[client])
		return;
	
	if(GetGameTime() >= DrownUntil[client] || !IsPlayerAlive(client))
	{
		DrownUntil[client] = 0.0;
		return;
	}
	
	SetEntProp(client, Prop_Send, "m_nWaterLevel", 3);
}

void CheckGaze(int client)
{
	float time = GetGameTime();
	if(time < GazeAt[client])
		return;
	
	GazeAt[client] = time + 0.1;
	
	BossData boss = FF2R_GetBossData(client);
	AbilityData cfg;
	if(boss && IsPlayerAlive(client) && time < GazeUntil[client])
		cfg = boss.GetAbility(GazeAbility[client]);
	
	if(!cfg)
	{
		GazeUntil[client] = 0.0;
		return;
	}
	
	float distance = cfg.GetFloat("distance");
	float angle = cfg.GetFloat("angle", 45.0);
	bool reverse = cfg.GetBool("reverse", false);
	int team = GetClientTeam(client);
	float pos1[3], pos2[3];
	GetClientAbsOrigin(client, pos1);
	
	for(int target = 1; target <= MaxClients; target++)
	{
		if(GazedUntil[client][target] > time || !IsClientInGame(target) || !IsPlayerAlive(target) || GetClientTeam(target) == team)
			continue;
		
		GetClientAbsOrigin(target, pos2);
		if((distance > 0.0 && GetVectorDistance(pos1, pos2) > distance) || !(reverse ? LooksAt(client, target, angle) : LooksAt(target, client, angle)))
			continue;
		
		GazedUntil[client][target] = time + cfg.GetFloat("cooldown", 6.0);
		SetTarget(client, target);
		DoSlots(client, cfg, "low", "high");
	}
}

void Rage_Spell(int client, const char[] ability, ConfigData cfg)
{
	int count = cfg.GetInt("count", 1);
	float interval = cfg.GetFloat("interval", 0.2);
	if(count > 1 && interval > 0.0)
	{
		DataPack pack;
		CreateDataTimer(interval, Timer_Spell, pack, TIMER_REPEAT|TIMER_FLAG_NO_MAPCHANGE);
		pack.WriteCell(GetClientUserId(client));
		pack.WriteCell(BossLife[client]);
		pack.WriteString(ability);
		pack.WriteCell(count - 1);
		count = 1;
	}
	
	for(int i; i < count; i++)
	{
		CastSpell(client, cfg);
	}
}

Action Timer_Spell(Handle timer, DataPack pack)
{
	pack.Reset();
	int client = GetClientOfUserId(pack.ReadCell());
	if(!client || pack.ReadCell() != BossLife[client] || !IsPlayerAlive(client))
		return Plugin_Stop;
	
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
	
	CastSpell(client, cfg);
	if(left < 2)
		return Plugin_Stop;
	
	pack.Position = pos;
	pack.WriteCell(left - 1);
	return Plugin_Continue;
}

void CastSpell(int client, ConfigData cfg)
{
	char list[256], classname[64];
	cfg.GetString("spell", list, sizeof(list), "fireball");
	
	char spells[10][64];
	int kinds = ExplodeString(list, ";", spells, sizeof(spells), sizeof(spells[]));
	int kind = kinds > 1 ? GetURandomInt() % kinds : 0;
	TrimString(spells[kind]);
	
	char spell[64];
	strcopy(spell, sizeof(spell), spells[kind]);
	GetSpellClassname(spell, classname, sizeof(classname));
	
	if(StrEqual(spell, "random", false))
		strcopy(classname, sizeof(classname), Spells[GetURandomInt() % sizeof(Spells)][1]);
	
	int entity = CreateEntityByName(classname);
	if(entity == -1)
	{
		LogError("[Boss] There is no spell called '%s'", spell);
		return;
	}
	
	float pos[3], ang[3], vel[3];
	float spread = cfg.GetFloat("spread");
	GetClientEyePosition(client, pos);
	GetClientEyeAngles(client, ang);
	ang[0] += GetRandomFloat(-spread, spread);
	ang[1] += GetRandomFloat(-spread, spread);
	
	GetAngleVectors(ang, vel, NULL_VECTOR, NULL_VECTOR);
	ScaleVector(vel, cfg.GetFloat("speed", 1100.0));
	
	int team = GetClientTeam(client);
	SetEntPropEnt(entity, Prop_Send, "m_hOwnerEntity", client);
	SetEntProp(entity, Prop_Send, "m_iTeamNum", team);
	SetEntProp(entity, Prop_Send, "m_nSkin", team - 2);
	if(HasEntProp(entity, Prop_Send, "m_bCritical"))
		SetEntProp(entity, Prop_Send, "m_bCritical", GetURandomFloat() < cfg.GetFloat("crit", 0.05));
	
	TeleportEntity(entity, pos, ang);
	DispatchSpawn(entity);
	TeleportEntity(entity, NULL_VECTOR, NULL_VECTOR, vel);
}

void GetSpellClassname(const char[] spell, char[] classname, int length)
{
	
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

Action PlayerTakeDamage(int victim, int &attacker, int &inflictor, float &damage, int &damagetype, int &weapon, float damageForce[3], float damagePosition[3], int damagecustom)
{
	if(FeignReady[victim] && damage > 0.0)
	{
		FeignReady[victim] = false;
		StartFeign(victim);
	}
	
	bool changed;
	if(Mark[victim] && MarkDamage[victim] != 1.0 && attacker > 0 && attacker <= MaxClients && IsClientInGame(MarkBy[victim]) && GetClientTeam(attacker) == GetClientTeam(MarkBy[victim]))
	{
		damage *= MarkDamage[victim];
		changed = true;
	}
	
	if(damage > 0.0 && attacker > 0 && attacker <= MaxClients && attacker != victim && HasRerolls[attacker])
		GainRerolls(attacker, damage);
	
	if(Stopped[victim] && StopBy && damage > 0.0)
	{
		char type[8] = "later";
		AbilityData cfg = GetStopConfig();
		if(cfg)
			cfg.GetString("damage", type, sizeof(type), "later");
		
		if(!StrEqual(type, "normal", false))
		{
			if(StrEqual(type, "later", false))
			{
				StoredDamage[victim] += damage;
				StoredBy[victim] = attacker > 0 && attacker <= MaxClients ? GetClientUserId(attacker) : 0;
				StoredType[victim] = damagetype & ~DMG_CRIT;
			}
			return Plugin_Handled;
		}
	}
	
	if(!FeignUntil[victim])
		return changed ? Plugin_Changed : Plugin_Continue;
	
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

void SetFriendlyFire(bool enable)
{
	// Without a line in chat
	int flags = CvarFriendlyFire.Flags;
	CvarFriendlyFire.Flags = flags & ~FCVAR_NOTIFY;
	CvarFriendlyFire.BoolValue = enable;
	CvarFriendlyFire.Flags = flags;
}

Action Timer_FriendlyFire(Handle timer)
{
	FriendlyTimer = null;
	SetFriendlyFire(false);
	return Plugin_Continue;
}

void EndFriendlyFire()
{
	if(FriendlyTimer)
	{
		delete FriendlyTimer;
		SetFriendlyFire(false);
	}
}

void OnRoundEnd(Event event, const char[] name, bool dontBroadcast)
{
	EndFriendlyFire();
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

Action PlayerEquipWeapon(int client, int weapon)
{
	BossData boss = FF2R_GetBossData(client);
	if(!boss)
		return Plugin_Continue;
	
	AbilityData cfg = boss.GetAbility("special_arms");
	if(!cfg.IsMyPlugin())
		return Plugin_Continue;
	
	char model[PLATFORM_MAX_PATH];
	if(!cfg.GetString("model", model, sizeof(model)) || !FileExists(model, true))
		return Plugin_Continue;
	
	int index = PrecacheModel(model);
	SetEntityModel(weapon, model);
	SetEntProp(weapon, Prop_Send, "m_nCustomViewmodelModelIndex", index);
	SetEntProp(weapon, Prop_Send, "m_iViewModelIndex", index);
	return Plugin_Continue;
}
