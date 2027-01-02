/*
	Lets a script test bosses with bots, see tests/abilities.py. Never put this on a server where people play.

	It writes everything that happens to logs/ff2_ability_cases.log: abilities that start, how players and buildings change,
	damage, deaths, new entities, sounds, particle effects and texts. The script sends the commands below and reads that file.
*/
#include <sourcemod>
#include <sdktools>
#include <sdkhooks>
#include <tf2>
#include <tf2_stocks>
#include <cfgmap>
#include <ff2r>

#pragma semicolon 1
#pragma newdecls required

native int TF2Attrib_ListDefIndices(int entity, int[] indices, int max = 20);
native Address TF2Attrib_GetByDefIndex(int entity, int index);
native any TF2Attrib_GetValue(Address attribute);

#define SAMPLE_TICKS	3	// Ticks between two looks at everyone
#define MAX_ENTITIES	2048

public Plugin myinfo =
{
	name		=	"FF2 Overtime Ability Cases",
	author		=	"Autismobox",
	description	=	"Records what abilities do, for tests with bots",
	version		=	"1.0.0"
}

enum
{
	Key_Team, Key_Alive, Key_Class, Key_Health, Key_MaxHealth, Key_Lives, Key_Rage, Key_Boss, Key_Speed, Key_Cond, Key_Glow, Key_Scale,
	Key_Move, Key_Gravity, Key_Model, Key_Weapons, Key_Active, Key_Overlay, Key_Color, Key_Fog, Key_Skin, Key_Meters,
	Key_Attack, Key_Fov, Key_Blocked, Key_Ground, Key_Minion, Key_Target, Key_MAX
}

static const char KeyNames[][] = {
	"team", "alive", "class", "hp", "maxhp", "lives", "rage", "boss", "speed", "cond", "glow", "scale",
	"movetype", "gravity", "model", "weapons", "active", "overlay", "color", "fog", "skin", "meters",
	"attack", "fov", "blocked", "ground", "minion", "target"
};

int HealthBefore[MAXPLAYERS+1];
int BigHealth[MAXPLAYERS+1];	// So that a lot of health does not run down
File Log;
bool Recording;
int Ticks;
char Last[MAXPLAYERS+1][Key_MAX][256];
float LastPos[MAXPLAYERS+1][3], LastVel[MAXPLAYERS+1][3], LastAng[MAXPLAYERS+1][3];
char LastBuilding[MAX_ENTITIES+1][160];
bool Tracked[MAX_ENTITIES+1];
StringMap LastSaid;	// What was heard, seen or read lately, by when
float LastScale;

int Buttons[MAXPLAYERS+1];
float PressUntil[MAXPLAYERS+1], Pitch[MAXPLAYERS+1];
int LookAt[MAXPLAYERS+1];
bool Turned[MAXPLAYERS+1];
bool Puppets;
float FloatPos[MAXPLAYERS+1][3], FloatUntil[MAXPLAYERS+1];
int Keeper;	// Far away and safe, so that the round goes on when everyone else is dead

public APLRes AskPluginLoad2(Handle myself, bool late, char[] error, int length)
{
	MarkNativeAsOptional("TF2Attrib_ListDefIndices");
	MarkNativeAsOptional("TF2Attrib_GetByDefIndex");
	MarkNativeAsOptional("TF2Attrib_GetValue");
	return APLRes_Success;
}

public void OnPluginStart()
{
	char path[PLATFORM_MAX_PATH];
	BuildPath(Path_SM, path, sizeof(path), "logs/ff2_ability_cases.log");
	Log = OpenFile(path, "w");
	LastSaid = new StringMap();

	RegServerCmd("at_record", Cmd_Record, "at_record <0/1>: starts with the full state of everyone");
	RegServerCmd("at_sync", Cmd_Sync, "at_sync <word>: writes the word and everything before it to the file");
	RegServerCmd("at_puppets", Cmd_Puppets, "at_puppets <0/1>: bots do nothing by themselves");
	RegServerCmd("at_names", Cmd_Names, "at_names: writes the user id of every player");
	RegServerCmd("at_press", Cmd_Press, "at_press <client> <button bits> <seconds> [pitch]");
	RegServerCmd("at_look", Cmd_Look, "at_look <client> <target>: keeps looking at a player. 0 stops");
	RegServerCmd("at_stage", Cmd_Stage, "at_stage <boss> <distance> [distance]...: heals everyone and puts enemies in front of the boss");
	RegServerCmd("at_up", Cmd_Up, "at_up <client> <height>");
	RegServerCmd("at_float", Cmd_Float, "at_float <client> <height> <seconds>: hangs in the air, and then falls");
	RegServerCmd("at_wall", Cmd_Wall, "at_wall <client> <height>: in midair at the closest wall, looking at it");
	RegServerCmd("at_keep", Cmd_Keep, "at_keep <client>: keeps this player safe and far away, so that the round goes on");
	RegServerCmd("at_cond", Cmd_Cond, "at_cond <client> <condition> <seconds>");
	RegServerCmd("at_health", Cmd_Health, "at_health <client> <health>");
	RegServerCmd("at_setting", Cmd_Setting, "at_setting <boss> <ability> <setting>: writes what it is now");
	RegServerCmd("at_behind", Cmd_Behind, "at_behind <client> <target> <distance>: puts a player behind another one, looking at them");
	RegServerCmd("at_hurt", Cmd_Hurt, "at_hurt <victim> <attacker> <damage> [type]");
	RegServerCmd("at_rage", Cmd_Rage, "at_rage <client> <percent>");
	RegServerCmd("at_slot", Cmd_Slot, "at_slot <client> <slot>");
	RegServerCmd("at_class", Cmd_Class, "at_class <client> <class>");
	RegServerCmd("at_weapon", Cmd_Weapon, "at_weapon <client> <classname>: switches to a weapon");
	RegServerCmd("at_sentry", Cmd_Sentry, "at_sentry <client> <distance>: a working Sentry Gun of this player, in front of them");
	RegServerCmd("at_clear", Cmd_Clear, "at_clear: removes Sentry Guns and projectiles");
	RegServerCmd("at_do", Cmd_Do, "at_do <client> <command>: the player types this in the console");
	RegServerCmd("at_menu", Cmd_Menu, "at_menu <client> <line>: picks a line of the menu");

	HookEvent("player_death", OnDeath);
	HookEvent("teamplay_round_win", OnRoundWin);
	HookEvent("arena_round_start", OnRoundStart, EventHookMode_PostNoCopy);
	HookEvent("player_builtobject", OnBuilt);

	ExtraStart();
	AddTempEntHook("BeamPoints", OnBeamDetail);
	AddTempEntHook("BeamRingPoint", OnBeamDetail);
	AddTempEntHook("BeamEnts", OnBeamDetail);
	AddTempEntHook("BeamLaser", OnBeamDetail);
	AddNormalSoundHook(OnSound);
	AddAmbientSoundHook(OnAmbient);
	AddTempEntHook("TFParticleEffect", OnParticle);
	AddTempEntHook("BeamPoints", OnBeam);
	AddTempEntHook("BeamRingPoint", OnBeam);
	AddTempEntHook("BeamLaser", OnBeam);
	AddTempEntHook("BeamEnts", OnBeam);
	AddTempEntHook("Explosion", OnBeam);
	AddTempEntHook("GlowSprite", OnGlow);

	static const char messages[][] = { "HudMsg", "TextMsg", "SayText2", "SayText", "HudNotifyCustom", "HintText", "KeyHintText", "Fade", "Shake", "ShowMenu" };
	for(int i; i < sizeof(messages); i++)
	{
		UserMsg id = GetUserMessageId(messages[i]);
		if(id != INVALID_MESSAGE_ID)
			HookUserMessage(id, OnMessage, false);
	}

	for(int i = 1; i <= MaxClients; i++)
	{
		if(IsClientInGame(i))
			OnClientPutInServer(i);
	}
}

