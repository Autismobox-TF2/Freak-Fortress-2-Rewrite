/*
	Parts that change what players hold and can do with it.
	The other parts are in the other ff2r_..._abilities plugins. Together they build an ability, whichever plugin they are from.
	
	The "rage_target_..." abilities pick the boss's target, and other parts work on it.
	Abilities in the same slot activate in no particular order. Use different slots when the order matters.
	
	Parts that affect players have a setting for each group: "boss", "target", "enemies" and "allies".
	Most of these also have "aimed enemy", "nearest enemy" and "random enemy": groups of one enemy, within "distance".
	Groups that are left out are not affected. The boss is not one of the allies.
	"distance" is how close to the boss enemies and allies have to be. If left blank, there is no limit.
	"angle" is how far from the boss's crosshair enemies and allies can be, in degrees. Needs line of sight. No max angle if left blank.
	"targets" chooses players and places in more detail, such as the 2 enemies closest to where the boss looks. See docs/targets.md.
	
	"rage_target_copy_weapons"	// Copies the target's weapons
	{
		"slot"			"0"		// Ability slot
		"melee"			"false"	// If to also copy the melee weapon
		"tools"			"false"	// If to also copy an Engineer's PDAs and toolbox
		"class"			"true"	// If to copy the target's class. Keeps the boss's model
		"delay"			"1.0"	// Attack delay
		"target"		"true"	// If to copy the target
		"enemies"		"false"	// If to copy a random one of the enemies in range
		"allies"		"false"	// If to copy a random ally in range
		"aimed enemy"	"false"	// If to copy the enemy under the crosshair
		"nearest enemy"	"false"	// If to copy the nearest enemy
		"random enemy"	"false"	// If to copy a random enemy
		"distance"		""		// Max distance of enemies and allies
		"targets"		""		// Section that chooses the players instead of these settings, see docs/targets.md
		
		"plugin_name"	"ff2r_weapon_abilities"
	}
	
	"rage_disarm"	// Removes weapons
	{
		"slot"			"0"			// Ability slot
		"slots"			"0 ; 1"		// Weapon slots to remove. 0 is primary, 1 is secondary, 2 is melee
		"random"		"0"			// Amount of random slots to remove. 0 removes all of them
		"duration"		"0.0"		// Time before they get their weapons back. 0 means never
		"boss"			"false"		// If to affect the boss
		"target"		"false"		// If to affect the target
		"enemies"		"true"		// If to affect enemies
		"allies"		"false"		// If to affect allies
		"aimed enemy"	"false"		// If to affect the enemy under the crosshair
		"nearest enemy"	"false"		// If to affect the nearest enemy
		"random enemy"	"false"		// If to affect a random enemy
		"distance"		"500.0"		// Max distance of enemies and allies
		"targets"		""			// Section that chooses the players instead of these settings, see docs/targets.md
		
		"plugin_name"	"ff2r_weapon_abilities"
	}
	
	"rage_block_weapon"	// Blocks a weapon slot for a while
	{
		"slot"			"0"			// Ability slot
		"weapon"		"0"			// Weapon slot to block (0=Primary, 1=Secondary, 2=Melee)
		"duration"		"10.0"		// Duration
		"boss"			"false"		// If to block it for the boss
		"target"		"true"		// If to block it for the target
		"enemies"		"false"		// If to block it for enemies
		"allies"		"false"		// If to block it for allies
		"aimed enemy"	"false"		// If to block it for the enemy under the crosshair
		"nearest enemy"	"false"		// If to block it for the nearest enemy
		"random enemy"	"false"		// If to block it for a random enemy
		"distance"		""			// Max distance of enemies and allies
		"targets"		""			// Section that chooses the players instead of these settings, see docs/targets.md
		
		"plugin_name"	"ff2r_weapon_abilities"
	}
	
	"rage_ammo"	// Sets the ammo and metal of players
	{
		"slot"			"0"			// Ability slot
		"primary"		""			// Primary ammo. No change if left blank
		"secondary"		""			// Secondary ammo. No change if left blank
		"metal"			"200"		// Metal. No change if left blank
		"add"			"false"		// If to add to the current amounts. Replaces them if false
		"boss"			"true"		// If to change the boss
		"target"		"false"		// If to change the target
		"enemies"		"false"		// If to change enemies
		"allies"		"false"		// If to change allies
		"aimed enemy"	"false"		// If to change the enemy under the crosshair
		"nearest enemy"	"false"		// If to change the nearest enemy
		"random enemy"	"false"		// If to change a random enemy
		"distance"		""			// Max distance of enemies and allies
		"targets"		""			// Section that chooses the players instead of these settings, see docs/targets.md
		
		"plugin_name"	"ff2r_weapon_abilities"
	}
	
	"rage_class"	// Changes the class of players. Keeps their health. Bosses and minions keep their weapons
	{
		"slot"			"0"			// Ability slot
		"class"			"heavy"		// Class name
		"duration"		"0.0"		// Duration. Restores their class, and weapons if they aren't bosses (0=Never)
		"boss"			"true"		// If to change the boss
		"target"		"false"		// If to change the target
		"enemies"		"false"		// If to change enemies
		"allies"		"false"		// If to change allies
		"aimed enemy"	"false"		// If to change the enemy under the crosshair
		"nearest enemy"	"false"		// If to change the nearest enemy
		"random enemy"	"false"		// If to change a random enemy
		"distance"		""			// Max distance of enemies and allies
		"targets"		""			// Section that chooses the players instead of these settings, see docs/targets.md
		
		"plugin_name"	"ff2r_weapon_abilities"
	}
	
	"rage_restore_loadout"	// Resets the boss's class, model or weapons to the config. Keeps health and lives
	{
		"slot"			"0"		// Ability slot
		"class"			"true"	// If to reset the class
		"model"			"true"	// If to reset the model
		"weapons"		"true"	// If to give the weapons back
		
		"plugin_name"	"ff2r_weapon_abilities"
	}
	
	"special_arms"	// Changes the boss's viewmodel arms
	{
		"model"			"models/weapons/c_models/c_scout_arms.mdl"	// Arms model
		"classname"		""											// Weapon classname that uses these arms. All weapons if left blank
		
		"plugin_name"	"ff2r_weapon_abilities"
	}
	
	"rage_give_weapon"	// Gives players a weapon
	{
		"slot"			"0"								// Ability slot
		"classname"		"tf_weapon_compound_bow"		// Weapon classname
		// "name" is the old name of "classname" and still works
		"attributes"	"2 ; 3.0 ; 6 ; 0.5 ; 37 ; 0.0"	// Weapon attributes (Values can be formulas)
		"weapon slot"	"0"								// Weapon slot to replace. Based on the classname if left blank. -2 replaces all weapons
		"index"			"1005"							// Weapon index
		"level"			"101"							// Weapon level
		"quality"		"5"								// Weapon quality
		"preserve"		"true"							// If to keep the weapon's default attributes
		"rank"			"19"							// Weapon strange rank
		"clip"			"1"								// Weapon clip. A full one if left blank (Can be a formula)
		"ammo"			"n"								// Weapon ammo (Can be a formula). n is the number of living enemies of whoever gets the weapon
		"maxammo"		"5"								// Max ammo, for formulas
		"show"			"true"							// If others can see the weapon. Always visible in first person
		"worldmodel"	""								// Weapon model. Only shows in first person if it has the bone weapon_bone
		"alpha"			"255"							// Weapon alpha
		"red"			"255"							// Weapon color
		"green"			"255"							// Weapon green
		"blue"			"255"							// Weapon blue
		"class"			""								// Class to give the weapon as
		"force switch"	"false"							// If to switch even when the game would refuse it. Switches normally if false
		"lifetime"		""								// Weapon lifetime. Doesn't replace the current weapon if set
		"boss"			"true"							// If to give it to the boss
		"target"		"false"							// If to give it to the target
		"enemies"		"false"							// If to give it to enemies. Use "rage_class" with "duration" to return their own weapons
		"allies"		"false"							// If to give it to allies
		"aimed enemy"	"false"							// If to give it to the enemy under the crosshair
		"nearest enemy"	"false"							// If to give it to the nearest enemy
		"random enemy"	"false"							// If to give it to a random enemy
		"distance"		""								// Max distance of enemies and allies
		"targets"		""								// Section that chooses the players instead of these settings, see docs/targets.md
		
		"plugin_name"	"ff2r_weapon_abilities"
	}

	"rage_weapon_steal"	// Lets the boss pick up and use dropped weapons
	{
		"slot"			"0"	// Ability slot
		
		"pickups"		"true"										// Can passively pick up weapons
		"classswap"		"true"										// If to swap to the correct class
		"animswap"		"true"										// If to swap animations to the correct class
		"hands"			"models/weapons/c_models/c_scout_arms.mdl"	// Arm model for the class swap. Uses the default model if left blank
		
		"plugin_name"	"ff2r_weapon_abilities"
	}


	"special_razorback_shield"	// A Razorback that absorbs damage until it breaks
	{
		"secondary"		"false"	// Use secondary weapon slot instead of primary
		"durability"	"2250"	// Damage that can be absorbed before breaking
		
		"plugin_name"	"ff2r_weapon_abilities"
	}

	"special_danmaku_soul"	// Changes class and weapons during the round. For projectile bosses
	{
		"projectiles"	"true"		// If to remove all owned projectiles on swap
		"killmelee"		"sawblade"	// Kill feed for melee
		"killrange"		"firedeath"	// Kill feed for ranged
		"rageonkill"	"5.0"		// RAGE gain on kill
		"critmulti"		"0.5"		// Crit damage multiplier

		"classes"	// Class to randomly swap to and their model. Uses bonemerge if the model is blank
		{
			"soldier"	""
			"medic"		""
		}

		"weapons"	// Weapons to swap to, either randomly or based on class
		{
			"0"
			{
				"1"
				{
					"name"	"tf_weapon_rocketlauncher"
					"index"	"205"
				}
			}
			"2"
			{
				"medic"
				{
					"name"	"tf_weapon_knife"
					"index"	"1003"
				}
			}
		}

		"difficulty"	// Difficulty levels and modifiers to weapons
		{
			"basediff"	"1"		// Default starting difficulty
			"tracker"	"1"		// Raise and decrease difficulty per map with wins/losses (2 for mapless)

			"1"
			{
				"name"		"Normal"	// Display difficulty (support languages)
				"name_en"	"Normal"
				"health"	"1.0"	// Health multiplier

				"tf_weapon_rocketlauncher"
				{
					"attributes"
					{
						"fire rate bonus"	"0.9"
					}
				}
			}
			"2"
			{
				"name"		"Hard"
				"name_en"	"Hard"

				"tf_weapon_rocketlauncher"
				{
					"attributes"
					{
						"fire rate bonus"	"0.8"
					}
				}
			}
		}
		
		"plugin_name"	"ff2r_weapon_abilities"
	}


	"sound_danmaku_difficulty"
	{
		"mvm/mvm_warning.wav"	""
	}


	"rage_danmaku_resupply"	// Gives new weapons and can raise the difficulty
	{
		"slot"			"0"			// Ability slot
		"difficulty"	"0"			// Difficulty increase
		"section"		"weapons"	// Section in special_danmaku_soul to give weapons
		"reequip"		"15.0"		// Equip again after time
		
		"plugin_name"	"ff2r_weapon_abilities"
	}


	"sound_danmaku_resupply"
	{
		"vo/medic_taunts08.mp3"		"medic"
		"vo/soldier_taunts16.mp3"	"soldier"
	}


	"special_danmaku_changes"	// Changes the weapon attributes of players
	{
		// If a weapon is found, it will override the specific attribute (over FF2 weapon changes)
		// If "strip" is on, it will remove ALL attributes including FF2 weapon changes
		"CWX"	// Weapons from Custom Weapons X
		{
		}
		"Indexes"	// Weapons by item index
		{
		}
		"Classnames"	// Weapons by classname
		{
		}
		
		"plugin_name"	"ff2r_weapon_abilities"
	}


	"special_danmaku_killtrack"	// Tracks the boss's kills between rounds
	{
		"plugin_name"	"ff2r_weapon_abilities"
	}
*/

