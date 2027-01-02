/*
	"rage_cloneattack"	// Brings dead players back as minions
	{
		"slot"				"0"			// Ability slot
		"amount"			"n/3 + 1"	// Amount of clones to summon
		"die on boss death"	"true"		// If clones die when the boss dies
		"allow bosses"		"false"		// Allow bosses to become minions (in the process the boss becomes normal player)
		"rival"				"false"		// Whether players will spawn on ally or rival team
		"move to spawn"		"false"		// Whether player should be moved to spawnroom
		"low prio"			"false"		// If clones can be resummoned while still alive and bypasses "allow bosses" (if true, does not resummon other low prio)
		"high prio"			"false"		// If the clone is NOT considered a minion
		"weapons only"		"false"		// If the clone is NOT considered a boss (will use config to setup, then removed after)

		"character"	// Boss config of the clones
		{
			// Boss Config
		}
		
		"plugin_name"		"ff2r_default_abilities"
	}
	
	
	"rage_explosive_dance"	// Explosions around the boss
	{
		"slot"			"0"		// Ability slot
		"initial"		"0.15"	// Initial delay before explosions
		"delay"			"0.12"	// Delay between ticks
		"count"			"35"	// Amount of ticks
		"taunt"			"true"	// Force taunt on first explosion
		
		"amount"		"5"		// Amount of explosions per a tick
		"damage"		"180.0"	// Explosion damage force
		"distance"		"350.0"	// Max spawn distance from the boss
		"magnitude"		"280"	// Explosion magnitude
		"radius"		"200"	// Explosion radius
		
		"plugin_name"	"ff2r_default_abilities"
	}
	
	
	"rage_instant_teleport"	// Teleports to a random player
	{
		"slot"			"0"		// Ability slot
		"friendly"		"false"	// If to prefer teleporting to allies
		"stun"			"2.0"	// Self stun time
		"slowdown"		"0.0"	// Stun slowdown
		"flags"			"97"	// Stun flags
		// 1: Slows movement
		// 2: Bonk stun, with stars
		// 4: Limits movement
		// 8: Cheer sound
		// 32: No sound or effect
		// 64: Third person view and no weapon
		// 128: Ghost effect
		// 256: Stun sound
		"sound"			"false"	// Stun sound
		"particle"		""		// Stun particle effect
		
		"plugin_name"	"ff2r_default_abilities"
	}
	
	
	"rage_tradespam"	// Covers screens with pictures at an increasing speed
	{	
		"slot"			"0"									// Ability slot
		"path"			"freak_fortress_2/demopan/trade_"	// Filepath (Numbers are added to the end with the count)
		"duration"		"6.0"								// Overlay duration
		"blind"			"0"									// If to blind the player (1 = Last Only, 2 = All)
		"muffle"		"1"									// If to confuse the player (1 = Last Only, 2 = All)
		"boss"			"false"								// If to show them to the boss
		"target"		"false"								// If to show them to the target
		"enemies"		"true"								// If to show them to enemies
		"allies"		"false"								// If to show them to allies
		"nearest enemy"	"false"								// If to show them to the nearest enemy
		"random enemy"	"false"								// If to show them to a random enemy. Another one with each picture
		"aimed enemy"	"false"								// If to show them to the enemy under the crosshair
		"distance"		"600.0"								// Max distance. No max range if removed, but Batfoxkid's version reaches nobody then
		"targets"		""									// Section that chooses the players instead of these settings, see docs/targets.md
		
		"count"			"12"		// Amount of phases
		"delay"			"1.0 / n"	// Delay between phases (n is phase here)
		
		"plugin_name"	"ff2r_default_abilities"
	}
	
	"sound_tradespam"
	{
		"ui/notification_alert.wav"
		{
			"mode"		"2"
			"channel"	"0"
			"volume"	"1.0"
		}
	}
	
	
	"rage_matrix_attack"	// Slows down time. Attacks dash to an enemy and hit them
	{
		"slot"			"0"			// Ability slot
		"timescale"		"0.1"		// Server timescale. 1.0 leaves it alone
		"duration"		"6.0"		// Ability duration (Timescale taken into account)
		"initial"		"0.5"		// Initial delay between strikes (Timescale taken into account)
		"delay"			"2.0"		// Delay between strikes (Timescale taken into account)
		"speed"			"2012.0"	// Strike push force
		"distance"		"1500.0"	// Max strike distance
		"damage"		"850.0"		// Strike damage
		"particle"		"scout_dodge_blue"	// Particle effect on the boss. No effect if left blank. Uses the dodge trail of the boss's team if removed
		
		"plugin_name"	"ff2r_default_abilities"
	}
	
	"sound_time_speedup"
	{
		"replay/exitperformancemode.wav"	""
	}
	"sound_time_speeddown"
	{
		"replay/enterperformancemode.wav"	""
	}
	
	
	"rage_new_weapon"	// Gives a weapon
	{
		"slot"			"0"								// Ability slot
		"classname"		"tf_weapon_compound_bow"		// Weapon classname
		// "name" is the old name of "classname" and still works
		"attributes"	"2 ; 3.0 ; 6 ; 0.5 ; 37 ; 0.0"	// Weapon attributes (Values can be formulas)
		"weapon slot"	"0"								// Weapon slot (Auto detects if removed)
		"index"			"1005"							// Weapon index
		"level"			"101"							// Weapon level
		"quality"		"5"								// Weapon quality
		"preserve"		"true"							// Preserve weapon attributes
		"rank"			"19"							// Weapon strange rank
		"clip"			"1"								// Weapon clip. A full one if left blank
		"ammo"			"n"								// Weapon ammo. n is the number of living enemies
		"maxammo"		"5"								// Max ammo, for formulas
		"show"			"true"							// If others can see the weapon. Always visible in first person
		"worldmodel"	""								// Weapon model. Only shows in first person if it has the bone weapon_bone
		"alpha"			"255"							// Weapon alpha
		"red"			"255"							// Weapon red
		"green"			"255"							// Weapon green
		"blue"			"255"							// Weapon blue
		"class"			""								// Override class setup
		"force switch"	"false"							// If to switch even when the game would refuse it. Switches normally if false
		"lifetime"		""								// Weapon lifetime (Won't replace weapon slot if used)
		
		"plugin_name"	"ff2r_default_abilities"
	}
	
	
	"rage_overlay"	// Shows an overlay to enemies
	{
		"slot"			"0"									// Ability slot
		"path"			"freak_fortress_2/demopan/trade_12"	// Filepath
		"duration"		"6.0"								// Overlay duration
		"blind"			"false"								// If to blind the player (For full-screen overlays)
		"muffle"		"true"								// If to confuse the player (For majority screen blocking overlays)
		"distance"		"600.0"								// Max distance. No max range if removed, but Batfoxkid's version reaches nobody then
		
		"plugin_name"	"ff2r_default_abilities"
	}
	
	
	"rage_stun"	// Stuns nearby enemies
	{
		"slot"			"0"			// Ability slot
		"delay"			"0.1"		// Ability delay
		"duration"		"2.25"		// Stun duration of a player with 150 health. "scaling" changes it for other players
		"distance"		"800.0"		// Stun radius
		"flags"			"97"		// Stun flags
		// 1: Slows movement
		// 2: Bonk stun, with stars
		// 4: Limits movement
		// 8: Cheer sound
		// 32: No sound or effect
		// 64: Third person view and no weapon
		// 128: Ghost effect
		// 256: Stun sound
		"slowdown"		"0.34"		// Stun slowdown
		"sound"			"false"		// Stun sound
		"particle"		"yikes_fx"	// Stun particle effect. No effect if left blank
		"uber"			"0"			// Penerate Uber (1 = Uber, 2 = Quick-Fix, 3 = Both)
		"friendly"		""			// Friendly fire (Auto detects if removed)
		"basejumper"	"false"		// Removes base jumper effect
		"add"			"0.75"		// Duration added per player hit
		"max"			"6.0"		// Max stun duration, before "scaling"
		"solo"			"2.5"		// Stun duration on single hit
		"scaling"		"true"		// If health and damage resistance shorten the stun. 15% shorter at 300 health, up to 38% from 525, 10% longer at 50. Marked for death adds 35%. Always the same duration if false
		
		"plugin_name"	"ff2r_default_abilities"
	}
	
	
	"rage_stunsg"	// Disables nearby buildings
	{
		"slot"			"0"			// Ability slot
		"delay"			"0.1"		// Ability delay
		"duration"		"5.0"		// Stun duration of a level 1 building. "scaling" changes it for other buildings
		"distance"		"800.0"		// Stun radius
		"health"		"0.6"		// Building health multiplier
		"ammo"			"0.5"		// Building ammo/metal multiplier
		"rocket"		"0.4"		// Sentry rocket multiplier
		"particle"		"yikes_fx"	// Stun particle effect. No effect if left blank
		"building"		"1"			// Building types (1=Sentry, 2=Dispenser, 3=Teleporter, 4=Sentry and Dispenser, 5=Sentry and Teleporter, 6=Dispenser and Teleporter, 7=All)
		"friendly"		""			// Friendly fire (Auto detects if removed)
		"add"			"1.0"		// Duration added per building hit
		"max"			"10.0"		// Max stun duration, before "scaling"
		"solo"			"5.75"		// Stun duration on single hit
		"scaling"		"true"		// If the level changes the stun duration. 10% longer at level 2, 20% at level 3, 20% shorter for mini-sentries. Always the same duration if false
		
		"plugin_name"	"ff2r_default_abilities"
	}
	
	
	"rage_uber"	// Makes the boss invulnerable
	{
		"slot"			"0"		// Ability slot
		"duration"		"10.0"	// Base uration
		
		"plugin_name"	"ff2r_default_abilities"
	}
	
	
	"spawn_many_objects_on_death"	// Drops pickups when the boss dies
	{
		"model"			"models/player/saxton_hale/w_easteregg.mdl"	// Pickup model
		"skin"			"1"											// Model skin
		"amount"		"4"											// Pickup count
		"distance"		"30.0"										// Spawn position offset upwards
		
		"plugin_name"	"ff2r_default_abilities"
	}
	
	
	"spawn_many_objects_on_kill"	// Drops pickups from players the boss kills
	{
		"model"			"models/player/saxton_hale/w_easteregg.mdl"	// Pickup model
		"skin"			"1"											// Model skin
		"amount"		"n / 3"										// Pickup count
		"distance"		"30.0"										// Spawn position offset upwards
		
		"plugin_name"	"ff2r_default_abilities"
	}
	
	
	"special_anchor"	// Crouching gives the boss knockback resistance
	{
		"basic"			"0.5"	// Crouch time before gaining knockback resistance
		"full"			"3.5"	// Crouch time before gaining stun & airblast resistance
		"speed"			"175.0"	// Movement speed while crouching (Capped at 173 HU/s by default TF2). Below 0 doesn't change it
		
		"plugin_name"	"ff2r_default_abilities"
	}
	
	
	"special_cbs_multimelee"	// Switches to a random melee weapon on kill
	{
		// Weapon indexes
		"1"				"171"
		"2"				"193"
		"3"				"232"
		"4"				"401"
		
		"plugin_name"	"ff2r_default_abilities"
	}
	
	
	"special_democharge"	// Shield charge that uses rage
	{
		"slot"			"0"		// Charge slot
		"button"		"13"	// Button type (11=M2, 13=Reload, 25=M3)
		"minimum"		"10.0"	// Minimum charge amount
		"maximum"		"90.0"	// Maximum charge amount
		"rage"			"1.0"	// Charge to drain if within minimum and maximum
		
		"plugin_name"	"ff2r_default_abilities"
	}
	
	
	"special_dissolve"	// Killed players dissolve
	{
		"plugin_name"	"ff2r_default_abilities"
	}
	
	
	"special_dropprop"	// Killed players drop a prop
	{
		"model"				"models/freak_fortress_2/demopan/giant_shako.mdl"	// Model
		"remove ragdolls"	"true"												// Remove ragdoll
		"duration"			"120.0"												// Prop lifetime
		
		"plugin_name"		"ff2r_default_abilities"
	}
	
	
	// "model_projectile_replace" is the old version of this and still works. It only has a model for each classname
	"special_projectile_model"	// Changes the model of the boss's projectiles
	{
		"tf_projectile_pipe"	// Classname of a projectile
		{
			"model"		"models/player/saxton_hale/w_easteregg.mdl"	// Model
			"hitbox"	"true"										// If to replace hitbox
			"scale"		"1.0"										// Size
		}
		
		"all"	// All other projectiles
		{
			"model"		"models/props_halloween/eyeball_projectile.mdl"
		}
		"plugin_name"			"ff2r_default_abilities"
	}
	
	
	"special_mobility"	// Super Jump or teleport by holding and releasing a button. Use other names for up to two, such as "special_mobility_teleport"
	{
		"slot"				"1"						// Charge slot (Only used for sound_ability)
		"options"			"1"						// Mobility flags (1=Super Jump, 2=Teleport)
		"button"			"11"					// Button type (11=M2, 13=Reload, 25=M3)
		"charge"			"1.5"					// Time to fully charge
		"cooldown"			"5.0"					// Cooldown after use
		"delay"				"5.0"					// Delay before first use
		"upward"			"750 + (n * 3.25)"		// Super Jump upward velocity set (n=0.0 ~ 100.0)
		"forward"			"1.0 + (n * 0.00275)"	// Super Jump forward velocity multi (n=0.0 ~ 100.0)
		"emergency"			"2000.0"				// Super Jump upward velocity added when touching a hazard
		"stun"				"2.0"					// Teleport stun duration
		"flags"				"97"					// Teleport stun flags
		// 1: Slows movement
		// 2: Bonk stun, with stars
		// 4: Limits movement
		// 8: Cheer sound
		// 32: No sound or effect
		// 64: Third person view and no weapon
		// 128: Ghost effect
		// 256: Stun sound
		"slowdown"			"1.0"					// Teleport stun slowdown
		"sound"				"false"					// Teleport stun sound
		"particle"			""						// Teleport stun particle effect
		"reset on attack"	"false"					// Reset charge on attack
		"targets"			"3"						// Teleport targets (1=Teammates, 2=Enemies)
		
		"plugin_name"		"ff2r_default_abilities"
	}
	
	"sound_ability"
	{
		"vo/null.mp3"	"1"
	}
	
	"special_noanims"	// Changes how a custom model is animated
	{
		"custom model animation"	"false"	// Playermodel plays animations
		"custom model rotates"		"true"	// Playermodel rotates
		
		"plugin_name"				"ff2r_default_abilities"
	}
	
	
	"special_weighdown"	// Look down and crouch in midair to fall fast
	{
		"slot"			"2"			// Charge slot (Only used for sound_ability)
		"delay"			"3.0"		// Airtime before being able to use
		"gravity"		"6.0"		// Weighdown gravity
		"velocity"		"1000.0"	// Downward velocity
		
		"plugin_name"	"ff2r_default_abilities"
	}
	
	"sound_ability"
	{
		"vo/null.mp3"	"2"
	}
	
	
	"ff2r_default_abilities"
	{
		"health"	"1.0"
		"nolives"	"0"
		"nopassive"	"0"
		
		"multiply"
		{
		}
		"override"
		{
		}
	}
*/