public void OnMapStart()
{
	for(int i = 1; i < 10; i++)
	{
		char sound[64];
		FormatEx(sound, sizeof(sound), "weapons/explode%d.wav", i);
		PrecacheSound(sound);
	}
	PrecacheModel("models/props_halloween/halloween_gift.mdl");
	PrecacheModel("models/weapons/c_models/c_bigaxe/c_bigaxe.mdl");

	Recording = false;
	LastSaid.Clear();
	for(int i = 1; i <= MaxClients; i++)
		Release(i);
}

public void OnClientPutInServer(int client)
{
	Release(client);
	SDKHook(client, SDKHook_OnTakeDamageAlivePost, OnDamage);
	SDKHook(client, SDKHook_OnTakeDamage, RawDamage);
	SDKHook(client, SDKHook_OnTakeDamageAlive, BeforeDamage);
	SDKHook(client, SDKHook_GetMaxHealth, OnMaxHealth);
	BigHealth[client] = 0;
}

// Which entity did it, also when it is one that has no edict or is gone
Action RawDamage(int victim, int &attacker, int &inflictor, float &damage, int &damagetype)
{
	if(inflictor > 0 && inflictor <= MaxClients)
		return Plugin_Continue;
	char class[64] = "-";
	bool valid = IsValidEntity(inflictor);
	if(valid)
		GetEntityClassname(inflictor, class, sizeof(class));
	Write("RAWHIT victim=%d attacker=%d inflictor=%d index=%d valid=%d class=%s damage=%.1f type=%d", victim, attacker, inflictor, EntRefToEntIndex(inflictor), valid, class, damage, damagetype);
	return Plugin_Continue;
}

void Release(int client)
{
	Buttons[client] = 0;
	PressUntil[client] = 0.0;
	LookAt[client] = 0;
	FloatUntil[client] = 0.0;
	if(Keeper == client)
		Keeper = 0;
	Turned[client] = false;
}

void Write(const char[] format, any ...)
{
	if(!Recording || !Log)
		return;

	char buffer[900];
	VFormat(buffer, sizeof(buffer), format, 2);
	Log.WriteLine("%.3f %s", GetGameTime(), buffer);
}

// If this was not written in the last seconds. Loops and texts repeat all the time
bool IsNew(const char[] what, float seconds)
{
	float when;
	float time = GetGameTime();
	if(LastSaid.GetValue(what, when) && time - when < seconds && time >= when)
		return false;

	LastSaid.SetValue(what, time);
	return true;
}

// ---- What happens ----

// FF2R_OnAbility only reaches the plugin of the ability itself
public Action FF2R_OnAbilityPre(int client, const char[] ability, AbilityData cfg, bool &result)
{
	if(result)
		Write("ABILITY %d %s %d", client, ability, cfg.GetInt("slot", 0));
	return Plugin_Continue;
}

public void FF2R_OnBossCreated(int client, BossData cfg, bool setup)
{
	char name[64];
	cfg.GetString("name", name, sizeof(name));
	Write("CREATED %d %d %s", client, setup, name);
}

public void FF2R_OnBossRemoved(int client)
{
	Write("REMOVED %d", client);
}

public Action FF2R_OnMusicStart(int client, FF2RMusicInfo info)
{
	if(IsNew("music", 0.5))
		Write("MUSIC %d %s", client, info.path);
	return Plugin_Continue;
}

void OnDeath(Event event, const char[] name, bool dontBroadcast)
{
	char icon[64];
	event.GetString("weapon", icon, sizeof(icon));
	Write("DEATH %d %d %s %d %d", GetClientOfUserId(event.GetInt("userid")), GetClientOfUserId(event.GetInt("attacker")), icon, event.GetInt("customkill"), event.GetInt("death_flags"));
}

void OnRoundWin(Event event, const char[] name, bool dontBroadcast)
{
	Write("WIN %d", event.GetInt("team"));
}

void OnRoundStart(Event event, const char[] name, bool dontBroadcast)
{
	Write("START");
}

void OnBuilt(Event event, const char[] name, bool dontBroadcast)
{
	Write("BUILT %d %d", GetClientOfUserId(event.GetInt("userid")), event.GetInt("index"));
}

Action BeforeDamage(int victim, int &attacker, int &inflictor, float &damage, int &damagetype)
{
	HealthBefore[victim] = GetClientHealth(victim);
	return Plugin_Continue;
}