#include <sourcemod>
#include <sdkhooks>
#include <sdktools>
#include <tf2_stocks>
#include <morecolors>
#include <adt_trie_sort>
#include <cfgmap>
#undef REQUIRE_EXTENSIONS
#undef REQUIRE_PLUGIN
#include <ff2r>

#pragma semicolon 1
#pragma newdecls required

#define PLUGIN_VERSION	"Custom"

#define MAXTF2PLAYERS	MAXPLAYERS+1

#include "freak_fortress_2/tf2tools.sp"
#include "freak_fortress_2/boss_config.sp"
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
#include "freak_fortress_2/abilities/danmaku_changes.sp"
#include "freak_fortress_2/abilities/danmaku_projectiles.sp"
#include "freak_fortress_2/abilities/danmaku_records.sp"
#include "freak_fortress_2/abilities/danmaku_soul.sp"
#include "freak_fortress_2/abilities/weapon_steal.sp"

GlobalForward EquippedForward;
Handle SDKGiveNamedItem;
Handle SDKSetSpeed;

int BossLife[MAXTF2PLAYERS];	// Changes whenever a boss is removed, so old timers can tell

enum struct WeaponChange
{
	int Client;
	int Slot;	// Slot that "rage_disarm" emptied, or -1
	int Boss;
	char Ability[64];	// The "rage_give_weapon" that gave a weapon
}

