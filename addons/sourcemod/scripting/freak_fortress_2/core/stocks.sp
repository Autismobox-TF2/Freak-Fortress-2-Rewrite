#pragma semicolon 1
#pragma newdecls required

// Main command -> every name that opens the same thing, such as "ff2_boss" -> "ff2_boss", "ff2boss", "hale_party"
static StringMap CommandNames;

void RegPlayerCmd(const char[] main, const char[] command, ConCmd callback, const char[] description = NULL_STRING, int flags = 0)
{
	RegConsoleCmd(command, callback, description, flags);
	AddCommandName(main, command);
}

void AddCommandName(const char[] main, const char[] command)
{
	if(!CommandNames)
		CommandNames = new StringMap();
	
	ArrayList names;
	if(!CommandNames.GetValue(main, names))
	{
		names = new ArrayList(ByteCountToCells(32));
		CommandNames.SetValue(main, names);
	}
	
	names.PushString(command);
}

// If the command is another name for a command, that command goes in main, without the prefix
void RegFreakCmd(const char[] cmd, ConCmd callback, const char[] description = NULL_STRING, int flags = 0, const char[] main = NULL_STRING)
{
	static const char Prefixes[][] = { "ff2_", "ff2", "hale_", "hale", "vsh_", "vsh", "pony_", "pony" };
	
	char mainCommand[32], command[32];
	FormatEx(mainCommand, sizeof(mainCommand), "ff2_%s", main[0] ? main : cmd);
	
	for(int i; i < sizeof(Prefixes); i++)
	{
		FormatEx(command, sizeof(command), "%s%s", Prefixes[i], cmd);
		RegPlayerCmd(mainCommand, command, callback, description, i ? flags|FCVAR_HIDDEN : flags);
	}
}

// SourceMod only checks the exact name a player types, so an override on "ff2_boss" doesn't cover "ff2boss" or a menu.
// With overrides on several names, access to one of those is enough.
bool HasCommandAccess(int client, const char[] main)
{
	ArrayList names;
	if(!client || !CommandNames || !CommandNames.GetValue(main, names))
		return true;
	
	bool locked;
	char command[32];
	int length = names.Length;
	for(int i; i < length; i++)
	{
		names.GetString(i, command, sizeof(command));
		
		int flags;
		if(GetCommandOverride(command, Override_Command, flags))
		{
			if(CheckCommandAccess(client, command, flags, true))
				return true;
			
			locked = true;
		}
	}
	
	// Nothing on the names themselves, but there can be an override on the whole plugin
	return !locked && CheckCommandAccess(client, main, 0);
}

// If admin_overrides.cfg has any of the command's names
bool HasCommandOverride(const char[] main)
{
	ArrayList names;
	if(!CommandNames || !CommandNames.GetValue(main, names))
		return false;
	
	char command[32];
	int flags;
	int length = names.Length;
	for(int i; i < length; i++)
	{
		names.GetString(i, command, sizeof(command));
		if(GetCommandOverride(command, Override_Command, flags))
			return true;
	}
	return false;
}

bool CanUseCommand(int client, const char[] main)
{
	if(HasCommandAccess(client, main))
		return true;
	
	ReplyToCommand(client, "[SM] %t", "No Access");
	return false;
}

SectionType GetSectionType(const char[] buffer)
{
	if(!StrContains(buffer, "sound_") || !StrContains(buffer, "catch_"))
		return Section_Sound;

	if(StrEqual(buffer, "precache"))
		return Section_Precache;

	if(StrEqual(buffer, "mod_download"))
		return Section_Model;

	if(StrEqual(buffer, "mod_precache"))
		return Section_ModCache;

	if(StrEqual(buffer, "mat_download"))
		return Section_Material;

	if(StrEqual(buffer, "download"))
		return Section_Download;

	if(StrEqual(buffer, "creator"))
		return Section_Creator;

	if(!StrContains(buffer, "filenet"))
		return Section_FileNet;

	if(!StrContains(buffer, "map_"))
		return Section_Map;

	if(!StrContains(buffer, "weapon") || !StrContains(buffer, "wearable") || !StrContains(buffer, "tf_") || !StrContains(buffer, "tf2c_") || StrEqual(buffer, "saxxy"))
		return Section_Weapon;

	return Section_Ability;
}