void OnDamage(int victim, int attacker, int inflictor, float damage, int damagetype, int weapon, const float force[3], const float position[3], int custom)
{
	// Damage that a plugin stopped still gets here
	if(damage >= 1.0 && GetClientHealth(victim) >= HealthBefore[victim])
	{
		Write("BLOCKED %d %d %.1f %d", victim, attacker, damage, damagetype);
		return;
	}

	char class[64];
	FormatEx(class, sizeof(class), "-%d", inflictor);
	if(inflictor > 0 && IsValidEntity(inflictor))
		GetEntityClassname(inflictor, class, sizeof(class));

	int index = -1;
	if(weapon > MaxClients && IsValidEntity(weapon) && HasEntProp(weapon, Prop_Send, "m_iItemDefinitionIndex"))
		index = GetEntProp(weapon, Prop_Send, "m_iItemDefinitionIndex");

	Write("DAMAGE %d %d %.1f %d %d %d %s", victim, attacker, damage, damagetype, custom, index, class);
}

public void OnEntityCreated(int entity, const char[] classname)
{
	if(StrEqual(classname, "tf_projectile_syringe") || StrEqual(classname, "tf_projectile_cleaver"))
		Write("MADE %d index=%d class=%s", entity, EntRefToEntIndex(entity), classname);
	if(entity < 0 || entity > MAX_ENTITIES)
		return;

	Tracked[entity] = false;
	LastBuilding[entity][0] = 0;
	if(!Recording)
		return;

	static const char skip[][] = { "tf_ammo_pack", "tf_dropped_weapon", "instanced_scripted_scene", "scene_manager", "ai_network", "tf_viewmodel", "tf_wearable", "tf_weapon", "tf_powerup_bottle", "info_target", "filter_", "_firesmoke", "tf_player_manager", "entity_bird" };
	for(int i; i < sizeof(skip); i++)
	{
		if(!StrContains(classname, skip[i]))
			return;
	}

	RequestFrame(Frame_Created, EntIndexToEntRef(entity));
}

void Frame_Created(int ref)
{
	int entity = EntRefToEntIndex(ref);
	if(entity <= MaxClients || entity > MAX_ENTITIES)
		return;

	char class[64], model[128] = "-", effect[96] = "-", name[64] = "-";
	GetEntityClassname(entity, class, sizeof(class));
	if(HasEntProp(entity, Prop_Data, "m_ModelName"))
		GetEntPropString(entity, Prop_Data, "m_ModelName", model, sizeof(model));
	if(HasEntProp(entity, Prop_Data, "m_iszEffectName"))
		GetEntPropString(entity, Prop_Data, "m_iszEffectName", effect, sizeof(effect));
	if(HasEntProp(entity, Prop_Data, "m_iName"))
		GetEntPropString(entity, Prop_Data, "m_iName", name, sizeof(name));

	int owner = HasEntProp(entity, Prop_Send, "m_hOwnerEntity") ? GetEntPropEnt(entity, Prop_Send, "m_hOwnerEntity") : -1;
	int team = HasEntProp(entity, Prop_Send, "m_iTeamNum") ? GetEntProp(entity, Prop_Send, "m_iTeamNum") : -1;
	int parent = HasEntProp(entity, Prop_Data, "m_pParent") ? GetEntPropEnt(entity, Prop_Data, "m_pParent") : -1;
	float pos[3], vel[3];
	if(HasEntProp(entity, Prop_Data, "m_vecAbsOrigin"))
		GetEntPropVector(entity, Prop_Data, "m_vecAbsOrigin", pos);
	if(HasEntProp(entity, Prop_Data, "m_vecAbsVelocity"))
		GetEntPropVector(entity, Prop_Data, "m_vecAbsVelocity", vel);

	Tracked[entity] = true;
	Write("ENTITY %d %s owner=%d team=%d parent=%d speed=%.0f pos=%.0f,%.0f,%.0f name=%s effect=%s model=%s", entity, class, owner, team, parent, GetVectorLength(vel), pos[0], pos[1], pos[2], name[0] ? name : "-", effect[0] ? effect : "-", model[0] ? model : "-");
}

public void OnEntityDestroyed(int entity)
{
	char class[64];
	if(IsValidEntity(entity) && GetEntityClassname(entity, class, sizeof(class)) && (StrEqual(class, "tf_projectile_syringe") || StrEqual(class, "tf_projectile_cleaver")))
		Write("UNMADE %d index=%d class=%s", entity, EntRefToEntIndex(entity), class);
	if(entity > MaxClients && entity <= MAX_ENTITIES && Tracked[entity])
	{
		Tracked[entity] = false;
		Write("GONE %d", entity);
	}
}

Action OnSound(int clients[MAXPLAYERS], int &numClients, char sample[PLATFORM_MAX_PATH], int &entity, int &channel, float &volume, int &level, int &pitch, int &flags, char soundEntry[PLATFORM_MAX_PATH], int &seed)
{
	Sound(sample, entity, numClients, pitch, flags);
	return Plugin_Continue;
}

Action OnAmbient(char sample[PLATFORM_MAX_PATH], int &entity, float &volume, int &level, int &pitch, float pos[3], int &flags, float &delay)
{
	Sound(sample, entity, -1, pitch, flags);
	return Plugin_Continue;
}

void Sound(const char[] sample, int entity, int count, int pitch, int flags)
{
	if(!Recording || StrContains(sample, "footsteps") != -1)
		return;

	char key[300];
	FormatEx(key, sizeof(key), "s%d %d %s", entity, flags & SND_STOP, sample);
	if(IsNew(key, 0.4))
		Write("SOUND %d %d %d %d %s", entity, count, pitch, flags, sample);
}

Action OnParticle(const char[] te, const int[] clients, int count, float delay)
{
	static int table = INVALID_STRING_TABLE;
	if(!Recording)
		return Plugin_Continue;

	if(table == INVALID_STRING_TABLE)
		table = FindStringTable("ParticleEffectNames");

	char effect[96];
	ReadStringTable(table, TE_ReadNum("m_iParticleSystemIndex"), effect, sizeof(effect));
	if(TE_ReadNum("entindex") > MaxClients)
	{
		char who[256];
		for(int i; i < count; i++)
			Format(who, sizeof(who), "%s %d", who, clients[i]);
		Write("SENTTO%s", who);
	}
	char key[128];
	FormatEx(key, sizeof(key), "p%s", effect);
	if(IsNew(key, 0.3))
		Write("PARTICLE %d %s", TE_ReadNum("entindex"), effect);

	return Plugin_Continue;
}