#include <sourcemod>
#include <sdkhooks>
#include <sdktools>
#include <morecolors>
#include <cfgmap>
#undef REQUIRE_EXTENSIONS
#undef REQUIRE_PLUGIN
#include <ff2r>

#pragma semicolon 1
#pragma newdecls required

#define PLUGIN_VERSION	"Custom"

#define MAXTF2PLAYERS	MAXPLAYERS+1
#define FAR_FUTURE		100000000.0

#define TF_PLAYER_ENEMY_BLASTED_ME (1 << 2)
#define MAX_MOBILITY	2

#include "freak_fortress_2/tf2tools.sp"

Handle SDKSetSpeed;
Handle SDKSetBlastJumpState;
Handle SyncHud[MAX_MOBILITY];

int PlayersAlive[TFTeam_MAXLimit];
bool SpecTeam;

ArrayList BossTimers[MAXTF2PLAYERS];

bool SoloVictim[MAXTF2PLAYERS];

float SpecialUber[MAXTF2PLAYERS];

Handle OverlayTimer[MAXTF2PLAYERS];
int OverlayBy[MAXTF2PLAYERS];	// The boss whose overlay this player sees
char OverlayFile[MAXTF2PLAYERS][PLATFORM_MAX_PATH];	// The overlay that was put there
bool OverlayMuffled[MAXTF2PLAYERS];

bool PlayerSuicide[MAXTF2PLAYERS];
int CloneOwner[MAXTF2PLAYERS];
int CloneLastTeam[MAXTF2PLAYERS];
bool CloneIdle[MAXTF2PLAYERS];
bool CloneLowPrio[MAXTF2PLAYERS];
bool CloneRemoveCfg[MAXTF2PLAYERS];
Handle CloneTimer[MAXTF2PLAYERS];

Handle TimescaleTimer;
float MatrixFor[MAXTF2PLAYERS];
float MatrixDelay[MAXTF2PLAYERS];
char MatrixName[MAXTF2PLAYERS][64];

int Dances[MAXTF2PLAYERS];	// Uses of "rage_explosive_dance" that still go on

bool SpecialCharge[MAXTF2PLAYERS];
int SpecialChargeButton[MAXTF2PLAYERS];

bool MobilityEnabled[MAXTF2PLAYERS];
char MobilityName[MAXTF2PLAYERS][MAX_MOBILITY][64];	// Blank when there is no second one

float WeighdownAirTimeAt[MAXTF2PLAYERS];
float WeighdownLastGravity[MAXTF2PLAYERS] = {-69.42, ...};
float WeighdownCurrentGravity[MAXTF2PLAYERS];

float AnchorStartTime[MAXTF2PLAYERS];
float AnchorLastAttrib[MAXTF2PLAYERS] = {-69.42, ...};

bool NoAbilities[MAXTF2PLAYERS];

ConVar CvarCheats;
ConVar CvarFriendlyFire;
ConVar CvarTimeScale;

#include "freak_fortress_2/customattrib.sp"
#include "freak_fortress_2/econdata.sp"
#include "freak_fortress_2/boss_config.sp"
#include "freak_fortress_2/formula_parser.sp"
#include "freak_fortress_2/free_spot.sp"
#include "freak_fortress_2/item_tools.sp"
#include "freak_fortress_2/parts.sp"
#include "freak_fortress_2/subplugin.sp"
#include "freak_fortress_2/tf2attributes.sp"
#include "freak_fortress_2/tf2items.sp"
#include "freak_fortress_2/tf2utils.sp"
#include "freak_fortress_2/vscript.sp"

public Plugin myinfo =
{
	name		=	"Freak Fortress 2: Overtime - Default Abilities",
	author		=	"Batfoxkid",
	description	=	"Contains too much excitement!",
	version		=	PLUGIN_VERSION,
	url		=	"https://github.com/Autismobox-TF2/Freak-Fortress-2-Overtime"
}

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
	if(!TranslationPhraseExists("Boss Demo Charge 13"))
		SetFailState("Translation file \"ff2_rewrite.phrases\" is outdated");
	
	TF2Tools_PluginStart();
	ItemTools_PluginStart();
	
	GameData gamedata = new GameData("ff2");
	
	StartPrepSDKCall(SDKCall_Entity);
	if(PrepSDKCall_SetFromConf(gamedata, SDKConf_Signature, "CTFPlayer::TeamFortress_SetSpeed"))
	{
		SDKSetSpeed = EndPrepSDKCall();
		if(!SDKSetSpeed)
			LogError("[Gamedata] Could not find CTFPlayer::TeamFortress_SetSpeed");
	}
	
	StartPrepSDKCall(SDKCall_Player);
	if(PrepSDKCall_SetFromConf(gamedata, SDKConf_Signature, "CTFPlayer::SetBlastJumpState"))
	{
		PrepSDKCall_AddParameter(SDKType_PlainOldData, SDKPass_Plain);
		PrepSDKCall_AddParameter(SDKType_PlainOldData, SDKPass_Plain);
		SDKSetBlastJumpState = EndPrepSDKCall();
		if(!SDKSetBlastJumpState)
			LogError("[Gamedata] Could not find CTFPlayer::SetBlastJumpState");
	}
	
	delete gamedata;
	
	Attrib_PluginStart();
	CustomAttrib_PluginStart();
	TF2U_PluginStart();
	TFED_PluginStart();
	VScript_PluginStart();
	
	for(int i; i < sizeof(SyncHud); i++)
	{
		SyncHud[i] = CreateHudSynchronizer();
	}
	
	CvarCheats = FindConVar("sv_cheats");
	CvarFriendlyFire = FindConVar("mp_friendlyfire");
	CvarTimeScale = FindConVar("host_timescale");
	
	HookEvent("player_death", OnPlayerDeath, EventHookMode_Post);
	HookEvent("object_deflected", OnObjectDeflected, EventHookMode_Post);
	HookEvent("teamplay_round_win", OnRoundEnd, EventHookMode_PostNoCopy);
	HookEvent("arena_round_start", OnRoundStart, EventHookMode_PostNoCopy);
	HookEvent("teamplay_setup_finished", OnRoundStart, EventHookMode_PostNoCopy);
	
	AddCommandListener(OnKermitSewerSlide, "explode");
	AddCommandListener(OnKermitSewerSlide, "kill");

	Subplugin_PluginStart();
}

void FF2R_PluginLoaded()
{
	for(int client = 1; client <= MaxClients; client++)
	{
		if(IsClientInGame(client))
		{
			OnClientPutInServer(client);
			
			BossData cfg = FF2R_GetBossData(client);
			if(cfg)
			{
				FF2R_OnBossCreated(client, cfg, false);
				FF2R_OnBossEquipped(client, true);
			}
		}
	}
}

public void OnPluginEnd()
{
	OnMapEnd();
	
	for(int client = 1; client <= MaxClients; client++)
	{
		if(IsClientInGame(client))
		{
			if(OverlayTimer[client])
				TriggerTimer(OverlayTimer[client]);
			
			if(Subplugin_GetBossData(client))
				FF2R_OnBossRemoved(client);
		}
	}
}

public void OnMapStart()
{
	PrecacheSound("replay/enterperformancemode.wav");
	PrecacheSound("replay/exitperformancemode.wav");
}

public void OnMapEnd()
{
	if(TimescaleTimer)
		TriggerTimer(TimescaleTimer);
}

public void OnLibraryAdded(const char[] name)
{
	Attrib_LibraryAdded(name);
	CustomAttrib_LibraryAdded(name);
	Subplugin_LibraryAdded(name);
	TF2Tools_LibraryAdded(name);
	TF2U_LibraryAdded(name);
	TFED_LibraryAdded(name);
	VScript_LibraryAdded(name);
}

public void OnLibraryRemoved(const char[] name)
{
	Attrib_LibraryRemoved(name);
	CustomAttrib_LibraryRemoved(name);
	Subplugin_LibraryRemoved(name);
	TF2Tools_LibraryRemoved(name);
	TF2U_LibraryRemoved(name);
	TFED_LibraryRemoved(name);
	VScript_LibraryRemoved(name);
}

public void OnClientPutInServer(int client)
{
	SDKHook(client, SDKHook_SetTransmit, Hook_SetTransmit);
	if(TimescaleTimer && !IsFakeClient(client))
		CvarCheats.ReplicateToClient(client, "1");
}

public void OnClientDisconnect(int client)
{
	SpecialUber[client] = 0.0;
	SoloVictim[client] = false;
	OverlayMuffled[client] = false;
	CloneOwner[client] = 0;
	CloneIdle[client] = false;
	CloneLowPrio[client] = false;
	delete CloneTimer[client];
	WeighdownLastGravity[client] = -69.42;
	AnchorLastAttrib[client] = -69.42;
	
	delete OverlayTimer[client];
}

public Action OnPlayerRunCmd(int client, int &buttons, int &impulse, float vel[3], float angles[3])
{
	bool changed;
	if(SpecialCharge[client] && SpecialChargeButton[client] > 11)
	{
		int button = (1 << SpecialChargeButton[client]);
		bool attack2 = view_as<bool>(buttons & IN_ATTACK2);
		bool pressed = view_as<bool>(buttons & button);
		
		if(!(attack2 && pressed))
		{
			if(attack2)
			{
				buttons &= ~IN_ATTACK2;
				buttons |= button;
				changed = true;
			}
			else if(pressed)
			{
				buttons &= ~button;
				buttons |= IN_ATTACK2;
				changed = true;
			}
		}
	}
	
	if(MatrixFor[client] && (buttons & IN_ATTACK) && IsPlayerAlive(client))
	{
		float gameTime = GetGameTime();
		if(MatrixFor[client] > gameTime)
		{
			bool block = true;
			if(MatrixDelay[client] < gameTime)
			{
				BossData boss = FF2R_GetBossData(client);
				AbilityData ability;
				if(boss && (ability = boss.GetAbility(MatrixName[client])))
				{
					int team1 = CvarFriendlyFire.BoolValue ? -1 : GetClientTeam(client);
					int alive = TotalPlayersAliveEnemy(team1);
					float timescale = CvarTimeScale.FloatValue;
					
					MatrixDelay[client] = gameTime + (GetFormula(ability, "delay", alive, 2.0) * timescale);
					
					TF2U_StartLagCompensation(client);
					
					float pos[3], vec[3];
					GetClientEyePosition(client, pos);
					
					Handle trace = TR_TraceRayFilterEx(pos, angles, MASK_PLAYERSOLID, RayType_Infinite, TraceRay_DontHitSelf, client);
					TR_GetEndPosition(vec, trace);
					
					vec[2] += 100;
					float distance = GetVectorDistance(pos, vec, true);
					float speed = GetFormula(ability, "speed", alive, 2012.0);
					float maximum = GetFormula(ability, "distance", alive, 1500.0);
					maximum = maximum * maximum;
					
					if(distance > maximum)
						ConstrainDistance(pos, vec, distance, maximum);
					
					SubtractVectors(vec, pos, vec);
					NormalizeVector(vec, vec);
					ScaleVector(vec, speed);
					TeleportEntity(client, _, _, vec);
					
					bool finished;
					if(distance < maximum)
					{
						int target = TR_GetEntityIndex(trace);
						if(target > 0 && target <= MaxClients)
						{
							int team2 = GetClientTeam(target);
							if(SpecTeam || team2 > TFTeam_Spectator)
							{
								bool friendly = (team1 == team2);
								if(friendly || !IsInvuln(target))
								{
									if(friendly)	// Lag compenstated location only if they damaged attack
									{
										finished = true;
										TF2U_FinishLagCompensation(client);
									}
									
									GetEntPropVector(target, Prop_Send, "m_vecOrigin", pos);
									
									if(!finished)
									{
										finished = true;
										TF2U_FinishLagCompensation(client);
									}

									if(friendly || FF2R_GetGamemodeType() == 2 || !TF2U_IsInRespawnRoom(target))	// Don't teleport in spawn rooms on non-arena
									{
										if(!friendly)
										{
											SDKHooks_TakeDamage(target, client, client, GetFormula(ability, "damage", alive, 850.0), _, _, _, _, false);
											block = false;
										}
										
										float spot[3];
										if(FindFreeSpot(client, pos, spot))
										{
											SetEntProp(client, Prop_Send, "m_bDucked", true);
											SetEntityFlags(client, GetEntityFlags(client) | FL_DUCKING);
											TeleportEntity(client, spot);
										}
									}
								}
							}
						}
					}
					
					delete trace;
					
					if(!finished)
						TF2U_FinishLagCompensation(client);
				}
				else
				{
					MatrixFor[client] = 0.0;
				}
			}
			
			if(block)
			{
				buttons &= ~IN_ATTACK;
				changed = true;
			}
		}
		else
		{
			MatrixFor[client] = 0.0;
		}
	}
	return changed ? Plugin_Changed : Plugin_Continue;
}

