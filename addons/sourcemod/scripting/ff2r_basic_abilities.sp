/*
	Small parts that do one thing each. Combine them to build an ability.
	
	The "rage_target_..." abilities work on the boss's current target.
	Pick a target with "rage_target_aim" and let it activate the slots that need one.
	Abilities in the same slot activate in no particular order. Use different slots when the order matters.
	
	
	"rage_target_aim"	// Picks the enemy under the crosshair as the boss's target
	{
		"slot"			"0"			// Ability slot
		"distance"		"10000.0"	// Max distance
		"width"			"20.0"		// How far off the crosshair can be
		"friendly"		"false"		// If teammates can be picked
		
		"low"			"10"		// Lowest slot to activate when a target was found. If left blank, "high" is used
		"high"			"10"		// Highest slot to activate when a target was found. If left blank, "low" is used
		"miss_low"		""			// Lowest slot to activate when there was no target. If left blank, "miss_high" is used
		"miss_high"		""			// Highest slot to activate when there was no target. If left blank, "miss_low" is used
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	
	"rage_target_swap"	// The boss and the target trade places
	{
		"slot"			"0"		// Ability slot
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	
	"rage_target_copy_weapons"	// Replaces the boss's weapons with copies of the target's
	{
		"slot"			"0"		// Ability slot
		"melee"			"false"	// If to also copy the melee weapon
		"tools"			"false"	// If to also copy an Engineer's PDAs and toolbox
		"class"			"true"	// If the boss also changes to the target's class. The model stays the same
		"delay"			"1.0"	// Time before the boss can attack again
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	
	"rage_target_boss"	// Turns the target into a boss on the same team as this boss
	{
		"slot"			"0"		// Ability slot
		"minion"		"false"	// If the new boss doesn't have to die for the round to end
		"allow bosses"	"false"	// If this works on a target that is already a boss
		
		"character"
		{
			// Boss Config
		}
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	
	"rage_target_sound"	// Plays a sound from the target
	{
		"slot"			"0"		// Ability slot, also the value of the sound to play in "sound_target"
		"count"			"1"		// Times to play at once, for quiet sounds
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	"sound_target"
	{
		"vo/null.mp3"	"0"
	}
	
	
	"rage_hold"	// Stops players from moving, aiming and attacking
	{
		"slot"			"0"		// Ability slot
		"duration"		"2.0"	// Hold duration
		"boss"			"true"	// If to hold the boss
		"target"		"true"	// If to hold the target
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	
	"rage_condition"	// Gives conditions, see https://wiki.teamfortress.com/wiki/Cheats#addcond
	{
		"slot"			"0"				// Ability slot
		"boss"			"33 ; 5.0"		// Conditions and durations for the boss
		"target"		"50 ; 2.0"		// Conditions and durations for the target
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	
	"rage_delay"	// Activates other slots later
	{
		"slot"			"0"		// Ability slot
		"delay"			"2.0"	// Time to wait
		"restart"		"true"	// If using this again while waiting starts the wait over. If false, both waits finish
		"low"			"11"	// Lowest slot to activate. If left blank, "high" is used
		"high"			"11"	// Highest slot to activate. If left blank, "low" is used
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	
	"rage_restore_loadout"	// Gives the boss the class, model and weapons from its config again. Health and lives stay the same
	{
		"slot"			"0"		// Ability slot
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	
	"special_hud_text"	// Always shows a text to the boss
	{
		"text"			"HELLO"	// Text, can use "text_en", etc.
		"x"				"-1.0"	// Horizontal position, from 0.0 to 1.0. -1.0 for the center
		"y"				"0.78"	// Vertical position, from 0.0 to 1.0. -1.0 for the center
		"red"			"255"	// Text color
		"green"			"255"
		"blue"			"255"
		
		"plugin_name"	"ff2r_basic_abilities"
	}
*/

#include <sourcemod>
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
#define NO_SLOT			-2147483647

#include "freak_fortress_2/aim.sp"
#include "freak_fortress_2/subplugin.sp"
#include "freak_fortress_2/tf2tools.sp"

Handle SDKGiveNamedItem;
Handle SyncHud;

int BossLife[MAXTF2PLAYERS];	// Changes whenever a boss is removed, so old timers can tell
int TargetOf[MAXTF2PLAYERS];	// Userid of the boss's target
Handle HoldTimer[MAXTF2PLAYERS];
bool HasHudText[MAXTF2PLAYERS];
float HudTextAt[MAXTF2PLAYERS];

public Plugin myinfo =
{
	name		=	"Freak Fortress 2: Rewrite - Basic Abilities",
	author		=	"Autismobox",
	description	=	"Small parts to build abilities with",
	version		=	PLUGIN_VERSION,
	url			=	"https://github.com/Autismobox-TF2/Freak-Fortress-2-Rewrite"
}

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
	#endif
	PrepSDKCall_AddParameter(SDKType_PlainOldData, SDKPass_ByValue);
	PrepSDKCall_SetReturnInfo(SDKType_CBaseEntity, SDKPass_Pointer);
	SDKGiveNamedItem = EndPrepSDKCall();
	if(!SDKGiveNamedItem)
		LogError("[Gamedata] Could not find CTFPlayer::GiveNamedItem");
	
	delete gamedata;
	
	SyncHud = CreateHudSynchronizer();
	
	HookEvent("player_death", OnPlayerDeath);
	
	TF2Tools_PluginStart();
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
		if(IsClientInGame(client))
			ReleaseHold(client);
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

