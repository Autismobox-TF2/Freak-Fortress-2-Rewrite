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

Handle SyncHud;
Handle SyncText;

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
	
	SyncHud = CreateHudSynchronizer();
	SyncText = CreateHudSynchronizer();

	HookEvent("player_death", OnPlayerDeath);
	HookEvent("player_death", OnKillIcon, EventHookMode_Pre);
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

public void OnPluginEnd()
{
	for(int client = 1; client <= MaxClients; client++)
	{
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

public void OnMapEnd()
{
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

}

public void OnClientDisconnect(int client)
{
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
	EndMusic(client);
	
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

public void OnPlayerRunCmdPost(int client, int buttons)
{
	if(HasHudText[client] && !(buttons & IN_SCORE) && IsPlayerAlive(client))
		DrawHudText(client);

	if(MakesActionSounds(client))
		CheckActionSounds(client, buttons);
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

// The round is over, so FF2 takes care of what plays next
void EndMusic(int client)
{
	if(MusicBy == client)
	{
		MusicBy = 0;
		delete MusicTimer;
	}
}

void SetModel(int client, const char[] model, bool animations)
{
	SetVariantString(model);
	AcceptEntityInput(client, "SetCustomModelWithClassAnimations");
	SetEntProp(client, Prop_Send, "m_bUseClassAnimations", animations);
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

void UndoOutline(int client)
{
	if(OutlineBy[client])
	{
		OutlineBy[client] = 0;
		delete OutlineTimer[client];
		SetEntProp(client, Prop_Send, "m_bGlowEnabled", false);
	}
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

public void TF2_OnConditionRemoved(int client, TFCond condition)
{
	if(condition == TFCond_Disguised && Disguised[client])
	{
		Disguised[client] = false;
		UndoModel(client);
	}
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
	bool played = FF2R_EmitBossSoundToAll("sound_footstep", entity, _, entity, SNDCHAN_BODY, cfg.GetInt("level", SNDLEVEL_NORMAL));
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
	if(((pressed & IN_JUMP) && !(buttons & IN_DUCK) && ground && !TF2_IsPlayerInCondition(client, TFCond_Dazed)) || airDash > LastAirDash[client])
		FF2R_EmitBossSoundToAll("sound_action_jump", client, _, client, _, SNDLEVEL_TRAFFIC);
	
	LastAirDash[client] = airDash;
	LastButtons[client] = buttons;
	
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
