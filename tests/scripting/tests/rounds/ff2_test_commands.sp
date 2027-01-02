/*
	Who can use the commands, and the lists and menus of a player. The boss itself does nothing
*/

#pragma semicolon 1
#pragma newdecls required

public void Steps_ff2_test_commands()
{
	AddStep(Step_Commands);
	AddStep(Step_Override);
	AddStep(Step_BossCommand);
	AddStep(Step_ModifierCommand);
	AddStep(Step_SteamIdCommand);
	AddStep(Step_Listing);
	AddStep(Step_Toggle);
}

// A bot never has admin rights, so any flag on a command keeps it out
static bool Step_Commands()
{
	int client = FindEnemy();
	Check(HasCommandAccess(client, "ff2_boss"), "a command without an override");
	
	AddCommandOverride("ff2_boss", Override_Command, ADMFLAG_GENERIC);
	Check(!HasCommandAccess(client, "ff2_boss"), "a locked command");
	Check(HasCommandAccess(client, "ff2_music"), "another command than the locked one");
	UnsetCommandOverride("ff2_boss", Override_Command);
	
	AddCommandOverride("haleparty", Override_Command, ADMFLAG_GENERIC);
	Check(!HasCommandAccess(client, "ff2_boss"), "a command that is locked under another name");
	
	AddCommandOverride("ff2_boss", Override_Command, 0);
	Check(HasCommandAccess(client, "ff2_boss"), "a command that is open under one of its names");
	UnsetCommandOverride("ff2_boss", Override_Command);
	UnsetCommandOverride("haleparty", Override_Command);
	
	Check(HasCommandAccess(client, "ff2_boss"), "a command after its overrides are gone");
	Check(!HasCommandAccess(client, "ff2_setcharge"), "an admin command without an override");
	return true;
}

// The boss that "ff2_override" chooses, and it is back to nothing after that
static int GetOverride(const char[] name)
{
	ServerCommand("ff2_override %s", name);
	ServerExecute();
	int special = Preference_PickBoss(Boss);
	ServerCommand("ff2_override");
	ServerExecute();
	return special;
}

// Names can be typed with and without quotes
static bool Step_Override()
{
	int tested;
	char name[64], buffer[64];
	ConfigMap cfg;
	for(int i; (cfg = Bosses_GetConfig(i)); i++)
	{
		if(!Bosses_GetBossNameCfg(cfg, name, sizeof(name)) || StrContains(name, "Test ") != 0)
			continue;
		
		tested++;
		CheckInt(GetOverride(name), i, "boss of ff2_override %s", name);
		FormatEx(buffer, sizeof(buffer), "\"%s\"", name);
		CheckInt(GetOverride(buffer), i, "boss of ff2_override %s", buffer);
		FormatEx(buffer, sizeof(buffer), "#%d", i);
		CheckInt(GetOverride(buffer), i, "boss of ff2_override %s", buffer);
		FormatEx(buffer, sizeof(buffer), "\"#%d\"", i);
		CheckInt(GetOverride(buffer), i, "boss of ff2_override %s", buffer);
	}
	
	Check(tested > 5, "only %d bosses to choose by name", tested);
	return true;
}

// "ff2_boss" in the console of a player puts a boss in their list
static void CheckBossCommand(int client, const char[] typed, const char[] filename)
{
	char entry[64];
	Preference_ClearArrays(client);
	FakeClientCommand(client, "ff2_boss %s", typed);
	if(!Preference_GetBoss(client, 0, entry, sizeof(entry)))
		entry[0] = '\0';
	
	CheckString(entry, filename, "boss in the list after ff2_boss %s", typed);
	Preference_ClearArrays(client);
}

static bool Step_BossCommand()
{
	// One boss at a time, because the game kicks a player who sends more than 40 commands in a second
	// (sv_quota_stringcmdspersecond), and the tests run three times as fast as a real game
	static int next, tested;
	int client = FindEnemy();
	char name[64], filename[64], buffer[64];
	ConfigMap cfg = Bosses_GetConfig(next);
	if(!cfg)
	{
		Check(tested > 5, "only %d bosses to put in a list", tested);
		return true;
	}
	
	int special = next++;
	if(!Preference_CanAccessBoss(client, special, PREF_MENU) || !Bosses_GetBossNameCfg(cfg, name, sizeof(name)) || StrContains(name, "Test ") != 0)
		return false;
	
	tested++;
	cfg.Get("filename", filename, sizeof(filename));
	CheckBossCommand(client, name, filename);
	FormatEx(buffer, sizeof(buffer), "\"%s\"", name);
	CheckBossCommand(client, buffer, filename);
	FormatEx(buffer, sizeof(buffer), "#%d", special);
	CheckBossCommand(client, buffer, filename);
	FormatEx(buffer, sizeof(buffer), "\"#%d\"", special);
	CheckBossCommand(client, buffer, filename);
	Wait(0.5);
	return false;
}