int FindClientOfBossIndex(int boss = 0)
{
	// Players that aren't a boss have -1 as their index
	if(boss < 0)
		return -1;
	
	for(int client = 1; client <= MaxClients; client++)
	{
		if(Client(client).Index == boss)
		{
			if(IsClientInGame(client))
				return client;
			
			Client(client).Index = -1;
			break;
		}
	}
	return -1;
}

bool MultiBosses()
{
	bool found;

	for(int client = 1; client <= MaxClients; client++)
	{
		if(Client(client).IsBoss)
		{
			if(found)
				return true;
			
			found = true;
		}
	}
	
	return false;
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

int TotalPlayersAlive()
{
	int amount;
	for(int i = Cvar[SpecTeam].BoolValue ? TFTeam_Unassigned : TFTeam_Red; i < TFTeam_MAX; i++)
	{
		amount += PlayersAlive[i];
	}
	return amount;
}

stock int TotalPlayersAliveEnemy(int team)
{
	int amount;
	for(int i = Cvar[SpecTeam].BoolValue ? TFTeam_Unassigned : TFTeam_Red; i < TFTeam_MAX; i++)
	{
		if(i != team)
			amount += PlayersAlive[i];
	}
	
	return amount;
}

void ShowGameText(int client, const char[] icon = "leaderboard_streak", int color = 0, const char[] buffer, any ...)
{
	BfWrite bf;
	if(client)
	{
		bf = view_as<BfWrite>(StartMessageOne("HudNotifyCustom", client));
	}
	else
	{
		bf = view_as<BfWrite>(StartMessageAll("HudNotifyCustom"));
	}
	
	if(bf)
	{
		char message[512];
		SetGlobalTransTarget(client);
		VFormat(message, sizeof(message), buffer, 5);
		CRemoveTags(message, sizeof(message));
		
		bf.WriteString(message);
		bf.WriteString(icon);
		bf.WriteByte(color);
		EndMessage();
	}
}

void ApplyAllyHealEvent(int healer, int patient, int amount)
{
	Event event = CreateEvent("player_healed", true);

	event.SetInt("healer", healer);
	event.SetInt("patient", patient);
	event.SetInt("amount", amount);

	event.Fire();
}

void ApplySelfHealEvent(int entindex, int amount)
{
	Event event = CreateEvent("player_healonhit", true);

	event.SetInt("entindex", entindex);
	event.SetInt("amount", amount);

	event.Fire();
}

int DamageGoal(int goal, int current, int last)
{
	if(!goal)
		return 0;
	
	return (current / goal) - (last / goal);
}

void TF2_RefillMaxAmmo(int client)
{
	for(int i; i < 4 /* 7 */; i++)
	{
		int ammo = SDKCall_GetMaxAmmo(client, i);
		if(ammo >= 0)
			SetEntProp(client, Prop_Data, "m_iAmmo", ammo, _, i);
	}
}

bool TF2_GetItem(int client, int &weapon, int &pos)
{
	static int maxWeapons;
	if(!maxWeapons)
		maxWeapons = GetEntPropArraySize(client, Prop_Send, "m_hMyWeapons");
	
	if(pos < 0)
		pos = 0;
	
	while(pos < maxWeapons)
	{
		weapon = GetEntPropEnt(client, Prop_Send, "m_hMyWeapons", pos);
		pos++;
		
		if(weapon != -1)
		{
			if(GetEntProp(weapon, Prop_Send, "m_bDisguiseWeapon"))
				continue;
			
			return true;
		}
	}
	return false;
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

void TF2_RemoveAllItems(int client)
{
	int entity, i;
	while(TF2_GetItem(client, entity, i))
	{
		TF2_RemoveItem(client, entity);
	}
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

bool TF2_IsCritBoosted(int client)
{
	return (TF2_IsPlayerInCondition(client, TFCond_Kritzkrieged) ||
			TF2_IsPlayerInCondition(client, TFCond_HalloweenCritCandy) ||
			TF2_IsPlayerInCondition(client, TFCond_CritCanteen) ||
			TF2_IsPlayerInCondition(client, TFCond_CritOnFirstBlood) ||
			TF2_IsPlayerInCondition(client, TFCond_CritOnWin) ||
			TF2_IsPlayerInCondition(client, TFCond_CritOnFlagCapture) ||
			TF2_IsPlayerInCondition(client, TFCond_CritOnKill) ||
			TF2_IsPlayerInCondition(client, TFCond_CritMmmph) ||
			TF2_IsPlayerInCondition(client, TFCond_CritOnDamage) ||
			TF2_IsPlayerInCondition(client, TFCond_CritRuneTemp));
}

int TF2_GetClassnameSlot(const char[] classname, bool econ = false)
{
	if(StrContains(classname, "tf_weapon_") == -1 && StrContains(classname, "tf2c_weapon_") == -1)
	{
		return -1;
	}
	else if(!StrContains(classname, "tf_weapon_scattergun") ||
	  !StrContains(classname, "tf_weapon_handgun_scout_primary") ||
	  !StrContains(classname, "tf_weapon_soda_popper") ||
	  !StrContains(classname, "tf_weapon_pep_brawler_blaster") ||
	  !StrContains(classname, "tf_weapon_rocketlauncher") ||
	  !StrContains(classname, "tf_weapon_particle_cannon") ||
	  !StrContains(classname, "tf_weapon_flamethrower") ||
	  !StrContains(classname, "tf_weapon_grenadelauncher") ||
	  !StrContains(classname, "tf_weapon_cannon") ||
	  !StrContains(classname, "tf_weapon_minigun") ||
	  !StrContains(classname, "tf_weapon_shotgun_primary") ||
	  !StrContains(classname, "tf_weapon_sentry_revenge") ||
	  !StrContains(classname, "tf_weapon_drg_pomson") ||
	  !StrContains(classname, "tf_weapon_shotgun_building_rescue") ||
	  !StrContains(classname, "tf_weapon_syringegun_medic") ||
	  !StrContains(classname, "tf_weapon_crossbow") ||
	  !StrContains(classname, "tf_weapon_sniperrifle") ||
	  !StrContains(classname, "tf_weapon_compound_bow") ||
	  !StrContains(classname, "tf2c_weapon_nailgun") ||
	  !StrContains(classname, "tf2c_weapon_hunting_revolver") ||
	  !StrContains(classname, "tf2c_weapon_tranq") ||
	  !StrContains(classname, "tf2c_weapon_aagun") ||
	  !StrContains(classname, "tf2c_weapon_cyclops"))
	{
		return TFWeaponSlot_Primary;
	}
	else if(!StrContains(classname, "tf_weapon_pistol") ||
	  !StrContains(classname, "tf_weapon_lunchbox") ||
	  !StrContains(classname, "tf_weapon_jar") ||
	  !StrContains(classname, "tf_weapon_handgun_scout_secondary") ||
	  !StrContains(classname, "tf_weapon_cleaver") ||
	  !StrContains(classname, "tf_weapon_shotgun") ||
	  !StrContains(classname, "tf_weapon_buff_item") ||
	  !StrContains(classname, "tf_weapon_raygun") ||
	  !StrContains(classname, "tf_weapon_flaregun") ||
	  !StrContains(classname, "tf_weapon_rocketpack") ||
	  !StrContains(classname, "tf_weapon_pipebomblauncher") ||
	  !StrContains(classname, "tf_weapon_laser_pointer") ||
	  !StrContains(classname, "tf_weapon_mechanical_arm") ||
	  !StrContains(classname, "tf_weapon_medigun") ||
	  !StrContains(classname, "tf_weapon_smg") ||
	  !StrContains(classname, "tf_weapon_charged_smg") ||
	  !StrContains(classname, "tf2c_weapon_coilgun") ||
	  !StrContains(classname, "tf2c_weapon_doubleshotgun") ||
	  !StrContains(classname, "tf2c_weapon_brick") ||
	  !StrContains(classname, "tf2c_weapon_heallauncher"))
	{
		return TFWeaponSlot_Secondary;
	}
	else if(!StrContains(classname, "tf_weapon_re"))	// Revolver
	{
		return econ ? TFWeaponSlot_Secondary : TFWeaponSlot_Primary;
	}
	else if(!StrContains(classname, "tf_weapon_sa"))	// Sapper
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

bool GetControlPoint()
{
	int entity = MaxClients + 1;
	while((entity = FindEntityByClassname(entity, "team_control_point")) != -1)
	{
		if(GetEntProp(entity, Prop_Data, "m_bLocked"))
			return false;
	}
	return true;
}

void SetControlPoint(bool enable)
{
	if(enable)
	{
		Debug("Unlocked Control Point");
		
		if(SDK_FireEntityOutput())
		{
			int entity = FindEntityByClassname(-1, "tf_logic_arena");
			if(entity != -1)
				FireEntityOutput(entity, "OnCapEnabled", entity);
		}
		
		int entity = MaxClients + 1;
		while((entity = FindEntityByClassname(entity, "team_control_point")) != -1)
		{
			AcceptEntityInput(entity, "ShowModel");
			SetVariantInt(0);
			AcceptEntityInput(entity, "SetLocked");
		}
	}
	else
	{
		Debug("Locked Control Point");
		
		int entity = MaxClients + 1;
		while((entity = FindEntityByClassname(entity, "team_control_point")) != -1)
		{
			AcceptEntityInput(entity, "HideModel");
			SetVariantInt(1);
			AcceptEntityInput(entity, "SetLocked");
		}
	}
}

void SetArenaCapEnableTime(float time)
{
	Debug("Set unlock time to: %f", time);
	
	int entity = FindEntityByClassname(-1, "tf_logic_arena");
	if(entity != -1)
		DispatchKeyValueFloat(entity, "CapEnableDelay", time);
}

int GetRoundStatus()
{
	if(RoundStatus || Enabled)
		return RoundStatus;
	
	if(GameRules_GetProp("m_bInSetup", 1))
		return 0;
	
	return 1;
}

void ScreenShake(const float pos[3], float amplitude, float frequency, float duration, float radius)
{
	int entity = CreateEntityByName("env_shake");
	if(entity != -1)
	{
		DispatchKeyValueFloat(entity, "amplitude", amplitude);
		DispatchKeyValueFloat(entity, "radius", radius);
		DispatchKeyValueFloat(entity, "duration", duration);
		DispatchKeyValueFloat(entity, "frequency", frequency);
		
		DispatchSpawn(entity);
		
		TeleportEntity(entity, pos);
		AcceptEntityInput(entity, "StartShake");
		
		char buffer[64];
		FormatEx(buffer, sizeof(buffer), "OnUser1 !self:Kill::%f:1,0,1", duration + 0.1);
		SetVariantString(buffer);
		AcceptEntityInput(entity, "AddOutput");
		AcceptEntityInput(entity, "FireUser1");
	}
}

void ImportValuesIntoConfigMap(ConfigMap from, ConfigMap to)
{
	StringMapSnapshot snap = from.Snapshot();

	int entries = snap.Length;
	if(entries)
	{
		PackVal val;

		for(int i = 0; i < entries; i++)
		{
			int length = snap.KeyBufferSize(i) + 1;

			char[] key = new char[length];
			snap.GetKey(i, key, length);

			from.GetArray(key, val, sizeof(val));

			if(!val.cfg)
				to.SetArray(key, val, sizeof(val));
		}
	}

	delete snap;
}

void CreateFade(int client, int duration = 2000, int red = 255, int green = 255, int blue = 255, int alpha = 255)
{
	BfWrite bf = UserMessageToBfWrite(StartMessageOne("Fade", client));
	bf.WriteShort(duration);
	bf.WriteShort(0);
	bf.WriteShort(0x0001);
	bf.WriteByte(red);
	bf.WriteByte(green);
	bf.WriteByte(blue);
	bf.WriteByte(alpha);
	EndMessage();
}

float GetDefaultClassSpeed(TFClassType class)
{
	switch(class)
	{
		case TFClass_Scout:
			return 400.0;
		
		case TFClass_Soldier:
			return 240.0;
		
		case TFClass_DemoMan:
			return 280.0;
		
		case TFClass_Heavy:
			return 230.0;
		
		case TFClass_Medic, TFClass_Spy:
			return 320.0;
	}

	return 300.0;
}

void Formula_BasicValue(const char[] var_name, int var_name_len, float &f, any data)
{
	if(CharToLower(var_name[0]) == 'n' || CharToLower(var_name[0]) == 'x')
		f = data;
}

void FPrintToChat(int client, const char[] message, any ...)
{
	CCheckTrie();
	char buffer[MAX_BUFFER_LENGTH], buffer2[MAX_BUFFER_LENGTH];
	SetGlobalTransTarget(client);
	Format(buffer, sizeof(buffer), "\x01%t%s", "Prefix", message);
	VFormat(buffer2, sizeof(buffer2), buffer, 3);
	CReplaceColorCodes(buffer2);
	CSendMessage(client, buffer2);
}

void FPrintToChatEx(int client, int author, const char[] message, any ...)
{
	CCheckTrie();
	char buffer[MAX_BUFFER_LENGTH], buffer2[MAX_BUFFER_LENGTH];
	SetGlobalTransTarget(client);
	Format(buffer, sizeof(buffer), "\x01%t%s", "Prefix", message);
	VFormat(buffer2, sizeof(buffer2), buffer, 4);
	CReplaceColorCodes(buffer2, author);
	CSendMessage(client, buffer2, author);
}

stock void FPrintToChatAll(const char[] message, any ...)
{
	CCheckTrie();
	char buffer[MAX_BUFFER_LENGTH], buffer2[MAX_BUFFER_LENGTH];
	for(int i = 1; i <= MaxClients; i++)
	{
		if(!IsClientInGame(i) || CSkipList[i])
		{
			CSkipList[i] = false;
			continue;
		}
		
		SetGlobalTransTarget(i);
		Format(buffer, sizeof(buffer), "\x01%t%s", "Prefix", message);
		VFormat(buffer2, sizeof(buffer2), buffer, 2);
		CReplaceColorCodes(buffer2);
		CSendMessage(i, buffer2);
	}
}

// Everything after the command as one name, which people type with and without quotes
void GetCmdArgName(char[] buffer, int length)
{
	GetCmdArgString(buffer, length);
	TrimString(buffer);
	StripQuotes(buffer);
}

void FReplyToCommand(int client, const char[] message, any ...)
{
	char buffer[MAX_BUFFER_LENGTH];
	SetGlobalTransTarget(client);
	VFormat(buffer, sizeof(buffer), message, 3);
	if(GetCmdReplySource() == SM_REPLY_TO_CONSOLE)
	{
		CRemoveTags(buffer, sizeof(buffer));
		PrintToConsole(client, "[FF2] %s", buffer);
	}
	else
	{
		FPrintToChat(client, "%s", buffer);
	}
}

void FShowActivity(int client, const char[] message, any ...)
{
	char tag[MAX_BUFFER_LENGTH], buffer[MAX_BUFFER_LENGTH];
	SetGlobalTransTarget(client);
	VFormat(buffer, sizeof(buffer), message, 3);
	Format(tag, sizeof(tag), "%t", "Prefix");
	CShowActivity2(client, tag, "%s", buffer);
}

void PrintSayText2(int client, int author, bool chat = true, const char[] message, const char[] param1 = NULL_STRING, const char[] param2 = NULL_STRING, const char[] param3 = NULL_STRING, const char[] param4 = NULL_STRING)
{
	BfWrite bf = view_as<BfWrite>(StartMessageOne("SayText2", client, USERMSG_RELIABLE|USERMSG_BLOCKHOOKS)); 
	
	bf.WriteByte(author);
	bf.WriteByte(chat);
	
	bf.WriteString(message); 
	
	bf.WriteString(param1); 
	bf.WriteString(param2); 
	bf.WriteString(param3);
	bf.WriteString(param4);
	
	EndMessage();
}

void Debug(const char[] buffer, any ...)
{
	if(Cvar[Debugging].BoolValue)
	{
		char message[192];
		VFormat(message, sizeof(message), buffer, 2);
		CPrintToChatAll("{olive}[FF2 {darkorange}DEBUG{olive}]{default} %s", message);
		PrintToServer("[FF2 DEBUG] %s", message);
	}
}

any Min(any value, any min)
{
	if(value < min)
		return min;
	
	return value;
}

stock any Max(any value, any max)
{
	if(value > max)
		return max;
	
	return value;
}

any Clamp(any value, any min, any max)
{
	if(value > max)
		return max;
	
	if(value < min)
		return min;
	
	return value;
}