public void OnMapEnd()
{
	for(int client = 1; client <= MaxClients; client++)
	{
		delete HoldTimer[client];
	}
}

public void OnClientDisconnect(int client)
{
	delete HoldTimer[client];
}

public void FF2R_OnBossCreated(int client, BossData cfg, bool setup)
{
	HasHudText[client] = cfg.GetAbility("special_hud_text").IsMyPlugin();
	HudTextAt[client] = 0.0;
}

public void FF2R_OnBossRemoved(int client)
{
	BossLife[client]++;
	TargetOf[client] = 0;
	HasHudText[client] = false;
	ReleaseHold(client);
}

public void FF2R_OnAbility(int client, const char[] ability, AbilityData cfg)
{
	if(!StrContains(ability, "rage_target_aim", false))
	{
		Rage_TargetAim(client, cfg);
	}
	else if(!StrContains(ability, "rage_target_swap", false))
	{
		int target = GetTarget(client);
		if(target)
			SwapPlaces(client, target);
	}
	else if(!StrContains(ability, "rage_target_copy_weapons", false))
	{
		int target = GetTarget(client);
		if(target)
			CopyWeapons(client, target, cfg);
	}
	else if(!StrContains(ability, "rage_target_boss", false))
	{
		int target = GetTarget(client);
		if(target)
			Rage_TargetBoss(client, target, ability, cfg);
	}
	else if(!StrContains(ability, "rage_target_sound", false))
	{
		int target = GetTarget(client);
		if(target)
		{
			char slot[12];
			IntToString(cfg.GetInt("slot"), slot, sizeof(slot));
			
			int count = cfg.GetInt("count", 1);
			for(int i; i < count; i++)
			{
				FF2R_EmitBossSoundToAll("sound_target", client, slot, target, _, SNDLEVEL_TRAFFIC);
			}
		}
	}
	else if(!StrContains(ability, "rage_hold", false))
	{
		float duration = cfg.GetFloat("duration", 2.0);
		if(cfg.GetBool("boss", true))
			HoldPlayer(client, duration);
		
		int target = GetTarget(client);
		if(target && cfg.GetBool("target", true))
			HoldPlayer(target, duration);
	}
	else if(!StrContains(ability, "rage_condition", false))
	{
		char buffer[256];
		if(cfg.GetString("boss", buffer, sizeof(buffer)))
			AddConditions(client, buffer, client);
		
		int target = GetTarget(client);
		if(target && cfg.GetString("target", buffer, sizeof(buffer)))
			AddConditions(target, buffer, client);
	}
	else if(!StrContains(ability, "rage_delay", false))
	{
		Rage_Delay(client, ability, cfg);
	}
	else if(!StrContains(ability, "rage_restore_loadout", false))
	{
		TF2Tools_RemoveCondition(client, TFCond_Cloaked);
		TF2Tools_RemoveCondition(client, TFCond_Zoomed);
		TF2Tools_RemoveCondition(client, TFCond_Slowed);
		FF2R_EquipBoss(client);
	}
}

public void OnPlayerRunCmdPost(int client, int buttons)
{
	if(!HasHudText[client] || (buttons & IN_SCORE) || !IsPlayerAlive(client))
		return;
	
	float time = GetEngineTime();
	if(HudTextAt[client] > time || !FF2R_GetClientHud(client))
		return;
	
	HudTextAt[client] = time + 0.2;
	
	BossData boss = FF2R_GetBossData(client);
	if(!boss)
		return;
	
	AbilityData cfg = boss.GetAbility("special_hud_text");
	if(!cfg)
		return;
	
	char lang[8], key[16], text[256];
	GetLanguageInfo(GetClientLanguage(client), lang, sizeof(lang));
	FormatEx(key, sizeof(key), "text_%s", lang);
	if(!cfg.GetString(key, text, sizeof(text)) && !cfg.GetString("text", text, sizeof(text)))
		cfg.GetString("text_en", text, sizeof(text));
	
	SetHudTextParams(cfg.GetFloat("x", -1.0), cfg.GetFloat("y", 0.78), 0.35, cfg.GetInt("red", 255), cfg.GetInt("green", 255), cfg.GetInt("blue", 255), 255, _, _, 0.01, 0.5);
	ShowSyncHudText(client, SyncHud, "%s", text);
}

void OnPlayerDeath(Event event, const char[] name, bool dontBroadcast)
{
	int client = GetClientOfUserId(event.GetInt("userid"));
	if(client && !(event.GetInt("death_flags") & TF_DEATHFLAG_DEADRINGER))
		ReleaseHold(client);
}