// "ff2_modifier" in the console of a player puts a modifier in their list
static void CheckModifierCommand(int client, const char[] typed, const char[] section)
{
	char entry[64];
	Preference_ClearArrays(client);
	FakeClientCommand(client, "ff2_modifier %s", typed);
	if(!Preference_GetDifficulty(client, 0, entry, sizeof(entry)))
		entry[0] = '\0';
	
	CheckString(entry, section, "modifier in the list after ff2_modifier %s", typed);
	Preference_ClearArrays(client);
}

static bool Step_ModifierCommand()
{
	// The names and sections of modifiers.cfg
	int client = FindEnemy();
	Check(Preference_HasDifficulties(), "no modifiers to choose");
	CheckModifierCommand(client, "Intermediate", "1");
	CheckModifierCommand(client, "\"Intermediate\"", "1");
	CheckModifierCommand(client, "Difficult", "2");
	CheckModifierCommand(client, "\"Difficult\"", "2");
	CheckModifierCommand(client, "Lunatic", "3");
	CheckModifierCommand(client, "\"Lunatic\"", "3");
	return true;
}

static void CheckSteamIdCommand(int client, const char[] typed)
{
	char expected[64], output[512];
	FormatEx(expected, sizeof(expected), "%N: ", client);
	ServerCommandEx(output, sizeof(output), "ff2_steamid %s", typed);
	TrimString(output);
	Check(StrContains(output, expected) == 0, "ff2_steamid %s answers \"%s\"", typed, output);
}

static bool Step_SteamIdCommand()
{
	int client = FindEnemy();
	char typed[64];
	FormatEx(typed, sizeof(typed), "%N", client);
	CheckSteamIdCommand(client, typed);
	FormatEx(typed, sizeof(typed), "\"%N\"", client);
	CheckSteamIdCommand(client, typed);
	FormatEx(typed, sizeof(typed), "#%d", GetClientUserId(client));
	CheckSteamIdCommand(client, typed);
	FormatEx(typed, sizeof(typed), "\"#%d\"", GetClientUserId(client));
	CheckSteamIdCommand(client, typed);
	return true;
}

static bool HasEntry(int client, const char[] entry)
{
	char buffer[64];
	for(int i; Preference_GetBoss(client, i, buffer, sizeof(buffer)); i++)
	{
		if(StrEqual(buffer, entry))
			return true;
	}
	return false;
}

// Who gets a whitelist or a blacklist, and how many bosses fit in it
static bool Step_Listing()
{
	int client = FindEnemy();
	
	// Two bosses of one pack
	char first[64], second[64], entry[64];
	int special1 = -1, special2 = -1, charset1, charset2;
	ConfigMap cfg;
	for(int i; special2 == -1 && (cfg = Bosses_GetConfig(i)); i++)
	{
		if(!Preference_CanAccessBoss(client, i, PREF_MENU))
			continue;
		
		if(special1 == -1)
		{
			special1 = i;
			cfg.GetInt("charset", charset1);
			cfg.Get("filename", first, sizeof(first));
		}
		else if(cfg.GetInt("charset", charset2) && charset1 == charset2)
		{
			special2 = i;
			cfg.Get("filename", second, sizeof(second));
		}
	}
	
	Check(special2 != -1, "two bosses to put in a list");
	if(special2 == -1)
		return true;
	
	Preference_ClearArrays(client);
	Check(Preference_HasWhitelisted(client, special1), "a boss without a list");
	
	// The settings a server starts with
	Preference_AddBoss(client, first);
	Check(Preference_HasWhitelisted(client, special1), "a boss in the whitelist");
	Check(!Preference_HasWhitelisted(client, special2), "a boss that isn't in the whitelist");
	Check(Preference_HasWhitelisted(client, special1, false), "a boss that was picked with a whitelist");
	
	// Only a rank keeps the whitelist, and a bot never has one
	Cvar[PrefWhitelistFlags].SetString("o");
	Check(Preference_HasWhitelisted(client, special2), "a whitelist without the flags for it");
	
	Cvar[PrefBlacklistLimits].SetString("1 a:2");
	Check(Preference_HasWhitelisted(client, special1), "a whitelist isn't used as a blacklist");
	
	FormatEx(entry, sizeof(entry), "!%s", first);
	Preference_AddBoss(client, entry);
	Check(HasEntry(client, entry), "the blacklist is saved with a mark");
	Check(HasEntry(client, first), "the whitelist is saved next to it");
	
	FormatEx(entry, sizeof(entry), "!%s", second);
	Preference_AddBoss(client, entry);
	Check(!Preference_HasWhitelisted(client, special1), "a boss in the blacklist");
	Check(Preference_HasWhitelisted(client, special2), "a boss over the limit of the blacklist");
	Check(!Preference_HasWhitelisted(client, special1, false), "a boss in the blacklist isn't picked");
	Check(!Preference_HasWhitelisted(client, special2, false), "a boss over the limit isn't picked");
	
	int flags = GetUserFlagBits(client);
	SetUserFlagBits(client, ADMFLAG_RESERVATION);
	Check(!Preference_HasWhitelisted(client, special2), "a boss within the limit of a flag");
	SetUserFlagBits(client, ADMFLAG_GENERIC);
	Check(Preference_HasWhitelisted(client, special2), "a boss over the limit with another flag");
	SetUserFlagBits(client, flags);
	
	Cvar[PrefBlacklistFlags].SetString("a");
	Check(Preference_HasWhitelisted(client, special1), "a blacklist without the flags for it");
	
	Cvar[PrefWhitelistFlags].SetString("");
	Check(!Preference_HasWhitelisted(client, special2), "the whitelist is back with the access to it");
	
	Cvar[PrefBlacklistFlags].SetString("");
	Cvar[PrefBlacklistLimits].SetString("");
	Preference_ClearArrays(client);
	
	// A blacklist for everyone, as before there were flags
	Cvar[PrefBlacklist].IntValue = 1;
	Preference_ClearArrays(client);
	Preference_AddBoss(client, first);
	Check(!Preference_HasWhitelisted(client, special1), "a boss in the blacklist of everyone");
	Check(Preference_HasWhitelisted(client, special2), "a boss that isn't in the blacklist of everyone");
	Check(HasEntry(client, first), "the blacklist of everyone is saved without a mark");
	
	Check(!Preference_HasWhitelisted(client, special1, false), "a boss in the blacklist of everyone isn't picked");
	
	Cvar[PrefBlacklist].IntValue = -1;
	Preference_ClearArrays(client);
	
	Check(!Preference_GetBossListing(MaxClients), "the list of a player who isn't there");
	return true;
}