public void OnPlayerRunCmdPost(int client, int buttons, int impulse, const float vel[3], const float angles[3])
{
	if(CloneIdle[client] && (buttons || vel[0] || vel[1] || vel[2]))
	{
		if(!TF2_IsPlayerInCondition(client, TFCond_HalloweenKartNoTurn))
		{
			TF2Tools_RemoveCondition(client, TFCond_DisguisedAsDispenser);
			TF2Tools_RemoveCondition(client, TFCond_UberchargedOnTakeDamage);
			TF2Tools_RemoveCondition(client, TFCond_MegaHeal);
		}
	}
	
	if(AnchorStartTime[client])
	{
		if(IsPlayerAlive(client))
		{
			int flags = GetEntityFlags(client);
			if((flags & FL_ONGROUND) && (flags & FL_DUCKING))
			{
				float gameTime = GetGameTime();
				if(AnchorStartTime[client] == 1.0)
				{
					AnchorStartTime[client] = gameTime;
				}
				else
				{
					BossData boss = FF2R_GetBossData(client);
					AbilityData ability;
					if(boss && (ability = boss.GetAbility("special_anchor")))
					{
						if(AnchorStartTime[client] < (gameTime - ability.GetFloat("full", 3.5)))
						{
							TF2Tools_AddCondition(client, TFCond_MegaHeal, 0.05, client);
							if(SDKSetSpeed && ability.GetFloat("speed", 175.0) >= 0.0 && GetEntPropFloat(client, Prop_Send, "m_flMaxspeed") > 5.0)
								SetEntPropFloat(client, Prop_Send, "m_flMaxspeed", ability.GetFloat("speed", 175.0) * 3.0);
						}
						else if(AnchorStartTime[client] < (gameTime - ability.GetFloat("basic", 0.5)))
						{
							if(AnchorLastAttrib[client] == -69.42)
							{
								AnchorLastAttrib[client] = 1.0;
								Attrib_Get(client, "damage force reduction", 252, AnchorLastAttrib[client]);
							}
							
							Attrib_Set(client, "damage force reduction", 252, 0.0);
							TF2Tools_AddCondition(client, TFCond_InHealRadius, 0.05, client);
							if(SDKSetSpeed && ability.GetFloat("speed", 175.0) >= 0.0 && GetEntPropFloat(client, Prop_Send, "m_flMaxspeed") > 5.0)
								SetEntPropFloat(client, Prop_Send, "m_flMaxspeed", ability.GetFloat("speed", 175.0) * 3.0);
						}
					}
					else
					{
						AnchorStartTime[client] = 0.0;
					}
				}
			}
			else if(AnchorStartTime[client] != 1.0)
			{
				AnchorStartTime[client] = 1.0;
				if(SDKSetSpeed)
					SDKCall(SDKSetSpeed, client);
			}
		}
		else
		{
			AnchorStartTime[client] = 1.0;
		}
	}
	
	if(AnchorLastAttrib[client] != -69.42 && AnchorStartTime[client] <= 1.0)
	{
		float value;
		if(!Attrib_Get(client, "damage force reduction", 252, value) || !value)
			Attrib_Set(client, "damage force reduction", 252, AnchorLastAttrib[client]);
		
		AnchorLastAttrib[client] = -69.42;
	}
	
	if(MobilityEnabled[client])
	{
		BossData boss = FF2R_GetBossData(client);
		bool found;
		for(int i; boss && i < MAX_MOBILITY; i++)
		{
			AbilityData ability;
			if(!MobilityName[client][i][0] || !(ability = boss.GetAbility(MobilityName[client][i])))
				continue;
			
			found = true;
			if(IsPlayerAlive(client))
				RunMobility(client, ability, i, buttons, angles);
		}
		
		if(!found)
			MobilityEnabled[client] = false;
	}
	
	if(WeighdownLastGravity[client] != -69.42)
	{
		int flags = GetEntityFlags(client);
		if((flags & FL_ONGROUND) || (flags & (FL_SWIM|FL_INWATER)))
		{
			if(GetEntityGravity(client) == WeighdownCurrentGravity[client])
				SetEntityGravity(client, WeighdownLastGravity[client]);
			
			WeighdownLastGravity[client] = -69.42;
		}
	}
	else if(WeighdownAirTimeAt[client] && IsPlayerAlive(client))
	{
		if(GetEntityFlags(client) & FL_ONGROUND)
		{
			BossData boss = FF2R_GetBossData(client);
			AbilityData ability;
			if(boss && (ability = boss.GetAbility("special_weighdown")))
			{
				WeighdownAirTimeAt[client] = GetGameTime() + ability.GetFloat("delay", 3.0);
			}
			else
			{
				WeighdownAirTimeAt[client] = 0.0;
			}
		}
		
		if(WeighdownAirTimeAt[client] && (buttons & IN_DUCK) && angles[0] > 60.0 && WeighdownAirTimeAt[client] < GetGameTime() && !TF2_IsPlayerInCondition(client, TFCond_Dazed) && GetEntityMoveType(client) != MOVETYPE_NONE)
		{
			BossData boss = FF2R_GetBossData(client);
			AbilityData ability;
			if(boss && (ability = boss.GetAbility("special_weighdown")))
			{
				WeighdownAirTimeAt[client] = FAR_FUTURE;
				WeighdownLastGravity[client] = GetEntityGravity(client);
				WeighdownCurrentGravity[client] = ability.GetFloat("gravity", 6.0);
				
				SetEntityGravity(client, WeighdownCurrentGravity[client]);
				
				float velocity[3];
				GetEntPropVector(client, Prop_Data, "m_vecVelocity", velocity);
				velocity[2] = -ability.GetFloat("velocity", 1000.0);
				TeleportEntity(client, _, _, velocity);
				
				char slot[8];
				if(ability.GetString("slot", slot, sizeof(slot)))
					FF2R_EmitBossSoundToAll("sound_ability", client, slot, client, _, SNDLEVEL_TRAFFIC);
			}
			else
			{
				WeighdownAirTimeAt[client] = 0.0;
			}
		}
	}
}

void RunMobility(int client, AbilityData ability, int index, int buttons, const float angles[3])
{
	float gameTime = GetGameTime();
	bool emergency = ability.GetFloat("emergencyfor") > gameTime;
	bool cooldown = ability.GetBool("incooldown", true);
	float timeIn = ability.GetFloat("delayfor");
	bool hud;
	
	if(cooldown)
	{
		if(timeIn < gameTime)
		{
			cooldown = false;
			timeIn = 0.0;
			
			ability.SetBool("incooldown", cooldown);
			ability.SetFloat("delayfor", timeIn);
			
			hud = true;
		}
	}
	else
	{
		int button = ability.GetInt("button", 11);
		if(SpecialCharge[client])
		{
			if(button == 11)
			{
				button = SpecialChargeButton[client];
			}
			else if(button == SpecialChargeButton[client])
			{
				button = 11;
			}
		}
		
		if(((buttons & IN_ATTACK) || (button != 11 && (buttons & IN_ATTACK2))) && ability.GetBool("reset on attack", false))
		{
			if(timeIn)
			{
				timeIn = 0.0;
				ability.SetFloat("delayfor", 0.0);
				
				hud = true;
			}
		}
		else if(buttons & (1 << button))
		{
			if(!timeIn)
			{
				timeIn = gameTime;
				ability.SetFloat("delayfor", timeIn);
				
				hud = true;
			}
		}
		else if(timeIn && (emergency || !TF2_IsPlayerInCondition(client, TFCond_Dazed)) && GetEntityMoveType(client) != MOVETYPE_NONE)
		{
			hud = true;
			
			button = ability.GetInt("options", 1);
			bool jump = view_as<bool>(button & 1);
			bool tele = view_as<bool>(button & 2);
			
			float charge = ability.GetFloat("charge", 1.5);
			if(charge < 0.001)
				charge = 0.001;
			
			charge = emergency ? 100.0 : ((gameTime - timeIn) / charge * 100.0);
			if(charge >= 100.0 && tele)
			{
				int target = -1;
				
				button = ability.GetInt("targets", 3);
				bool friendly = view_as<bool>(button & 1);
				bool enemies = view_as<bool>(button & 2);

				float pos1[3];

				if(!emergency)
				{
					TF2U_StartLagCompensation(client);
					
					GetClientEyePosition(client, pos1);
					
					Handle trace = TR_TraceRayFilterEx(pos1, angles, MASK_PLAYERSOLID, RayType_Infinite, TraceRay_DontHitSelf, client);
					TR_GetEndPosition(pos1, trace);
					delete trace;
				}
				
				float distance;
				float pos2[3], pos3[3], spot[3];
				int full;
				bool arena = FF2R_GetGamemodeType() == 2;
				int team1 = GetClientTeam(client);
				
				for(int i = 1; i <= MaxClients && full < MAX_ROOM_TRIES; i++)
				{
					if(i == client || !IsClientInGame(i) || !IsPlayerAlive(i))
						continue;
					
					int team2 = GetClientTeam(i);
					
					if(!friendly)
					{
						if(team1 == team2)
							continue;
					}
					
					if(!enemies)
					{
						if(team1 != team2)
							continue;
					}

					// Don't teleport into spawn rooms
					if(team1 != team2 && !arena && TF2U_IsInRespawnRoom(i))
						continue;

					if(team1 > TFTeam_Spectator && !SpecTeam && team2 <= TFTeam_Spectator)
						continue;
					
					GetEntPropVector(i, Prop_Send, "m_vecOrigin", pos2);
					if(emergency)
					{
						// Anything is better than the hazard, so the first one when nobody has room
						bool room = FindFreeSpot(client, pos2, pos3);
						if(room || target == -1)
						{
							target = i;
							spot = room ? pos3 : pos2;
						}
						
						if(room)
							break;
						
						full++;
						continue;
					}

					float dist = GetVectorDistance(pos1, pos2, true);
					if(target == -1 || dist < distance)
					{
						if(!FindFreeSpot(client, pos2, pos3))
						{
							full++;
							continue;
						}
						
						distance = dist;
						target = i;
						spot = pos3;
					}
				}
				
				if(!emergency)
				{
					TF2U_FinishLagCompensation(client);
					
					// Where they are now, not where the boss still saw them
					if(target != -1)
					{
						GetEntPropVector(target, Prop_Send, "m_vecOrigin", pos2);
						if(FindFreeSpot(client, pos2, pos3))
							spot = pos3;
					}
				}
				
				if(target != -1)
				{
					Rage_TeleportToTarget(client, target, spot, ability);
					
					char buffer[8];
					if(ability.GetString("slot", buffer, sizeof(buffer)))
						FF2R_EmitBossSoundToAll("sound_ability", client, buffer, client, _, SNDLEVEL_TRAFFIC);
					
					cooldown = true;
					ability.SetBool("incooldown", cooldown);
					
					timeIn = gameTime + ability.GetFloat("cooldown", 5.0);
					ability.SetFloat("delayfor", timeIn);
				}
				else
				{
					timeIn = 0.0;
					ability.SetFloat("delayfor", 0.0);
				}
			}
			else if(jump && angles[0] < -20.0)
			{
				float velocity[3];
				GetEntPropVector(client, Prop_Data, "m_vecVelocity", velocity);
				
				int power = RoundToFloor(charge);
				if(power > 100)
					power = 100;
				
				static char buffer[512];
				
				ability.GetString("forward", buffer, sizeof(buffer), "1.0 + (n * 0.00275)");
				float velo = ParseExpr(buffer, Formula_BasicValue, float(power));
				velocity[0] *= velo;
				velocity[1] *= velo;
				
				ability.GetString("upward", buffer, sizeof(buffer), "750 + (n * 3.25)");
				velocity[2] = ParseExpr(buffer, Formula_BasicValue, float(power));

				if(emergency)
					velocity[2] += ability.GetFloat("emergency", 2000.0);
				
				TeleportEntity(client, _, _, velocity);
				
				SetEntityFlags(client, GetEntityFlags(client) & ~FL_ONGROUND);
				SetEntProp(client, Prop_Send, "m_bJumping", true);

				SDKCall_SetJumpBlastState(client, TF_PLAYER_ENEMY_BLASTED_ME);
				
				if(ability.GetString("slot", buffer, sizeof(buffer)))
					FF2R_EmitBossSoundToAll("sound_ability", client, buffer, client, _, SNDLEVEL_TRAFFIC);
				
				cooldown = true;
				ability.SetBool("incooldown", cooldown);
				
				timeIn = gameTime + ability.GetFloat("cooldown", 5.0);
				ability.SetFloat("delayfor", timeIn);
			}
			else
			{
				timeIn = 0.0;
				ability.SetFloat("delayfor", 0.0);
			}
		}
	}
	
	if(!(buttons & IN_SCORE) && (hud || ability.GetFloat("hudin") < gameTime) && GameRules_GetRoundState() != RoundState_TeamWin)
	{
		ability.SetFloat("hudin", gameTime + 0.09);
		
		int button = ability.GetInt("options", 1);
		bool jump = view_as<bool>(button & 1);
		bool tele = view_as<bool>(button & 2);
		
		if(jump || tele)
		{
			SetGlobalTransTarget(client);
			float y = index ? 0.67 : 0.88;	// The second one goes above the rage text and TF2's item meters, which reach up to 0.72
			if(!emergency && cooldown)
			{
				float time = timeIn - gameTime + 0.09;
				if(time < 999.9)
				{
					SetHudTextParams(-1.0, y, 0.1, 255, 64, 64, 255);
					if(jump && tele)
					{
						ShowSyncHudText(client, SyncHud[index], "%t", "Boss Mobility Time", time);
					}
					else if(tele)
					{
						ShowSyncHudText(client, SyncHud[index], "%t", "Boss Tele Time", time);
					}
					else
					{
						ShowSyncHudText(client, SyncHud[index], "%t", "Boss Jump Time", time);
					}
				}
			}
			else
			{
				button = ability.GetInt("button", 11);
				SetHudTextParams(-1.0, y, 0.1, 255, 255, 255, 255);
				
				float charge = ability.GetFloat("charge", 1.5);

				if(timeIn)
				{
					if(emergency || jump || charge < 999.9)
					{
						if(charge < 0.001)
							charge = 0.001;
						
						charge = emergency ? 100.0 : ((gameTime - timeIn) / charge * 100.0);
						if(charge >= 100.0)
						{
							if(tele)
							{
								ShowSyncHudText(client, SyncHud[index], "%t%t", "Boss Tele Ready", 100, "Boss Tele Look");
							}
							else
							{
								ShowSyncHudText(client, SyncHud[index], "%t%t", "Boss Jump Ready", 100, "Boss Jump Look");
							}
						}
						else if(jump)
						{
							ShowSyncHudText(client, SyncHud[index], "%t%t", "Boss Jump Ready", RoundToCeil(charge), "Boss Jump Look");
						}
						else if(button >= 0)
						{
							char help[32];
							FormatEx(help, sizeof(help), "Boss Mobility %d", button);
							ShowSyncHudText(client, SyncHud[index], "%t%t", "Boss Tele Charge", RoundToCeil(charge), help);
						}
					}
				}
				else if(button >= 0 && (jump || charge < 999.9))
				{
					char help[32];
					FormatEx(help, sizeof(help), "Boss Mobility %d", button);
					
					if(jump && tele)
					{
						ShowSyncHudText(client, SyncHud[index], "%t%t", "Boss Mobility Charge", 0, help);
					}
					else if(tele)
					{
						ShowSyncHudText(client, SyncHud[index], "%t%t", "Boss Tele Charge", 0, help);
					}
					else
					{
						ShowSyncHudText(client, SyncHud[index], "%t%t", "Boss Jump Charge", 0, help);
					}
				}
			}
		}
	}
}

