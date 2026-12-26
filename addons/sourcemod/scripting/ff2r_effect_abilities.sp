/*
	Parts for looks, sounds, music and text.
	The other parts are in the other ff2r_..._abilities plugins. Together they build an ability, whichever plugin they are from.
	
	The "rage_target_..." abilities pick the boss's target, and other parts work on it.
	Abilities in the same slot activate in no particular order. Use different slots when the order matters.
	
	Parts that affect players have a setting for each group: "boss", "target", "enemies" and "allies".
	Groups that are left out are not affected. The boss is not one of the allies.
	"distance" is how close to the boss enemies and allies have to be. If left blank, there is no limit.
	
	"rage_model"	// Changes the model
	{
		"slot"			"0"			// Ability slot
		"model"			"models/player/saxton_hale/w_easteregg.mdl"	// Filepath
		"animations"	"true"		// If the model plays the class's animations
		"duration"		"10.0"		// Duration, the old model comes back after. 0 to keep it
		"boss"			"true"		// If to change the boss
		"target"		"false"		// If to change the target
		"enemies"		"false"		// If to change enemies
		"allies"		"false"		// If to change allies
		"distance"		""			// Max distance of enemies and allies
		
		"plugin_name"	"ff2r_effect_abilities"
	}
	
	"rage_skin"	// Changes the skin of the model
	{
		"slot"			"0"			// Ability slot
		"skin"			"1"			// Number of the skin, "random" for one of the first "count"
		"count"			"2"			// With "random", how many the model has
		"duration"		"0.0"		// Duration, 0 until it changes again
		
		"plugin_name"	"ff2r_effect_abilities"
	}
	
	"rage_scale"	// Changes the size. Growing in a tight space can get a player stuck
	{
		"slot"			"0"			// Ability slot
		"boss"			"1.5"		// Size of the boss
		"target"		""			// Size of the target
		"enemies"		"0.5"		// Size of enemies
		"allies"		""			// Size of allies
		"distance"		"500.0"		// Max distance of enemies and allies
		"duration"		"10.0"		// Duration
		
		"plugin_name"	"ff2r_effect_abilities"
	}
	
	"special_scale"	// Size of the boss when "rage_scale" is not changing it
	{
		"scale"			"0.7"		// Size
		
		"plugin_name"	"ff2r_effect_abilities"
	}
	
	"rage_outline"	// Shows players through walls, to everyone
	{
		"slot"			"0"			// Ability slot
		"duration"		"8.0"		// Duration
		"boss"			"false"		// If to outline the boss
		"target"		"false"		// If to outline the target
		"enemies"		"true"		// If to outline enemies
		"allies"		"false"		// If to outline allies
		"distance"		""			// Max distance of enemies and allies
		
		"plugin_name"	"ff2r_effect_abilities"
	}
	
	"rage_particle"	// Shows a particle effect on players
	{
		"slot"			"0"			// Ability slot
		"particle"		"ghost_appearation"	// Particle effect
		"duration"		"3.0"		// Duration
		"height"		"40.0"		// How far above the feet
		"attachment"	""			// Attachment point of the model, such as "head". If filled, "height" isn't used
		"boss"			"true"		// If to show it on the boss
		"target"		"false"		// If to show it on the target
		"enemies"		"false"		// If to show it on enemies
		"allies"		"false"		// If to show it on allies
		"distance"		""			// Max distance of enemies and allies
		
		"plugin_name"	"ff2r_effect_abilities"
	}
	
	"rage_color"	// Colors players, or makes them see-through. Weapons and cosmetics too
	{
		"slot"			"0"			// Ability slot
		"color"			"255 ; 255 ; 255 ; 128"	// Red, green, blue and alpha. Alpha 0 is invisible
		"duration"		"10.0"		// Duration, 0 to keep it
		"boss"			"true"		// If to color the boss
		"target"		"false"		// If to color the target
		"enemies"		"false"		// If to color enemies
		"allies"		"false"		// If to color allies
		"distance"		""			// Max distance of enemies and allies
		
		"plugin_name"	"ff2r_effect_abilities"
	}
	
	"special_color"	// Color of the boss when "rage_color" is not changing it
	{
		"color"			"255 ; 0 ; 0 ; 255"	// Red, green, blue and alpha
		
		"plugin_name"	"ff2r_effect_abilities"
	}
	
	"rage_fog"	// Covers the map in fog
	{
		"slot"			"0"			// Ability slot
		"color"			"255 ; 255 ; 255"	// Red, green and blue
		"start"			"64.0"		// Distance where the fog begins
		"end"			"384.0"		// Distance where it is thickest
		"density"		"1.0"		// Thickness at the end, from 0.0 to 1.0
		"duration"		"8.0"		// Duration (0=Until the round ends)
		"boss"			"true"		// If the boss sees it
		"enemies"		"true"		// If enemies see it
		"allies"		"true"		// If allies see it
		
		"plugin_name"	"ff2r_effect_abilities"
	}
	
	"rage_music"	// Plays other music for everyone
	{
		"slot"			"0"			// Ability slot
		"path"			"ui/gamestartup1.mp3"	// Filepath, without "sound"
		"time"			"60.0"		// Length of the music. It starts again after
		"name"			""			// Name of the music, shown in chat
		"artist"		""			// Artist, shown in chat
		"duration"		"0.0"		// Time before the boss's own music comes back (0=Not until the round ends)
		
		"plugin_name"	"ff2r_effect_abilities"
	}
	
	"rage_text"	// Shows a text
	{
		"slot"			"0"			// Ability slot
		"text"			"HELLO"		// Text, can use "text_en", etc. {boss} is the name of the player who is the boss, {target} that of the target
		"type"			"hud"		// Where it is: "hud", "center", "hint" or "chat". Chat can have colors such as {olive}
		"duration"		"5.0"		// How long a "hud" text stays
		"x"				"-1.0"		// Horizontal position of a "hud" text (-1.0=Center)
		"y"				"0.3"		// Vertical position of it
		"color"			"255 ; 255 ; 255 ; 255"	// Red ; Green ; Blue ; Alpha of it
		"boss"			"true"		// If the boss sees it
		"target"		"false"		// If the target sees it
		"enemies"		"true"		// If enemies see it
		"allies"		"true"		// If allies see it
		"dead"			"true"		// If dead players and spectators see it
		"distance"		""			// Max distance of enemies and allies
		
		"plugin_name"	"ff2r_effect_abilities"
	}
	
	"special_hud_text"	// Always shows a text to the boss
	{
		"text"			"HELLO"	// Text, can use "text_en", etc.
		"x"				"-1.0"	// Horizontal position, from 0.0 to 1.0. -1.0 for the center
		"y"				"0.78"	// Vertical position, from 0.0 to 1.0. -1.0 for the center
		"red"			"255"	// Text color
		"green"			"255"
		"blue"			"255"
		
		"plugin_name"	"ff2r_effect_abilities"
	}
	
	"special_kill_icon"	// Changes the icon in the kill feed
	{
		"icons"	// Item index or weapon name, "*" for any
		{
			"5"				"fists"			// Icon for item index 5
			"tribalkukri"	"sandman"		// Icon in place of the Tribalman's Shiv
			"*"				"saw_kill"		// Icon for everything else
		}
		
		"plugin_name"	"ff2r_effect_abilities"
	}
	
	"special_ragdoll"	// Changes the bodies of players the boss kills
	{
		"type"			"ice"		// "ice", "gold", "ash", "fire", "electro", "gibs", "cloak" or "none"
		
		"plugin_name"	"ff2r_effect_abilities"
	}
	
	"rage_disguise"	// Disguises the boss as an enemy
	{
		"slot"			"0"			// Ability slot
		"delay"			"0.0"		// Time it takes
		"duration"		"10.0"		// Duration, 0 until it is lost
		"class"			"random"	// Class name, "random" for that of a random enemy, "target" to look like the target
		
		"plugin_name"	"ff2r_effect_abilities"
	}
	
	"special_action_sounds"	// The boss makes the sounds below when jumping, attacking and killing
	{
		"start"			"true"		// If it works from the start. If false, only with "rage_action_sounds"
		
		"plugin_name"	"ff2r_effect_abilities"
	}
	
	"rage_action_sounds"	// The sounds of "special_action_sounds" for a while
	{
		"slot"			"0"			// Ability slot
		"duration"		"8.0"		// How long
		
		"plugin_name"	"ff2r_effect_abilities"
	}

	"sound_action_jump"
	{
		"vo/null.mp3"	""
	}

	"sound_action_attack"
	{
		"vo/null.mp3"	""
	}

	"sound_action_kill"	// Plays from who was killed
	{
		"vo/null.mp3"	""
	}
	
	"rage_target_sound"	// Plays a sound from the target
	{
		"slot"			"0"		// Ability slot, also the value of the sound to play in "sound_target"
		"count"			"1"		// Times to play at once, for quiet sounds
		
		"plugin_name"	"ff2r_effect_abilities"
	}

	"sound_target"
	{
		"vo/null.mp3"	"0"
	}
	
	"special_footsteps"	// The ground shakes when the boss walks. It can also sound different: list the sounds in "sound_footstep"
	{
		"distance"		"500.0"		// How far others feel it
		"strength"		"15.0"		// How much, next to the boss. 0 for no shaking
		"level"			"75"		// How far away the sounds can be heard (75=Normal, 90=Far, 150=Everywhere)
		
		"plugin_name"	"ff2r_effect_abilities"
	}
	
	"rage_picture"	// Shows a picture over the screens of players
	{
		"slot"			"0"									// Ability slot
		"path"			"freak_fortress_2/demopan/trade_12"	// Path of the material
		"duration"		"6.0"								// How long it stays (Can be a formula)
		"boss"			"false"								// If the boss sees it
		"target"		"false"								// If the target sees it, at any distance. In slot 4 that is who the boss just killed
		"enemies"		"true"								// If enemies see it
		"allies"		"false"								// If allies see it
		"distance"		""									// Max distance of enemies and allies
		"blind"			"false"								// If their screens go black behind it, for pictures with see-through parts
		"muffle"		"false"								// If they can't see other players for as long
		"killed"		"false"								// If to only show it to each player the boss kills, when they die. "slot" and the groups aren't used. The path can be blank to only play the sound
		
		"plugin_name"	"ff2r_effect_abilities"
	}
	
	"sound_picture"	// Only with "killed", for the player who died
	{
		"ui/killsound_electro.wav"	""
	}
	
	"rage_slow_time"	// Slows down the whole game
	{
		"slot"			"0"		// Ability slot
		"timescale"		"0.5"	// Speed of the game
		"duration"		"1.5"	// Duration in real time
		
		"plugin_name"	"ff2r_effect_abilities"
	}
	
	"sound_slow_time"	// When it starts
	{
		"replay/enterperformancemode.wav"	""
	}
	
	"sound_slow_time_end"	// When it ends
	{
		"replay/exitperformancemode.wav"	""
	}
*/

