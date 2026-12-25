/*
	Parts that change what players hold and can do with it.
	The other parts are in the other ff2r_..._abilities plugins. Together they build an ability, whichever plugin they are from.
	
	The "rage_target_..." abilities pick the boss's target, and other parts work on it.
	Abilities in the same slot activate in no particular order. Use different slots when the order matters.
	
	Parts that affect players have a setting for each group: "boss", "target", "enemies" and "allies".
	Groups that are left out are not affected. The boss is not one of the allies.
	"distance" is how close to the boss enemies and allies have to be. If left blank, there is no limit.
	
	"rage_target_copy_weapons"	// Replaces the boss's weapons with copies of the target's
	{
		"slot"			"0"		// Ability slot
		"melee"			"false"	// If to also copy the melee weapon
		"tools"			"false"	// If to also copy an Engineer's PDAs and toolbox
		"class"			"true"	// If the boss also changes to the target's class. The model stays the same
		"delay"			"1.0"	// Time before the boss can attack again
		
		"plugin_name"	"ff2r_weapon_abilities"
	}
	
	"rage_disarm"	// Takes weapons away
	{
		"slot"			"0"			// Ability slot
		"slots"			"0 ; 1"		// Weapon slots to empty. 0 is primary, 1 is secondary, 2 is melee
		"random"		"0"			// How many of those slots, picked at random. 0 for all
		"duration"		"0.0"		// Time before they get them back, 0 for never
		"target"		"false"		// If to affect the target
		"enemies"		"true"		// If to affect enemies
		"distance"		"500.0"		// Max distance of enemies
		
		"plugin_name"	"ff2r_weapon_abilities"
	}
	
	"rage_block_weapon"	// Players can't use one of their weapons for a while
	{
		"slot"			"0"			// Ability slot
		"weapon"		"0"			// Weapon slot they can't use (0=Primary, 1=Secondary, 2=Melee)
		"duration"		"10.0"		// Duration
		"boss"			"false"		// If to block it for the boss
		"target"		"true"		// If to block it for the target
		"enemies"		"false"		// If to block it for enemies
		"allies"		"false"		// If to block it for allies
		"distance"		""			// Max distance of enemies and allies
		
		"plugin_name"	"ff2r_weapon_abilities"
	}
	
	"rage_ammo"	// Sets how much ammo or metal players carry
	{
		"slot"			"0"			// Ability slot
		"primary"		""			// Ammo for the primary weapon. If left blank, it stays the same
		"secondary"		""			// Ammo for the secondary weapon. If left blank, it stays the same
		"metal"			"200"		// Metal for building. If left blank, it stays the same
		"add"			"false"		// If to add these amounts to what players have, instead of setting them
		"boss"			"true"		// If to change the boss
		"target"		"false"		// If to change the target
		"enemies"		"false"		// If to change enemies
		"allies"		"false"		// If to change allies
		"distance"		""			// Max distance of enemies and allies
		
		"plugin_name"	"ff2r_weapon_abilities"
	}
	
	"rage_class"	// Changes the class of players. Health stays the same
	{
		"slot"			"0"			// Ability slot
		"class"			"heavy"		// Class name
		"duration"		"0.0"		// Time until they get their class back, and their weapons if they aren't bosses (0=Never)
		"boss"			"true"		// If to change the boss
		"target"		"false"		// If to change the target
		"enemies"		"false"		// If to change enemies
		"allies"		"false"		// If to change allies
		"distance"		""			// Max distance of enemies and allies
		
		"plugin_name"	"ff2r_weapon_abilities"
	}
	
	"rage_restore_loadout"	// Gives the boss the class, model and weapons from its config again. Health and lives stay the same
	{
		"slot"			"0"		// Ability slot
		
		"plugin_name"	"ff2r_weapon_abilities"
	}
	
	"special_arms"	// Other arms in the boss's own view
	{
		"model"			"models/weapons/c_models/c_scout_arms.mdl"	// Model of the arms
		
		"plugin_name"	"ff2r_weapon_abilities"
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

Handle SDKGiveNamedItem;
Handle SDKSetSpeed;

int BossLife[MAXTF2PLAYERS];	// Changes whenever a boss is removed, so old timers can tell

TFClassType ClassOld[MAXTF2PLAYERS];	// Class to go back to, unknown when it didn't change
int ClassBy[MAXTF2PLAYERS];
Handle ClassTimer[MAXTF2PLAYERS];

int BlockedSlot[MAXTF2PLAYERS];
float BlockedUntil[MAXTF2PLAYERS];

Handle DisarmTimer[MAXTF2PLAYERS];

public Plugin myinfo =
{
	name		=	"Freak Fortress 2: Rewrite - Weapon Abilities",
	author		=	"Autismobox",
	description	=	"Parts that change what players hold and can do with it",
	version		=	PLUGIN_VERSION,
	url			=	"https://github.com/Autismobox-TF2/Freak-Fortress-2-Rewrite"
};

public void OnPluginStart()
{
	SDKGiveNamedItem = PrepGiveNamedItem();
	SDKSetSpeed = PrepSetSpeed();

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
	for(int client = 1; client <= MaxClients; client++)
	{
		ForgetChanges(client);
		delete DisarmTimer[client];
	}
}

public void OnClientPutInServer(int client)
{
	SDKHook(client, SDKHook_WeaponCanSwitchTo, PlayerSwitchWeapon);
	BlockedUntil[client] = 0.0;

	SDKHook(client, SDKHook_WeaponEquip, PlayerEquipWeapon);
}

public void OnClientDisconnect(int client)
{
	ForgetChanges(client);
	delete DisarmTimer[client];
}

public void FF2R_OnBossCreated(int client, BossData cfg, bool setup)
{

}

public void FF2R_OnBossRemoved(int client)
{
	BossLife[client]++;

	for(int target = 1; target <= MaxClients; target++)
	{
		if(!IsClientInGame(target))
			continue;

		if(target != client && ClassBy[target] == client)
			UndoClass(target);
	}
}

Handle PrepGiveNamedItem()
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
	#endif
	PrepSDKCall_AddParameter(SDKType_PlainOldData, SDKPass_ByValue);
	PrepSDKCall_SetReturnInfo(SDKType_CBaseEntity, SDKPass_Pointer);
	Handle call = EndPrepSDKCall();
	if(!call)
		LogError("[Gamedata] Could not find CTFPlayer::GiveNamedItem");
	
	delete gamedata;
	return call;
}

Handle PrepSetSpeed()
{
	GameData gamedata = new GameData("ff2");
	StartPrepSDKCall(SDKCall_Player);
	PrepSDKCall_SetFromConf(gamedata, SDKConf_Signature, "CTFPlayer::TeamFortress_SetSpeed");
	Handle call = EndPrepSDKCall();
	if(!call)
		LogError("[Gamedata] Could not find CTFPlayer::TeamFortress_SetSpeed");
	
	delete gamedata;
	return call;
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

void OnPlayerDeath(Event event, const char[] name, bool dontBroadcast)
{
	int client = GetClientOfUserId(event.GetInt("userid"));
	if(client && !(event.GetInt("death_flags") & TF_DEATHFLAG_DEADRINGER))
	{
		UndoChanges(client);
		delete DisarmTimer[client];
	}
}

void UndoClass(int client)
{
	delete ClassTimer[client];
	if(ClassOld[client] == TFClass_Unknown)
		return;
	
	TF2_SetPlayerClass(client, ClassOld[client], _, false);
	ClassOld[client] = TFClass_Unknown;
	if(FF2R_GetBossData(client))
	{
		FF2R_UpdateBossAttributes(client);
	}
	else if(IsPlayerAlive(client))
	{
		int health = GetClientHealth(client);
		TF2Tools_RegeneratePlayer(client);
		
		int maximum = GetEntProp(client, Prop_Data, "m_iMaxHealth");
		SetEntityHealth(client, health > maximum ? maximum : health);
	}
}

Action PlayerSwitchWeapon(int client, int weapon)
{
	if(!BlockedUntil[client] || weapon == -1)
		return Plugin_Continue;
	
	if(BlockedUntil[client] < GetGameTime())
	{
		BlockedUntil[client] = 0.0;
		return Plugin_Continue;
	}
	
	return GetPlayerWeaponSlot(client, BlockedSlot[client]) == weapon ? Plugin_Handled : Plugin_Continue;
}

Action OnKillIcon(Event event, const char[] name, bool dontBroadcast)
{
	int attacker = GetClientOfUserId(event.GetInt("attacker"));
	BossData boss;
	if(attacker)
		boss = FF2R_GetBossData(attacker);

	return Plugin_Continue;
}

void UndoChanges(int client)
{
	UndoClass(client);
}

// For players who are leaving
void ForgetChanges(int client)
{
	delete ClassTimer[client];
	ClassOld[client] = TFClass_Unknown;
	ClassBy[client] = 0;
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