// Up to two "special_mobility" abilities, sorted by name so their texts stay in the same place
bool FindMobility(int client, BossData cfg)
{
	int count;
	StringMapSnapshot snap = cfg.Snapshot();
	int length = snap.Length;
	for(int i; i < length; i++)
	{
		char key[64];
		snap.GetKey(i, key, sizeof(key));
		if(StrContains(key, "special_mobility", false) || !cfg.GetAbility(key).IsMyPlugin())
			continue;
		
		int at = count;
		for(; at > 0 && strcmp(key, MobilityName[client][at - 1], false) < 0; at--)
		{
			if(at < MAX_MOBILITY)
				strcopy(MobilityName[client][at], sizeof(MobilityName[][]), MobilityName[client][at - 1]);
		}
		
		if(at < MAX_MOBILITY)
			strcopy(MobilityName[client][at], sizeof(MobilityName[][]), key);
		
		if(count < MAX_MOBILITY)
			count++;
	}
	delete snap;
	
	for(int i = count; i < MAX_MOBILITY; i++)
	{
		MobilityName[client][i][0] = 0;
	}
	
	return count > 0;
}

public void OnEntityCreated(int entity, const char[] classname)
{
	if(!StrContains(classname, "tf_projectile"))
		SDKHook(entity, SDKHook_SpawnPost, Hook_ProjectileSpawned);
}

public void TF2_OnConditionAdded(int client, TFCond cond)
{
	switch(cond)
	{
		case TFCond_Charging:
		{
			if(SpecialCharge[client])
			{
				BossData boss = FF2R_GetBossData(client);
				AbilityData ability = boss.GetAbility("special_democharge");
				if(ability.IsMyPlugin())
				{
					char slot[8];
					ability.GetString("slot", slot, sizeof(slot), "0");
					float charge = GetBossCharge(boss, slot);
					
					int alive = TotalPlayersAliveEnemy(CvarFriendlyFire.BoolValue ? -1 : GetClientTeam(client));
					
					if(GetFormula(ability, "minimum", alive, 10.0) < charge && GetFormula(ability, "maximum", alive, 90.0) > charge)
					{
						charge -= GetFormula(ability, "rage", alive, 1.0);
						if(charge < 0.0)
							charge = 0.0;
						
						SetBossCharge(boss, slot, charge);
					}
				}
				else
				{
					SpecialCharge[client] = false;
				}
			}
		}
	}
}

public void TF2_OnConditionRemoved(int client, TFCond cond)
{
	switch(cond)
	{
		case TFCond_Dazed:
		{
			if(SoloVictim[client])
			{
				SoloVictim[client] = false;
				CPrintToChatAll("%t%t", "Prefix", "Boss Solo Rage Failure");
			}
		}
		case TFCond_DisguisedAsDispenser:
		{
			CloneIdle[client] = false;
		}
		case TFCond_UberchargedOnTakeDamage:
		{
			if(SpecialUber[client])
			{
				SpecialUber[client] = 0.0;
				SetEntProp(client, Prop_Data, "m_takedamage", 2);
			}
		}
	}
}

public void OnTakeDamagePost(int victim, int attacker, int inflictor, float damage, int damagetype, int weapon, const float damageForce[3], const float damagePosition[3], int damagecustom)
{
	if(attacker > MaxClients || (!attacker && (inflictor || !(damagetype & DMG_FALL))))
	{
		if(MobilityEnabled[victim])
		{
			BossData boss = FF2R_GetBossData(victim);
			bool found;
			for(int i; boss && i < MAX_MOBILITY; i++)
			{
				AbilityData ability;
				if(!MobilityName[victim][i][0] || !(ability = boss.GetAbility(MobilityName[victim][i])))
					continue;
				
				ability.SetBool("incooldown", true);
				ability.SetFloat("delayfor", 0.0);
				ability.SetFloat("emergencyfor", GetGameTime() + 1.5);
				found = true;
			}
			
			if(found)
				return;
			
			MobilityEnabled[victim] = false;
		}
		
		SDKUnhook(victim, SDKHook_OnTakeDamagePost, OnTakeDamagePost);
	}
}

public void FF2R_OnBossCreated(int client, BossData cfg, bool setup)
{
	if(!BossTimers[client])
		BossTimers[client] = new ArrayList();
	
	if(!setup || FF2R_GetGamemodeType() != 2)
	{
		AbilityData ability;
		if(!AnchorStartTime[client])
		{
			ability = cfg.GetAbility("special_anchor");
			if(ability.IsMyPlugin())
				AnchorStartTime[client] = 1.0;
		}
		
		if(!SpecialCharge[client])
		{
			ability = cfg.GetAbility("special_democharge");
			if(ability.IsMyPlugin())
			{
				SpecialCharge[client] = true;
				SpecialChargeButton[client] = ability.GetInt("button", 13);
				char buffer[24];
				switch(SpecialChargeButton[client]) {
					case 11:
						buffer = "Boss Demo Charge 11";
					
					case 25:
						buffer = "Boss Demo Charge 25";
					
					default:
					{
						buffer = "Boss Demo Charge 13";
						SpecialChargeButton[client] = 13;
					}
				}
				
				PrintCenterText(client, "%t", buffer);
				PrintToChat(client, "%t", buffer);
			}
		}
		
		if(!MobilityEnabled[client] && FindMobility(client, cfg))
		{
			MobilityEnabled[client] = true;
			SDKHook(client, SDKHook_OnTakeDamagePost, OnTakeDamagePost);
			
			for(int i; i < MAX_MOBILITY; i++)
			{
				if(!MobilityName[client][i][0])
					continue;
				
				ability = cfg.GetAbility(MobilityName[client][i]);
				ability.SetFloat("delayfor", GetGameTime() + ability.GetFloat("delay", 5.0));
			}
		}
		
		ability = cfg.GetAbility("special_weighdown");
		if(ability.IsMyPlugin())
			WeighdownAirTimeAt[client] = FAR_FUTURE;
	}
}

public void FF2R_OnBossRemoved(int client)
{
	MatrixFor[client] = 0.0;
	SpecialCharge[client] = false;
	WeighdownAirTimeAt[client] = 0.0;
	AnchorStartTime[client] = 0.0;
	NoAbilities[client] = false;
	CloneRemoveCfg[client] = false;
	
	int length = BossTimers[client].Length;
	for(int i; i<length; i++)
	{
		Handle timer = BossTimers[client].Get(i);

		delete timer;
	}
	
	delete BossTimers[client];
	
	// The timer that would let them move again is gone too
	if(Dances[client])
	{
		Dances[client] = 0;
		EndDance(client);
	}
	
	for(int target = 1; target <= MaxClients; target++)
	{
		if(CloneOwner[target] == client)
			ForcePlayerSuicide(target);
		
		if(OverlayTimer[target] && OverlayBy[target] == client)
			TriggerTimer(OverlayTimer[target]);
	}
	
	if(MobilityEnabled[client])
	{
		MobilityEnabled[client] = false;
		SDKUnhook(client, SDKHook_OnTakeDamagePost, OnTakeDamagePost);
	}
	
	if(SpecialUber[client])
		SetEntProp(client, Prop_Data, "m_takedamage", 2);
}

public Action FF2R_OnAbilityPre(int client, const char[] ability, AbilityData cfg, bool &result)
{
	return NoAbilities[client] ? Plugin_Stop : Plugin_Continue;
}

public void FF2R_OnAbility(int client, const char[] ability, AbilityData cfg)
{
	if(!StrContains(ability, "rage_stunsg", false))
	{
		DataPack pack;
		BossTimers[client].Push(CreateDataTimer(GetFormula(cfg, "delay", TotalPlayersAliveEnemy(CvarFriendlyFire.BoolValue ? -1 : GetClientTeam(client))), Timer_RageStunSg, pack));
		pack.WriteCell(GetClientUserId(client));
		pack.WriteString(ability);
	}
	else if(!StrContains(ability, "rage_stun", false))
	{
		DataPack pack;
		BossTimers[client].Push(CreateDataTimer(GetFormula(cfg, "delay", TotalPlayersAliveEnemy(CvarFriendlyFire.BoolValue ? -1 : GetClientTeam(client))), Timer_RageStun, pack));
		pack.WriteCell(GetClientUserId(client));
		pack.WriteString(ability);
	}
	else if(!StrContains(ability, "rage_uber", false))
	{
		float duration = GetFormula(cfg, "duration", TotalPlayersAliveEnemy(CvarFriendlyFire.BoolValue ? -1 : GetClientTeam(client)), 5.0);
		
		SpecialUber[client] = GetGameTime() + duration;
		TF2Tools_AddCondition(client, TFCond_UberchargedOnTakeDamage, duration, client);

		if(TF2Tools_Loaded())
			SetEntProp(client, Prop_Data, "m_takedamage", 0);
	}
	else if(!StrContains(ability, "rage_overlay", false))
	{
		char file[128];
		cfg.GetString("path", file, sizeof(file));
		
		int team = CvarFriendlyFire.BoolValue ? -1 : GetClientTeam(client);
		float duration = GetFormula(cfg, "duration", TotalPlayersAliveEnemy(team), 6.0);
		bool blind = cfg.GetBool("blind");
		bool muffle = cfg.GetBool("muffle");
		float distance = cfg.GetFloat("distance", 99999.9);
		distance = distance * distance;
		
		float pos1[3], pos2[3];
		GetClientEyePosition(client, pos1);

		int victims;
		int[] victim = new int[MaxClients - 1];
		for(int target = 1; target <= MaxClients; target++)
		{
			if(target != client && IsClientInGame(target) && IsPlayerAlive(target) && GetClientTeam(target) != team)
			{
				GetClientEyePosition(target, pos2);
				if(GetVectorDistance(pos1, pos2, true) > distance)
					continue;
				
				delete OverlayTimer[target];

				SetVariantString(file);
				AcceptEntityInput(target, "SetScriptOverlayMaterial", target, target);
				OverlayTimer[target] = CreateTimer(duration, Timer_RemoveOverlay, target);
				OverlayBy[target] = client;
				strcopy(OverlayFile[target], sizeof(OverlayFile[]), file);
				
				if(blind)
					victim[victims++] = target;
				
				OverlayMuffled[target] = muffle;
			}
		}

		if(victims)
		{
			BfWrite msg = view_as<BfWrite>(StartMessage("Fade", victim, victims));
			msg.WriteShort(100);
			msg.WriteShort(RoundFloat(duration * 500.0));
			msg.WriteShort(0x0001);
			msg.WriteByte(0);
			msg.WriteByte(0);
			msg.WriteByte(0);
			msg.WriteByte(255);
			EndMessage();
		}
	}
	else if(!StrContains(ability, "rage_instant_teleport", false))
	{
		bool friendly = cfg.GetBool("friendly");
		bool arena = FF2R_GetGamemodeType() == 2;
		int team1 = GetClientTeam(client);
		
		int victims;
		int[] victim = new int[MaxClients - 1];
		for(int target = 1; target <= MaxClients; target++)
		{
			if(target == client || !IsClientInGame(target) || !IsPlayerAlive(target))
				continue;
			
			int team2 = GetClientTeam(target);
			if(!SpecTeam && team2 <= TFTeam_Spectator)
				continue;
			
			if(friendly)
			{
				if(team1 != team2)
					continue;
			}
			else
			{
				if(team1 == team2)
					continue;
				
				if(!arena && TF2U_IsInRespawnRoom(target))
					continue;
			}
			
			victim[victims++] = target;
		}
		
		int tries;
		if(!TeleportToOneOf(client, victim, victims, cfg, tries))
		{
			// The other team, as there is no room at the first one
			victims = 0;
			for(int target = 1; target <= MaxClients; target++)
			{
				if(target == client || !IsClientInGame(target) || !IsPlayerAlive(target))
					continue;
				
				int team2 = GetClientTeam(target);
				if(!SpecTeam && team2 <= TFTeam_Spectator)
					continue;
				
				if((team1 == team2) == friendly)
					continue;
				
				if(team1 != team2 && !arena && TF2U_IsInRespawnRoom(target))
					continue;
				
				victim[victims++] = target;
			}
			
			TeleportToOneOf(client, victim, victims, cfg, tries);
		}
	}
	else if(!StrContains(ability, "rage_tradespam", false))
	{
		Rage_TradeSpam(client, cfg, ability, 1);
	}
	else if(!StrContains(ability, "rage_new_weapon", false))
	{
		Rage_NewWeapon(client, cfg, ability);
	}
	else if(!StrContains(ability, "rage_cloneattack", false))
	{
		Rage_CloneAttack(client, cfg);
	}
	else if(!StrContains(ability, "rage_matrix_attack", false))
	{
		Rage_MatrixAttack(client, cfg, ability);
	}
	else if(!StrContains(ability, "rage_explosive_dance", false))
	{
		Dances[client]++;
		SetEntityMoveType(client, MOVETYPE_NONE);
		
		DataPack pack;
		BossTimers[client].Push(CreateDataTimer(GetFormula(cfg, "initial", TotalPlayersAliveEnemy(CvarFriendlyFire.BoolValue ? -1 : GetClientTeam(client)), 0.15), Timer_RageExplosiveDance, pack));
		pack.WriteCell(GetClientUserId(client));
		pack.WriteString(ability);
		pack.WriteCell(0);
	}
}

