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
		"classname"		""											// Only while holding this weapon. If left blank, for every weapon
		
		"plugin_name"	"ff2r_weapon_abilities"
	}
	
	"rage_give_weapon"	// Gives players a weapon
	{
		"slot"			"0"								// Ability slot
		"classname"		"tf_weapon_compound_bow"		// Weapon classname
		"attributes"	"2 ; 3.0 ; 6 ; 0.5 ; 37 ; 0.0"	// Weapon attributes (Values can be formulas)
		"weapon slot"	"0"								// Which weapon it replaces. Goes by the classname if left out, -2 replaces every weapon
		"index"			"1005"							// Weapon index
		"level"			"101"							// Weapon level
		"quality"		"5"								// Weapon quality
		"preserve"		"true"							// If to keep the weapon's usual attributes
		"rank"			"19"							// Weapon strange rank
		"clip"			"1"								// Weapon clip (Can be a formula)
		"ammo"			"n"								// Weapon ammo (Can be a formula)
		"max"			"5"								// Max weapon ammo, for formulas
		"show"			"true"							// If the weapon is visible
		"worldmodel"	""								// Weapon model
		"alpha"			"255"							// Weapon transparency
		"red"			"255"							// Weapon color
		"green"			"255"
		"blue"			"255"
		"class"			""								// Class to give it as
		"force switch"	"false"							// If they always switch to it
		"lifetime"		""								// Time until the weapon is gone again. It doesn't replace a weapon then
		"boss"			"true"							// If to give it to the boss
		"target"		"false"							// If to give it to the target
		"enemies"		"false"							// If to give it to enemies. "rage_class" with "duration" gives them their own weapons back
		"allies"		"false"							// If to give it to allies
		"distance"		""								// Max distance of enemies and allies
		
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

#include "freak_fortress_2/tf2tools.sp"
#include "freak_fortress_2/customattrib.sp"
#include "freak_fortress_2/econdata.sp"
#include "freak_fortress_2/formula_parser.sp"
#include "freak_fortress_2/item_tools.sp"
#include "freak_fortress_2/parts.sp"
#include "freak_fortress_2/player_count.sp"
#include "freak_fortress_2/subplugin.sp"
#include "freak_fortress_2/tf2attributes.sp"
#include "freak_fortress_2/tf2items.sp"
#include "freak_fortress_2/tf2utils.sp"
#include "freak_fortress_2/vscript.sp"

GlobalForward EquippedForward;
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

public APLRes AskPluginLoad2(Handle myself, bool late, char[] error, int err_max)
{
	CustomAttrib_PluginLoad();
	TF2Items_PluginLoad();
	TF2U_PluginLoad();
	TFED_PluginLoad();
	return APLRes_Success;
}

public void OnPluginStart()
{
	SDKGiveNamedItem = PrepGiveNamedItem();
	SDKSetSpeed = PrepSetSpeed();

	HookEvent("player_death", OnPlayerDeath);
	HookEvent("teamplay_round_start", OnRoundStart, EventHookMode_PostNoCopy);

	EquippedForward = new GlobalForward("FF2R_OnBossEquipped", ET_Ignore, Param_Cell, Param_Cell);
	
	TF2Tools_PluginStart();
	ItemTools_PluginStart();
	Attrib_PluginStart();
	CustomAttrib_PluginStart();
	TF2U_PluginStart();
	TFED_PluginStart();
	VScript_PluginStart();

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

// A block never lasts longer than the round
void OnRoundStart(Event event, const char[] name, bool dontBroadcast)
{
	for(int client = 1; client <= MaxClients; client++)
	{
		BlockedUntil[client] = 0.0;
	}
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
	
	ForgetChanges(client);	// FF2 gives the player their own class back
}

public void FF2R_OnAbility(int client, const char[] ability, AbilityData cfg)
{
	if(!StrContains(ability, "rage_give_weapon", false))
	{
		Rage_GiveWeapon(client, ability, cfg);
		return;
	}
	
	if(!StrContains(ability, "rage_target_copy_weapons", false))
	{
		int target = GetTarget(client);
		if(target)
			CopyWeapons(client, target, cfg);
	}
	else if(!StrContains(ability, "rage_ammo", false))
		Rage_Ammo(client, cfg);
	else if(!StrContains(ability, "rage_class", false))
	{
		char buffer[16];
		cfg.GetString("class", buffer, sizeof(buffer));
		TFClassType class = TF2_GetClass(buffer);
		if(class == TFClass_Unknown)
		{
			LogError("[Boss] rage_class has no class called '%s'", buffer);
		}
		else
		{
			Rage_Class(client, class, cfg);
		}
	}
	else if(!StrContains(ability, "rage_block_weapon", false))
		Rage_BlockWeapon(client, cfg);
	else if(!StrContains(ability, "rage_disarm", false))
		Rage_Disarm(client, cfg);
	else if(!StrContains(ability, "rage_restore_loadout", false))
		RestoreLoadout(client);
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
	Attrib_LibraryAdded(name);
	CustomAttrib_LibraryAdded(name);
	TF2U_LibraryAdded(name);
	TFED_LibraryAdded(name);
	VScript_LibraryAdded(name);
}

public void OnLibraryRemoved(const char[] name)
{
	Subplugin_LibraryRemoved(name);
	TF2Tools_LibraryRemoved(name);
	Attrib_LibraryRemoved(name);
	CustomAttrib_LibraryRemoved(name);
	TF2U_LibraryRemoved(name);
	TFED_LibraryRemoved(name);
	VScript_LibraryRemoved(name);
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

void CopyWeapons(int client, int target, ConfigData cfg)
{
	if(!SDKGiveNamedItem)
		return;
	
	bool melee = cfg.GetBool("melee");
	TFClassType class = TF2_GetPlayerClass(target);
	bool skipTools = class == TFClass_Engineer && !cfg.GetBool("tools");
	
	// Leave the old class's effects behind before its weapons are gone
	TF2Tools_RemoveCondition(client, TFCond_Cloaked);
	TF2Tools_RemoveCondition(client, TFCond_Zoomed);
	TF2Tools_RemoveCondition(client, TFCond_Slowed);
	
	for(int slot = TFWeaponSlot_Primary; slot <= TFWeaponSlot_Item2; slot++)
	{
		if(slot != TFWeaponSlot_Melee || melee)
			TF2Tools_RemoveWeaponSlot(client, slot);
	}
	
	int entity = MaxClients + 1;
	while((entity = FindEntityByClassname(entity, "tf_wearable*")) != -1)
	{
		if(GetEntPropEnt(entity, Prop_Send, "m_hOwnerEntity") == client && IsWeaponWearable(entity))
			TF2Tools_RemoveWearable(client, entity);
	}
	
	if(cfg.GetBool("class", true))
	{
		TF2_SetPlayerClass(client, class, _, false);
		FF2R_UpdateBossAttributes(client);
	}
	
	int active = -1;
	for(int slot = TFWeaponSlot_Item2; slot >= TFWeaponSlot_Primary; slot--)
	{
		if((slot == TFWeaponSlot_Melee && !melee) || (skipTools && slot > TFWeaponSlot_Melee))
			continue;
		
		int weapon = GetPlayerWeaponSlot(target, slot);
		if(weapon == -1)
			continue;
		
		entity = CopyItem(client, weapon, class);
		if(entity == -1)
			continue;
		
		EquipPlayerWeapon(client, entity);
		
		if(HasEntProp(entity, Prop_Send, "m_iSpellCharges"))
		{
			SetEntProp(entity, Prop_Send, "m_iSpellCharges", GetEntProp(weapon, Prop_Send, "m_iSpellCharges"));
			SetEntProp(entity, Prop_Send, "m_iSelectedSpellIndex", GetEntProp(weapon, Prop_Send, "m_iSelectedSpellIndex"));
		}
		
		int ammo = GetEntProp(entity, Prop_Send, "m_iPrimaryAmmoType");
		if(ammo != -1)
		{
			// The boss can still have ammo of its old class, which may be over the new limit
			SetEntProp(client, Prop_Send, "m_iAmmo", 0, _, ammo);
			GivePlayerAmmo(client, 9999, ammo, true);
		}
		
		if(slot <= TFWeaponSlot_Melee)
			active = entity;
	}
	
	// Shields and boots
	entity = MaxClients + 1;
	while((entity = FindEntityByClassname(entity, "tf_wearable*")) != -1)
	{
		if(GetEntPropEnt(entity, Prop_Send, "m_hOwnerEntity") == target && IsWeaponWearable(entity))
		{
			int wearable = CopyItem(client, entity, class);
			if(wearable != -1)
				EquipWearable(client, wearable);
		}
	}
	
	if(active == -1)
		active = GetPlayerWeaponSlot(client, TFWeaponSlot_Melee);
	
	if(active != -1)
		SetEntPropEnt(client, Prop_Send, "m_hActiveWeapon", active);
	
	float time = GetGameTime() + cfg.GetFloat("delay", 1.0);
	SetEntPropFloat(client, Prop_Send, "m_flNextAttack", time);
	SetEntPropFloat(client, Prop_Send, "m_flStealthNextChangeTime", time);
}

// Gives the client a copy of a weapon or wearable, including its attributes
int CopyItem(int client, int item, TFClassType class)
{
	char classname[64], netclass[64];
	GetEntityClassname(item, classname, sizeof(classname));
	GetEntityNetClass(item, netclass, sizeof(netclass));
	
	int offset = FindSendPropInfo(netclass, "m_Item");
	if(offset < 1)
		return -1;
	
	bool sapper = class == TFClass_Spy && (StrEqual(classname, "tf_weapon_builder") || StrEqual(classname, "tf_weapon_sapper"));
	int entity = SDKCall(SDKGiveNamedItem, client, classname, sapper ? view_as<int>(TFObject_Sapper) : 0, GetEntityAddress(item) + view_as<Address>(offset), true);
	if(entity == -1)
		return -1;
	
	SetEntProp(entity, Prop_Send, "m_bValidatedAttachedEntity", true);
	return entity;
}

void EquipWearable(int client, int entity)
{
	static Handle call;
	if(!call)
	{
		GameData gamedata = new GameData("sm-tf2.games");
		StartPrepSDKCall(SDKCall_Player);
		PrepSDKCall_SetVirtual(gamedata.GetOffset("RemoveWearable") - 1);
		PrepSDKCall_AddParameter(SDKType_CBaseEntity, SDKPass_Pointer);
		call = EndPrepSDKCall();
		delete gamedata;
	}
	
	if(call)
		SDKCall(call, client, entity);
}

// If a wearable takes up a weapon slot, unlike a cosmetic
bool IsWeaponWearable(int entity)
{
	if(GetEntProp(entity, Prop_Send, "m_bDisguiseWearable"))
		return false;
	
	switch(GetEntProp(entity, Prop_Send, "m_iItemDefinitionIndex"))
	{
		case 57, 131, 133, 231, 405, 406, 444, 608, 642, 1099, 1144:
			return true;
	}
	return false;
}

void Rage_Ammo(int client, ConfigData cfg)
{
	static const char Types[][] = { "primary", "secondary", "metal" };
	
	bool add = cfg.GetBool("add", false);
	int players[MAXTF2PLAYERS];
	for(int group; group < Group_MAX; group++)
	{
		if(!IsChosen(cfg, group, Group_Boss))
			continue;
		
		int count = GetGroup(client, group, cfg, players);
		for(int i; i < count; i++)
		{
			for(int type; type < sizeof(Types); type++)
			{
				int amount = cfg.GetInt(Types[type], -1);
				if(amount < 0)
					continue;
				
				if(add)
					amount += GetEntProp(players[i], Prop_Data, "m_iAmmo", _, type + 1);
				
				SetEntProp(players[i], Prop_Data, "m_iAmmo", amount, _, type + 1);
			}
		}
	}
}

void Rage_Class(int client, TFClassType class, ConfigData cfg)
{
	float duration = cfg.GetFloat("duration");
	int players[MAXTF2PLAYERS];
	for(int group; group < Group_MAX; group++)
	{
		if(!IsChosen(cfg, group, Group_Boss))
			continue;
		
		int count = GetGroup(client, group, cfg, players);
		for(int i; i < count; i++)
		{
			int target = players[i];
			delete ClassTimer[target];
			if(duration > 0.0)
			{
				if(ClassOld[target] == TFClass_Unknown)
					ClassOld[target] = TF2_GetPlayerClass(target);
				
				ClassBy[target] = client;
				ClassTimer[target] = CreateTimer(duration, Timer_UndoClass, target);
			}
			else
			{
				ClassOld[target] = TFClass_Unknown;
			}
			
			TF2_SetPlayerClass(target, class, _, false);
			if(FF2R_GetBossData(target))
				FF2R_UpdateBossAttributes(target);
			else if(SDKSetSpeed)
				SDKCall(SDKSetSpeed, target);
		}
	}
}

Action Timer_UndoClass(Handle timer, int client)
{
	ClassTimer[client] = null;
	UndoClass(client);
	return Plugin_Continue;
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

void Rage_BlockWeapon(int client, ConfigData cfg)
{
	int slot = cfg.GetInt("weapon");
	float until = GetGameTime() + cfg.GetFloat("duration", 10.0);
	
	int players[MAXTF2PLAYERS];
	for(int group; group < Group_MAX; group++)
	{
		if(!IsChosen(cfg, group, Group_Target))
			continue;
		
		int count = GetGroup(client, group, cfg, players);
		for(int i; i < count; i++)
		{
			int target = players[i];
			BlockedSlot[target] = slot;
			BlockedUntil[target] = until;
			
			int weapon = GetPlayerWeaponSlot(target, slot);
			if(weapon == -1 || weapon != GetEntPropEnt(target, Prop_Send, "m_hActiveWeapon"))
				continue;
			
			// Take out the first other weapon, melee first
			for(int a = TFWeaponSlot_Melee; a >= TFWeaponSlot_Primary; a--)
			{
				int other = a == slot ? -1 : GetPlayerWeaponSlot(target, a);
				char classname[36];
				if(other != -1 && GetEntityClassname(other, classname, sizeof(classname)))
				{
					FakeClientCommand(target, "use %s", classname);
					break;
				}
			}
		}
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

void Rage_Disarm(int client, ConfigData cfg)
{
	char buffer[32], buffers[6][8];
	cfg.GetString("slots", buffer, sizeof(buffer), "0 ; 1");
	int slots = ExplodeString(buffer, ";", buffers, sizeof(buffers), sizeof(buffers[]));
	int amount = cfg.GetInt("random");
	if(amount < 1 || amount > slots)
		amount = slots;
	
	float duration = cfg.GetFloat("duration");
	
	int players[MAXTF2PLAYERS];
	for(int group = Group_Target; group <= Group_Enemies; group++)
	{
		if(!IsChosen(cfg, group, Group_Enemies))
			continue;
		
		int count = GetGroup(client, group, cfg, players);
		for(int i; i < count; i++)
		{
			int target = players[i];
			int order[6];
			for(int a; a < slots; a++)
			{
				order[a] = StringToInt(buffers[a]);
			}
			SortIntegers(order, slots, Sort_Random);
			
			for(int a; a < amount; a++)
			{
				TF2_RemoveWeaponSlot(target, order[a]);
			}
			
			for(int slot; slot < 3; slot++)
			{
				int weapon = GetPlayerWeaponSlot(target, slot);
				if(weapon != -1)
				{
					SetEntPropEnt(target, Prop_Send, "m_hActiveWeapon", weapon);
					break;
				}
			}
			
			if(duration > 0.0 && !FF2R_GetBossData(target))
			{
				delete DisarmTimer[target];
				DisarmTimer[target] = CreateTimer(duration, Timer_Rearm, target);
			}
		}
	}
}

Action Timer_Rearm(Handle timer, int client)
{
	DisarmTimer[client] = null;
	if(IsPlayerAlive(client) && !FF2R_GetBossData(client))
	{
		int health = GetClientHealth(client);
		TF2_RegeneratePlayer(client);
		SetEntityHealth(client, health);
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
	
	char classname[64], only[64];
	if(cfg.GetString("classname", only, sizeof(only)) && GetEntityClassname(weapon, classname, sizeof(classname)) && !StrEqual(classname, only, false))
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

void Rage_GiveWeapon(int client, const char[] ability, ConfigData cfg)
{
	int players[MAXTF2PLAYERS];
	for(int group; group < Group_MAX; group++)
	{
		if(!IsChosen(cfg, group, Group_Boss))
			continue;
		
		int count = GetGroup(client, group, cfg, players);
		for(int i; i < count; i++)
		{
			GiveWeapon(players[i], cfg, ability);
		}
	}
}

void GiveWeapon(int client, ConfigData cfg, const char[] ability)
{
	static char classname[36];
	if(!cfg.GetString("classname", classname, sizeof(classname)))
		cfg.GetString("name", classname, sizeof(classname), ability);
	
	TFClassType class = TF2_GetPlayerClass(client);
	GetClassWeaponClassname(class, classname, sizeof(classname));
	bool wearable = StrContains(classname, "tf_weap") != 0 && StrContains(classname, "tf2c_weap") != 0;

	float lifetime = cfg.GetFloat("lifetime");

	int slot = wearable ? TFWeaponSlot_Item2 : cfg.GetInt("weapon slot", -99);
	if(slot == -99)
		slot = TF2_GetClassnameSlot(classname);
	
	if(!wearable && lifetime <= 0.0)
	{
		if(slot >= 0 && slot < 6)
			TF2Tools_RemoveWeaponSlot(client, slot);
		
		if(slot == -2)
		{
			for(int i; i < 6; i++)
			{
				TF2Tools_RemoveWeaponSlot(client, i);
			}
		}
	}
	
	int entity = TF2Items_CreateFromCfg(client, classname, cfg, _, Formula_Enemies);

	if(entity != -1 && !wearable)
	{
		if(lifetime > 0.0)
		{
			// Sets this weapon as the main weapon to switch to in this slot
			// Swaps weapons in m_hMyWeapons to do this
			
			int lowestSlot = -1;
			int lowestEnt = -1;
			int currentSlot = -1;

			static int length;
			if(!length)
				length = GetEntPropArraySize(client, Prop_Send, "m_hMyWeapons");
			
			char classname2[36];
			for(int i; i < length; i++)
			{
				int other = GetEntPropEnt(client, Prop_Send, "m_hMyWeapons", i);
				if(other == entity)
				{
					currentSlot = i;

					if(lowestSlot != -1)
						break;
				}
				else if(lowestSlot == -1 && other != -1 && GetEntityClassname(other, classname2, sizeof(classname2)) && TF2_GetClassnameSlot(classname2) == slot)
				{
					lowestSlot = i;
					lowestEnt = other;

					if(currentSlot != -1)
						break;
				}
			}

			if(lowestSlot != -1 && currentSlot != -1)
			{
				SetEntPropEnt(client, Prop_Send, "m_hMyWeapons", lowestEnt, currentSlot);
				SetEntPropEnt(client, Prop_Send, "m_hMyWeapons", entity, lowestSlot);
			}
		}

		if(cfg.GetBool("force switch"))
		{
			SetEntPropEnt(client, Prop_Send, "m_hActiveWeapon", entity);
		}
		else
		{
			TF2U_SetPlayerActiveWeapon(client, entity);
		}
	}

	if(lifetime > 0.0)
	{
		DataPack pack;
		CreateDataTimer(lifetime, Timer_RemoveItem, pack, TIMER_FLAG_NO_MAPCHANGE);
		pack.WriteCell(EntIndexToEntRef(entity));
		pack.WriteCell(GetClientUserId(client));
		pack.WriteCell(wearable);
	}
}

Action Timer_RemoveItem(Handle timer, DataPack pack)
{
	pack.Reset();
	int entity = EntRefToEntIndex(pack.ReadCell());
	if(entity != INVALID_ENT_REFERENCE)
	{
		int client = GetClientOfUserId(pack.ReadCell());
		if(client)
		{
			if(pack.ReadCell())
			{
				TF2Tools_RemoveWearable(client, entity);
			}
			else
			{
				if(GetEntPropEnt(client, Prop_Send, "m_hActiveWeapon") == entity)
				{
					static int length;
					if(!length)
						length = GetEntPropArraySize(client, Prop_Send, "m_hMyWeapons");

					for(int i; i < length; i++)
					{
						int other = GetEntPropEnt(client, Prop_Send, "m_hMyWeapons", i);
						if(other != entity)
						{
							if(HasEntProp(entity, Prop_Send, "m_iWeaponState")) //Reset minigun-like weapons
							{
								SetEntProp(entity, Prop_Send, "m_iWeaponState", 0);
								TF2Tools_RemoveCondition(client, TFCond_Slowed);
							}

							TF2U_SetPlayerActiveWeapon(client, other);
							SetEntPropEnt(client, Prop_Send, "m_hActiveWeapon", other);
							break;
						}
					}
				}

				TF2_RemoveItem(client, entity);
			}
		}
	}
	return Plugin_Continue;
}

void GetClassWeaponClassname(TFClassType class, char[] name, int length)
{
	if(!StrContains(name, "saxxy"))
	{ 
		switch(class)
		{
			case TFClass_Scout:			strcopy(name, length, "tf_weapon_bat");
			case TFClass_Pyro, TFClass_Heavy:	strcopy(name, length, "tf_weapon_fireaxe");
			case TFClass_DemoMan:			strcopy(name, length, "tf_weapon_bottle");
			case TFClass_Engineer:			strcopy(name, length, "tf_weapon_wrench");
			case TFClass_Medic:			strcopy(name, length, "tf_weapon_bonesaw");
			case TFClass_Sniper:			strcopy(name, length, "tf_weapon_club");
			case TFClass_Spy:			strcopy(name, length, "tf_weapon_knife");
			default:				strcopy(name, length, "tf_weapon_shovel");
		}
	}
	else if(StrEqual(name, "tf_weapon_shotgun"))
	{
		switch(class)
		{
			case TFClass_Pyro:	strcopy(name, length, "tf_weapon_shotgun_pyro");
			case TFClass_Heavy:	strcopy(name, length, "tf_weapon_shotgun_hwg");
			case TFClass_Engineer:	strcopy(name, length, "tf_weapon_shotgun_primary");
			default:		strcopy(name, length, "tf_weapon_shotgun_soldier");
		}
	}
}

void TF2_RemoveItem(int client, int weapon)
{
	int entity = GetEntPropEnt(weapon, Prop_Send, "m_hExtraWearable");
	if(entity != -1)
		TF2Tools_RemoveWearable(client, entity);

	entity = GetEntPropEnt(weapon, Prop_Send, "m_hExtraWearableViewModel");
	if(entity != -1)
		TF2Tools_RemoveWearable(client, entity);

	RemovePlayerItem(client, weapon);
	RemoveEntity(weapon);
}

int TF2_GetClassnameSlot(const char[] classname, bool econ = false)
{
	if(StrEqual(classname, "player"))
	{
		return -1;
	}
	else if(StrEqual(classname, "tf_weapon_scattergun") ||
	   StrEqual(classname, "tf_weapon_handgun_scout_primary") ||
	   StrEqual(classname, "tf_weapon_soda_popper") ||
	   StrEqual(classname, "tf_weapon_pep_brawler_blaster") ||
	  !StrContains(classname, "tf_weapon_rocketlauncher") ||
	   StrEqual(classname, "tf_weapon_particle_cannon") ||
	   StrEqual(classname, "tf_weapon_flamethrower") ||
	   StrEqual(classname, "tf_weapon_grenadelauncher") ||
	   StrEqual(classname, "tf_weapon_cannon") ||
	   StrEqual(classname, "tf_weapon_minigun") ||
	   StrEqual(classname, "tf_weapon_shotgun_primary") ||
	   StrEqual(classname, "tf_weapon_sentry_revenge") ||
	   StrEqual(classname, "tf_weapon_drg_pomson") ||
	   StrEqual(classname, "tf_weapon_shotgun_building_rescue") ||
	   StrEqual(classname, "tf_weapon_syringegun_medic") ||
	   StrEqual(classname, "tf_weapon_crossbow") ||
	  !StrContains(classname, "tf_weapon_sniperrifle") ||
	   StrEqual(classname, "tf_weapon_compound_bow"))
	{
		return TFWeaponSlot_Primary;
	}
	else if(!StrContains(classname, "tf_weapon_pistol") ||
	  !StrContains(classname, "tf_weapon_lunchbox") ||
	  !StrContains(classname, "tf_weapon_jar") ||
	   StrEqual(classname, "tf_weapon_handgun_scout_secondary") ||
	   StrEqual(classname, "tf_weapon_cleaver") ||
	  !StrContains(classname, "tf_weapon_shotgun") ||
	   StrEqual(classname, "tf_weapon_buff_item") ||
	   StrEqual(classname, "tf_weapon_raygun") ||
	  !StrContains(classname, "tf_weapon_flaregun") ||
	  !StrContains(classname, "tf_weapon_rocketpack") ||
	  !StrContains(classname, "tf_weapon_pipebomblauncher") ||
	   StrEqual(classname, "tf_weapon_laser_pointer") ||
	   StrEqual(classname, "tf_weapon_mechanical_arm") ||
	   StrEqual(classname, "tf_weapon_medigun") ||
	   StrEqual(classname, "tf_weapon_smg") ||
	   StrEqual(classname, "tf_weapon_charged_smg"))
	{
		return TFWeaponSlot_Secondary;
	}
	else if(!StrContains(classname, "tf_weapon_r"))	// Revolver
	{
		return econ ? TFWeaponSlot_Secondary : TFWeaponSlot_Primary;
	}
	else if(StrEqual(classname, "tf_weapon_sa"))	// Sapper
	{
		return econ ? TFWeaponSlot_Building : TFWeaponSlot_Secondary;
	}
	else if(!StrContains(classname, "tf_weapon_i") || !StrContains(classname, "tf_weapon_pda_engineer_d"))	// Invis & Destory PDA
	{
		return econ ? TFWeaponSlot_Item1 : TFWeaponSlot_Building;
	}
	else if(!StrContains(classname, "tf_weapon_p"))	// Disguise Kit & Build PDA
	{
		return econ ? TFWeaponSlot_PDA : TFWeaponSlot_Grenade;
	}
	else if(!StrContains(classname, "tf_weapon_bu"))	// Builder Box
	{
		return econ ? TFWeaponSlot_Building : TFWeaponSlot_PDA;
	}
	else if(!StrContains(classname, "tf_weapon_sp"))	 // Spellbook
	{
		return TFWeaponSlot_Item1;
	}
	return TFWeaponSlot_Melee;
}

void TF2_RemoveAllItems(int client)
{
	int entity, i;
	while(TF2_GetItem(client, entity, i))
	{
		TF2_RemoveItem(client, entity);
	}
}

// Gives the boss the class, model and weapons it started with. Rewrite can only do that for a new boss,
// so this reads the config the same way
void RestoreLoadout(int client)
{
	BossData boss = FF2R_GetBossData(client);
	int health = GetClientHealth(client);
	
	TF2Tools_RemoveCondition(client, TFCond_Cloaked);
	TF2Tools_RemoveCondition(client, TFCond_Zoomed);
	TF2Tools_RemoveCondition(client, TFCond_Slowed);
	TF2Tools_RemovePlayerDisguise(client);
	TF2_RemoveAllItems(client);
	
	// Rewrite replaced the name of the class by its number
	TFClassType class = view_as<TFClassType>(boss.GetInt("class"));
	if(class != TFClass_Unknown)
		TF2_SetPlayerClass(client, class, _, !GetEntProp(client, Prop_Send, "m_iDesiredPlayerClass"));
	
	int i, entity;
	bool cosmetics = boss.GetBool("cosmetics", false);
	while(TF2U_GetWearable(client, entity, i))
	{
		switch(GetEntProp(entity, Prop_Send, "m_iItemDefinitionIndex"))
		{
			case 493, 233, 234, 241, 280, 281, 282, 283, 284, 286, 288, 362, 364, 365, 536, 542, 577, 599, 673, 729, 791, 839, 5607:
			{
				// Action slot items
			}
			case 57, 131, 133, 231, 405, 406, 444, 608, 642, 1099, 1144:
			{
				// Weapons that are worn
				TF2Tools_RemoveWearable(client, entity);
			}
			default:
			{
				if(!cosmetics)
					TF2Tools_RemoveWearable(client, entity);
			}
		}
	}
	
	char model[PLATFORM_MAX_PATH];
	boss.GetString("model", model, sizeof(model));
	SetVariantString(model);
	AcceptEntityInput(client, "SetCustomModelWithClassAnimations");
	
	bool equip = true;
	StringMapSnapshot snap = boss.Snapshot();
	int entries = snap.Length;
	for(i = 0; i < entries; i++)
	{
		int length = snap.KeyBufferSize(i) + 1;
		char[] name = new char[length];
		snap.GetKey(i, name, length);
		if(StrContains(name, "weapon") && StrContains(name, "wearable") && StrContains(name, "tf_") && StrContains(name, "tf2c_") && !StrEqual(name, "saxxy"))
			continue;
		
		ConfigData cfg = boss.GetSection(name);
		if(cfg)
			TF2Items_CreateFromCfg(client, name, cfg, equip);
	}
	delete snap;
	
	FF2R_UpdateBossAttributes(client);
	SetEntityHealth(client, health);
	
	// So abilities that change the weapons or model do that again
	Call_StartForward(EquippedForward);
	Call_PushCell(client);
	Call_PushCell(true);
	Call_Finish();
}