#include <sourcemod>
#include <sdkhooks>
#include <sdktools>
#include <tf2_stocks>
#include <morecolors>
#include <cfgmap>
#undef REQUIRE_EXTENSIONS
#undef REQUIRE_PLUGIN
#include <ff2r>

#pragma semicolon 1
#pragma newdecls required

#define PLUGIN_VERSION	"Custom"

#define MAXTF2PLAYERS	MAXPLAYERS+1

#include "freak_fortress_2/formula_parser.sp"
#include "freak_fortress_2/parts.sp"
#include "freak_fortress_2/subplugin.sp"
#include "freak_fortress_2/tf2tools.sp"
#include "freak_fortress_2/player_count.sp"

Handle PictureTimer[MAXTF2PLAYERS];
int PictureBy[MAXTF2PLAYERS];	// The boss whose picture this player sees
int PictureKillTick[MAXTF2PLAYERS];	// When a picture was given for dying, 0 for other pictures
bool PictureMuffled[MAXTF2PLAYERS];
int JustKilled[MAXTF2PLAYERS];	// Who this player killed last
int JustKilledTick[MAXTF2PLAYERS];	// When

ConVar CvarTimescale;
ConVar CvarCheats;
Handle SlowTimer;

Handle SyncHud;
Handle SyncText;

ArrayList ParticleList;	// Reference, boss, player

int BossLife[MAXTF2PLAYERS];	// Changes whenever a boss is removed, so old timers can tell
bool HasHudText[MAXTF2PLAYERS];
float HudTextAt[MAXTF2PLAYERS];

int ModelBy[MAXTF2PLAYERS];
Handle ModelTimer[MAXTF2PLAYERS];
char ModelOld[MAXTF2PLAYERS][PLATFORM_MAX_PATH];
bool ModelOldAnims[MAXTF2PLAYERS];
int ScaleBy[MAXTF2PLAYERS];
Handle ScaleTimer[MAXTF2PLAYERS];
int OutlineBy[MAXTF2PLAYERS];
Handle OutlineTimer[MAXTF2PLAYERS];
int ColorBy[MAXTF2PLAYERS];
Handle ColorTimer[MAXTF2PLAYERS];

// There is one fog at a time
int FogRef = INVALID_ENT_REFERENCE;
int FogBy;
int FogTeam;
bool FogForBoss;
bool FogForEnemies;
bool FogForAllies;
Handle FogTimer;
int FogBefore[MAXTF2PLAYERS] = { INVALID_ENT_REFERENCE, ... };	// The map's own fog
bool FogOn[MAXTF2PLAYERS];

// There is one changed music at a time
FF2RMusicInfo Music;
int MusicBy;
Handle MusicTimer;

bool Disguised[MAXTF2PLAYERS];
bool HasSkin[MAXTF2PLAYERS];
Handle SkinTimer[MAXTF2PLAYERS];
bool Stomps[MAXTF2PLAYERS];

bool HasActionSounds[MAXTF2PLAYERS];
bool LastGround[MAXTF2PLAYERS];
float ActionSoundsUntil[MAXTF2PLAYERS];
int LastButtons[MAXTF2PLAYERS];
int LastAirDash[MAXTF2PLAYERS];
float LastAttack[MAXTF2PLAYERS];

public Plugin myinfo =
{
	name		=	"Freak Fortress 2: Rewrite - Effect Abilities",
	author		=	"Autismobox",
	description	=	"Parts for looks, sounds, music and text",
	version		=	PLUGIN_VERSION,
	url			=	"https://github.com/Autismobox-TF2/Freak-Fortress-2-Rewrite"
};