public void FF2R_OnAliveChanged2(const int[] alive, const int[] total, int teams)
{
	for(int i; i < teams && i < sizeof(PlayersAlive); i++)
	{
		PlayersAlive[i] = alive[i];
	}
	
	SpecTeam = (total[TFTeam_Unassigned] || total[TFTeam_Spectator]);
}

public void FF2R_OnBossEquipped(int client, bool weapons)
{
	AbilityData ability = FF2R_GetBossData(client).GetAbility("special_noanims");
	if(ability.IsMyPlugin())
	{
		SetEntProp(client, Prop_Send, "m_bUseClassAnimations", ability.GetBool("custom model animation"));
		SetEntProp(client, Prop_Send, "m_bCustomModelRotates", ability.GetBool("custom model rotates"));
	}

	if(weapons && CloneRemoveCfg[client])
		RequestFrame(RemoveCloneCfg, GetClientUserId(client));
}

void RemoveCloneCfg(int userid)
{
	int client = GetClientOfUserId(userid);
	if(CloneRemoveCfg[client])
	{
		FF2R_SetBossData(client, null, true);
		SetEntProp(client, Prop_Send, "m_bForcedSkin", false);
		SetEntProp(client, Prop_Send, "m_nForcedSkin", 0);
		SetEntProp(client, Prop_Send, "m_iPlayerSkinOverride", 0);
		Attrib_Remove(client, "major move speed bonus", 442);
		Attrib_Remove(client, "max health additive bonus", 26);
		Attrib_Remove(client, "healing received penalty", 734);
		Attrib_Remove(client, "reduced_healing_from_medics", 740);
	}
}

public void FF2R_OnBossModifier(int client, ConfigData cfg)
{
	BossData boss = FF2R_GetBossData(client);
	bool update;
	
	if(cfg.GetBool("nolives"))
	{
		int lives = boss.GetInt("lives");
		if(lives > 1)
		{
			boss.SetInt("lives", 1);
			boss.SetInt("livesleft", 1);
			
			int health = boss.GetInt("maxhealth");
			if(health)
			{
				boss.SetInt("maxhealth", health * lives);
			}
			else
			{
				float hp;
				Attrib_Get(client, "max health additive bonus", 26, hp);
				
				hp += float(SDKCall_GetMaxHealth(client) * (lives - 1));
				
				Attrib_Set(client, "max health additive bonus", 26, hp);
			}
			
			SetEntityHealth(client, GetClientHealth(client) * lives);
			update = true;
		}
	}
	
	float multi = cfg.GetFloat("health");
	if(multi > 0.0 && multi != 1.0)
	{
		int health = boss.GetInt("maxhealth");
		if(health)
		{
			boss.SetInt("maxhealth", RoundToZero(float(health) * multi));
		}
		else
		{
			float hp;
			Attrib_Get(client, "max health additive bonus", 26, hp);
			
			hp += float(SDKCall_GetMaxHealth(client)) * (multi - 1.0);
			
			Attrib_Set(client, "max health additive bonus", 26, hp);
		}
		
		SetEntityHealth(client, RoundToZero(float(GetClientHealth(client)) * multi));
		update = true;
	}
	
	if(cfg.GetBool("nopassive"))
	{
		NoAbilities[client] = true;
		AnchorStartTime[client] = 0.0;
		MobilityEnabled[client] = false;
		SpecialCharge[client] = false;
		
		if(boss.GetAbility("spawn_many_objects_on_kill").IsMyPlugin())
			boss.Remove("spawn_many_objects_on_kill");
	}
	
	ConfigData cfgsub = cfg.GetSection("multiply");
	if(cfgsub)
	{
		ModifiyBoss(boss, cfgsub, true);
		update = true;
	}
	
	cfgsub = cfg.GetSection("override");
	if(cfgsub)
	{
		ModifiyBoss(boss, cfgsub, false);
		update = true;
	}
	
	if(update)
		FF2R_UpdateBossAttributes(client);
}

static void ModifiyBoss(ConfigData boss, ConfigData cfg, bool type)
{
	StringMapSnapshot snap = cfg.Snapshot();
	
	int entries = snap.Length;
	if(entries)
	{
		PackVal val;
		for(int i; i < entries; i++)
		{
			int length = snap.KeyBufferSize(i)+1;
			char[] ability = new char[length];
			snap.GetKey(i, ability, length);
			cfg.GetArray(ability, val, sizeof(val));
			switch(val.tag)
			{
				case KeyValType_Section:
				{
					if(val.cfg)
					{
						ConfigData sub = boss.GetSection(ability);
						if(sub)
						{
							ModifiyBoss(sub, view_as<ConfigData>(val.cfg), type);
						}
						else
						{
							boss.Remove(ability);
							
							val.cfg = val.cfg.Clone(FF2R_GetPluginHandle());
							boss.SetArray(ability, val, sizeof(val));
						}
					}
				}
				case KeyValType_Value:
				{
					if(type)
					{
						float value = boss.GetFloat(ability, -69.42);
						if(value != -69.42)
							boss.SetFloat(ability, value * StringToFloat(val.data));
					}
					else
					{
						boss.SetString(ability, val.data);
					}
				}
			}
		}
	}
	
	delete snap;
}

void OnPlayerDeath(Event event, const char[] name, bool dontBroadcast)
{
	int userid = event.GetInt("userid");
	int victim = GetClientOfUserId(userid);
	if(victim)
	{
		if(SoloVictim[victim])
		{
			SoloVictim[victim] = false;
			CPrintToChatAll("%t%t", "Prefix", "Boss Solo Rage Success");
		}
		
		int attacker = GetClientOfUserId(event.GetInt("attacker"));
		if(victim != attacker && attacker > 0 && attacker <= MaxClients)
		{
			BossData boss = FF2R_GetBossData(attacker);
			if(boss)
			{
				AbilityData ability = boss.GetAbility("spawn_many_objects_on_kill");
				if(ability.IsMyPlugin())
					SpawnManyObjects(attacker, victim, ability);
				
				ability = boss.GetAbility("special_dissolve");
				if(ability.IsMyPlugin())
					CreateTimer(0.1, Timer_DissolveRagdoll, userid, TIMER_FLAG_NO_MAPCHANGE);
				
				ability = boss.GetAbility("special_cbs_multimelee");
				if(ability.IsMyPlugin())	// TODO: Change this for the "melee steal" ideaa
				{
					int index = -1;
					StringMapSnapshot snap = ability.Snapshot();
					
					int length;
					int found;
					int keys = snap.Length;
					for(int i; i < keys; i++)
					{
						length = snap.KeyBufferSize(i) + 1;
						char[] buffer = new char[length];
						snap.GetKey(i, buffer, length);
						
						// Skip "plugin_name" and such
						if(IsCharNumeric(buffer[0]) && GetURandomInt() % ++found == 0)
							index = ability.GetInt(buffer, index);
					}
					
					delete snap;
					
					int entity = GetEntPropEnt(attacker, Prop_Send, "m_hActiveWeapon");
					if(IsValidEntity(entity))
					{
						char classname[36];
						if(GetEntityClassname(entity, classname, sizeof(classname)))
						{
							snap = boss.Snapshot();
							
							int entries = snap.Length;
							for(int i; i < entries; i++)
							{
								length = snap.KeyBufferSize(i) + 1;
								char[] buffer = new char[length];
								snap.GetKey(i, buffer, length);
								if(StrEqual(buffer, classname))
								{
									ConfigData cfg = boss.GetSection(buffer);
									if(index != -1)
										cfg.SetInt("index", index);
									
									Rage_NewWeapon(attacker, cfg, buffer);
									break;
								}
							}
							
							delete snap;
						}
					}
				}
				
				ability = boss.GetAbility("special_dropprop");
				if(ability.IsMyPlugin())
				{
					char model[128];
					ability.GetString("model", model, sizeof(model), "error.mdl");
					
					if(ability.GetBool("remove ragdolls"))
						CreateTimer(0.05, Timer_RemoveRagdoll, userid, TIMER_FLAG_NO_MAPCHANGE);
					
					int entity = CreateEntityByName("prop_physics_override");
					if(IsValidEntity(entity))
					{
						PrecacheModel(model);
						SetEntityModel(entity, model);
						SetEntityMoveType(entity, MOVETYPE_VPHYSICS);
						SetEntProp(entity, Prop_Send, "m_CollisionGroup", 1);
						SetEntProp(entity, Prop_Send, "m_usSolidFlags", 16);
						DispatchSpawn(entity);
						
						float pos[3];
						GetEntPropVector(victim, Prop_Send, "m_vecOrigin", pos);
						pos[2] += 20;
						
						// A model without collision can't fall and would hang in the air, so it's put on the floor
						if(GetEntityMoveType(entity) == MOVETYPE_NONE)
						{
							RemoveEntity(entity);
							entity = CreateFloorProp(model, pos);
						}
						
						if(entity != -1)
							TeleportEntity(entity, pos);
						
						float duration = GetFormula(ability, "duration", TotalPlayersAliveEnemy(CvarFriendlyFire.BoolValue ? -1 : GetClientTeam(attacker)), 0.0);
						if(entity != -1 && duration > 0.5)
						{
							FormatEx(model, sizeof(model), "OnUser1 !self:Kill::%.1f:1", duration);
							SetVariantString(model);
							AcceptEntityInput(entity, "AddOutput");
							AcceptEntityInput(entity, "FireUser1");
						}
					}
				}
			}
		}
		
		BossData boss = FF2R_GetBossData(victim);
		if(boss)
		{
			AbilityData ability = boss.GetAbility("spawn_many_objects_on_death");
			if(ability.IsMyPlugin())
				SpawnManyObjects(victim, victim, ability);
		}
		
		if(!(event.GetInt("death_flags") & TF_DEATHFLAG_DEADRINGER))
		{
			for(int target = 1; target <= MaxClients; target++)
			{
				if(CloneOwner[target] == victim)
					ForcePlayerSuicide(target);
			}

			if(OverlayTimer[victim])
				TriggerTimer(OverlayTimer[victim]);
			
			delete CloneTimer[victim];
			CloneTimer[victim] = CreateTimer(0.5, Timer_RemoveCloneStatus, victim);
		}
	}
}

Action Timer_RemoveCloneStatus(Handle timer, int client)
{
	// Cleared first, because changing teams can kill the player, and OnPlayerDeath deletes the timer
	CloneTimer[client] = null;
	
	if(CloneOwner[client])
	{
		CloneOwner[client] = 0;
		FF2R_CreateBoss(client, null);
		ChangeClientTeam(client, CloneLastTeam[client]);
	}
	
	CloneIdle[client] = false;
	CloneLowPrio[client] = false;
	return Plugin_Continue;
}

void OnObjectDeflected(Event event, const char[] name, bool dontBroadcast)
{
	if(!event.GetInt("weaponid")) 
	{
		int client = GetClientOfUserId(event.GetInt("ownerid"));
		if(client > 0 && client <= MaxClients && SpecialUber[client])
		{
			float duration = SpecialUber[client] + 1.5;
			
			SpecialUber[client] = 0.0;
			TF2Tools_RemoveCondition(client, TFCond_UberchargedOnTakeDamage);
			
			SpecialUber[client] = duration;
			duration -= GetGameTime();
			TF2Tools_AddCondition(client, TFCond_UberchargedOnTakeDamage, duration, client);
		}
	}
}

void OnRoundStart(Event event, const char[] name, bool dontBroadcast)
{
	for(int client = 1; client <= MaxClients; client++)
	{
		PlayerSuicide[client] = false;
	}
}