static int GetPagination(int client, int items, int length)
{
	char buffer[64];
	for(int i; i < length; i++)
	{
		buffer[i] = 'a';
	}
	
	Menu menu = new Menu(PagesH);
	menu.SetTitle("A title of a menu with a second line, such as the one with the address of the project\n ");
	for(int i; i < items; i++)
	{
		menu.AddItem("", buffer);
	}
	
	menu.ExitButton = true;
	Menu_FitPages(client, menu);
	
	Check(menu.ExitButton, "the Exit button of a menu");
	int pagination = menu.Pagination;
	delete menu;
	return pagination;
}

static int PagesH(Menu menu, MenuAction action, int client, int choice)
{
	return 0;
}

static bool Step_Toggle()
{
	int client = FindEnemy();
	
	char entry[8];
	FormatEx(entry, sizeof(entry), "#%d", Charset);
	Preference_ClearArrays(client);
	Check(!Preference_DisabledBoss(client, Charset), "a player who can be a boss");
	Preference_AddBoss(client, entry);
	Check(Preference_DisabledBoss(client, Charset), "a player who opted out");
	Check(Preference_IsToggledOff(client), "the item of a player who opted out");
	
	FormatEx(entry, sizeof(entry), "#%d", Charset + 1);
	Preference_ClearArrays(client);
	Preference_AddBoss(client, entry);
	Check(!Preference_IsToggledOff(client), "the item of a player who opted out of another pack");
	Check(!Preference_DisabledBoss(client, Charset), "a player who opted out of another pack");
	
	FormatEx(entry, sizeof(entry), "#%d", Charset);
	Preference_AddBoss(client, entry);
	
	Cvar[PrefToggleFlags].SetString("a");
	Check(!Preference_CanToggle(client), "the toggle without the flags for it");
	Check(!Preference_DisabledBoss(client, Charset), "an opt-out without the flags for it");
	
	AddCommandOverride("ff2toggle", Override_Command, 0);
	Check(Preference_CanToggle(client), "an override goes before the flags");
	UnsetCommandOverride("ff2toggle", Override_Command);
	Cvar[PrefToggleFlags].SetString("");
	
	// Servers that locked the menu that had the toggle in it
	AddCommandOverride("ff2_boss", Override_Command, ADMFLAG_GENERIC);
	Check(!Preference_CanToggle(client), "the toggle with a locked boss menu");
	Check(Preference_DisabledBoss(client, Charset), "an opt-out with a locked boss menu");
	UnsetCommandOverride("ff2_boss", Override_Command);
	
	// Another list has the same opt-out
	Cvar[PrefWhitelistFlags].SetString("o");
	Cvar[PrefBlacklistLimits].SetString("1");
	Preference_HasWhitelisted(client, 0);
	Check(Preference_DisabledBoss(client, Charset), "an opt-out after changing to a blacklist");
	Cvar[PrefWhitelistFlags].SetString("");
	Cvar[PrefBlacklistLimits].SetString("");
	
	// The game cuts a menu off after 511 bytes
	Check(GetPagination(client, 7, 30) == 7, "a menu with 7 items");
	Check(GetPagination(client, 8, 30) == MENU_NO_PAGINATION, "a menu with 8 items that fit on one page");
	Check(GetPagination(client, 8, 55) == 6, "a menu with 8 items that don't fit on one page");
	Check(GetPagination(client, 10, 30) == 7, "a menu with 10 items");
	
	Preference_ClearArrays(client);
	return true;
}