Action OnBeam(const char[] te, const int[] clients, int count, float delay)
{
	if(Recording && IsNew(te, 0.1))
		Write("EFFECT %s", te);

	return Plugin_Continue;
}

Action OnGlow(const char[] te, const int[] clients, int count, float delay)
{
	float pos[3];
	TE_ReadVector("m_vecOrigin", pos);
	if(Recording)
		Write("GLOW %.2f %d %.1f,%.1f,%.1f", TE_ReadFloat("m_fScale"), TE_ReadNum("m_nBrightness"), pos[0], pos[1], pos[2]);

	return Plugin_Continue;
}

Action OnMessage(UserMsg id, BfRead msg, const int[] players, int count, bool reliable, bool init)
{
	if(!Recording)
		return Plugin_Continue;

	char name[32], text[256];
	GetUserMessageName(id, name, sizeof(name));
	if(StrEqual(name, "HudMsg"))
	{
		// Channel, place, colors and times come before the text
		msg.ReadByte();
		float x = msg.ReadFloat();
		float y = msg.ReadFloat();
		for(int i; i < 8; i++)
			msg.ReadByte();
		msg.ReadByte();
		for(int i; i < 4; i++)
			msg.ReadFloat();
		msg.ReadString(text, sizeof(text));
		Format(text, sizeof(text), "%.2f,%.2f %s", x, y, text);
	}
	else if(StrEqual(name, "Shake"))
	{
		msg.ReadByte();
		FormatEx(text, sizeof(text), "%.1f", msg.ReadFloat());	// How strong
	}
	else if(StrEqual(name, "Fade"))
	{
	}
	else
	{
		if(!StrEqual(name, "HintText") && !StrEqual(name, "KeyHintText") && !StrEqual(name, "HudNotifyCustom"))
			msg.ReadByte();
		msg.ReadString(text, sizeof(text));
	}

	ReplaceString(text, sizeof(text), "\n", "\\n");
	ReplaceString(text, sizeof(text), "\r", "");
	char list[128], key[300];
	for(int i; i < count; i++)
		Format(list, sizeof(list), "%s%s%d", list, i ? "," : "", players[i]);

	FormatEx(key, sizeof(key), "m%s %s %s", name, list, text);
	if(IsNew(key, 4.0))
	{
		// Nothing may be printed in here, and a file is no message
		Write("TEXT %s %s %s", name, list, text);
	}
	return Plugin_Continue;
}

// ---- How everyone is ----

public void OnGameFrame()
{
	for(int i = 1; i <= MaxClients; i++)
	{
		if(LookAt[i] && IsClientInGame(i) && IsPlayerAlive(i))
			Face(i, LookAt[i]);

		if(FloatUntil[i])
		{
			if(!IsClientInGame(i) || !IsPlayerAlive(i) || FloatUntil[i] < GetGameTime())
				FloatUntil[i] = 0.0;
			else
				TeleportEntity(i, FloatPos[i], NULL_VECTOR, {0.0, 0.0, 0.0});
		}
	}

	if(!Recording || (++Ticks % SAMPLE_TICKS))
		return;

	static ConVar timescale;
	if(!timescale)
		timescale = FindConVar("host_timescale");
	if(timescale.FloatValue != LastScale)
	{
		LastScale = timescale.FloatValue;
		Write("TIMESCALE %.2f", LastScale);
	}

	for(int i = 1; i <= MaxClients; i++)
	{
		if(IsClientInGame(i) && GetClientTeam(i) > 1)
			Sample(i);
	}

	int entity = -1;
	while((entity = FindEntityByClassname(entity, "obj_*")) != -1)
		SampleBuilding(entity);
}

void Set(int client, int key, const char[] format, any ...)
{
	char buffer[256];
	VFormat(buffer, sizeof(buffer), format, 4);
	if(!StrEqual(buffer, Last[client][key]))
	{
		strcopy(Last[client][key], sizeof(Last[][]), buffer);
		Write("PLAYER %d %s %s", client, KeyNames[key], buffer);
	}
}