public void OnPluginStart()
{
	HookEvent("player_spawn", OnFogSpawn);
	CvarTimescale = FindConVar("host_timescale");
	CvarCheats = FindConVar("sv_cheats");
	
	SyncHud = CreateHudSynchronizer();
	SyncText = CreateHudSynchronizer();
	ParticleList = new ArrayList(3);

	HookEvent("player_death", OnPlayerDeath);
	HookEvent("player_death", OnParticlePlayerDeath);
	HookEvent("player_death", OnKillIcon, EventHookMode_Pre);
	HookEvent("player_death", OnKillTarget, EventHookMode_Pre);
	HookEvent("object_destroyed", OnKillIcon, EventHookMode_Pre);
	AddNormalSoundHook(OnFootstep);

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
	if(SlowTimer)
		TriggerTimer(SlowTimer);
	
	for(int client = 1; client <= MaxClients; client++)
	{
		if(PictureTimer[client])
			TriggerTimer(PictureTimer[client]);
	}
	
	for(int client = 1; client <= MaxClients; client++)
	{
		EndParticles(client);
		if(IsClientInGame(client))
		{
			UndoChanges(client);
			if(GetSpecialScale(client) != 1.0)
				SetEntPropFloat(client, Prop_Send, "m_flModelScale", 1.0);

			if(HasSpecialColor(client))
				SetColor(client, 255, 255, 255, 255);
		}
	}
	
	EndFog();
}

public void OnMapStart()
{
	PrecacheSound("replay/enterperformancemode.wav");
	PrecacheSound("replay/exitperformancemode.wav");
}

public void OnMapEnd()
{
	if(SlowTimer)
		TriggerTimer(SlowTimer);
	
	ParticleList.Clear();
	MusicBy = 0;
	delete MusicTimer;
	delete FogTimer;
	FogBy = 0;
	FogRef = INVALID_ENT_REFERENCE;
	
	for(int client = 1; client <= MaxClients; client++)
	{
		ForgetChanges(client);
		FogOn[client] = false;
		Disguised[client] = false;
		HasSkin[client] = false;
		delete SkinTimer[client];
	}
}

public void OnClientPutInServer(int client)
{
	SDKHook(client, SDKHook_SetTransmit, PlayerTransmit);
	if(SlowTimer && !IsFakeClient(client))
		CvarCheats.ReplicateToClient(client, "1");
	

}

public void OnClientDisconnect(int client)
{
	PictureMuffled[client] = false;
	delete PictureTimer[client];
	ForgetChanges(client);
	FogOn[client] = false;
	Disguised[client] = false;
	HasSkin[client] = false;
	delete SkinTimer[client];
}

public void FF2R_OnBossCreated(int client, BossData cfg, bool setup)
{
	HasHudText[client] = cfg.GetAbility("special_hud_text").IsMyPlugin();
	HudTextAt[client] = 0.0;

	Stomps[client] = cfg.GetAbility("special_footsteps").IsMyPlugin();

	if(!ScaleBy[client] && GetSpecialScale(client) != 1.0)
		SetEntPropFloat(client, Prop_Send, "m_flModelScale", GetSpecialScale(client));

	AbilityData ability = cfg.GetAbility("special_action_sounds");
	HasActionSounds[client] = ability.IsMyPlugin() && ability.GetBool("start", true);
	ActionSoundsUntil[client] = 0.0;
}

public void FF2R_OnBossEquipped(int client, bool weapons)
{
	if(!ScaleBy[client] && GetSpecialScale(client) != 1.0)
		SetEntPropFloat(client, Prop_Send, "m_flModelScale", GetSpecialScale(client));

	if(weapons && !ColorBy[client])
		RequestFrame(Frame_SpecialColor, GetClientUserId(client));
}

public void FF2R_OnBossRemoved(int client)
{
	EndParticles(client);
	EndMusic(client);
	EndPictures(client);
	
	if(HasSpecialColor(client))
		SetColor(client, 255, 255, 255, 255);
	
	if(FogBy == client)
		EndFog();
	BossLife[client]++;
	HasHudText[client] = false;
	Stomps[client] = false;
	UndoSkin(client);

	if(GetSpecialScale(client) != 1.0)
		SetEntPropFloat(client, Prop_Send, "m_flModelScale", 1.0);

	for(int target = 1; target <= MaxClients; target++)
	{
		if(!IsClientInGame(target))
			continue;

		if(ModelBy[target] == client || target == client)
			UndoModel(target);

		if(OutlineBy[target] == client || target == client)
			UndoOutline(target);
		
		if(ScaleBy[target] == client || target == client)
			UndoScale(target, target == client);

		if(ColorBy[target] == client || target == client)
			UndoColor(target, target == client);
	}

	HasActionSounds[client] = false;
	ActionSoundsUntil[client] = 0.0;
}