void OnRoundEnd(Event event, const char[] name, bool dontBroadcast)
{
	for(int client = 1; client <= MaxClients; client++)
	{
		if(IsClientInGame(client))
		{
			CloneOwner[client] = 0;
			CloneIdle[client] = false;
			CloneLowPrio[client] = false;
			delete CloneTimer[client];
		}
	}
	
	if(TimescaleTimer)
		TriggerTimer(TimescaleTimer);
}

Action OnKermitSewerSlide(int client, const char[] command, int argc)
{
	// Punish kill binding during the round (pro or anti clone)
	PlayerSuicide[client] = true;
	return Plugin_Continue;
}

Action Hook_SetTransmit(int client, int target)
{
	if(client != target && target > 0 && target <= MaxClients && OverlayMuffled[target] && IsPlayerAlive(target))
		return Plugin_Stop;
	
	return Plugin_Continue;
}

public void Hook_ProjectileSpawned(int entity)
{
	int client = GetEntPropEnt(entity, Prop_Send, "m_hOwnerEntity");
	if(client > 0 && client <= MaxClients)
	{
		BossData boss = FF2R_GetBossData(client);
		if(boss)
		{
			AbilityData ability = boss.GetAbility("special_projectile_model");
			if(ability.IsMyPlugin())
			{
				char buffer[255];
				GetEntityClassname(entity, buffer, sizeof(buffer));
				ConfigData cfg = ability.GetSection(buffer);
				bool scaled;
				if(!cfg)
				{
					// The game spawns a rocket of a weapon twice, which would change its size twice
					static int last = INVALID_ENT_REFERENCE;
					int ref = EntIndexToEntRef(entity);
					scaled = ref == last;
					last = ref;
					
					cfg = ability.GetSection("all");
				}
				
				if(cfg)
				{
					if(cfg.GetString("model", buffer, sizeof(buffer)))
					{
						int model = PrecacheModel(buffer);

						if(cfg.GetBool("hitbox", true))
						{
							SetEntityModel(entity, buffer);
						}
						else
						{
							for(int i; i < 4; i++)
							{
								SetEntProp(entity, Prop_Send, "m_nModelIndexOverrides", model, _, i);
							}
						}
					}
					
					float scale = cfg.GetFloat("scale", 1.0);
					if(!scaled && scale != 1.0 && scale > 0.0)
						SetEntPropFloat(entity, Prop_Send, "m_flModelScale", GetEntPropFloat(entity, Prop_Send, "m_flModelScale") * scale);
				}
			}
			else
			{
				ability = boss.GetAbility("model_projectile_replace");
				if(ability.IsMyPlugin())
				{
					char buffer[64];
					GetEntityClassname(entity, buffer, sizeof(buffer));
					if(ability.GetString(buffer, buffer, sizeof(buffer)))
					{
						PrecacheModel(buffer);
						SetEntityModel(entity, buffer);
					}
				}
			}
		}
	}
}

Action Timer_RageStun(Handle timer, DataPack pack)
{
	pack.Reset();
	int client = GetClientOfUserId(pack.ReadCell());

	if(!client)
		return Plugin_Handled;
	
	// If we error out here, something went wrong somewhere else
	BossTimers[client].Erase(BossTimers[client].FindValue(timer));
	
	char buffer[64];
	pack.ReadString(buffer, sizeof(buffer));
	
	BossData boss = FF2R_GetBossData(client);
	AbilityData cfg = boss.GetAbility(buffer);
	if(cfg.IsMyPlugin())
	{
		int team = GetClientTeam(client);
		bool friendly = cfg.GetBool("friendly", CvarFriendlyFire.BoolValue);
		int alive = TotalPlayersAliveEnemy(friendly ? -1 : team);
		
		float duration = GetFormula(cfg, "duration", alive, 5.0);
		float distance = GetFormula(cfg, "distance", alive, 800.0);
		distance = distance * distance;
		
		int flags = cfg.GetInt("flags", TF_STUNFLAGS_LOSERSTATE);
		float slowdown = GetFormula(cfg, "slowdown", alive, 0.34);
		bool sound = cfg.GetBool("sound");
		int uber = cfg.GetInt("uber");
		bool basejumper = cfg.GetBool("basejumper");
		float maxduration = GetFormula(cfg, "max", alive, duration);
		float addduration = GetFormula(cfg, "add", alive, 0.0);
		float soloduration = GetFormula(cfg, "solo", alive, duration);
		bool scaling = cfg.GetBool("scaling", true);
		
		char particle[48];
		GetStringOrBlank(cfg, "particle", particle, sizeof(particle), "yikes_fx");
		
		TF2U_StartLagCompensation(client);
		
		float pos1[3], pos2[3];
		GetClientEyePosition(client, pos1);
		
		int victims;
		int[] victim = new int[MaxClients - 1];
		for(int target = 1; target <= MaxClients; target++)
		{
			if(target == client || !IsClientInGame(target) || !IsPlayerAlive(target))
				continue;
			
			if(!friendly)
			{
				if(GetClientTeam(target) == team)
					continue;
			}
			
			if(uber < 1 || uber == 2)
			{
				if(IsInvuln(target))
					continue;
			}
			
			if(uber < 2)
			{
				if(TF2_IsPlayerInCondition(target, TFCond_MegaHeal))
					continue;
			}
			
			GetClientEyePosition(target, pos2);
			if(GetVectorDistance(pos1, pos2, true) > distance)
				continue;
			
			victim[victims++] = target;
		}
		
		TF2U_FinishLagCompensation(client);
		
		if(victims == 0)
		{
			duration = 0.0;
		}
		else if(victims == 1)
		{
			duration = soloduration;
			
			if(TF2Tools_Loaded())
			{
				SoloVictim[victim[0]] = true;
				
				for(int target = 1; target <= MaxClients; target++)
				{
					if(IsClientInGame(target))
					{
						GetBossNameCfg(boss, buffer, sizeof(buffer), GetClientLanguage(target));
						CPrintToChatEx(target, client, "%t%t", "Prefix", "Boss Solo Rage", buffer);
					}
				}
			}
		}
		else
		{
			duration += victims * addduration;
			if(duration > maxduration)
				duration = maxduration;
		}
		
		if(duration > 0.0)
		{
			for(int i; i<victims; i++)
			{
				if(basejumper)
					TF2Tools_RemoveCondition(victim[i], TFCond_Parachute);
				
				TF2Tools_StunPlayer(victim[i], scaling ? duration * GetPlayerStunMulti(victim[i]) : duration, slowdown, flags, sound ? client : 0);
				
				if(particle[0])
					AttachParticle(victim[i], particle, duration, 75.0);
			}
		}
	}

	return Plugin_Continue;
}

Action Timer_RageStunSg(Handle timer, DataPack pack)
{
	pack.Reset();
	int client = GetClientOfUserId(pack.ReadCell());

	if(!client)
		return Plugin_Handled;
	
	BossTimers[client].Erase(BossTimers[client].FindValue(timer));
	
	char buffer[64];
	pack.ReadString(buffer, sizeof(buffer));
	
	BossData boss = FF2R_GetBossData(client);
	AbilityData cfg = boss.GetAbility(buffer);
	if(cfg.IsMyPlugin())
	{
		int team = GetClientTeam(client);
		bool friendly = cfg.GetBool("friendly", CvarFriendlyFire.BoolValue);
		int alive = TotalPlayersAliveEnemy(friendly ? -1 : team);
		
		float duration = GetFormula(cfg, "duration", alive, 7.0);
		float distance = GetFormula(cfg, "distance", alive, 800.0);
		distance = distance * distance;
		
		float health = GetFormula(cfg, "health", alive, 0.6);
		float ammo = GetFormula(cfg, "ammo", alive, 0.5);
		float rockets = GetFormula(cfg, "rocket", alive, 0.4);
		
		int buildings = cfg.GetInt("building", 1);
		
		float maxduration = GetFormula(cfg, "max", alive, duration);
		float addduration = GetFormula(cfg, "add", alive, 0.0);
		float soloduration = GetFormula(cfg, "solo", alive, duration);
		bool scaling = cfg.GetBool("scaling", true);
		
		char particle[48];
		GetStringOrBlank(cfg, "particle", particle, sizeof(particle), "yikes_fx");
		
		float pos1[3], pos2[3];
		GetClientEyePosition(client, pos1);
		
		int victims;
		int victim[256];
		
		int entity = MaxClients + 1;
		while(victims < sizeof(victim) && (entity = FindEntityByClassname(entity, "obj_*")) != -1)
		{
			GetEntityClassname(entity, buffer, sizeof(buffer));
			if(!StrContains(buffer, "obj_sentrygun"))
			{
				if(buildings != 1 && buildings != 4 && buildings != 5 && buildings < 7)
					continue;
			}
			else if(!StrContains(buffer, "obj_dispenser"))
			{
				if(buildings != 2 && buildings != 4 && buildings < 6)
					continue;
			}
			else if(!StrContains(buffer, "obj_teleporter"))
			{
				if(buildings != 3 && buildings < 5)
					continue;
			}
			
			if(GetEntProp(entity, Prop_Send, "m_bCarried") || GetEntProp(entity, Prop_Send, "m_bPlacing"))
				continue;
			
			if(!friendly)
			{
				if(GetEntProp(entity, Prop_Send, "m_iTeamNum") == team)
					continue;
			}
			
			GetEntPropVector(entity, Prop_Send, "m_vecOrigin", pos2);
			if(GetVectorDistance(pos1, pos2, true) > distance)
				continue;
			
			victim[victims++] = entity;
		}
		
		if(victims == 1)
		{
			duration = soloduration;
		}
		else if(victims)
		{
			duration += victims * addduration;
			if(duration > maxduration)
				duration = maxduration;
		}
		
		for(int i; i<victims; i++)
		{
			if(health > 0.0)
			{
				if(ammo != 1.0)
				{
					if(HasEntProp(victim[i], Prop_Send, "m_iAmmoShells"))
					{
						SetEntProp(victim[i], Prop_Send, "m_iAmmoShells", RoundToFloor(float(GetEntProp(victim[i], Prop_Send, "m_iAmmoShells")) * ammo));
					}
					else if(HasEntProp(victim[i], Prop_Send, "m_iAmmoMetal"))
					{
						SetEntProp(victim[i], Prop_Send, "m_iAmmoMetal", RoundToFloor(float(GetEntProp(victim[i], Prop_Send, "m_iAmmoMetal")) * ammo));
					}
				}
				
				if(rockets != 1.0 && HasEntProp(victim[i], Prop_Send, "m_iAmmoRockets"))
					SetEntProp(victim[i], Prop_Send, "m_iAmmoRockets", RoundToFloor(float(GetEntProp(victim[i], Prop_Send, "m_iAmmoRockets")) * rockets));
				
				if(duration > 0.0 && !GetEntProp(victim[i], Prop_Send, "m_bDisabled"))
				{
					SetEntProp(victim[i], Prop_Send, "m_bDisabled", true);
					CreateTimer(scaling ? duration * GetBuildingStunMulti(victim[i]) : duration, Timer_EnableBuilding, EntIndexToEntRef(victim[i]), TIMER_FLAG_NO_MAPCHANGE);
				}
				
				if(health != 1.0)
					SDKHooks_TakeDamage(victim[i], client, client, GetEntProp(victim[i], Prop_Data, "m_iMaxHealth") * (1.0 - health), DMG_GENERIC, -1, _, _, false);
			}
			else
			{
				SDKHooks_TakeDamage(victim[i], client, client, GetEntProp(victim[i], Prop_Data, "m_iMaxHealth") * 4.0, DMG_GENERIC, -1, _, _, false);
			}
			
			if(particle[0] && duration > 0.0)
				AttachParticle(victim[i], particle, duration, 75.0);
		}
	}
	return Plugin_Continue;
}

Action Timer_RageTradeSpam(Handle timer, DataPack pack)
{
	pack.Reset();
	int client = GetClientOfUserId(pack.ReadCell());

	if(!client)
		return Plugin_Handled;
	
	BossTimers[client].Erase(BossTimers[client].FindValue(timer));
	
	char buffer[64];
	pack.ReadString(buffer, sizeof(buffer));
	
	BossData boss = FF2R_GetBossData(client);
	AbilityData ability = boss.GetAbility(buffer);
	if(ability.IsMyPlugin())
		Rage_TradeSpam(client, ability, buffer, pack.ReadCell());

	return Plugin_Handled;
}