void Sample(int client)
{
	char buffer[256];
	bool alive = IsPlayerAlive(client);
	BossData boss = FF2R_GetBossData(client);
	if(boss)
		boss.GetString("name", buffer, sizeof(buffer));

	Set(client, Key_Boss, "%s", boss ? buffer : "-");
	Set(client, Key_Team, "%d", GetClientTeam(client));
	Set(client, Key_Alive, "%d", alive);
	GetEntPropString(client, Prop_Send, "m_szScriptOverlayMaterial", buffer, sizeof(buffer));
	Set(client, Key_Overlay, "%s", buffer);
	if(!alive)
		return;

	Set(client, Key_Class, "%d", TF2_GetPlayerClass(client));
	Set(client, Key_Health, "%d", GetClientHealth(client));
	Set(client, Key_MaxHealth, "%d", boss ? boss.MaxHealth : GetEntProp(client, Prop_Data, "m_iMaxHealth"));
	Set(client, Key_Lives, "%d", boss ? boss.Lives : 1);
	Set(client, Key_Rage, "%.1f", boss ? boss.GetCharge(0) : 0.0);
	Set(client, Key_Speed, "%.0f", GetEntPropFloat(client, Prop_Send, "m_flMaxspeed"));
	Set(client, Key_Glow, "%d", GetEntProp(client, Prop_Send, "m_bGlowEnabled"));
	Set(client, Key_Scale, "%.2f", GetEntPropFloat(client, Prop_Send, "m_flModelScale"));
	Set(client, Key_Move, "%d", GetEntityMoveType(client));
	Set(client, Key_Gravity, "%.2f", GetEntityGravity(client));
	Set(client, Key_Ground, "%d", (GetEntityFlags(client) & FL_ONGROUND) != 0);
	Set(client, Key_Minion, "%d", FF2R_GetClientMinion(client));
	Set(client, Key_Target, "%d", boss ? GetClientOfUserId(boss.GetInt("target userid")) : 0);
	Set(client, Key_Fov, "%d", GetEntProp(client, Prop_Send, "m_iFOV"));

	buffer[0] = 0;
	for(int i; i < 131; i++)
	{
		if(TF2_IsPlayerInCondition(client, view_as<TFCond>(i)))
			Format(buffer, sizeof(buffer), "%s%s%d", buffer, buffer[0] ? "," : "", i);
	}
	Set(client, Key_Cond, "%s", buffer);

	int active = GetEntPropEnt(client, Prop_Send, "m_hActiveWeapon");
	buffer[0] = 0;
	for(int i; i < GetEntPropArraySize(client, Prop_Send, "m_hMyWeapons"); i++)
	{
		int weapon = GetEntPropEnt(client, Prop_Send, "m_hMyWeapons", i);
		if(weapon == -1)
			continue;

		char class[64];
		GetEntityClassname(weapon, class, sizeof(class));
		int type = GetEntProp(weapon, Prop_Send, "m_iPrimaryAmmoType");
		Format(buffer, sizeof(buffer), "%s%s%s:%d:%d/%d", buffer, buffer[0] ? " " : "", class, GetEntProp(weapon, Prop_Send, "m_iItemDefinitionIndex"), GetEntProp(weapon, Prop_Send, "m_iClip1"), type < 0 ? -1 : GetEntProp(client, Prop_Send, "m_iAmmo", _, type));
	}
	Set(client, Key_Weapons, "%s", buffer);

	float time = GetGameTime();
	buffer = "-";
	if(active != -1)
		GetEntityClassname(active, buffer, sizeof(buffer));
	Set(client, Key_Active, "%s:%d", buffer, active == -1 ? -1 : GetEntProp(active, Prop_Send, "m_iItemDefinitionIndex"));
	Set(client, Key_Attack, "%d", GetEntPropFloat(client, Prop_Send, "m_flNextAttack") < time + 0.3);
	Set(client, Key_Blocked, "%d", active != -1 && GetEntPropFloat(active, Prop_Send, "m_flNextPrimaryAttack") > time + 1.5);

	GetEntPropString(client, Prop_Send, "m_iszCustomModel", buffer, sizeof(buffer));
	Set(client, Key_Model, "%s", buffer);
	int r, g, b, a;
	GetEntityRenderColor(client, r, g, b, a);
	Set(client, Key_Color, "%d,%d,%d,%d,%d", r, g, b, a, GetEntityRenderMode(client));
	Set(client, Key_Fog, "%d", GetEntPropEnt(client, Prop_Send, "m_PlayerFog.m_hCtrl"));
	Set(client, Key_Skin, "%d:%d:%d", GetEntProp(client, Prop_Send, "m_nSkin"), GetEntProp(client, Prop_Send, "m_bForcedSkin"), GetEntProp(client, Prop_Send, "m_nForcedSkin"));
	int medigun = GetPlayerWeaponSlot(client, 1);
	float uber = (medigun != -1 && HasEntProp(medigun, Prop_Send, "m_flChargeLevel")) ? GetEntPropFloat(medigun, Prop_Send, "m_flChargeLevel") : 0.0;
	Set(client, Key_Meters, "cloak %d uber %d charge %d hype %d rage %d metal %d", RoundToFloor(GetEntPropFloat(client, Prop_Send, "m_flCloakMeter")), RoundToFloor(uber * 100.0), RoundToFloor(GetEntPropFloat(client, Prop_Send, "m_flChargeMeter")),
		RoundToFloor(GetEntPropFloat(client, Prop_Send, "m_flHypeMeter")), RoundToFloor(GetEntPropFloat(client, Prop_Send, "m_flRageMeter")), GetEntProp(client, Prop_Data, "m_iAmmo", _, 3));

	float pos[3], vel[3], ang[3];
	GetClientAbsOrigin(client, pos);
	GetEntPropVector(client, Prop_Data, "m_vecVelocity", vel);
	GetClientEyeAngles(client, ang);
	if(GetVectorDistance(pos, LastPos[client]) > 12.0 || GetVectorDistance(vel, LastVel[client]) > 40.0)
	{
		LastPos[client] = pos;
		LastVel[client] = vel;
		Write("MOVE %d %.0f %.0f %.0f %.0f %.0f %.0f", client, pos[0], pos[1], pos[2], vel[0], vel[1], vel[2]);
	}
	if(FloatAbs(ang[0] - LastAng[client][0]) + FloatAbs(ang[1] - LastAng[client][1]) + FloatAbs(ang[2] - LastAng[client][2]) > 3.0)
	{
		LastAng[client] = ang;
		Write("ANGLES %d %.0f %.0f %.0f", client, ang[0], ang[1], ang[2]);
	}
}

void SampleBuilding(int entity)
{
	if(entity > MAX_ENTITIES || !HasEntProp(entity, Prop_Send, "m_bDisabled"))
		return;

	char class[64], buffer[160];
	GetEntityClassname(entity, class, sizeof(class));
	bool sentry = StrEqual(class, "obj_sentrygun");
	FormatEx(buffer, sizeof(buffer), "%s team=%d builder=%d level=%d hp=%d disabled=%d sapped=%d shells=%d rockets=%d", class, GetEntProp(entity, Prop_Send, "m_iTeamNum"), GetEntPropEnt(entity, Prop_Send, "m_hBuilder"), GetEntProp(entity, Prop_Send, "m_iUpgradeLevel"),
		GetEntProp(entity, Prop_Send, "m_iHealth"), GetEntProp(entity, Prop_Send, "m_bDisabled"), GetEntProp(entity, Prop_Send, "m_bHasSapper"), sentry ? GetEntProp(entity, Prop_Send, "m_iAmmoShells") : 0, sentry ? GetEntProp(entity, Prop_Send, "m_iAmmoRockets") : 0);
	if(!StrEqual(buffer, LastBuilding[entity]))
	{
		strcopy(LastBuilding[entity], sizeof(LastBuilding[]), buffer);
		Write("BUILDING %d %s", entity, buffer);
	}
}

// ---- Commands ----