// The boss's target, 0 if there is none or it can't be used anymore
int GetTarget(int client)
{
	int target = GetClientOfUserId(TargetOf[client]);
	return (target && IsClientInGame(target) && IsPlayerAlive(target)) ? target : 0;
}

// Activates the slots between two keys, either of which can be left out
void DoSlots(int client, ConfigData cfg, const char[] lowKey, const char[] highKey)
{
	int high = cfg.GetInt(highKey, cfg.GetInt(lowKey, NO_SLOT));
	if(high != NO_SLOT)
		FF2R_DoBossSlot(client, cfg.GetInt(lowKey, high), high);
}

void Rage_TargetAim(int client, ConfigData cfg)
{
	int target = Aim_GetTarget(client, cfg.GetFloat("distance", 10000.0), cfg.GetFloat("width", 20.0), cfg.GetBool("friendly") ? -1 : GetClientTeam(client));
	if(target)
	{
		TargetOf[client] = GetClientUserId(target);
		DoSlots(client, cfg, "low", "high");
	}
	else
	{
		TargetOf[client] = 0;
		DoSlots(client, cfg, "miss_low", "miss_high");
	}
}

void SwapPlaces(int client, int target)
{
	float pos1[3], pos2[3];
	GetEntPropVector(client, Prop_Data, "m_vecOrigin", pos1);
	GetEntPropVector(target, Prop_Data, "m_vecOrigin", pos2);
	
	MoveDucked(client, pos2);
	MoveDucked(target, pos1);
}

// Crouching first avoids getting stuck where the other player was crouching
void MoveDucked(int client, const float pos[3])
{
	SetEntProp(client, Prop_Send, "m_bDucked", true);
	SetEntityFlags(client, GetEntityFlags(client) | FL_DUCKING);
	TeleportEntity(client, pos, NULL_VECTOR, view_as<float>({0.0, 0.0, 0.0}));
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

void Rage_TargetBoss(int client, int target, const char[] ability, ConfigData cfg)
{
	if(!cfg.GetBool("allow bosses") && FF2R_GetBossData(target))
		return;
	
	ConfigData character = cfg.GetSection("character");
	if(!character)
	{
		LogError("[Boss] '%s' is missing 'character'", ability);
		return;
	}
	
	FF2R_SetClientMinion(target, cfg.GetBool("minion"));
	FF2R_CreateBoss(target, character, GetClientTeam(client));
}

void Rage_Delay(int client, const char[] ability, ConfigData cfg)
{
	// Counts uses, so an older wait can tell that a newer one replaced it
	int uses = cfg.GetInt("uses") + 1;
	cfg.SetInt("uses", uses);
	
	DataPack pack;
	CreateDataTimer(cfg.GetFloat("delay", 2.0), Timer_Delay, pack, TIMER_FLAG_NO_MAPCHANGE);
	pack.WriteCell(GetClientUserId(client));
	pack.WriteCell(BossLife[client]);
	pack.WriteCell(uses);
	pack.WriteString(ability);
}

Action Timer_Delay(Handle timer, DataPack pack)
{
	pack.Reset();
	int client = GetClientOfUserId(pack.ReadCell());
	if(!client || pack.ReadCell() != BossLife[client] || !IsPlayerAlive(client))
		return Plugin_Continue;
	
	int uses = pack.ReadCell();
	char ability[64];
	pack.ReadString(ability, sizeof(ability));
	
	BossData boss = FF2R_GetBossData(client);
	if(!boss)
		return Plugin_Continue;
	
	AbilityData cfg = boss.GetAbility(ability);
	if(cfg && (!cfg.GetBool("restart", true) || cfg.GetInt("uses") == uses))
		DoSlots(client, cfg, "low", "high");
	
	return Plugin_Continue;
}

void HoldPlayer(int client, float duration)
{
	delete HoldTimer[client];
	HoldTimer[client] = CreateTimer(duration, Timer_ReleaseHold, client);
	
	SetEntityMoveType(client, MOVETYPE_NONE);
	TF2Tools_AddCondition(client, TFCond_FreezeInput, duration);
}

Action Timer_ReleaseHold(Handle timer, int client)
{
	HoldTimer[client] = null;
	EndHold(client);
	return Plugin_Continue;
}

void ReleaseHold(int client)
{
	if(HoldTimer[client])
	{
		delete HoldTimer[client];
		EndHold(client);
	}
}

void EndHold(int client)
{
	if(IsClientInGame(client))
	{
		TF2Tools_RemoveCondition(client, TFCond_FreezeInput);
		if(IsPlayerAlive(client) && GetEntityMoveType(client) == MOVETYPE_NONE)
			SetEntityMoveType(client, MOVETYPE_WALK);
	}
}

// Reads "condition ; duration ; condition ; duration"
void AddConditions(int client, const char[] list, int inflictor)
{
	char buffers[32][16];
	int count = ExplodeString(list, ";", buffers, sizeof(buffers), sizeof(buffers[]));
	for(int i; i + 1 < count; i += 2)
	{
		TF2Tools_AddCondition(client, view_as<TFCond>(StringToInt(buffers[i])), StringToFloat(buffers[i + 1]), inflictor);
	}
}