ArrayList WeaponChanges;	// What abilities did to weapons at WeaponChangesAt
float WeaponChangesAt;

TFClassType ClassOld[MAXTF2PLAYERS];	// Class to go back to, unknown when it didn't change
int ClassBy[MAXTF2PLAYERS];
Handle ClassTimer[MAXTF2PLAYERS];

int BlockedSlot[MAXTF2PLAYERS];
float BlockedUntil[MAXTF2PLAYERS];

Handle DisarmTimer[MAXTF2PLAYERS];

public Plugin myinfo =
{
	name		=	"Freak Fortress 2: Overtime - Weapon Abilities",
	author		=	"Batfoxkid, Autismobox",
	description	=	"Parts that change what players hold and can do with it",
	version		=	PLUGIN_VERSION,
	url			=	"https://github.com/Autismobox-TF2/Freak-Fortress-2-Overtime"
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
	LoadTranslations("ff2_rewrite.phrases");
	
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
	WeaponSteal_PluginStart();
	DanmakuChanges_PluginStart();
	DanmakuRecords_PluginStart();
	DanmakuSoul_PluginStart();

	for(int client = 1; client <= MaxClients; client++)
	{
		if(IsClientInGame(client))
			OnClientPutInServer(client);
	}

	Subplugin_PluginStart();
}