Action Cmd_Record(int args)
{
	Recording = GetCmdArgInt(1) != 0;
	for(int i; i <= MAXPLAYERS; i++)
	{
		for(int key; key < Key_MAX; key++)
			strcopy(Last[i][key], sizeof(Last[][]), "?");
		LastPos[i] = {-99999.0, 0.0, 0.0};
		LastAng[i] = {-999.0, 0.0, 0.0};
	}
	for(int i; i <= MAX_ENTITIES; i++)
		LastBuilding[i][0] = 0;
	LastScale = -1.0;
	LastSaid.Clear();
	return Plugin_Handled;
}

Action Cmd_Sync(int args)
{
	char word[32];
	GetCmdArg(1, word, sizeof(word));
	int red, blue;
	for(int i = 1; i <= MaxClients; i++)
	{
		if(!IsClientInGame(i) || !IsPlayerAlive(i))
			continue;
		if(GetClientTeam(i) == 2)
			red++;
		else
			blue++;
	}
	if(Log)
	{
		Log.WriteLine("%.3f SYNC %s round=%d waiting=%d red=%d blue=%d", GetGameTime(), word, GameRules_GetRoundState(), GameRules_GetProp("m_bInWaitingForPlayers", 1), red, blue);
		Log.Flush();
	}
	return Plugin_Handled;
}

Action Cmd_Names(int args)
{
	for(int i = 1; i <= MaxClients; i++)
	{
		if(IsClientInGame(i))
			Write("USERID %d %d", i, GetClientUserId(i));
	}
	return Plugin_Handled;
}

Action Cmd_Puppets(int args)
{
	Puppets = GetCmdArgInt(1) != 0;
	return Plugin_Handled;
}

bool GetPlayer(int arg, int &client)
{
	client = GetCmdArgInt(arg);
	return client > 0 && client <= MaxClients && IsClientInGame(client);
}

Action Cmd_Press(int args)
{
	int client;
	if(!GetPlayer(1, client))
		return Plugin_Handled;

	Buttons[client] = GetCmdArgInt(2);
	PressUntil[client] = GetGameTime() + GetCmdArgFloat(3);
	Turned[client] = args > 3;
	if(Turned[client])
	{
		Pitch[client] = GetCmdArgFloat(4);
		Turn(client);
	}
	Write("PRESS %d %d %s", client, Buttons[client], Turned[client] ? "looking" : "-");
	return Plugin_Handled;
}

void Turn(int client)
{
	float ang[3];
	GetClientEyeAngles(client, ang);
	ang[0] = Pitch[client];
	ang[2] = 0.0;
	TeleportEntity(client, NULL_VECTOR, ang, NULL_VECTOR);
}

void Face(int client, int target)
{
	if(!IsClientInGame(target) || Turned[client])
		return;

	float pos[3], ang[3];
	GetClientEyePosition(client, pos);
	GetClientAbsOrigin(target, ang);
	ang[2] += 45.0;
	SubtractVectors(ang, pos, pos);
	GetVectorAngles(pos, ang);
	if(ang[0] > 180.0)
		ang[0] -= 360.0;
	ang[2] = 0.0;
	TeleportEntity(client, NULL_VECTOR, ang, NULL_VECTOR);
}

Action Cmd_Look(int args)
{
	int client;
	if(GetPlayer(1, client))
		LookAt[client] = GetCmdArgInt(2);
	return Plugin_Handled;
}

int RawButtons[MAXPLAYERS+1];
float RawVel[MAXPLAYERS+1][3], RawAng[MAXPLAYERS+1][3];

// What the bot does by itself. What other plugins add to that has to stay
public void OnPlayerRunCmdPre(int client, int buttons, int impulse, const float vel[3], const float angles[3])
{
	RawButtons[client] = buttons;
	RawVel[client] = vel;
	RawAng[client] = angles;
}

public Action OnPlayerRunCmd(int client, int &buttons, int &impulse, float vel[3], float angles[3], int &weapon)
{
	if(!IsFakeClient(client))
		return Plugin_Continue;

	bool changed;
	if(Puppets)
	{
		buttons &= ~RawButtons[client];
		impulse = 0;
		weapon = 0;
		if(GetVectorDistance(vel, RawVel[client]) < 0.1)
			vel = {0.0, 0.0, 0.0};
		changed = true;
	}

	if(PressUntil[client] > GetGameTime())
	{
		buttons |= Buttons[client];
		if(Buttons[client] & IN_FORWARD)
			vel[0] = 450.0;
		if(Buttons[client] & IN_BACK)
			vel[0] = -450.0;
		if(Turned[client])
			Turn(client);
		changed = true;
	}
	else if(PressUntil[client])
	{
		// The buttons are let go while the player still looks the same way
		if(PressUntil[client] + 0.2 < GetGameTime())
		{
			PressUntil[client] = 0.0;
			Turned[client] = false;
		}
		else if(Turned[client])
		{
			Turn(client);
		}
	}

	if((Puppets || Turned[client] || LookAt[client]) && GetVectorDistance(angles, RawAng[client]) < 0.1)
	{
		GetClientEyeAngles(client, angles);
		changed = true;
	}
	return changed ? Plugin_Changed : Plugin_Continue;
}