public void FF2R_OnAbility(int client, const char[] ability, AbilityData cfg)
{
	if(!StrContains(ability, "rage_slow_time", false))
	{
		Rage_SlowTime(client, cfg);
		return;
	}
	
	if(!StrContains(ability, "rage_picture", false))
	{
		if(!cfg.GetBool("killed", false))
			Rage_Picture(client, cfg);
		
		return;
	}
	
	if(!StrContains(ability, "rage_target_sound", false))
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
	else if(!StrContains(ability, "rage_text", false))
		Rage_Text(client, cfg);
	else if(!StrContains(ability, "rage_music", false))
		Rage_Music(client, ability, cfg);
	else if(!StrContains(ability, "rage_color", false))
		Rage_Color(client, cfg);
	else if(!StrContains(ability, "rage_fog", false))
		Rage_Fog(client, cfg);
	else if(!StrContains(ability, "rage_model", false))
		Rage_Model(client, ability, cfg);
	else if(!StrContains(ability, "rage_scale", false))
		Rage_Scale(client, cfg);
	else if(!StrContains(ability, "rage_outline", false))
		Rage_Outline(client, cfg);
	else if(!StrContains(ability, "rage_particle", false))
		Rage_Particle(client, cfg);
	else if(!StrContains(ability, "rage_disguise", false))
		Rage_Disguise(client, ability, cfg);
	else if(!StrContains(ability, "rage_skin", false))
		Rage_Skin(client, cfg);

	if(!StrContains(ability, "rage_action_sounds", false))
	{
		ActionSoundsUntil[client] = GetGameTime() + cfg.GetFloat("duration", 8.0);
		LastButtons[client] = GetClientButtons(client);
		LastAttack[client] = 0.0;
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

public void OnPlayerRunCmdPost(int client, int buttons)
{
	if(HasHudText[client] && !(buttons & IN_SCORE) && IsPlayerAlive(client))
		DrawHudText(client);

	if(MakesActionSounds(client))
		CheckActionSounds(client, buttons);
}

void Rage_Text(int client, ConfigData cfg)
{
	int players[MAXTF2PLAYERS];
	for(int group; group < Group_MAX; group++)
	{
		if(!cfg.GetBool(GroupNames[group], group != Group_Target))
			continue;
		
		int count = GetGroup(client, group, cfg, players);
		for(int i; i < count; i++)
		{
			ShowText(client, players[i], cfg);
		}
	}
	
	if(!cfg.GetBool("dead", true))
		return;
	
	for(int target = 1; target <= MaxClients; target++)
	{
		if(target != client && IsClientInGame(target) && !IsPlayerAlive(target))
			ShowText(client, target, cfg);
	}
}

void ShowText(int client, int target, ConfigData cfg)
{
	if(IsFakeClient(target))
		return;
	
	char lang[8], key[16], text[256], type[8], name[64];
	GetLanguageInfo(GetClientLanguage(target), lang, sizeof(lang));
	FormatEx(key, sizeof(key), "text_%s", lang);
	if(!cfg.GetString(key, text, sizeof(text)) && !cfg.GetString("text", text, sizeof(text)) && !cfg.GetString("text_en", text, sizeof(text)))
		return;
	
	GetClientName(client, name, sizeof(name));
	ReplaceString(text, sizeof(text), "{boss}", name, false);
	int other = GetTarget(client);
	if(other)
	{
		GetClientName(other, name, sizeof(name));
		ReplaceString(text, sizeof(text), "{target}", name, false);
	}
	
	cfg.GetString("type", type, sizeof(type), "hud");
	if(StrEqual(type, "chat", false))
	{
		CPrintToChat(target, "%s", text);
		return;
	}
	
	ReplaceString(text, sizeof(text), "\\n", "\n");
	if(StrEqual(type, "center", false))
	{
		PrintCenterText(target, "%s", text);
	}
	else if(StrEqual(type, "hint", false))
	{
		PrintHintText(target, "%s", text);
	}
	else
	{
		int color[4] = {255, 255, 255, 255};
		GetColor(cfg, color);
		SetHudTextParams(cfg.GetFloat("x", -1.0), cfg.GetFloat("y", 0.3), cfg.GetFloat("duration", 5.0), color[0], color[1], color[2], color[3], _, _, 0.1, 0.5);
		ShowSyncHudText(target, SyncText, "%s", text);
	}
}

void DrawHudText(int client)
{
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

// Before FF2 Rewrite starts slot 4, so its parts know who died
Action OnKillTarget(Event event, const char[] name, bool dontBroadcast)
{
	int client = GetClientOfUserId(event.GetInt("userid"));
	int attacker = GetClientOfUserId(event.GetInt("attacker"));
	if(client && attacker && attacker != client)
	{
		JustKilled[attacker] = client;
		JustKilledTick[attacker] = GetGameTickCount();
	}
	return Plugin_Continue;
}

void OnPlayerDeath(Event event, const char[] name, bool dontBroadcast)
{
	int client = GetClientOfUserId(event.GetInt("userid"));
	if(client && !(event.GetInt("death_flags") & TF_DEATHFLAG_DEADRINGER))
	{
		UndoChanges(client);
		int attacker = GetClientOfUserId(event.GetInt("attacker"));
		if(attacker && attacker != client)
			ChangeRagdoll(attacker, client);
	}

	if(!client || (event.GetInt("death_flags") & TF_DEATHFLAG_DEADRINGER))
		return;

	int attacker = GetClientOfUserId(event.GetInt("attacker"));
	if(attacker && attacker != client && MakesActionSounds(attacker))
		FF2R_EmitBossSoundToAll("sound_action_kill", attacker, _, client, _, SNDLEVEL_TRAFFIC);
	
	// Dying takes the old picture away, and the killer can give a new one. Slot 4 can have done that already
	if(PictureTimer[client] && PictureKillTick[client] != GetGameTickCount())
		TriggerTimer(PictureTimer[client]);
	
	if(attacker && attacker != client)
		ShowKillPictures(attacker, client);
}

public Action FF2R_OnMusicStart(int client, FF2RMusicInfo info)
{
	// Music for the end of the round stays
	RoundState state = GameRules_GetRoundState();
	if(!MusicBy || (state != RoundState_RoundRunning && state != RoundState_Stalemate))
		return Plugin_Continue;
	
	info = Music;
	return Plugin_Changed;
}

void Rage_Music(int client, const char[] ability, ConfigData cfg)
{
	FF2RMusicInfo info;
	if(!cfg.GetString("path", info.path, sizeof(info.path)) || !PrecacheSound(info.path))
	{
		LogError("[Boss] '%s' is missing 'path', or the file can't be used: '%s'", ability, info.path);
		return;
	}
	
	info.duration = cfg.GetFloat("time", 60.0);
	cfg.GetString("name", info.name, sizeof(info.name));
	cfg.GetString("artist", info.artist, sizeof(info.artist));
	
	FF2R_StopMusic();
	Music = info;
	MusicBy = client;
	FF2R_PlayMusic();
	
	delete MusicTimer;
	float duration = cfg.GetFloat("duration");
	if(duration > 0.0)
		MusicTimer = CreateTimer(duration, Timer_EndMusic);
}

Action Timer_EndMusic(Handle timer)
{
	MusicTimer = null;
	if(MusicBy)
	{
		FF2R_StopMusic();
		MusicBy = 0;
		FF2R_PlayMusic();
	}
	return Plugin_Continue;
}

// The round is over, so FF2 takes care of what plays next
void EndMusic(int client)
{
	if(MusicBy == client)
	{
		MusicBy = 0;
		delete MusicTimer;
	}
}

void Rage_Model(int client, const char[] ability, ConfigData cfg)
{
	char model[PLATFORM_MAX_PATH];
	if(!cfg.GetString("model", model, sizeof(model)) || !PrecacheModel(model))
	{
		LogError("[Boss] '%s' is missing 'model', or the file can't be used: '%s'", ability, model);
		return;
	}
	
	float duration = cfg.GetFloat("duration", 10.0);
	bool animations = cfg.GetBool("animations", true);
	
	int players[MAXTF2PLAYERS];
	for(int group; group < Group_MAX; group++)
	{
		if(!IsChosen(cfg, group, Group_Boss))
			continue;
		
		int count = GetGroup(client, group, cfg, players);
		for(int i; i < count; i++)
		{
			int target = players[i];
			if(!ModelBy[target])
			{
				GetEntPropString(target, Prop_Send, "m_iszCustomModel", ModelOld[target], sizeof(ModelOld[]));
				ModelOldAnims[target] = view_as<bool>(GetEntProp(target, Prop_Send, "m_bUseClassAnimations"));
			}
			
			ModelBy[target] = client;
			delete ModelTimer[target];
			if(duration > 0.0)
				ModelTimer[target] = CreateTimer(duration, Timer_UndoModel, target);
			
			SetModel(target, model, animations);
		}
	}
}

void SetModel(int client, const char[] model, bool animations)
{
	SetVariantString(model);
	AcceptEntityInput(client, "SetCustomModelWithClassAnimations");
	SetEntProp(client, Prop_Send, "m_bUseClassAnimations", animations);
}

Action Timer_UndoModel(Handle timer, int client)
{
	ModelTimer[client] = null;
	UndoModel(client);
	return Plugin_Continue;
}

void UndoModel(int client)
{
	if(ModelBy[client])
	{
		ModelBy[client] = 0;
		delete ModelTimer[client];
		SetModel(client, ModelOld[client], ModelOldAnims[client]);
	}
}

void Rage_Scale(int client, ConfigData cfg)
{
	float duration = cfg.GetFloat("duration", 10.0);
	
	int players[MAXTF2PLAYERS];
	for(int group; group < Group_MAX; group++)
	{
		float scale = cfg.GetFloat(GroupNames[group]);
		if(scale <= 0.0)
			continue;
		
		int count = GetGroup(client, group, cfg, players);
		for(int i; i < count; i++)
		{
			int target = players[i];
			ScaleBy[target] = client;
			delete ScaleTimer[target];
			ScaleTimer[target] = CreateTimer(duration, Timer_UndoScale, target);
			SetEntPropFloat(target, Prop_Send, "m_flModelScale", scale);
		}
	}
}

Action Timer_UndoScale(Handle timer, int client)
{
	ScaleTimer[client] = null;
	UndoScale(client);
	return Plugin_Continue;
}

void UndoScale(int client, bool removed = false)
{
	if(ScaleBy[client])
	{
		ScaleBy[client] = 0;
		delete ScaleTimer[client];
		SetEntPropFloat(client, Prop_Send, "m_flModelScale", removed ? 1.0 : GetSpecialScale(client));
	}
}

// The size a player has when nothing is changing it
float GetSpecialScale(int client)
{
	BossData boss = FF2R_GetBossData(client);
	if(boss)
	{
		AbilityData cfg = boss.GetAbility("special_scale");
		if(cfg.IsMyPlugin())
			return cfg.GetFloat("scale", 1.0);
	}
	return 1.0;
}

void Rage_Outline(int client, ConfigData cfg)
{
	float duration = cfg.GetFloat("duration", 8.0);
	
	int players[MAXTF2PLAYERS];
	for(int group; group < Group_MAX; group++)
	{
		if(!IsChosen(cfg, group, Group_Enemies))
			continue;
		
		int count = GetGroup(client, group, cfg, players);
		for(int i; i < count; i++)
		{
			int target = players[i];
			OutlineBy[target] = client;
			delete OutlineTimer[target];
			OutlineTimer[target] = CreateTimer(duration, Timer_UndoOutline, target);
			SetEntProp(target, Prop_Send, "m_bGlowEnabled", true);
		}
	}
}

Action Timer_UndoOutline(Handle timer, int client)
{
	OutlineTimer[client] = null;
	UndoOutline(client);
	return Plugin_Continue;
}

void UndoOutline(int client)
{
	if(OutlineBy[client])
	{
		OutlineBy[client] = 0;
		delete OutlineTimer[client];
		SetEntProp(client, Prop_Send, "m_bGlowEnabled", false);
	}
}

void Rage_Particle(int client, ConfigData cfg)
{
	char effect[64];
	if(!cfg.GetString("particle", effect, sizeof(effect)))
		return;
	
	float duration = cfg.GetFloat("duration", 3.0);
	float height = cfg.GetFloat("height", 40.0);
	
	char attachment[64];
	cfg.GetString("attachment", attachment, sizeof(attachment));
	
	int players[MAXTF2PLAYERS];
	for(int group; group < Group_MAX; group++)
	{
		if(!IsChosen(cfg, group, Group_Boss))
			continue;
		
		int count = GetGroup(client, group, cfg, players);
		for(int i; i < count; i++)
		{
			int entity = AttachParticle(players[i], effect, duration, height, attachment);
			if(entity != -1)
				AddParticle(client, players[i], entity);
		}
	}
}

// Particles can be meant to last all round, but never longer than the boss or the player who has them
void AddParticle(int client, int target, int entity)
{
	for(int i = ParticleList.Length - 1; i >= 0; i--)
	{
		if(EntRefToEntIndex(ParticleList.Get(i)) == INVALID_ENT_REFERENCE)
			ParticleList.Erase(i);
	}
	
	int at = ParticleList.Push(EntIndexToEntRef(entity));
	ParticleList.Set(at, client, 1);
	ParticleList.Set(at, target, 2);
}

// Of this boss, or on this player
void EndParticles(int client)
{
	for(int i = ParticleList.Length - 1; i >= 0; i--)
	{
		if(ParticleList.Get(i, 1) != client && ParticleList.Get(i, 2) != client)
			continue;
		
		RemoveParticle(EntRefToEntIndex(ParticleList.Get(i)));
		ParticleList.Erase(i);
	}
}

void OnParticlePlayerDeath(Event event, const char[] name, bool dontBroadcast)
{
	int client = GetClientOfUserId(event.GetInt("userid"));
	if(!client || (event.GetInt("death_flags") & TF_DEATHFLAG_DEADRINGER))
		return;
	
	// Only what is on them, their own particles can be on others
	for(int i = ParticleList.Length - 1; i >= 0; i--)
	{
		if(ParticleList.Get(i, 2) != client)
			continue;
		
		RemoveParticle(EntRefToEntIndex(ParticleList.Get(i)));
		ParticleList.Erase(i);
	}
}

void Rage_Color(int client, ConfigData cfg)
{
	int color[4];
	if(!GetColor(cfg, color))
		return;
	
	float duration = cfg.GetFloat("duration", 10.0);
	
	int players[MAXTF2PLAYERS];
	for(int group; group < Group_MAX; group++)
	{
		if(!IsChosen(cfg, group, Group_Boss))
			continue;
		
		int count = GetGroup(client, group, cfg, players);
		for(int i; i < count; i++)
		{
			int target = players[i];
			ColorBy[target] = client;
			delete ColorTimer[target];
			if(duration > 0.0)
				ColorTimer[target] = CreateTimer(duration, Timer_UndoColor, target);
			
			SetColor(target, color[0], color[1], color[2], color[3]);
		}
	}
}

Action Timer_UndoColor(Handle timer, int client)
{
	ColorTimer[client] = null;
	UndoColor(client);
	return Plugin_Continue;
}

void UndoColor(int client, bool removed = false)
{
	if(ColorBy[client])
	{
		ColorBy[client] = 0;
		delete ColorTimer[client];
		
		int color[4] = { 255, 255, 255, 255 };
		if(!removed && HasSpecialColor(client))
			GetColor(FF2R_GetBossData(client).GetAbility("special_color"), color);
		
		SetColor(client, color[0], color[1], color[2], color[3]);
	}
}

bool HasSpecialColor(int client)
{
	BossData boss = FF2R_GetBossData(client);
	return boss && boss.GetAbility("special_color").IsMyPlugin();
}

// Later, so weapons and cosmetics are there too
void Frame_SpecialColor(int userid)
{
	int client = GetClientOfUserId(userid);
	int color[4];
	if(client && !ColorBy[client] && IsPlayerAlive(client) && HasSpecialColor(client) && GetColor(FF2R_GetBossData(client).GetAbility("special_color"), color))
		SetColor(client, color[0], color[1], color[2], color[3]);
}

void SetColor(int client, int red, int green, int blue, int alpha)
{
	RenderMode mode = alpha == 255 ? RENDER_NORMAL : RENDER_TRANSCOLOR;
	SetEntityRenderMode(client, mode);
	SetEntityRenderColor(client, red, green, blue, alpha);
	
	// Weapons and cosmetics only fade along, they keep their own color
	int length = GetEntPropArraySize(client, Prop_Send, "m_hMyWeapons");
	for(int i; i < length; i++)
	{
		int weapon = GetEntPropEnt(client, Prop_Send, "m_hMyWeapons", i);
		if(weapon > MaxClients)
			SetAlpha(weapon, alpha);
	}
	
	int entity = MaxClients + 1;
	while((entity = FindEntityByClassname(entity, "tf_wearable*")) != -1)
	{
		if(GetEntPropEnt(entity, Prop_Send, "m_hOwnerEntity") == client)
			SetAlpha(entity, alpha);
	}
}

void SetAlpha(int entity, int alpha)
{
	int red, green, blue, old;
	GetEntityRenderColor(entity, red, green, blue, old);
	if(!old)
		return;	// Weapons hidden by their config stay hidden
	
	if(alpha < 1)
		alpha = 1;	// Looks the same as 0, but can be told apart when it ends
	
	if(old == alpha)
		return;
	
	SetEntityRenderMode(entity, alpha == 255 ? RENDER_NORMAL : RENDER_TRANSCOLOR);
	SetEntityRenderColor(entity, red, green, blue, alpha);
}

void Rage_Fog(int client, ConfigData cfg)
{
	EndFog();
	
	int color[4] = { 255, 255, 255, 255 };
	GetColor(cfg, color);
	
	int fog = CreateEntityByName("env_fog_controller");
	if(fog == -1)
		return;
	
	char buffer[32];
	FormatEx(buffer, sizeof(buffer), "%d %d %d", color[0], color[1], color[2]);
	DispatchKeyValue(fog, "targetname", "ff2r_fog");
	DispatchKeyValue(fog, "fogenable", "1");
	DispatchKeyValue(fog, "fogcolor", buffer);
	DispatchKeyValue(fog, "fogcolor2", buffer);
	DispatchKeyValueFloat(fog, "fogstart", cfg.GetFloat("start", 64.0));
	DispatchKeyValueFloat(fog, "fogend", cfg.GetFloat("end", 384.0));
	DispatchKeyValueFloat(fog, "fogmaxdensity", cfg.GetFloat("density", 1.0));
	DispatchSpawn(fog);
	AcceptEntityInput(fog, "TurnOn");
	
	FogRef = EntIndexToEntRef(fog);
	FogBy = client;
	
	float duration = cfg.GetFloat("duration", 8.0);
	if(duration > 0.0)
		FogTimer = CreateTimer(duration, Timer_EndFog);
	
	FogForBoss = cfg.GetBool("boss", true);
	FogForEnemies = cfg.GetBool("enemies", true);
	FogForAllies = cfg.GetBool("allies", true);
	FogTeam = GetClientTeam(client);
	for(int target = 1; target <= MaxClients; target++)
	{
		if(IsClientInGame(target))
			ShowFog(target);
	}
}

void ShowFog(int client)
{
	int fog = EntRefToEntIndex(FogRef);
	if(fog == -1 || !(client == FogBy ? FogForBoss : GetClientTeam(client) == FogTeam ? FogForAllies : FogForEnemies))
		return;
	
	int before = GetEntPropEnt(client, Prop_Send, "m_PlayerFog.m_hCtrl");
	if(before == fog)
		return;
	
	FogBefore[client] = before == -1 ? INVALID_ENT_REFERENCE : EntIndexToEntRef(before);
	FogOn[client] = true;
	SetEntPropEnt(client, Prop_Send, "m_PlayerFog.m_hCtrl", fog);
}

void OnFogSpawn(Event event, const char[] name, bool dontBroadcast)
{
	// The game gives players the map's own fog when they spawn
	if(FogRef != INVALID_ENT_REFERENCE)
		RequestFrame(Frame_FogSpawn, event.GetInt("userid"));
}

void Frame_FogSpawn(int userid)
{
	int client = GetClientOfUserId(userid);
	if(client && IsClientInGame(client))
		ShowFog(client);
}

Action Timer_EndFog(Handle timer)
{
	FogTimer = null;
	EndFog();
	return Plugin_Continue;
}

void EndFog()
{
	delete FogTimer;
	FogBy = 0;
	
	int fog = EntRefToEntIndex(FogRef);
	FogRef = INVALID_ENT_REFERENCE;
	
	for(int target = 1; target <= MaxClients; target++)
	{
		if(!FogOn[target])
			continue;
		
		FogOn[target] = false;
		
		// A respawn or an area of the map can have changed it in the meantime
		if(IsClientInGame(target) && GetEntPropEnt(target, Prop_Send, "m_PlayerFog.m_hCtrl") == fog)
			SetEntPropEnt(target, Prop_Send, "m_PlayerFog.m_hCtrl", EntRefToEntIndex(FogBefore[target]));
	}
	
	if(fog != -1)
		RemoveEntity(fog);
}

Action OnKillIcon(Event event, const char[] name, bool dontBroadcast)
{
	int attacker = GetClientOfUserId(event.GetInt("attacker"));
	BossData boss;
	if(attacker)
		boss = FF2R_GetBossData(attacker);
	
	if(!boss)
		return Plugin_Continue;
	
	AbilityData cfg = boss.GetAbility("special_kill_icon");
	if(!cfg.IsMyPlugin())
		return Plugin_Continue;
	
	ConfigData icons = cfg.GetSection("icons");
	if(!icons)
		return Plugin_Continue;
	
	char key[64], icon[64];
	if(event.GetInt("weapon_def_index", -1) >= 0)
	{
		IntToString(event.GetInt("weapon_def_index"), key, sizeof(key));
		icons.GetString(key, icon, sizeof(icon));
	}
	
	if(!icon[0])
	{
		event.GetString("weapon", key, sizeof(key));
		if(!key[0] || !icons.GetString(key, icon, sizeof(icon)))
			icons.GetString("*", icon, sizeof(icon));
	}
	
	if(!icon[0])
		return Plugin_Continue;
	
	event.SetString("weapon", icon);
	event.SetString("weapon_logclassname", icon);
	return Plugin_Changed;
}

void UndoChanges(int client)
{
	UndoColor(client);
	UndoOutline(client);
	UndoModel(client);
	UndoScale(client);
}

// For players who are leaving
void ForgetChanges(int client)
{
	ModelBy[client] = 0;
	ScaleBy[client] = 0;
	OutlineBy[client] = 0;
	ColorBy[client] = 0;
	delete ColorTimer[client];
	delete ModelTimer[client];
	delete ScaleTimer[client];
	delete OutlineTimer[client];
}

void KillAfter(int entity, float time)
{
	char buffer[64];
	FormatEx(buffer, sizeof(buffer), "OnUser1 !self:Kill::%.1f:1", time);
	SetVariantString(buffer);
	AcceptEntityInput(entity, "AddOutput");
	AcceptEntityInput(entity, "FireUser1");
}

void Rage_Disguise(int client, const char[] ability, ConfigData cfg)
{
	float delay = cfg.GetFloat("delay");
	if(delay <= 0.0)
	{
		Disguise(client, cfg);
		return;
	}
	
	TF2Tools_AddCondition(client, TFCond_Disguising, delay, client);
	DataPack pack;
	CreateDataTimer(delay, Timer_Disguise, pack, TIMER_FLAG_NO_MAPCHANGE);
	pack.WriteCell(GetClientUserId(client));
	pack.WriteCell(BossLife[client]);
	pack.WriteString(ability);
}

Action Timer_Disguise(Handle timer, DataPack pack)
{
	pack.Reset();
	int client = GetClientOfUserId(pack.ReadCell());
	if(!client || pack.ReadCell() != BossLife[client] || !IsPlayerAlive(client))
		return Plugin_Continue;
	
	char ability[64];
	pack.ReadString(ability, sizeof(ability));
	
	BossData boss = FF2R_GetBossData(client);
	AbilityData cfg;
	if(boss)
		cfg = boss.GetAbility(ability);
	
	if(cfg)
		Disguise(client, cfg);
	
	return Plugin_Continue;
}

void Disguise(int client, ConfigData cfg)
{
	int players[MAXTF2PLAYERS];
	int count = GetGroup(client, Group_Enemies, null, players);
	if(!count)
		return;
	
	int target = players[GetURandomInt() % count];
	TFClassType class;
	char buffer[16];
	cfg.GetString("class", buffer, sizeof(buffer), "random");
	if(StrEqual(buffer, "target", false))
	{
		target = GetTarget(client);
		if(!target)
			return;
	}
	else if(!StrEqual(buffer, "random", false))
	{
		class = TF2_GetClass(buffer);
	}
	
	if(class == TFClass_Unknown)
		class = TF2_GetPlayerClass(target);
	
	float duration = cfg.GetFloat("duration", 10.0);
	
	// A custom model would still show through the disguise
	if(!ModelBy[client])
	{
		GetEntPropString(client, Prop_Send, "m_iszCustomModel", ModelOld[client], sizeof(ModelOld[]));
		ModelOldAnims[client] = view_as<bool>(GetEntProp(client, Prop_Send, "m_bUseClassAnimations"));
	}
	ModelBy[client] = client;
	delete ModelTimer[client];
	SetModel(client, "", true);
	
	TF2_AddCondition(client, TFCond_Disguised, duration > 0.0 ? duration : TFCondDuration_Infinite);
	SetEntProp(client, Prop_Send, "m_nDisguiseTeam", GetClientTeam(target));
	SetEntProp(client, Prop_Send, "m_nDisguiseClass", class);
	SetEntPropEnt(client, Prop_Send, "m_hDisguiseTarget", target);
	SetEntProp(client, Prop_Send, "m_iDisguiseHealth", GetClientHealth(target));
	Disguised[client] = true;
}

public void TF2_OnConditionRemoved(int client, TFCond condition)
{
	if(condition == TFCond_Disguised && Disguised[client])
	{
		Disguised[client] = false;
		UndoModel(client);
	}
}

void Rage_Skin(int client, ConfigData cfg)
{
	char buffer[16];
	cfg.GetString("skin", buffer, sizeof(buffer), "1");
	int skin = StrEqual(buffer, "random", false) ? GetURandomInt() % cfg.GetInt("count", 2) : StringToInt(buffer);
	SetEntProp(client, Prop_Send, "m_bForcedSkin", true);
	SetEntProp(client, Prop_Send, "m_nForcedSkin", skin);
	HasSkin[client] = true;
	
	delete SkinTimer[client];
	float duration = cfg.GetFloat("duration");
	if(duration > 0.0)
		SkinTimer[client] = CreateTimer(duration, Timer_UndoSkin, client);
}

Action Timer_UndoSkin(Handle timer, int client)
{
	SkinTimer[client] = null;
	UndoSkin(client);
	return Plugin_Continue;
}

void UndoSkin(int client)
{
	delete SkinTimer[client];
	if(HasSkin[client])
	{
		HasSkin[client] = false;
		SetEntProp(client, Prop_Send, "m_bForcedSkin", false);
		SetEntProp(client, Prop_Send, "m_nForcedSkin", 0);
	}
}

void ChangeRagdoll(int attacker, int client)
{
	BossData boss = FF2R_GetBossData(attacker);
	AbilityData cfg;
	if(boss)
		cfg = boss.GetAbility("special_ragdoll");
	
	char type[16];
	if(!cfg.IsMyPlugin() || !cfg.GetString("type", type, sizeof(type), "ice"))
		return;
	
	DataPack pack = new DataPack();
	pack.WriteCell(GetClientUserId(client));
	pack.WriteString(type);
	RequestFrame(Frame_Ragdoll, pack);
}

void Frame_Ragdoll(DataPack pack)
{
	pack.Reset();
	int client = GetClientOfUserId(pack.ReadCell());
	char type[16];
	pack.ReadString(type, sizeof(type));
	delete pack;
	
	int old = client ? GetEntPropEnt(client, Prop_Send, "m_hRagdoll") : -1;
	if(old == -1)
		return;
	
	if(StrEqual(type, "none", false))
	{
		RemoveEntity(old);
		return;
	}
	
	// Players already know the old one, so it needs a new one
	int entity = CreateEntityByName("tf_ragdoll");
	if(entity == -1)
		return;
	
	float vec[3];
	GetEntPropVector(old, Prop_Send, "m_vecRagdollOrigin", vec);
	SetEntPropVector(entity, Prop_Send, "m_vecRagdollOrigin", vec);
	GetEntPropVector(old, Prop_Send, "m_vecRagdollVelocity", vec);
	SetEntPropVector(entity, Prop_Send, "m_vecRagdollVelocity", vec);
	GetEntPropVector(old, Prop_Send, "m_vecForce", vec);
	SetEntPropVector(entity, Prop_Send, "m_vecForce", vec);
	SetEntProp(entity, Prop_Send, "m_iTeam", GetEntProp(old, Prop_Send, "m_iTeam"));
	SetEntProp(entity, Prop_Send, "m_iClass", GetEntProp(old, Prop_Send, "m_iClass"));
	SetEntProp(entity, Prop_Send, "m_nForceBone", GetEntProp(old, Prop_Send, "m_nForceBone"));
	if(HasEntProp(entity, Prop_Send, "m_hPlayer"))
		SetEntPropEnt(entity, Prop_Send, "m_hPlayer", client);
	else
		SetEntProp(entity, Prop_Send, "m_iPlayerIndex", client);
	
	char prop[24];
	if(StrEqual(type, "gold", false))
		prop = "m_bGoldRagdoll";
	else if(StrEqual(type, "ash", false))
		prop = "m_bBecomeAsh";
	else if(StrEqual(type, "fire", false))
		prop = "m_bBurning";
	else if(StrEqual(type, "electro", false))
		prop = "m_bElectrocuted";
	else if(StrEqual(type, "gibs", false))
		prop = "m_bGib";
	else if(StrEqual(type, "cloak", false))
		prop = "m_bCloaked";
	else
		prop = "m_bIceRagdoll";
	
	if(HasEntProp(entity, Prop_Send, prop))
		SetEntProp(entity, Prop_Send, prop, true);
	
	RemoveEntity(old);
	DispatchSpawn(entity);
	SetEntPropEnt(client, Prop_Send, "m_hRagdoll", entity);
	KillAfter(entity, 15.0);
}

Action OnFootstep(int clients[MAXPLAYERS], int &numClients, char sample[PLATFORM_MAX_PATH], int &entity, int &channel, float &volume, int &level, int &pitch, int &flags, char soundEntry[PLATFORM_MAX_PATH], int &seed)
{
	static bool active;	// The new sound comes by here too
	if(active || entity < 1 || entity > MaxClients || !Stomps[entity] || StrContains(sample, "footsteps/", false) == -1)
		return Plugin_Continue;
	
	BossData boss = FF2R_GetBossData(entity);
	AbilityData cfg;
	if(boss)
		cfg = boss.GetAbility("special_footsteps");
	
	if(!cfg)
		return Plugin_Continue;
	
	float distance = cfg.GetFloat("distance", 500.0);
	float strength = cfg.GetFloat("strength", 15.0);
	
	float pos1[3], pos2[3];
	GetClientAbsOrigin(entity, pos1);
	for(int target = 1; strength > 0.0 && target <= MaxClients; target++)
	{
		if(target == entity || !IsClientInGame(target) || IsFakeClient(target) || GetClientTeam(target) == GetClientTeam(entity))
			continue;
		
		GetClientAbsOrigin(target, pos2);
		float amplitude = strength * (1.0 - GetVectorDistance(pos1, pos2) / distance);
		if(amplitude > 0.0)
		{
			BfWrite msg = view_as<BfWrite>(StartMessageOne("Shake", target, USERMSG_BLOCKHOOKS));
			msg.WriteByte(0);
			msg.WriteFloat(amplitude);
			msg.WriteFloat(5.0);
			msg.WriteFloat(1.0);
			EndMessage();
		}
	}
	
	active = true;
	bool played = FF2R_EmitBossSoundToAll("sound_footstep", entity, _, entity, SNDCHAN_STATIC, cfg.GetInt("level", SNDLEVEL_NORMAL));
	active = false;
	return played ? Plugin_Stop : Plugin_Continue;
}

bool MakesActionSounds(int client)
{
	return HasActionSounds[client] || ActionSoundsUntil[client] > GetGameTime();
}

void CheckActionSounds(int client, int buttons)
{
	if(!IsPlayerAlive(client))
		return;
	
	int airDash = GetEntProp(client, Prop_Send, "m_iAirDash");
	int pressed = buttons & ~LastButtons[client];
	bool ground = (GetEntityFlags(client) & FL_ONGROUND) || GetEntPropEnt(client, Prop_Send, "m_hGroundEntity") != -1;
	if(((pressed & IN_JUMP) && !(buttons & IN_DUCK) && LastGround[client] && !TF2_IsPlayerInCondition(client, TFCond_Dazed)) || airDash > LastAirDash[client])
		FF2R_EmitBossSoundToAll("sound_action_jump", client, _, client, _, SNDLEVEL_TRAFFIC);
	
	LastAirDash[client] = airDash;
	LastButtons[client] = buttons;
	LastGround[client] = ground;	// After a jump the boss is in midair already, so the one before counts
	
	int weapon = GetEntPropEnt(client, Prop_Send, "m_hActiveWeapon");
	if(weapon != -1 && HasEntProp(weapon, Prop_Send, "m_flNextPrimaryAttack"))
	{
		// Changes when an attack starts
		float next = GetEntPropFloat(weapon, Prop_Send, "m_flNextPrimaryAttack");
		if((buttons & IN_ATTACK) && LastAttack[client] && next > LastAttack[client] + 0.05 && next > GetGameTime())
			FF2R_EmitBossSoundToAll("sound_action_attack", client, _, client, _, SNDLEVEL_TRAFFIC);
		
		LastAttack[client] = next;
	}
}

void Rage_Picture(int client, ConfigData cfg)
{
	int count;
	int[] players = new int[MaxClients];
	bool chosen[Group_MAX];
	for(int group; group < Group_MAX; group++)
	{
		chosen[group] = IsChosen(cfg, group, Group_Enemies);
	}
	
	// Not GetTarget, who the boss just killed can see it too
	int only;
	if(chosen[Group_Target])
	{
		if(JustKilledTick[client] == GetGameTickCount())
			only = JustKilled[client];
		else
			only = GetClientOfUserId(FF2R_GetBossData(client).GetInt("target userid"));
	}
	int team = GetClientTeam(client);
	float distance = cfg.GetFloat("distance");
	distance *= distance;
	
	float pos[3], other[3];
	GetClientEyePosition(client, pos);
	for(int target = 1; target <= MaxClients; target++)
	{
		if(!IsClientInGame(target))
			continue;
		
		if(target == client)
		{
			if(!chosen[Group_Boss])
				continue;
		}
		else if(target != only)
		{
			if(!IsPlayerAlive(target) || !chosen[GetClientTeam(target) == team ? Group_Allies : Group_Enemies])
				continue;
			
			GetClientEyePosition(target, other);
			if(distance > 0.0 && GetVectorDistance(pos, other, true) > distance)
				continue;
		}
		
		players[count++] = target;
	}
	
	ShowPicture(client, cfg, players, count);
}

void ShowKillPictures(int client, int victim)
{
	BossData boss = FF2R_GetBossData(client);
	if(!boss)
		return;
	
	StringMapSnapshot snap = boss.Snapshot();
	int entries = snap.Length;
	for(int i; i < entries; i++)
	{
		int length = snap.KeyBufferSize(i) + 1;
		char[] name = new char[length];
		snap.GetKey(i, name, length);
		if(StrContains(name, "rage_picture", false))
			continue;
		
		AbilityData cfg = boss.GetAbility(name);
		if(!cfg.IsMyPlugin() || !cfg.GetBool("killed", false))
			continue;
		
		int players[1];
		players[0] = victim;
		FF2R_EmitBossSound(players, 1, "sound_picture", client);
		ShowPicture(client, cfg, players, 1);
	}
	delete snap;
}

void ShowPicture(int client, ConfigData cfg, const int[] players, int count)
{
	char file[PLATFORM_MAX_PATH];
	if(!count || !cfg.GetString("path", file, sizeof(file)))
		return;
	
	float duration = GetFormula(cfg, "duration", client, 6.0);
	for(int i; i < count; i++)
	{
		int target = players[i];
		delete PictureTimer[target];
		PictureTimer[target] = CreateTimer(duration, Timer_EndPicture, target);
		PictureBy[target] = client;
		PictureMuffled[target] = cfg.GetBool("muffle", false);
		PictureKillTick[target] = GetClientHealth(target) < 1 ? GetGameTickCount() : 0;
		
		SetVariantString(file);
		AcceptEntityInput(target, "SetScriptOverlayMaterial", target, target);
	}
	
	if(cfg.GetBool("blind", false))
	{
		BfWrite msg = view_as<BfWrite>(StartMessage("Fade", players, count));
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

// Nobody keeps a picture of a boss who isn't one anymore, such as in the next round
void EndPictures(int client)
{
	for(int target = 1; target <= MaxClients; target++)
	{
		if(PictureTimer[target] && PictureBy[target] == client)
			TriggerTimer(PictureTimer[target]);
	}
}

Action Timer_EndPicture(Handle timer, int client)
{
	PictureTimer[client] = null;
	PictureMuffled[client] = false;
	
	if(IsClientInGame(client))
	{
		SetVariantString("");
		AcceptEntityInput(client, "SetScriptOverlayMaterial", client, client);
	}
	return Plugin_Continue;
}

Action PlayerTransmit(int client, int target)
{
	if(client != target && target > 0 && target <= MaxClients && PictureMuffled[target] && IsPlayerAlive(target))
		return Plugin_Stop;
	
	return Plugin_Continue;
}

void Rage_SlowTime(int client, ConfigData cfg)
{
	float timescale = cfg.GetFloat("timescale", 0.5);
	if(timescale <= 0.0)
		timescale = 1.0;
	
	if(!FF2R_EmitBossSoundToAll("sound_slow_time", client))
		EmitSoundToAll("replay/enterperformancemode.wav");
	
	CvarTimescale.FloatValue = timescale;
	if(!SlowTimer)
		TellCheats(true);
	
	delete SlowTimer;
	SlowTimer = CreateTimer(cfg.GetFloat("duration", 1.5) * timescale, Timer_EndSlowTime, GetClientUserId(client));
}

Action Timer_EndSlowTime(Handle timer, int userid)
{
	SlowTimer = null;
	
	int client = GetClientOfUserId(userid);
	if(!client || !FF2R_GetBossData(client) || !FF2R_EmitBossSoundToAll("sound_slow_time_end", client))
		EmitSoundToAll("replay/exitperformancemode.wav");
	
	CvarTimescale.FloatValue = 1.0;
	if(!CvarCheats.BoolValue)
		TellCheats(false);
	
	return Plugin_Continue;
}

// Players only see slow motion when their game thinks that cheats are on. The server's own setting stays off
void TellCheats(bool enabled)
{
	for(int target = 1; target <= MaxClients; target++)
	{
		if(IsClientInGame(target) && !IsFakeClient(target))
			CvarCheats.ReplicateToClient(target, enabled ? "1" : "0");
	}
}