void FF2R_PluginLoaded()
{
	Subplugin_CreateBosses();
}

public void OnMapStart()
{
	DanmakuProjectiles_MapStart();
}

public void OnMapEnd()
{
	DanmakuRecords_MapEnd();
	
	for(int client = 1; client <= MaxClients; client++)
	{
		ForgetChanges(client);
		delete DisarmTimer[client];
	}
}

public void OnClientPutInServer(int client)
{
	WeaponSteal_PutInServer(client);
	DanmakuSoul_PutInServer(client);
	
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
	WeaponSteal_Disconnect(client);
	ForgetChanges(client);
	delete DisarmTimer[client];
}

public void FF2R_OnBossPrecached(BossData boss, bool enabled, int index)
{
	if(enabled)
	{
		DanmakuSoul_BossPrecached(boss);
		DanmakuRecords_BossPrecached(boss);
	}
}

public void FF2R_OnBossCreated(int client, BossData cfg, bool setup)
{
	// From before this player was the boss
	delete DisarmTimer[client];
	
	WeaponSteal_BossCreated(client, cfg);
	DanmakuSoul_BossCreated(client, cfg, setup);
	DanmakuRecords_BossCreated(client, cfg);
	DanmakuChanges_BossCreated(client, cfg, setup);
	DanmakuProjectiles_BossCreated();
}

public void FF2R_OnBossEquipped(int client, bool weapons)
{
	WeaponSteal_BossEquipped(client, weapons);
	DanmakuSoul_BossEquipped(client, weapons);
}

public Action FF2R_OnPickupDroppedWeapon(int client, int weapon)
{
	return WeaponSteal_PickupDroppedWeapon(client, weapon);
}

public void OnEntityCreated(int entity, const char[] classname)
{
	DanmakuChanges_EntityCreated(entity, classname);
	DanmakuProjectiles_EntityCreated(entity, classname);
	DanmakuRecords_EntityCreated(entity, classname);
}

public Action OnClientCommandKeyValues(int client, KeyValues kv)
{
	char command[64];
	kv.GetSectionName(command, sizeof(command));
	return WeaponSteal_CommandKeyValues(client, command) ? Plugin_Handled : Plugin_Continue;
}