Action Cmd_Stage(int args)
{
	int boss;
	if(!GetPlayer(1, boss))
		return Plugin_Handled;

	float base[3], ang[3];
	int entity = FindEntityByClassname(-1, "team_control_point");
	if(entity == -1)
	{
		GetClientAbsOrigin(boss, base);
	}
	else
	{
		GetEntPropVector(entity, Prop_Data, "m_vecAbsOrigin", base);
		base[2] += 40.0;
	}

	ang[1] = OpenSide(base);
	if(entity != -1)
	{
		// Players on the control point get stuck in it
		float off[3];
		GetAngleVectors(ang, off, NULL_VECTOR, NULL_VECTOR);
		ScaleVector(off, 170.0);
		AddVectors(base, off, base);
	}
	Drop(boss, base, ang);
	if(!TF2_IsPlayerInCondition(boss, TFCond_Taunting))
		SetEntityMoveType(boss, MOVETYPE_WALK);

	int team = GetClientTeam(boss), count;
	float back[3];
	back[1] = ang[1] + 180.0;
	for(int i = 1; i <= MaxClients; i++)
	{
		if(i == boss || i == Keeper || !IsClientInGame(i) || GetClientTeam(i) < 2 || GetClientTeam(i) == team || FF2R_GetClientMinion(i))
			continue;

		if(!IsPlayerAlive(i))
		{
			TF2_RespawnPlayer(i);
			if(!IsPlayerAlive(i))
				continue;
		}

		for(int cond; cond < 131; cond++)
		{
			if(TF2_IsPlayerInCondition(i, view_as<TFCond>(cond)))
				TF2_RemoveCondition(i, view_as<TFCond>(cond));
		}
		SetEntityHealth(i, GetEntProp(i, Prop_Data, "m_iMaxHealth"));
		SetEntityMoveType(i, MOVETYPE_WALK);

		// Those without a distance of their own stand behind the last one
		float distance = count + 2 <= args ? GetCmdArgFloat(count + 2) : GetCmdArgFloat(args) + 90.0 * (count + 1 - args);
		float turned[3], fwd[3], pos[3];
		turned[1] = ang[1] + (count % 2 ? 1.0 : -1.0) * (count ? 14.0 : 0.0);
		GetAngleVectors(turned, fwd, NULL_VECTOR, NULL_VECTOR);
		ScaleVector(fwd, distance);
		AddVectors(base, fwd, pos);
		Drop(i, pos, back);
		Write("STAGE %d %.0f", i, distance);
		count++;
	}
	return Plugin_Handled;
}

// The direction with the most room
float OpenSide(const float base[3])
{
	float best, yaw;
	for(int i; i < 24; i++)
	{
		float ang[3], end[3];
		ang[1] = i * 15.0;
		GetAngleVectors(ang, end, NULL_VECTOR, NULL_VECTOR);
		ScaleVector(end, 4000.0);
		AddVectors(base, end, end);
		TR_TraceHullFilter(base, end, {-60.0, -60.0, 0.0}, {60.0, 60.0, 80.0}, MASK_PLAYERSOLID, Trace_World);
		TR_GetEndPosition(end);
		if(GetVectorDistance(base, end) > best)
		{
			best = GetVectorDistance(base, end);
			yaw = ang[1];
		}
	}
	return yaw;
}

bool Trace_World(int entity, int mask)
{
	return !entity;
}

void Drop(int client, const float where[3], const float ang[3])
{
	float pos[3], end[3];
	pos = where;
	end = where;
	pos[2] += 60.0;
	end[2] -= 1500.0;
	TR_TraceHullFilter(pos, end, {-25.0, -25.0, 0.0}, {25.0, 25.0, 83.0}, MASK_PLAYERSOLID, Trace_World);
	TR_GetEndPosition(pos);
	pos[2] += 8.0;	// Falls, or the game doesn't notice the ground
	TeleportEntity(client, pos, ang, {0.0, 0.0, 0.0});
}

Action Cmd_Up(int args)
{
	int client;
	if(GetPlayer(1, client))
	{
		float pos[3], end[3];
		GetClientAbsOrigin(client, pos);
		end = pos;
		end[2] += GetCmdArgFloat(2);
		TR_TraceHullFilter(pos, end, {-25.0, -25.0, 0.0}, {25.0, 25.0, 83.0}, MASK_PLAYERSOLID, Trace_World);
		TR_GetEndPosition(end);
		TeleportEntity(client, end, NULL_VECTOR, {0.0, 0.0, 0.0});
		Write("UP %d %.0f", client, end[2] - pos[2]);
	}
	return Plugin_Handled;
}

Action Cmd_Float(int args)
{
	int client;
	if(GetPlayer(1, client))
	{
		Cmd_Up(args);
		GetClientAbsOrigin(client, FloatPos[client]);
		FloatUntil[client] = GetGameTime() + GetCmdArgFloat(3);
	}
	return Plugin_Handled;
}

Action Cmd_Wall(int args)
{
	int client;
	if(!GetPlayer(1, client))
		return Plugin_Handled;

	float start[3], best[3], ang[3], closest = 99999.0;
	GetClientAbsOrigin(client, start);
	start[2] += GetCmdArgFloat(2);
	// First a wall that is high enough to climb, else one as high as a player
	for(int i; i < 64 && (i < 32 || closest > 99998.0); i++)
	{
		float look[3], end[3];
		look[1] = i * 11.25 - 180.0;
		GetAngleVectors(look, end, NULL_VECTOR, NULL_VECTOR);
		ScaleVector(end, 5000.0);
		AddVectors(start, end, end);
		TR_TraceHullFilter(start, end, {-25.0, -25.0, 0.0}, {25.0, 25.0, 83.0}, MASK_PLAYERSOLID, Trace_World);
		if(TR_StartSolid())
			continue;

		TR_GetEndPosition(end);
		// Not a corner or a ledge: there has to be a wall in front of the eyes, and below and above them
		bool flat = true;
		for(int high = -40; high <= (i < 32 ? 200 : 80); high += 40)
		{
			float eyes[3], into[3];
			eyes = end;
			eyes[2] += float(high);
			GetAngleVectors(look, into, NULL_VECTOR, NULL_VECTOR);
			ScaleVector(into, 45.0);
			AddVectors(eyes, into, into);
			TR_TraceRayFilter(eyes, into, MASK_PLAYERSOLID, RayType_EndPoint, Trace_World);
			if(!TR_DidHit())
				flat = false;
		}
		if(flat && GetVectorDistance(start, end) < closest)
		{
			closest = GetVectorDistance(start, end);
			best = end;
			ang[1] = look[1];
		}
	}
	if(closest < 99998.0)
		TeleportEntity(client, best, ang, {0.0, 0.0, 0.0});
	Write("WALL %d %.0f", client, closest);
	return Plugin_Handled;
}

Action Cmd_Keep(int args)
{
	int client;
	if(!GetPlayer(1, client))
		return Plugin_Handled;

	Keeper = client;
	SetEntProp(client, Prop_Data, "m_takedamage", 0);
	return Plugin_Handled;
}

