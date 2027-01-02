/*
	What a difficulty takes away from a boss: "nomana", "nomenu" and "nopassive"
*/

#pragma semicolon 1
#pragma newdecls required

#define FIRST_MANA	5	// Of "special_menu_manager"
#define SECOND_MANA	6	// Of "special_spell_menu"

static int UsesBefore;
static float FirstBefore;
static float SecondBefore;

public void Steps_ff2_test_modifier()
{
	AddStep(Step_ModifierBefore);
	AddStep(Step_ModifierGains);
	AddStep(Step_ModifierInsane);
	AddStep(Step_ModifierNoMana);
	AddStep(Step_ModifierNoPassive);
	AddStep(Step_ModifierNoMenu);
}

// Gives the boss this part of a difficulty, as FF2 does when the round starts
static void Modify(const char[] name, ConfigMap cfg)
{
	char buffer[64], file[64];
	FormatEx(file, sizeof(file), "%s.smx", name);
	
	bool found;
	Handle iterator = GetPluginIterator();
	while(!found && MorePlugins(iterator))
	{
		Handle plugin = ReadPlugin(iterator);
		GetPluginFilename(plugin, buffer, sizeof(buffer));
		if(StrContains(buffer, file) == -1)
			continue;
		
		Function func = GetFunctionByName(plugin, "FF2R_OnBossModifier");
		if(func == INVALID_FUNCTION)
			break;
		
		found = true;
		Call_StartFunction(plugin, func);
		Call_PushCell(Boss);
		Call_PushCell(cfg);
		Call_Finish();
	}
	delete iterator;
	Check(found, "%s takes difficulties", name);
}

static void ModifyOne(const char[] name, const char[] key)
{
	ConfigMap cfg = view_as<ConfigMap>(new StringMap());
	cfg.Set(key, "1");
	Modify(name, cfg);
	DeleteCfg(cfg);
}

static bool Step_ModifierBefore()
{
	FirstBefore = Client(Boss).GetCharge(FIRST_MANA);
	SecondBefore = Client(Boss).GetCharge(SECOND_MANA);
	UsesBefore = Uses("special_test_interval");
	Wait(1.0);
	return true;
}

static bool Step_ModifierGains()
{
	Check(Client(Boss).GetCharge(FIRST_MANA) > FirstBefore + 10.0, "special_menu_manager gives mana without a difficulty");
	Check(Client(Boss).GetCharge(SECOND_MANA) > SecondBefore + 10.0, "special_spell_menu gives mana without a difficulty");
	Check(Uses("special_test_interval") > UsesBefore + 1, "special_interval works without a difficulty");
	return true;
}

// The hardest difficulty that comes with FF2 says "No RAGE or mana on user"
static bool Step_ModifierInsane()
{
	ConfigMap cfg = new ConfigMap("data/freak_fortress_2/modifiers.cfg");
	ConfigMap first = cfg.GetSection("4.ff2r_menu_abilities");
	ConfigMap second = cfg.GetSection("4.ff2r_spellmenu_abilities");
	Check(first && second, "\"Insane\" has the spell menus");
	if(first && second)
	{
		Modify("ff2r_menu_abilities", first);
		Modify("ff2r_spellmenu_abilities", second);
	}
	DeleteCfg(cfg);
	
	Hurt(FindEnemy(), Boss, 10.0);
	Wait(1.0);
	return true;
}

static bool Step_ModifierNoMana()
{
	CheckFloat(Client(Boss).GetCharge(FIRST_MANA), 0.0, "mana of special_menu_manager on Insane");
	CheckFloat(Client(Boss).GetCharge(SECOND_MANA), 0.0, "mana of special_spell_menu on Insane");
	
	ModifyOne("ff2r_trigger_abilities", "nopassive");
	ModifyOne("ff2r_spellmenu_abilities", "nopassive");
	UsesBefore = Uses("special_test_interval");
	Wait(1.0);
	return true;
}

static bool Step_ModifierNoPassive()
{
	CheckInt(Uses("special_test_interval") - UsesBefore, 0, "uses of special_interval with \"nopassive\"");
	Check(!Client(Boss).Cfg.GetSection("rage_ability_management"), "rage_ability_management stays with \"nopassive\"");
	Check(Client(Boss).Cfg.GetSection("special_spell_menu") != null, "special_spell_menu is gone with \"nopassive\"");
	
	ModifyOne("ff2r_menu_abilities", "nomenu");
	ModifyOne("ff2r_spellmenu_abilities", "nomenu");
	Wait(0.5);
	return true;
}

static bool Step_ModifierNoMenu()
{
	Check(!Client(Boss).Cfg.GetSection("special_menu_manager"), "special_menu_manager stays with \"nomenu\"");
	Check(!Client(Boss).Cfg.GetSection("special_spell_menu"), "special_spell_menu stays with \"nomenu\"");
	return true;
}