void Rage_TradeSpam(int client, ConfigData cfg, const char[] ability, int phase)
{
	char file[128];
	cfg.GetString("path", file, sizeof(file), "freak_fortress_2/demopan/trade_");
	
	int team = CvarFriendlyFire.BoolValue ? -1 : GetClientTeam(client);
	
	
	float duration = GetFormula(cfg, "duration", TotalPlayersAliveEnemy(team), 6.0);
	bool more = cfg.GetInt("count", 12) > phase;
	int blind = cfg.GetInt("blind");
	int muffle = cfg.GetInt("muffle", 1);
	float distance = cfg.GetFloat("distance", 99999.9);
	int victims;
	int[] victim = new int[MaxClients];

	char temp[128];
	FormatEx(temp, sizeof(temp), "%s%d", file, phase);
	bool[] chosen = new bool[MaxClients + 1];
	int players[MAXTF2PLAYERS];
	Targets found;
	for(int group; group < Group_MAX; group++)
	{
		// Teammates are enemies too with friendly fire
		if(!IsChosen(cfg, group, Group_Enemies) && !(team == -1 && group == Group_Allies && IsChosen(cfg, Group_Enemies, Group_Enemies)))
			continue;
		
		int count = group == Group_Listed ? GetTargets(client, cfg, players, found) : GetGroupWithin(client, group, distance, 0.0, players);
		for(int i; i < count; i++)
		{
			chosen[players[i]] = true;
		}
	}
	
	for(int target = 1; target <= MaxClients; target++)
	{
		if(!chosen[target])
			continue;
		
		delete OverlayTimer[target];
		
		SetVariantString(temp);
		AcceptEntityInput(target, "SetScriptOverlayMaterial", target, target);
		
		OverlayTimer[target] = CreateTimer(duration, Timer_RemoveOverlay, target);
		OverlayBy[target] = client;
		strcopy(OverlayFile[target], sizeof(OverlayFile[]), temp);
		
		victim[victims++] = target;
		
		OverlayMuffled[target] = (muffle > 1 || (!more && muffle));
	}
	
	if(victims)
	{
		FF2R_EmitBossSound(victim, victims, "sound_tradespam", client);
		
		if(blind > 1 || (!more && blind))
		{
			BfWrite msg = view_as<BfWrite>(StartMessage("Fade", victim, victims));
			msg.WriteShort(100);
			msg.WriteShort(RoundFloat(duration * 500.0));
			msg.WriteShort(0x0001);
			msg.WriteByte(0);
			msg.WriteByte(0);
			msg.WriteByte(0);
			msg.WriteByte(255);
			EndMessage();
		}
	}
	
	if(more)
	{
		DataPack pack;
		BossTimers[client].Push(CreateDataTimer(GetFormula(cfg, "delay", phase, 0.5), Timer_RageTradeSpam, pack));
		pack.WriteCell(GetClientUserId(client));
		pack.WriteString(ability);
		pack.WriteCell(phase + 1);
	}
}

void Formula_EnemyPlayers(const char[] var_name, int var_name_len, float &f, any data)
{
	f = float(TotalPlayersAliveEnemy((!data || CvarFriendlyFire.BoolValue) ? -1 : GetClientTeam(data)));
}

void Rage_NewWeapon(int client, ConfigData cfg, const char[] ability)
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
	}
	
	int entity = TF2Items_CreateFromCfg(client, classname, cfg, _, Formula_EnemyPlayers);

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

		// Switch normally first, so the old weapon is put away and the new one is drawn
		TF2U_SetPlayerActiveWeapon(client, entity);
		if(cfg.GetBool("force switch"))
			SetEntPropEnt(client, Prop_Send, "m_hActiveWeapon", entity);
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

void Rage_CloneAttack(int client, ConfigData cfg)
{
	int team1 = GetClientTeam(client);
	int amount = RoundToCeil(GetFormula(cfg, "amount", TotalPlayersAliveEnemy(CvarFriendlyFire.BoolValue ? -1 : team1), 1.0));
	if(amount > 0)
	{
		float pos[3];
		GetEntPropVector(client, Prop_Send, "m_vecOrigin", pos);
		
		int owner = cfg.GetBool("die on boss death", true) ? client : -1;
		bool allowBosses = cfg.GetBool("allow bosses", false);
		bool lowPrio = cfg.GetBool("low prio", false);

		ConfigData minion = cfg.GetSection("character");
		
		int victims;
		int[][] victim = new int[MaxClients - 1][2];
		for(int target = 1; target <= MaxClients; target++)
		{
			if(client == target || !IsClientInGame(target))
				continue;
			
			if(CloneLowPrio[target])
			{
				// Don't resummon low prio
				if(lowPrio)
					continue;
			}

			if(FF2R_GetBossData(target))
			{
				// Don't summon bosses (unless low prio)
				if(!CloneLowPrio[target] && !allowBosses)
					continue;
			}
			
			int team2 = GetClientTeam(target);

			// +4 for the same team
			int points = (team1 == team2) ? 4 : 0;

			if(IsPlayerAlive(target) && FF2R_GetClientMinion(target) != 2)
			{
				// Don't steal alive players
				if(team1 != team2)
					continue;
			}
			else
			{
				// Don't summon dead spectators
				if(team2 <= TFTeam_Spectator)
					continue;
				
				// +2 for being dead already
				points += 2;
			}

			if(!PlayerSuicide[target])
			{
				// +1 for being a good person
				points++;
			}

			victim[victims][0] = target;
			victim[victims][1] = points;
			victims++;
		}
		
		if(victims)
		{
			if(victims > amount)
			{
				SortCustom2D(victim, victims, CloneSorting);
				victims = amount;
			}
			
			SpawnCloneList(victim, victims, minion, owner, team1, pos, cfg);
		}
	}
}

int CloneSorting(int[] elem1, int[] elem2, const int[][] array, Handle hndl)
{
	if(elem1[1] > elem2[1])
		return -1;
	
	if(elem1[1] < elem2[1])
		return 1;
	
	return 0;
}

void SpawnCloneList(int[][] clients, int amount, ConfigData cfg, int owner, int team, const float pos[3], ConfigData ability)
{
	bool rivalTeam = ability.GetBool("rival", false);
	bool teleToSpawn = ability.GetBool("move to spawn", false);
	bool lowPrio = ability.GetBool("low prio", false);
	bool highPrio = ability.GetBool("high prio", false);
	bool weaponsOnly = (cfg && ability.GetBool("weapons only", false));
	
	if(rivalTeam)
		team = (team == 2) ? 3 : 2;
	
	float vel[3];
	for(int i; i < amount; i++)
	{
		int client = clients[i][0];
		
		if(!CloneOwner[client])
			CloneLastTeam[client] = GetClientTeam(client);
		
		CloneLowPrio[client] = lowPrio;
		CloneRemoveCfg[client] = weaponsOnly;
		delete CloneTimer[client];
		
		if(cfg)
		{
			FF2R_CreateBoss(client, cfg, team);
		}
		else
		{
			ChangeClientTeam(client, team);
		}

		FF2R_SetClientMinion(client, highPrio ? 0 : 1);
		
		CloneOwner[client] = owner;
		
		vel[0] = GetRandomFloat(-500.0, 500.0);
		vel[1] = GetRandomFloat(-500.0, 500.0);
		vel[2] = GetRandomFloat(300.0, 500.0);
		
		TF2Tools_RespawnPlayer(client);
		SetEntProp(client, Prop_Send, "m_bDucked", true);
		SetEntityFlags(client, GetEntityFlags(client) | FL_DUCKING);

		if(!teleToSpawn)
		{
			float spot[3];
			FindFreeSpotOrSame(client, pos, spot);
			TeleportEntity(client, spot, _, vel);
		}
		
		// Lessen the strength cap between active and AFK players
		if(TF2Tools_Loaded())
		{
			CloneIdle[client] = true;
			TF2Tools_AddCondition(client, TFCond_HalloweenKartNoTurn, 2.0);
			TF2Tools_AddCondition(client, TFCond_DisguisedAsDispenser, 20.0);
			TF2Tools_AddCondition(client, TFCond_UberchargedOnTakeDamage, 20.0);
			TF2Tools_AddCondition(client, TFCond_MegaHeal, 15.0);
		}
		
		if(owner > 0)
			SDKHook(client, SDKHook_OnTakeDamage, CloneTakeDamage);

		ClientCommand(client, "playgamesound ui/system_message_alert.wav");
	}
}

Action CloneTakeDamage(int victim, int &attacker, int &inflictor, float &damage, int &damagetype, int &weapon, float damageForce[3], float damagePosition[3], int damagecustom)
{
	if(CloneIdle[victim])
	{
		if(attacker > MaxClients && damage > 10.0)
		{
			if(CloneOwner[victim] > 0)
			{
				static const float vel[] = {90.0, 0.0, 0.0};
				
				float pos[3], spot[3];
				GetEntPropVector(CloneOwner[victim], Prop_Send, "m_vecOrigin", pos);
				FindFreeSpotOrSame(victim, pos, spot);
				TeleportEntity(victim, spot, _, vel);
				return Plugin_Handled;
			}
		}
	}
	else
	{
		SDKUnhook(victim, SDKHook_OnTakeDamage, CloneTakeDamage);
	}
	return Plugin_Continue;
}

void Rage_MatrixAttack(int client, ConfigData cfg, const char[] ability)
{
	int team = GetClientTeam(client);
	int alive = TotalPlayersAliveEnemy(CvarFriendlyFire.BoolValue ? -1 : team);
	float timescale = GetFormula(cfg, "timescale", alive, 0.1);
	if(timescale <= 0.0)
		timescale = 1.0;
	
	float duration = GetFormula(cfg, "duration", alive, 2.0) * timescale;
	
	char particle[48];
	if(GetStringOrBlank(cfg, "particle", particle, sizeof(particle), team % 2 ? "scout_dodge_blue" : "scout_dodge_red"))
		AttachParticle(client, particle, duration, 75.0);
	
	float gameTime = GetGameTime();
	MatrixFor[client] = gameTime + duration;
	MatrixDelay[client] = gameTime + (GetFormula(cfg, "initial", alive, 0.5) * timescale);
	strcopy(MatrixName[client], sizeof(MatrixName[]), ability);
	
	// Another ability can be slowing down time
	if(timescale == 1.0)
		return;
	
	TimescaleSound(client, CvarTimeScale.FloatValue, timescale);
	
	CvarTimeScale.FloatValue = timescale;
	if(!TimescaleTimer)
	{
		for(int target = 1; target <= MaxClients; target++)
		{
			if(IsClientInGame(target) && !IsFakeClient(target))
				CvarCheats.ReplicateToClient(target, "1");
		}
	}
	
	delete TimescaleTimer;
	
	TimescaleTimer = CreateTimer(duration, Timer_RestoreTime, GetClientUserId(client));
}

Action Timer_RestoreTime(Handle timer, int userid)
{
	TimescaleTimer = null;
	
	int client = GetClientOfUserId(userid);
	if(client && !Subplugin_GetBossData(client))
		client = 0;
	
	TimescaleSound(client, CvarTimeScale.FloatValue, 1.0);
	
	CvarTimeScale.FloatValue = 1.0;
	if(!CvarCheats.BoolValue)
	{
		for(int target = 1; target <= MaxClients; target++)
		{
			if(IsClientInGame(target) && !IsFakeClient(target))
				CvarCheats.ReplicateToClient(target, "0");
		}
	}
	return Plugin_Continue;
}

void TimescaleSound(int client, float current, float newvalue)
{
	if(current > newvalue)
	{
		if(!client || !FF2R_EmitBossSoundToAll("sound_time_speedup", client))
		{
			EmitSoundToAll("replay/enterperformancemode.wav");
			EmitSoundToAll("replay/enterperformancemode.wav");
		}
	}
	else if(current != newvalue)
	{
		if(!client || !FF2R_EmitBossSoundToAll("sound_time_speeddown", client))
		{
			EmitSoundToAll("replay/exitperformancemode.wav");
			EmitSoundToAll("replay/exitperformancemode.wav");
		}	
	}
}

Action Timer_RageExplosiveDance(Handle timer, DataPack pack)
{
	pack.Reset();
	int client = GetClientOfUserId(pack.ReadCell());

	if(!client)
		return Plugin_Handled;
	
	BossTimers[client].Erase(BossTimers[client].FindValue(timer));
	
	char buffer[64];
	pack.ReadString(buffer, sizeof(buffer));
	
	BossData boss = FF2R_GetBossData(client);
	AbilityData ability = boss.GetAbility(buffer);
	if(ability.IsMyPlugin())
	{
		Rage_ExplosiveDance(client, ability, buffer, pack.ReadCell());
	}
	else
	{
		Dances[client]--;
		EndDance(client);
	}

	return Plugin_Handled;
}

void Rage_ExplosiveDance(int client, ConfigData cfg, const char[] ability, int count)
{
	if(!IsPlayerAlive(client))
	{
		Dances[client]--;
		return;
	}
	
	int alive = TotalPlayersAliveEnemy(CvarFriendlyFire.BoolValue ? -1 : GetClientTeam(client));
	float damage = GetFormula(cfg, "damage", alive, 180.0);
	float distance = GetFormula(cfg, "distance", alive, 350.0);
	int magnitude = RoundFloat(GetFormula(cfg, "magnitude", alive, 280.0));
	int radius = RoundFloat(GetFormula(cfg, "radius", alive, 200.0));
	int amount = cfg.GetInt("amount", 5);
	
	if(count == 0 && cfg.GetBool("taunt", true))
		FakeClientCommand(client, "taunt");
	
	bool ground = view_as<bool>(GetEntityFlags(client) & FL_ONGROUND);
	
	float pos1[3], pos2[3];
	GetEntPropVector(client, Prop_Send, "m_vecOrigin", pos1);
	for(int i; i < amount; i++)
	{
		int entity = CreateEntityByName("env_explosion");
		if(entity != -1)
		{
			DispatchKeyValueFloat(entity, "DamageForce", damage);
			SetEntProp(entity, Prop_Data, "m_iMagnitude", magnitude, 4);
			SetEntProp(entity, Prop_Data, "m_iRadiusOverride", radius, 4);
			SetEntPropEnt(entity, Prop_Data, "m_hOwnerEntity", client);

			DispatchSpawn(entity);
			
			pos2[0] = pos1[0] + GetRandomFloat(-distance, distance);
			pos2[1] = pos1[1] + GetRandomFloat(-distance, distance);
			
			if(ground)
			{
				pos2[2] = pos1[2] + GetRandomFloat(0.0, distance * 0.285714);
			}
			else
			{
				pos2[2] = pos1[2] + GetRandomFloat(distance * -0.428571, distance * 0.428571);
			}
			
			TeleportEntity(entity, pos2);
			AcceptEntityInput(entity, "Explode");
			AcceptEntityInput(entity, "kill");
		}
	}
	
	if(cfg.GetInt("count", 35) > count)
	{
		DataPack pack;
		BossTimers[client].Push(CreateDataTimer(GetFormula(cfg, "delay", count, 0.12), Timer_RageExplosiveDance, pack));
		pack.WriteCell(GetClientUserId(client));
		pack.WriteString(ability);
		pack.WriteCell(count + 1);
	}
	else
	{
		Dances[client]--;
		EndDance(client);
	}
}