Action Cmd_Cond(int args)
{
	int client;
	if(GetPlayer(1, client))
		TF2_AddCondition(client, view_as<TFCond>(GetCmdArgInt(2)), GetCmdArgFloat(3));
	return Plugin_Handled;
}

Action Cmd_Health(int args)
{
	int client;
	if(GetPlayer(1, client))
		SetEntityHealth(client, GetCmdArgInt(2));
	return Plugin_Handled;
}

Action Cmd_Setting(int args)
{
	int client;
	if(GetPlayer(1, client))
	{
		char ability[64], key[64], value[256];
		GetCmdArg(2, ability, sizeof(ability));
		GetCmdArg(3, key, sizeof(key));
		BossData boss = FF2R_GetBossData(client);
		AbilityData cfg = boss ? boss.GetAbility(ability) : null;
		if(cfg)
			cfg.GetString(key, value, sizeof(value), "-");
		Write("SETTING %s %s = %s", ability, key, value);
	}
	return Plugin_Handled;
}

Action Cmd_Behind(int args)
{
	int client, target;
	if(GetPlayer(1, client) && GetPlayer(2, target))
	{
		float pos[3], ang[3], fwd[3];
		GetClientAbsOrigin(target, pos);
		GetClientEyeAngles(target, ang);
		ang[0] = 0.0;
		GetAngleVectors(ang, fwd, NULL_VECTOR, NULL_VECTOR);
		ScaleVector(fwd, -GetCmdArgFloat(3));
		AddVectors(pos, fwd, pos);
		TeleportEntity(client, pos, ang, {0.0, 0.0, 0.0});
	}
	return Plugin_Handled;
}

Action Cmd_Hurt(int args)
{
	int victim, attacker;
	if(GetPlayer(1, victim) && GetPlayer(2, attacker))
		SDKHooks_TakeDamage(victim, attacker, attacker, GetCmdArgFloat(3), args > 3 ? GetCmdArgInt(4) : DMG_BULLET, _, _, _, false);
	return Plugin_Handled;
}

Action Cmd_Rage(int args)
{
	int client;
	if(GetPlayer(1, client))
	{
		BossData boss = FF2R_GetBossData(client);
		if(boss)
			boss.SetCharge(0, GetCmdArgFloat(2));
	}
	return Plugin_Handled;
}

Action Cmd_Slot(int args)
{
	int client;
	if(GetPlayer(1, client))
		FF2R_DoBossSlot(client, GetCmdArgInt(2), GetCmdArgInt(2));
	return Plugin_Handled;
}

Action Cmd_Class(int args)
{
	int client;
	if(GetPlayer(1, client))
	{
		TF2_SetPlayerClass(client, view_as<TFClassType>(GetCmdArgInt(2)));
		TF2_RegeneratePlayer(client);
	}
	return Plugin_Handled;
}

Action Cmd_Weapon(int args)
{
	int client;
	if(!GetPlayer(1, client))
		return Plugin_Handled;

	char name[64], other[64];
	GetCmdArg(2, name, sizeof(name));
	for(int i; i < GetEntPropArraySize(client, Prop_Send, "m_hMyWeapons"); i++)
	{
		int weapon = GetEntPropEnt(client, Prop_Send, "m_hMyWeapons", i);
		if(weapon != -1 && GetEntityClassname(weapon, other, sizeof(other)) && StrEqual(name, other))
		{
			FakeClientCommand(client, "use %s", name);
			break;
		}
	}
	return Plugin_Handled;
}

Action Cmd_Sentry(int args)
{
	int client;
	if(!GetPlayer(1, client))
		return Plugin_Handled;

	float pos[3], ang[3], fwd[3];
	GetClientAbsOrigin(client, pos);
	GetClientEyeAngles(client, ang);
	ang[0] = 0.0;
	GetAngleVectors(ang, fwd, fwd, NULL_VECTOR);
	GetAngleVectors(ang, NULL_VECTOR, fwd, NULL_VECTOR);
	ScaleVector(fwd, GetCmdArgFloat(2));
	AddVectors(pos, fwd, pos);

	int team = GetClientTeam(client);
	int entity = CreateEntityByName("obj_sentrygun");
	if(entity == -1)
		return Plugin_Handled;

	DispatchKeyValueVector(entity, "origin", pos);
	DispatchKeyValueVector(entity, "angles", ang);
	SetEntProp(entity, Prop_Send, "m_iUpgradeLevel", 1);
	SetEntProp(entity, Prop_Send, "m_iHighestUpgradeLevel", 1);
	SetEntProp(entity, Prop_Data, "m_spawnflags", 4);
	SetEntProp(entity, Prop_Send, "m_nSkin", team - 2);
	SetEntProp(entity, Prop_Send, "m_iTeamNum", team);
	DispatchSpawn(entity);
	SetEntProp(entity, Prop_Send, "m_iState", 1);
	SetEntProp(entity, Prop_Send, "m_iAmmoShells", 150);
	SetEntPropFloat(entity, Prop_Send, "m_flPercentageConstructed", 1.0);
	SetVariantInt(team);
	AcceptEntityInput(entity, "SetTeam");
	SetEntPropEnt(entity, Prop_Send, "m_hBuilder", client);
	Write("SENTRY %d %d", client, entity);
	return Plugin_Handled;
}

Action Cmd_Clear(int args)
{
	int entity = -1;
	while((entity = FindEntityByClassname(entity, "obj_*")) != -1)
		RemoveEntity(entity);
	entity = -1;
	while((entity = FindEntityByClassname(entity, "tf_projectile_*")) != -1)
		RemoveEntity(entity);
	return Plugin_Handled;
}

Action Cmd_Do(int args)
{
	int client;
	if(GetPlayer(1, client))
	{
		char line[256];
		GetCmdArgString(line, sizeof(line));
		int space = FindCharInString(line, ' ');
		if(space != -1)
			FakeClientCommand(client, "%s", line[space + 1]);
	}
	return Plugin_Handled;
}

Action Cmd_Menu(int args)
{
	int client;
	if(GetPlayer(1, client))
		FakeClientCommand(client, "menuselect %d", GetCmdArgInt(2));
	return Plugin_Handled;
}

#include "ff2_ability_cases_extra.sp"
