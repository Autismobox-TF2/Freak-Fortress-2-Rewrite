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

public void FF2R_OnAbility(int client, const char[] ability, AbilityData cfg)
{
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
	{
		TF2Tools_RemoveCondition(client, TFCond_Cloaked);
		TF2Tools_RemoveCondition(client, TFCond_Zoomed);
		TF2Tools_RemoveCondition(client, TFCond_Slowed);
		FF2R_EquipBoss(client);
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
	
	char model[PLATFORM_MAX_PATH];
	if(!cfg.GetString("model", model, sizeof(model)) || !FileExists(model, true))
		return Plugin_Continue;
	
	int index = PrecacheModel(model);
	SetEntityModel(weapon, model);
	SetEntProp(weapon, Prop_Send, "m_nCustomViewmodelModelIndex", index);
	SetEntProp(weapon, Prop_Send, "m_iViewModelIndex", index);
	return Plugin_Continue;
}
