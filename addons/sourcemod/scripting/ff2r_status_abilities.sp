/*
	Parts for conditions, health, shields, rage and other values of a player.
	The other parts are in the other ff2r_..._abilities plugins. Together they build an ability, whichever plugin they are from.
	
	The "rage_target_..." abilities pick the boss's target, and other parts work on it.
	Abilities in the same slot activate in no particular order. Use different slots when the order matters.
	
	Parts that affect players have a setting for each group: "boss", "target", "enemies" and "allies".
	Groups that are left out are not affected. The boss is not one of the allies.
	"distance" is how close to the boss enemies and allies have to be. If left blank, there is no limit.
	
	"rage_condition"	// Gives conditions, see https://wiki.teamfortress.com/wiki/Cheats#addcond.
	// 22 sets players on fire and 25 makes them bleed, with the boss as attacker. A duration of 0 removes the condition
	{
		"slot"			"0"				// Ability slot
		"boss"			"33 ; 5.0"		// Conditions and durations for the boss
		"target"		"50 ; 2.0"		// Conditions and durations for the target
		"enemies"		"30 ; 8.0"		// Conditions and durations for enemies
		"allies"		"16 ; 8.0"		// Conditions and durations for allies
		"distance"		"800.0"			// Max distance of enemies and allies
		"chance"		"100.0"			// Chance of each condition for each player, in percent
		"remove"		"false"			// If the conditions are taken away instead. The durations make no difference then
		
		"plugin_name"	"ff2r_status_abilities"
	}
	
	"special_condition"	// Conditions the boss has all the time, or while a button keeps them on and uses up rage
	{
		"start"			"5 ; 3.0"	// Conditions and durations for when the boss spawns
		"always"		"57 ; 64"	// Conditions without durations. With "button", only while it is on
		"button"		"0"			// Button that turns it on (0=None, 11=M2, 13=Reload, 25=M3)
		"hold"			"true"		// If the button has to be held. If false, pressing again turns it off
		"minimum"		"20.0"		// Rage needed to turn it on
		"cost"			"0.0"		// Rage used up when turning it on
		"drain"			"2.5"		// Rage used up every second while on
		"cooldown"		"0.0"		// Time after turning it on before it can be turned on again
		"low"			""			// Lowest slot to activate when turned on. If left blank, "high" is used
		"high"			""			// Highest slot to activate when turned on. If left blank, "low" is used
		"end_low"		""			// Lowest slot to activate when turned off. If left blank, "end_high" is used
		"end_high"		""			// Highest slot to activate when turned off. If left blank, "end_low" is used
		
		"plugin_name"	"ff2r_status_abilities"
	}
	
	"special_immune"	// Conditions that never stay on the boss
	{
		"conditions"	"22 ; 25"	// 15=Stun, 22=Fire, 24=Jarate, 25=Bleeding, 27=Mad Milk
		"while"			""			// If filled, only while the boss has this condition, such as 4 for being cloaked
		"outline"		"true"		// If players can see the boss's outline. If false, it's always off
		
		"plugin_name"	"ff2r_status_abilities"
	}
	
	"rage_heal"	// Gives health
	{
		"slot"			"0"			// Ability slot
		"amount"		"0.1"		// Health to give, as a part of the maximum health (0.1=10%), or as points when above 1. Below 0 takes health away, but never the last point
		"overheal"		"1.0"		// Healing stops at this many times the maximum health
		"boss"			"true"		// If to heal the boss
		"target"		"false"		// If to heal the target
		"enemies"		"false"		// If to heal enemies
		"allies"		"false"		// If to heal allies
		"distance"		""			// Max distance of enemies and allies
		"repeat"		"0"			// How many more times to heal, to everyone who is in range by then. -1 only ends the healing and damage that still repeat
		"interval"		"1.0"		// Time between those
		
		"plugin_name"	"ff2r_status_abilities"
	}
	
	"rage_shield"	// The boss or allies take less damage, or none, until the time is up or the shield breaks
	{
		"slot"			"0"			// Ability slot
		"duration"		"10.0"		// Duration (0=Until it breaks or the round ends)
		"damage"		"0.0"		// How much of the damage still gets through (0.0=None, 0.25=A quarter)
		"types"			"bullet ; blast ; fire ; melee"	// Damage it works on. If left blank, everything
		"backstab"		"false"		// If it works on backstabs
		"angle"			"180.0"		// How far to each side it reaches (60=Only the front, 180=All around)
		"health"		"0.0"		// Damage it blocks before it breaks (0=Doesn't break)
		"heal"			"0.0"		// Part of the blocked damage that they get back as health
		"reflect"		"0.0"		// Part of the damage that attackers get themselves
		"chance"		"1.0"		// Chance for a hit to be blocked, from 0.0 to 1.0
		"boss"			"true"		// If the boss gets it
		"target"		"false"		// If the target gets it
		"allies"		"false"		// If allies get it
		"distance"		""			// Max distance of allies
		"low"			""			// Lowest slot to activate when it ends. If left blank, "high" is used
		"high"			""			// Highest slot to activate when it ends. If left blank, "low" is used
		
		"plugin_name"	"ff2r_status_abilities"
	}

	"sound_shield_block"
	{
		"weapons/fx/rics/arrow_impact_metal.wav"	""
	}

	"sound_shield_break"
	{
		"player/spy_shield_break.wav"	""
	}
	
	"rage_attributes"	// Gives players attributes for a while, see https://wiki.teamfortress.com/wiki/List_of_item_attributes. Most weapon attributes work on all their weapons
	{
		"slot"			"0"			// Ability slot
		"attributes"	"2 ; 1.5"	// Attributes and values
		"duration"		"10.0"		// How long they last
		"boss"			"true"		// If to change the boss
		"target"		"false"		// If to change the target
		"enemies"		"false"		// If to change enemies
		"allies"		"false"		// If to change allies
		"distance"		""			// Max distance of enemies and allies
		
		"plugin_name"	"ff2r_status_abilities"
	}
	
	"rage_charge"	// Gives the boss rage, or takes it away
	{
		"slot"			"4"			// Ability slot
		"amount"		"10.0"		// Rage to add. Below 0 to take away
		"block"			"0.0"		// How long the boss can't get more rage after it
		
		"plugin_name"	"ff2r_status_abilities"
	}
	
	"rage_lives"	// Gives the boss more lives
	{
		"slot"			"0"			// Ability slot
		"amount"		"1"			// How many
		"limit"			"true"		// If the boss can't have more than at the start
		"maximum"		"0"			// Another limit, which can be more than at the start. 0 for "limit"
		"delay"			"0.0"		// Time before they come
		"increase"		"0.0"		// How much longer that takes after every use
		"text"			""			// Shown to the boss when they come
		
		"plugin_name"	"ff2r_status_abilities"
	}

	"sound_lives"
	{
		"items/medshot4.wav"	""
	}
	
	"special_rage_regen"	// Rage comes back by itself when the boss hasn't used any for a while
	{
		"delay"			"3.0"		// Time after using rage before it starts
		"amount"		"20.0"		// Rage every second
		"ground"		"false"		// If it only works while the boss stands on the ground
		"health"		"0.0"		// Part of the health below which the boss gets it faster, such as 0.5 for half
		"faster"		"2.0"		// How much shorter the delay is by then
		
		"low"			""			// Lowest slot to activate when the boss gets below that health. If left blank, "high" is used
		"high"			""			// Highest slot to activate when the boss gets below that health. If left blank, "low" is used
		
		"plugin_name"	"ff2r_status_abilities"
	}

	"sound_rage_regen"	// When it starts
	{
		"items/suitchargeok1.wav"	""
	}
	
	"special_rage_gain"	// The boss slowly gets rage, more when fewer enemies are left
	{
		"amount"		"2.0"		// Rage every second with one enemy left
		"players"		"5"			// It starts when this many enemies are left, with a small part of the amount
		
		"plugin_name"	"ff2r_status_abilities"
	}
	
	"special_class_damage"	// Changes how much the weapons of a class hurt the boss
	{
		"scout"			""			// Damage times this: primary ; secondary ; melee ; sentry. Left out ones stay 1.0
		"soldier"		""			// And so on for every class. Backstabs stay the same
		"pyro"			""
		"demoman"		""
		"heavy"			""
		"engineer"		"1.0 ; 1.0 ; 1.0 ; 0.5"
		"medic"			""
		"sniper"		""
		"spy"			""
		
		"plugin_name"	"ff2r_status_abilities"
	}
	
	"special_water_weakness"	// Water hurts the boss
	{
		"damage"		"50.0"		// Damage each time
		"interval"		"0.5"		// Time between damage
		"overlay"		""			// Picture on the boss's screen while in water, such as "effects/tvscreen_noise002a"
		"sound interval"	"15.0"	// Time between sounds
		
		"plugin_name"	"ff2r_status_abilities"
	}

	"sound_water_weakness"
	{
		"items/powerup_pickup_reduced_damage.wav"	""
	}
	
	"rage_feign"	// The next hit looks like it kills the boss, who turns invisible instead
	{
		"slot"			"0"			// Ability slot
		"duration"		"5.0"		// How long the boss is invisible
		"damage"		"0.1"		// Damage taken by that hit and while invisible, multiplied
		"delay"			"1.5"		// Time after it before the boss can attack
		
		"plugin_name"	"ff2r_status_abilities"
	}
	
	"rage_meters"	// Sets the meters of players to a random amount, such as cloak and ÜberCharge
	{
		"slot"			"0"			// Ability slot
		"uber"			"0.0 ; 100.0"	// Least and most ÜberCharge of a Medic, in percent. If left blank, it stays as it is. Same for the others
		"cloak"			"0.0 ; 100.0"	// Cloak of a Spy
		"charge"		"0.0 ; 100.0"	// Shield charge of a Demoman
		"hype"			"0.0 ; 100.0"	// Boost and hype of a Scout
		"rage"			"0.0 ; 100.0"	// Banner of a Soldier and Mmmph of a Pyro
		"boss"			"false"		// If to affect the boss
		"target"		"false"		// If to affect the target
		"enemies"		"true"		// If to affect enemies
		"allies"		"false"		// If to affect allies
		"distance"		""			// Max distance of enemies and allies
		
		"plugin_name"	"ff2r_status_abilities"
	}
	
	"rage_steal_conditions"	// The boss takes conditions from the target, such as Mannpower powerups
	{
		"slot"			"0"			// Ability slot
		"conditions"	"90 ; 91 ; 92 ; 93 ; 94 ; 95 ; 96 ; 97 ; 103 ; 109 ; 110 ; 111"	// Conditions to take. The boss gets those that the target has
		"extra"			"65"		// Conditions that go along, but aren't worth anything on their own
		"duration"		"20.0"		// How long the boss has them
		
		"plugin_name"	"ff2r_status_abilities"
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

StringMap AttributeUses;
StringMap AttributeBefore;

int BossLife[MAXTF2PLAYERS];	// Changes whenever a boss is removed, so old timers can tell

bool HasConditions[MAXTF2PLAYERS];
bool ConditionsOn[MAXTF2PLAYERS];
float ConditionsAt[MAXTF2PLAYERS];	// When they were last checked
float ConditionsReadyAt[MAXTF2PLAYERS];
bool ConditionsHeld[MAXTF2PLAYERS];	// If the button was down at the last check

int ImmuneCount[MAXTF2PLAYERS];
int ImmuneWhile[MAXTF2PLAYERS];	// Condition the boss needs for it, -1 for always
TFCond Immune[MAXTF2PLAYERS][16];
bool HidesOutline[MAXTF2PLAYERS];

int LivesDelays[MAXTF2PLAYERS];	// How often "rage_lives" was used

float RageBlockedUntil[MAXTF2PLAYERS];	// Until then, the boss can't have more rage than this
float RageBlockedAt[MAXTF2PLAYERS];

int ShieldBy[MAXTF2PLAYERS];	// Boss who gave the shield
float ShieldUntil[MAXTF2PLAYERS];	// 0.0 when this boss has no shield
float ShieldHealth[MAXTF2PLAYERS];
float ShieldSoundAt[MAXTF2PLAYERS];
char ShieldAbility[MAXTF2PLAYERS][64];
bool Reflecting;	// While a shield gives damage back

bool HasRageRegen[MAXTF2PLAYERS];
float RegenLast[MAXTF2PLAYERS];	// Rage one moment ago, to notice when it is used
float RegenAt[MAXTF2PLAYERS];
bool RegenBusy[MAXTF2PLAYERS];
bool RegenFast[MAXTF2PLAYERS];

bool HasWaterWeakness[MAXTF2PLAYERS];
bool InWater[MAXTF2PLAYERS];
float WaterHurtAt[MAXTF2PLAYERS];
float WaterSoundAt[MAXTF2PLAYERS];

// In the order of TFClassType
static const char ClassNames[][] = { "", "scout", "sniper", "soldier", "demoman", "medic", "heavy", "pyro", "spy", "engineer" };

bool HasRageGain[MAXTF2PLAYERS];
float RageGainAt[MAXTF2PLAYERS];

bool HasClassDamage[MAXTF2PLAYERS];

bool FeignReady[MAXTF2PLAYERS];
char FeignAbility[MAXTF2PLAYERS][64];
float FeignUntil[MAXTF2PLAYERS];	// 0.0 when the boss isn't playing dead
float FeignDamage[MAXTF2PLAYERS];

public Plugin myinfo =
{
	name		=	"Freak Fortress 2: Rewrite - Status Abilities",
	author		=	"Autismobox",
	description	=	"Parts for conditions, health, shields, rage and other values of a player",
	version		=	PLUGIN_VERSION,
	url			=	"https://github.com/Autismobox-TF2/Freak-Fortress-2-Rewrite"
};

public void OnPluginStart()
{
	GameData gamedata = new GameData("ff2");
	
	StartPrepSDKCall(SDKCall_Player);
	PrepSDKCall_SetFromConf(gamedata, SDKConf_Virtual, "CTFPlayer::GiveNamedItem");
	PrepSDKCall_AddParameter(SDKType_String, SDKPass_Pointer);
	PrepSDKCall_AddParameter(SDKType_PlainOldData, SDKPass_ByValue);
	#if SOURCEMOD_V_MINOR >= 13
	PrepSDKCall_AddParameter(SDKType_Address, SDKPass_Plain);
	#else
	PrepSDKCall_AddParameter(SDKType_PlainOldData, SDKPass_Plain);
	PrepSDKCall_SetReturnInfo(SDKType_CBaseEntity, SDKPass_Pointer);
	LogError("[Gamedata] Could not find CTFPlayer::GiveNamedItem");
	PrepSDKCall_SetFromConf(gamedata, SDKConf_Signature, "CTFPlayer::TeamFortress_SetSpeed");
	LogError("[Gamedata] Could not find CTFPlayer::TeamFortress_SetSpeed");
	
	delete gamedata;
	AttributeUses = new StringMap();
	AttributeBefore = new StringMap();

	HookEvent("player_death", OnPlayerDeath);
	HookEvent("player_death", OnKillIcon, EventHookMode_Pre);
	HookEvent("object_destroyed", OnKillIcon, EventHookMode_Pre);

	TF2Tools_PluginStart();

	for(int client = 1; client <= MaxClients; client++)
	{
		if(IsClientInGame(client))
			OnClientPutInServer(client);
	}

	Subplugin_PluginStart();
}

public void OnPluginEnd()
{
	for(int client = 1; client <= MaxClients; client++)
	{
		if(IsClientInGame(client))
			StopConditions(client);
	}
}

public void OnMapEnd()
{
	for(int client = 1; client <= MaxClients; client++)
	{
		ConditionsOn[client] = false;
		ShieldUntil[client] = 0.0;
	}
}

public void OnClientPutInServer(int client)
{

}

public void OnClientDisconnect(int client)
{
	ConditionsOn[client] = false;
	ShieldUntil[client] = 0.0;
}

public void FF2R_OnBossCreated(int client, BossData cfg, bool setup)
{
	StopConditions(client);
	HasConditions[client] = cfg.GetAbility("special_condition").IsMyPlugin();
	ConditionsReadyAt[client] = 0.0;
	
	if(setup)
		LivesDelays[client] = 0;

	FindImmune(client, cfg.GetAbility("special_immune"));
	
	HasRageRegen[client] = cfg.GetAbility("special_rage_regen").IsMyPlugin();
	if(setup)
		RegenFast[client] = false;

	HasWaterWeakness[client] = cfg.GetAbility("special_water_weakness").IsMyPlugin();
	WaterHurtAt[client] = 0.0;
	WaterSoundAt[client] = 0.0;

	HasRageGain[client] = cfg.GetAbility("special_rage_gain").IsMyPlugin();
	RageGainAt[client] = 0.0;
	
	HasClassDamage[client] = cfg.GetAbility("special_class_damage").IsMyPlugin();
}

public void FF2R_OnBossEquipped(int client, bool weapons)
{
	if(weapons && HasConditions[client])
	{
		char buffer[256];
		if(FF2R_GetBossData(client).GetAbility("special_condition").GetString("start", buffer, sizeof(buffer)))
			AddConditions(client, buffer, client);
	}
}

public void FF2R_OnBossRemoved(int client)
{
	StopConditions(client);
	EndShield(client);
	HasConditions[client] = false;
	
	BossLife[client]++;
	HasRageRegen[client] = false;
	ImmuneCount[client] = 0;
	HidesOutline[client] = false;

	if(InWater[client])
	{
		InWater[client] = false;
		SetOverlay(client, "");
	}
	HasWaterWeakness[client] = false;

	HasRageGain[client] = false;
	HasClassDamage[client] = false;

	if(FeignUntil[client])
		EndFeign(client);

	ForgetBoss(client);
}

public void OnPlayerRunCmdPost(int client, int buttons)
{
	if(HasConditions[client])
		HoldConditions(client, buttons);
	
	for(int i; i < ImmuneCount[client]; i++)
	{
		if(TF2_IsPlayerInCondition(client, Immune[client][i]) && (ImmuneWhile[client] < 0 || TF2_IsPlayerInCondition(client, view_as<TFCond>(ImmuneWhile[client]))))
			TF2Tools_RemoveCondition(client, Immune[client][i]);
	}
	
	if(HidesOutline[client] && GetEntProp(client, Prop_Send, "m_bGlowEnabled"))
		SetEntProp(client, Prop_Send, "m_bGlowEnabled", false);

	if(ShieldUntil[client] && GetGameTime() > ShieldUntil[client])
		FinishShield(client);
	
	if(RageBlockedUntil[client])
	{
		BossData boss = FF2R_GetBossData(client);
		if(!boss || GetGameTime() > RageBlockedUntil[client])
			RageBlockedUntil[client] = 0.0;
		else if(boss.GetFloat("charge0") > RageBlockedAt[client])
			boss.SetFloat("charge0", RageBlockedAt[client]);
		else
			RageBlockedAt[client] = boss.GetFloat("charge0");	// Spells can still use it
	}

	if(HasRageRegen[client])
		RageRegen(client);

	if(HasWaterWeakness[client])
		CheckWaterWeakness(client);

	if(HasRageGain[client])
		GainRage(client);

	if(FeignUntil[client] && (GetGameTime() >= FeignUntil[client] || !IsPlayerAlive(client)))
		EndFeign(client);
}

void OnPlayerDeath(Event event, const char[] name, bool dontBroadcast)
{
	int client = GetClientOfUserId(event.GetInt("userid"));
	if(client && !(event.GetInt("death_flags") & TF_DEATHFLAG_DEADRINGER))
	{
		EndShield(client);
	}
}

// Reads "condition ; duration ; condition ; duration"
void AddConditions(int client, const char[] list, int inflictor, float chance = 1.0, bool remove = false)
{
	char buffers[32][16];
	int count = ExplodeString(list, ";", buffers, sizeof(buffers), sizeof(buffers[]));
	for(int i; i + 1 < count; i += 2)
	{
		TFCond condition = view_as<TFCond>(StringToInt(buffers[i]));
		float duration = StringToFloat(buffers[i + 1]);
		if(chance < 1.0 && GetURandomFloat() >= chance)
			continue;
		
		if(remove)
		{
			TF2Tools_RemoveCondition(client, condition);
			continue;
		}
		
		// These two only show an effect without the damage when given as a condition
		if(condition == TFCond_OnFire)
		{
			TF2_IgnitePlayer(client, inflictor, duration);
		}
		else if(condition == TFCond_Bleeding)
		{
			TF2Tools_MakeBleed(client, inflictor, duration);
		}
		else
		{
			if(duration == 0.0)
				TF2Tools_RemoveCondition(client, condition);
			else
				TF2Tools_AddCondition(client, condition, duration, inflictor);
		}
	}
}

// Keeps the conditions of special_condition on the boss, and takes the rage they cost
void HoldConditions(int client, int buttons)
{
	BossData boss = FF2R_GetBossData(client);
	AbilityData cfg;
	if(boss)
		cfg = boss.GetAbility("special_condition");
	
	if(!cfg || !IsPlayerAlive(client))
	{
		StopConditions(client);
		return;
	}
	
	int button = cfg.GetInt("button");
	bool down = button > 0 && (buttons & (1 << button));
	bool pressed = down && !ConditionsHeld[client];
	ConditionsHeld[client] = down;
	
	float time = GetGameTime();
	bool on = ConditionsOn[client];
	bool wanted = button <= 0 || (cfg.GetBool("hold", true) ? down : on != pressed);
	
	// Only the button is checked every frame
	float passed = time - ConditionsAt[client];
	if(on == wanted && passed >= 0.0 && passed < 0.1)
		return;
	
	ConditionsAt[client] = time;
	
	if(button > 0)
	{
		if(on && wanted)
		{
			// Not too much after a freeze
			float rage = boss.GetFloat("charge0") - cfg.GetFloat("drain") * (passed < 0.0 || passed > 0.5 ? 0.1 : passed);
			boss.SetFloat("charge0", rage > 0.0 ? rage : 0.0);
			wanted = rage > 0.0 || cfg.GetFloat("drain") <= 0.0;
		}
		else if(wanted)
		{
			float rage = boss.GetFloat("charge0");
			float cost = cfg.GetFloat("cost");
			wanted = rage >= cfg.GetFloat("minimum") && rage >= cost && time >= ConditionsReadyAt[client];
			if(wanted)
				boss.SetFloat("charge0", rage - cost);
		}
		
		if(!wanted)
		{
			StopConditions(client);
			return;
		}
	}
	
	SetConditions(client, cfg, true);
	if(!on)
	{
		ConditionsOn[client] = true;
		ConditionsReadyAt[client] = time + cfg.GetFloat("cooldown");
		DoSlots(client, cfg, "low", "high");
	}
}

void StopConditions(int client)
{
	if(!ConditionsOn[client])
		return;
	
	ConditionsOn[client] = false;
	
	BossData boss = FF2R_GetBossData(client);
	if(boss)
	{
		AbilityData cfg = boss.GetAbility("special_condition");
		if(cfg)
		{
			SetConditions(client, cfg, false);
			if(IsPlayerAlive(client))
				DoSlots(client, cfg, "end_low", "end_high");
		}
	}
}

void SetConditions(int client, ConfigData cfg, bool on, const char[] key = "always")
{
	char list[256], buffers[32][8];
	cfg.GetString(key, list, sizeof(list));
	int count = ExplodeString(list, ";", buffers, sizeof(buffers), sizeof(buffers[]));
	for(int i; i < count; i++)
	{
		TFCond condition = view_as<TFCond>(StringToInt(buffers[i]));
		if(condition <= view_as<TFCond>(0) || TF2_IsPlayerInCondition(client, condition) == on)
			continue;
		
		if(on)
		{
			TF2Tools_AddCondition(client, condition, TFCondDuration_Infinite, client);
		}
		else
		{
			TF2Tools_RemoveCondition(client, condition);
		}
	}
}

void EndShield(int client)
{
	if(ShieldUntil[client])
	{
		ShieldUntil[client] = 0.0;
		SDKUnhook(client, SDKHook_OnTakeDamageAlive, ShieldTakeDamage);
	}
}

// Ends it and activates the slots for that
void FinishShield(int client)
{
	EndShield(client);
	
	BossData boss = FF2R_GetBossData(client);
	if(!boss || ShieldBy[client] != client)
		return;
	
	AbilityData cfg = boss.GetAbility(ShieldAbility[client]);
	if(cfg)
		DoSlots(client, cfg, "low", "high");
}

Action ShieldTakeDamage(int victim, int &attacker, int &inflictor, float &damage, int &damagetype, int &weapon, float damageForce[3], float damagePosition[3], int damagecustom)
{
	if(damage <= 0.0 || attacker < 1 || attacker > MaxClients || attacker == victim)
		return Plugin_Continue;
	
	BossData boss = FF2R_GetBossData(ShieldBy[victim]);
	AbilityData cfg;
	if(boss)
		cfg = boss.GetAbility(ShieldAbility[victim]);
	
	if(!cfg || !IsShieldedFrom(cfg, damagetype, damagecustom))
		return Plugin_Continue;
	
	float angle = cfg.GetFloat("angle", 180.0);
	if(angle < 180.0 && !IsInFront(victim, attacker, inflictor, angle))
		return Plugin_Continue;
	
	float chance = cfg.GetFloat("chance", 1.0);
	if(chance < 1.0 && GetURandomFloat() >= chance)
		return Plugin_Continue;
	
	float reflect = cfg.GetFloat("reflect");
	if(reflect > 0.0 && !Reflecting && IsPlayerAlive(attacker))
	{
		// Two players with this don't keep throwing it back
		Reflecting = true;
		SDKHooks_TakeDamage(attacker, victim, victim, damage * reflect, damagetype | DMG_PREVENT_PHYSICS_FORCE);
		Reflecting = false;
	}
	
	float through = cfg.GetFloat("damage");
	float heal = cfg.GetFloat("heal");
	if(heal > 0.0)
	{
		int health = GetClientHealth(victim) + RoundToCeil(damage * (1.0 - through) * heal);
		BossData own = FF2R_GetBossData(victim);
		int maximum = own ? own.MaxHealth * own.Lives : GetEntProp(victim, Prop_Data, "m_iMaxHealth");
		SetEntityHealth(victim, health > maximum ? maximum : health);
	}
	
	if(ShieldHealth[victim] > 0.0)
	{
		ShieldHealth[victim] -= damage * (1.0 - through);
		if(ShieldHealth[victim] <= 0.0)
		{
			FF2R_EmitBossSoundToAll("sound_shield_break", victim, _, victim, _, SNDLEVEL_TRAFFIC);
			ShieldSoundAt[victim] = GetGameTime() + 0.1;
			FinishShield(victim);
		}
	}
	
	if(ShieldSoundAt[victim] < GetGameTime())
	{
		ShieldSoundAt[victim] = GetGameTime() + 0.1;
		FF2R_EmitBossSoundToAll("sound_shield_block", victim, _, victim, _, SNDLEVEL_TRAFFIC);
	}
	
	damage *= through;
	return through > 0.0 ? Plugin_Changed : Plugin_Handled;
}

bool IsShieldedFrom(ConfigData cfg, int damagetype, int damagecustom)
{
	if(damagecustom == TF_CUSTOM_BACKSTAB)
		return cfg.GetBool("backstab", false);
	
	char types[64];
	if(!cfg.GetString("types", types, sizeof(types)))
		return true;
	
	return ((damagetype & (DMG_BULLET|DMG_BUCKSHOT)) && StrContains(types, "bullet", false) != -1)
		|| ((damagetype & DMG_BLAST) && StrContains(types, "blast", false) != -1)
		|| ((damagetype & (DMG_BURN|DMG_IGNITE)) && StrContains(types, "fire", false) != -1)
		|| ((damagetype & DMG_CLUB) && StrContains(types, "melee", false) != -1);
}

// Compares where the boss looks with where the attacker, or their sentry, stands
bool IsInFront(int client, int attacker, int inflictor, float angle)
{
	float pos[3], other[3], ang[3];
	GetClientAbsOrigin(client, pos);
	if(inflictor > MaxClients && HasEntProp(inflictor, Prop_Send, "m_hBuilder"))
	{
		GetEntPropVector(inflictor, Prop_Send, "m_vecOrigin", other);
	}
	else
	{
		GetClientAbsOrigin(attacker, other);
	}
	
	GetClientEyeAngles(client, ang);
	SubtractVectors(other, pos, other);
	GetVectorAngles(other, other);
	
	float difference = FloatAbs(other[1] - ang[1]);
	while(difference > 360.0)
	{
		difference -= 360.0;
	}
	if(difference > 180.0)
		difference = 360.0 - difference;
	
	return difference <= angle;
}

void FindImmune(int client, AbilityData cfg)
{
	ImmuneCount[client] = 0;
	HidesOutline[client] = false;
	if(!cfg.IsMyPlugin())
		return;
	
	HidesOutline[client] = !cfg.GetBool("outline", true);
	ImmuneWhile[client] = cfg.GetInt("while", -1);
	
	char list[128], buffers[sizeof(Immune[])][8];
	cfg.GetString("conditions", list, sizeof(list));
	int count = ExplodeString(list, ";", buffers, sizeof(buffers), sizeof(buffers[]));
	for(int i; i < count; i++)
	{
		int condition = StringToInt(buffers[i]);
		if(condition > 0)
			Immune[client][ImmuneCount[client]++] = view_as<TFCond>(condition);
	}
}

Action OnKillIcon(Event event, const char[] name, bool dontBroadcast)
{
	int attacker = GetClientOfUserId(event.GetInt("attacker"));
	BossData boss;
	if(attacker)
		boss = FF2R_GetBossData(attacker);

	return Plugin_Continue;
}

void RageRegen(int client)
{
	BossData boss = FF2R_GetBossData(client);
	AbilityData cfg;
	if(boss)
		cfg = boss.GetAbility("special_rage_regen");
	
	if(!cfg || !IsPlayerAlive(client))
		return;
	
	float time = GetGameTime();
	float health = cfg.GetFloat("health");
	if(!RegenFast[client] && health > 0.0 && GetClientHealth(client) < boss.MaxHealth * health)
	{
		RegenFast[client] = true;
		DoSlots(client, cfg, "low", "high");
	}
	
	float rage = boss.GetFloat("charge0");
	if(rage < RegenLast[client] - 0.01)
	{
		float faster = cfg.GetFloat("faster", 2.0);
		RegenAt[client] = time + cfg.GetFloat("delay", 3.0) / (RegenFast[client] && faster > 0.0 ? faster : 1.0);
		RegenBusy[client] = false;
	}
	
	float limit = boss.GetFloat("ragemax", 100.0);
	if(rage < limit && time >= RegenAt[client] && (!cfg.GetBool("ground", false) || (GetEntityFlags(client) & FL_ONGROUND)))
	{
		if(!RegenBusy[client])
		{
			RegenBusy[client] = true;
			FF2R_EmitBossSoundToAll("sound_rage_regen", client, _, client, _, SNDLEVEL_NORMAL);
		}
		
		rage += cfg.GetFloat("amount", 20.0) * GetTickInterval();
		if(rage > limit)
			rage = limit;
		
		boss.SetFloat("charge0", rage);
	}
	
	RegenLast[client] = rage;
}

// A living player who is not on this team
int RandomPlayer(int notTeam)
{
	int count;
	int[] players = new int[MaxClients];
	for(int target = 1; target <= MaxClients; target++)
	{
		if(IsClientInGame(target) && IsPlayerAlive(target) && GetClientTeam(target) != notTeam)
			players[count++] = target;
	}
	return count ? players[GetRandomInt(0, count - 1)] : 0;
}

void CheckWaterWeakness(int client)
{
	BossData boss = FF2R_GetBossData(client);
	AbilityData cfg;
	if(boss)
		cfg = boss.GetAbility("special_water_weakness");
	
	if(!cfg)
		return;
	
	char overlay[PLATFORM_MAX_PATH];
	bool wet = IsPlayerAlive(client) && GetEntProp(client, Prop_Send, "m_nWaterLevel") > 0;
	if(wet != InWater[client])
	{
		InWater[client] = wet;
		if(cfg.GetString("overlay", overlay, sizeof(overlay)))
			SetOverlay(client, wet ? overlay : "");
	}
	
	if(!wet)
		return;
	
	float time = GetGameTime();
	if(time >= WaterSoundAt[client])
	{
		WaterSoundAt[client] = time + cfg.GetFloat("sound interval", 15.0);
		FF2R_EmitBossSoundToAll("sound_water_weakness", client, _, client, _, SNDLEVEL_TRAFFIC);
	}
	
	if(time >= WaterHurtAt[client])
	{
		WaterHurtAt[client] = time + cfg.GetFloat("interval", 0.5);
		int attacker = RandomPlayer(GetClientTeam(client));	// Someone has to get the kill
		if(attacker)
			SDKHooks_TakeDamage(client, attacker, attacker, cfg.GetFloat("damage", 50.0), DMG_GENERIC|DMG_PREVENT_PHYSICS_FORCE);
	}
}

void SetOverlay(int client, const char[] overlay)
{
	SetVariantString(overlay);
	AcceptEntityInput(client, "SetScriptOverlayMaterial", client, client);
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
	bool player = attacker > 0 && attacker <= MaxClients;
	if(!player)
		return Plugin_Continue;
	
	if(attacker == victim || GetClientTeam(attacker) == GetClientTeam(victim))
		return Plugin_Continue;

	if(HasClassDamage[victim] && damagecustom != TF_CUSTOM_BACKSTAB)
	{
		float multiply = GetClassDamage(victim, attacker, inflictor, weapon);
		if(multiply != 1.0)
		{
			damage *= multiply;
			return Plugin_Changed;
		}
	}
	return Plugin_Continue;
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

float GetClassDamage(int client, int attacker, int inflictor, int weapon)
{
	AbilityData cfg = GetSettings(client, "special_class_damage");
	char buffer[64], buffers[4][12];
	if(!cfg || !cfg.GetString(ClassNames[TF2_GetPlayerClass(attacker)], buffer, sizeof(buffer)))
		return 1.0;
	
	int place = -1;
	if(inflictor > MaxClients)
	{
		char classname[32];
		GetEntityClassname(inflictor, classname, sizeof(classname));
		if(StrEqual(classname, "obj_sentrygun") || StrEqual(classname, "tf_projectile_sentryrocket"))
			place = 3;
	}
	
	for(int i; i < 3 && place == -1; i++)
	{
		if(weapon != -1 && weapon == GetPlayerWeaponSlot(attacker, i))
			place = i;
	}
	
	int count = ExplodeString(buffer, ";", buffers, sizeof(buffers), sizeof(buffers[]));
	return (place == -1 || place >= count) ? 1.0 : StringToFloat(buffers[place]);
}

void ForgetBoss(int client)
{
	BossLife[client]++;
	FeignReady[client] = false;
	FeignUntil[client] = 0.0;
}

Action FeignTakeDamage(int victim, int &attacker, int &inflictor, float &damage, int &damagetype, int &weapon, float damageForce[3], float damagePosition[3], int damagecustom)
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