// Lets the boss move again, unless another dance still goes on
void EndDance(int client)
{
	if(!Dances[client] && IsPlayerAlive(client) && GetEntityMoveType(client) == MOVETYPE_NONE)
		SetEntityMoveType(client, MOVETYPE_WALK);
}

void SpawnManyObjects(int client, int target, ConfigData cfg)
{
	char model[128];
	cfg.GetString("model", model, sizeof(model), "error.mdl");
	
	int alive = TotalPlayersAliveEnemy(CvarFriendlyFire.BoolValue ? -1 : GetClientTeam(client));
	int skin = cfg.GetInt("skin");
	int amount = RoundFloat(GetFormula(cfg, "amount", alive, 14.0));
	float distance = GetFormula(cfg, "distance", alive, 30.0);
	
	static const float ang[] = {90.0, 0.0, 0.0};
	
	float pos[3], vel[3];
	GetClientAbsOrigin(target, pos);
	pos[2] += distance;
	for(int i; i < amount; i++)
	{
		int entity = CreateEntityByName("tf_ammo_pack");
		if(entity != -1)
		{
			PrecacheModel(model);
			SetEntityModel(entity, model);
			DispatchKeyValue(entity, "OnPlayerTouch", "!self,Kill,,0,-1");
			
			SetEntProp(entity, Prop_Send, "m_nSkin", skin);
			SetEntProp(entity, Prop_Send, "m_nSolidType", 6);
			SetEntProp(entity, Prop_Send, "m_usSolidFlags", 152);
			SetEntProp(entity, Prop_Send, "m_triggerBloat", 24);
			SetEntProp(entity, Prop_Send, "m_CollisionGroup", 1);
				
			vel[0] = GetRandomFloat(-400.0, 400.0);
			vel[1] = GetRandomFloat(-400.0, 400.0);
			vel[2] = GetRandomFloat(300.0, 500.0);
			
			DispatchSpawn(entity);
			TeleportEntity(entity, pos, ang, vel);
			
			static int offset;
			if(!offset)
				offset = GetEntSendPropOffs(entity, "m_vecInitialVelocity", true);
			
			SetEntData(entity, offset - 4, 1, _, true);
			
			SDKHook(entity, SDKHook_StartTouch, Hook_PickupDelay);
			SDKHook(entity, SDKHook_Touch, Hook_PickupDelay);
			
			CreateTimer(1.0, Timer_PickupDelay, EntIndexToEntRef(entity), TIMER_FLAG_NO_MAPCHANGE);
		}
	}
}

Action Timer_PickupDelay(Handle timer, int ref)
{
	int entity = EntRefToEntIndex(ref);
	if(entity != INVALID_ENT_REFERENCE)
	{
		SDKUnhook(entity, SDKHook_StartTouch, Hook_PickupDelay);
		SDKUnhook(entity, SDKHook_Touch, Hook_PickupDelay);
	}
	return Plugin_Continue;
}

Action Hook_PickupDelay(int entity, int client)
{
	return Plugin_Handled;
}

// To a random one of them who has enough room around them. Returns false if nobody has
bool TeleportToOneOf(int client, int[] targets, int count, ConfigData cfg, int &tries)
{
	SortIntegers(targets, count, Sort_Random);
	
	float pos[3], spot[3];
	for(int i; i < count && tries < MAX_ROOM_TRIES; i++, tries++)
	{
		GetEntPropVector(targets[i], Prop_Send, "m_vecOrigin", pos);
		if(FindFreeSpot(client, pos, spot))
		{
			Rage_TeleportToTarget(client, targets[i], spot, cfg);
			return true;
		}
	}
	
	return false;
}

void Rage_TeleportToTarget(int client, int target, const float spot[3], ConfigData cfg)
{
	int alive = TotalPlayersAliveEnemy(CvarFriendlyFire.BoolValue ? -1 : GetClientTeam(client));
	float stun = GetFormula(cfg, "stun", alive, 2.0);
	
	if(stun > 0.0)
	{
		int flags = cfg.GetInt("flags", TF_STUNFLAGS_LOSERSTATE);
		float slowdown = GetFormula(cfg, "slowdown", alive, 1.0);
		bool sound = cfg.GetBool("sound");

		if(slowdown > 0.0)
			TF2Tools_RemoveCondition(client, TFCond_MegaHeal);
		
		TF2Tools_StunPlayer(client, stun, slowdown, flags, sound ? client : 0);
		SetEntPropFloat(client, Prop_Send, "m_flNextAttack", GetGameTime() + stun);

		TF2Tools_AddCondition(target, TFCond_UberchargedHidden, 0.2, client);

		char particle[48];
		if(cfg.GetString("particle", particle, sizeof(particle)))
			AttachParticle(client, particle, stun, 75.0);

		DataPack pack;
		CreateDataTimer(stun, Timer_RestoreCollision, pack, TIMER_FLAG_NO_MAPCHANGE);
		pack.WriteCell(GetClientUserId(client));
		int group = GetEntProp(client, Prop_Send, "m_CollisionGroup");
		pack.WriteCell(group == 17 ? 5 : group);	// 17 is only for a moment after "rage_teleport_aim"

		SetEntityCollisionGroup(client, 2);
	}
	
	SetEntProp(client, Prop_Send, "m_bDucked", true);
	SetEntityFlags(client, GetEntityFlags(client) | FL_DUCKING);
	TeleportEntity(client, spot, _, view_as<float>({0.0, 0.0, 0.0}));
}

Action Timer_EnableBuilding(Handle timer, int ref)
{
	int entity = EntRefToEntIndex(ref);
	if(entity != INVALID_ENT_REFERENCE)
		SetEntProp(entity, Prop_Send, "m_bDisabled", false);
	
	return Plugin_Continue;
}

Action Timer_RemoveOverlay(Handle timer, int client)
{
	OverlayTimer[client] = null;
	OverlayMuffled[client] = false;
	
	if(IsClientInGame(client))
	{
		// A newer picture of another plugin stays
		char current[PLATFORM_MAX_PATH];
		GetEntPropString(client, Prop_Send, "m_szScriptOverlayMaterial", current, sizeof(current));
		if(!StrEqual(current, OverlayFile[client], false))
			return Plugin_Continue;
		
		SetVariantString("");
		AcceptEntityInput(client, "SetScriptOverlayMaterial", client, client);
	}
	return Plugin_Continue;
}

Action Timer_DissolveRagdoll(Handle timer, any userid)
{
	int client = GetClientOfUserId(userid);
	if(client)
	{
		int ragdoll = GetEntPropEnt(client, Prop_Send, "m_hRagdoll");
		if(IsValidEntity(ragdoll))
		{
			int dissolver = CreateEntityByName("env_entity_dissolver");
			if(dissolver != -1)
			{
				DispatchKeyValue(dissolver, "dissolvetype", "0");
				DispatchKeyValue(dissolver, "magnitude", "200");
				DispatchKeyValue(dissolver, "target", "!activator");
				
				AcceptEntityInput(dissolver, "Dissolve", ragdoll);
				AcceptEntityInput(dissolver, "Kill");
			}
		}
	}
	return Plugin_Continue;
}

// Moves the position to the floor below it
int CreateFloorProp(const char[] model, float pos[3])
{
	int entity = CreateEntityByName("prop_dynamic_override");
	if(entity == -1)
		return -1;
	
	DispatchKeyValue(entity, "model", model);
	DispatchKeyValue(entity, "solid", "0");
	DispatchSpawn(entity);
	
	TR_TraceRay(pos, {90.0, 0.0, 0.0}, MASK_PLAYERSOLID_BRUSHONLY, RayType_Infinite);
	if(TR_DidHit())
		TR_GetEndPosition(pos);
	
	return entity;
}

Action Timer_RemoveRagdoll(Handle timer, any userid)
{
	int client = GetClientOfUserId(userid);
	if(client)
	{
		int ragdoll = GetEntPropEnt(client, Prop_Send, "m_hRagdoll");
		if(IsValidEntity(ragdoll))
			AcceptEntityInput(ragdoll, "Kill");
	}
	return Plugin_Continue;
}

Action Timer_RestoreCollision(Handle timer, DataPack pack)
{
	pack.Reset();
	int client = GetClientOfUserId(pack.ReadCell());
	if(client && GetEntProp(client, Prop_Send, "m_CollisionGroup") == 2)
	{
		int group = pack.ReadCell();
		if(IsPlayerAlive(client) && IsInsideEnemy(client))	// Both would be stuck
		{
			DataPack again;
			CreateDataTimer(0.2, Timer_RestoreCollision, again, TIMER_FLAG_NO_MAPCHANGE);
			again.WriteCell(GetClientUserId(client));
			again.WriteCell(group);
		}
		else
		{
			SetEntityCollisionGroup(client, group);
		}
	}
	
	return Plugin_Continue;
}

int TotalPlayersAliveEnemy(int team = -1)
{
	int amount;
	for(int i = SpecTeam ? TFTeam_Unassigned : TFTeam_Red; i < TFTeam_MAX; i++)
	{
		if(i != team)
			amount += PlayersAlive[i];
	}
	
	return amount;
}

float GetPlayerStunMulti(int client)
{
	int health = GetClientHealth(client);
	float multi = float(health);
	if(multi > 525.0)
		multi = 525.0;
	
	// 1 HP = x1.15
	// 150 HP = x1.0
	// 300 HP = x0.85
	multi = 1.15 - (multi * 0.001);
	
	// Ranged damage attributes
	multi *= Attrib_FindOnPlayer(client, "dmg taken from fire reduced", 60, true) *
			 Attrib_FindOnPlayer(client, "dmg taken from fire increased", 61, true) *
			 Attrib_FindOnPlayer(client, "dmg taken from blast reduced", 64, true) *
			 Attrib_FindOnPlayer(client, "dmg taken from blast increased", 65, true) *
			 Attrib_FindOnPlayer(client, "dmg taken from bullets reduced", 66, true) *
			 Attrib_FindOnPlayer(client, "dmg taken from bullets increased", 67, true) *
			 Attrib_FindOnPlayer(client, "dmg taken increased", 412, true) *
			 Attrib_FindOnPlayer(client, "SET BONUS: dmg taken from fire reduced set bonus", 492, true) *
			 Attrib_FindOnPlayer(client, "SET BONUS: dmg taken from bullets increased", 516, true) *
			 Attrib_FindOnPlayer(client, "CARD: dmg taken from bullets reduced", 1001, true);
	
	// Mark-for-Death = x1.35
	if(TF2_IsPlayerInCondition(client, TFCond_MarkedForDeath) ||
	   TF2_IsPlayerInCondition(client, TFCond_MarkedForDeathSilent) ||
	   TF2_IsPlayerInCondition(client, TFCond_PasstimePenaltyDebuff))
		multi *= 1.35;
	
	// Ranged damage attributes
	int active = GetEntPropEnt(client, Prop_Send, "m_hActiveWeapon");
	multi *= Attrib_FindOnWeapon(client, active, "dmg from ranged reduced", 205, true) *
			 Attrib_FindOnWeapon(client, active, "dmg taken from fire reduced on active", 794, true) *
			 Attrib_FindOnWeapon(client, active, "mult_dmgtaken_active", 852, true);
	
	if(TF2_IsPlayerInCondition(client, TFCond_Slowed) && health < SDKCall_GetMaxHealth(client) / 2)
		multi *= Attrib_FindOnWeapon(client, active, "spunup_damage_resistance", 738, true);
	
	return multi;
}

float GetBuildingStunMulti(int entity)
{
	if(GetEntProp(entity, Prop_Send, "m_bMiniBuilding"))
		return 0.8;
	
	return 0.9 + (float(GetEntProp(entity, Prop_Send, "m_iUpgradeLevel")) * 0.1);
}

float GetFormula(ConfigData cfg, const char[] key, int players, float defaul = 0.0)
{
	static char buffer[1024];
	if(!cfg.GetString(key, buffer, sizeof(buffer)))
		return defaul;
	
	return ParseExpr(buffer, Formula_BasicValue, float(players));
}

void SDKCall_SetJumpBlastState(int client, int state)
{
	if(SDKSetBlastJumpState)
		SDKCall(SDKSetBlastJumpState, client, state, false);
}

bool IsInvuln(int client)
{
	return (TF2_IsPlayerInCondition(client, TFCond_Ubercharged) ||
		TF2_IsPlayerInCondition(client, TFCond_UberchargedCanteen) ||
		TF2_IsPlayerInCondition(client, TFCond_UberchargedHidden) ||
		TF2_IsPlayerInCondition(client, TFCond_UberchargedOnTakeDamage) ||
		TF2_IsPlayerInCondition(client, TFCond_Bonked) ||
		TF2_IsPlayerInCondition(client, TFCond_HalloweenGhostMode) ||
		!GetEntProp(client, Prop_Data, "m_takedamage"));
}

void ConstrainDistance(const float[] startPoint, float[] endPoint, float distance, float maxDistance)
{
	float constrainFactor = maxDistance / distance;
	endPoint[0] = ((endPoint[0] - startPoint[0]) * constrainFactor) + startPoint[0];
	endPoint[1] = ((endPoint[1] - startPoint[1]) * constrainFactor) + startPoint[1];
	endPoint[2] = ((endPoint[2] - startPoint[2]) * constrainFactor) + startPoint[2];
}

void Formula_BasicValue(const char[] var_name, int var_name_len, float &f, any data)
{
	if(CharToLower(var_name[0]) == 'n' || CharToLower(var_name[0]) == 'x')
		f = data;
}

bool TraceRay_DontHitSelf(int entity, int mask, any data)
{
	return (entity != data);
}