public void FF2R_OnBossRemoved(int client)
{
	BossLife[client]++;
	WeaponSteal_BossRemoved(client);
	DanmakuSoul_BossRemoved(client);
	DanmakuChanges_BossRemoved(client);
	DanmakuRecords_BossRemoved(client);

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
	if(!StrContains(ability, "rage_danmaku_resupply", false))
	{
		DanmakuSoul_Resupply(client, ability, cfg);
		return;
	}
	
	if(!StrContains(ability, "rage_weapon_steal", false))
	{
		WeaponSteal_Rage(client);
		return;
	}
	
	if(!StrContains(ability, "rage_give_weapon", false))
	{
		Rage_GiveWeapon(client, ability, cfg);
		return;
	}
	
	if(!StrContains(ability, "rage_target_copy_weapons", false))
	{
		int target = GetOnePlayer(client, cfg);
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
		RestoreLoadout(client, cfg.GetBool("class", true), cfg.GetBool("model", true), cfg.GetBool("weapons", true));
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
	DanmakuChanges_LibraryAdded(name);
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
	DanmakuChanges_LibraryRemoved(name);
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
		WeaponSteal_PlayerDeath(client);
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
			{
				FF2R_UpdateBossAttributes(target);
			}
			else if(FF2R_GetClientMinion(target))
			{
				if(SDKSetSpeed)
					SDKCall(SDKSetSpeed, target);
			}
			else
			{
				// FF2R takes the model away when a player gets their weapons
				char model[PLATFORM_MAX_PATH];
				GetEntPropString(target, Prop_Send, "m_iszCustomModel", model, sizeof(model));
				bool animations = view_as<bool>(GetEntProp(target, Prop_Send, "m_bUseClassAnimations"));
				
				int health = GetClientHealth(target);
				TF2Tools_RegeneratePlayer(target);
				SetEntityHealth(target, health);
				
				if(model[0])
				{
					SetVariantString(model);
					AcceptEntityInput(target, animations ? "SetCustomModelWithClassAnimations" : "SetCustomModel");
				}
				
				ChangeWeaponsAgain(target);
			}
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
	for(int group; group < Group_MAX; group++)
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
				RememberWeaponChange(target, order[a]);
			}
			
			SwitchToFirstWeapon(target);
			
			if(duration > 0.0 && (target == client || !FF2R_GetBossData(target)))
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
	if(!IsPlayerAlive(client))
		return Plugin_Continue;
	
	if(FF2R_GetBossData(client))
	{
		RestoreLoadout(client, false, false, true);
	}
	else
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
			
			RememberWeaponChange(players[i], -1, client, ability);
		}
	}
}

void RememberWeaponChange(int client, int slot, int boss = 0, const char[] ability = "")
{
	if(WeaponChangesAt != GetGameTime())
	{
		WeaponChangesAt = GetGameTime();
		delete WeaponChanges;
		WeaponChanges = new ArrayList(sizeof(WeaponChange));
	}
	
	WeaponChange change;
	change.Client = client;
	change.Slot = slot;
	change.Boss = boss;
	strcopy(change.Ability, sizeof(change.Ability), ability);
	WeaponChanges.PushArray(change);
}

// The abilities of a rage run in any order, so "rage_class" can come after "rage_give_weapon" and "rage_disarm"
void ChangeWeaponsAgain(int client)
{
	if(!WeaponChanges || WeaponChangesAt != GetGameTime())
		return;
	
	WeaponChange change;
	int length = WeaponChanges.Length;
	for(int i; i < length; i++)
	{
		WeaponChanges.GetArray(i, change);
		if(change.Client != client)
			continue;
		
		if(change.Slot != -1)
		{
			TF2_RemoveWeaponSlot(client, change.Slot);
			SwitchToFirstWeapon(client);
			continue;
		}
		
		BossData boss = FF2R_GetBossData(change.Boss);
		if(!boss)
			continue;
		
		AbilityData cfg = boss.GetAbility(change.Ability);
		if(cfg)
			GiveWeapon(client, cfg, change.Ability);
	}
}

void SwitchToFirstWeapon(int client)
{
	for(int slot; slot < 3; slot++)
	{
		int weapon = GetPlayerWeaponSlot(client, slot);
		if(weapon != -1)
		{
			SetEntPropEnt(client, Prop_Send, "m_hActiveWeapon", weapon);
			break;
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
void RestoreLoadout(int client, bool resetClass, bool resetModel, bool weapons)
{
	BossData boss = FF2R_GetBossData(client);
	int health = GetClientHealth(client);
	
	TF2Tools_RemoveCondition(client, TFCond_Cloaked);
	TF2Tools_RemoveCondition(client, TFCond_Zoomed);
	TF2Tools_RemoveCondition(client, TFCond_Slowed);
	TF2Tools_RemovePlayerDisguise(client);
	if(weapons)
		TF2_RemoveAllItems(client);
	
	// Rewrite replaced the name of the class by its number
	TFClassType class = view_as<TFClassType>(boss.GetInt("class"));
	if(resetClass && class != TFClass_Unknown)
		TF2_SetPlayerClass(client, class, _, !GetEntProp(client, Prop_Send, "m_iDesiredPlayerClass"));
	
	int i, entity;
	bool cosmetics = boss.GetBool("cosmetics", false);
	while(weapons && TF2U_GetWearable(client, entity, i))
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
	
	if(resetModel)
	{
		char model[PLATFORM_MAX_PATH];
		boss.GetString("model", model, sizeof(model));
		SetVariantString(model);
		AcceptEntityInput(client, "SetCustomModelWithClassAnimations");
	}
	
	bool equip = true;
	StringMapSnapshot snap = boss.Snapshot();
	int entries = snap.Length;
	for(i = 0; weapons && i < entries; i++)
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
	Call_PushCell(weapons);
	Call_Finish();
}
