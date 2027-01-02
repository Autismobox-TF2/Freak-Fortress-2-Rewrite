/*
	A menu of spells, based on "special_menu_manager" of ff2r_menu_abilities. That one is enough for a boss
	that doesn't use "jarate", "hud", "button", "mode", "hidden", "full" or "onhit".
	
	"special_spell_menu"	// Gives a spell menu with multiple types of mana
	{
		"slot"		"0"			// Ability slot to count for refresh rage flag
		"tickrate"	"0.1"		// Menu tick rate
		"weapon"	"-1"		// Weapon slot (0-9) or weapon index (10+)
		"limit"		"-1"		// Max amount of spells to choose from at once
		"refresh"	"0"	// When to refresh spell list if limit is enabled
		// 1: On Kill
		// 2: On Spell Cast
		// 4: On Rage (Uses "slot")
		"jarate"	"0.0"		// Time without spells after getting hit by Jarate
		"hud"		"false"		// If to show mana and spells as text instead of a menu. Spells need a "button"
		"x"			"-1.0"		// Horizontal position of the text (-1.0=Center)
		"y"			"0.72"		// Vertical position of the text
		"color"		"255 ; 255 ; 255"	// Red ; Green ; Blue of the text
		
		"manas"	// Types of mana
		{
			"0"	// Ability slot, e.g. 0 syncs with the RAGE meter. Don't use slots 1, 2, 3 or you're going to have a bad time.
			{
				"name"		"MP"	// Name. Can use "name_en", etc. Uses the section name if left blank
				"start"		"0.0"	// Starting amount
				"maximum"	"100.0"	// Maximum amount
				
				"display"	"0.0"	// Starting display amount. Uses "start" if left blank
				"rolling"	"0.0"	// Rolling animation speed. Doesn't work with "hud"
				"hidden"	"false"	// If to show it as charges next to its spells instead of on its own
				"mode"		"-1"	// Mode to show and gain this mana in (-1=Always). See "rage_menu_mode"
				
				"ontick"		"0.0"	// Gain every menu tick
				"onkill"		"0.0"	// Gain on a kill
				"ondeath"		"0.0"	// Gain when any player dies
				"onallydeath"	"0.0"	// Gain when a teammate dies
				"onbossdeath"	"0.0"	// Gain when a boss dies
				"onhurt"		"0.0"	// Gain for every point of damage taken
				"ondamage"		"0.0"	// Gain for every point of damage dealt
				"onhit"			"0.0"	// Gain per hit
				"onairblast"	"0.0"	// Gain when airblasted
				
				"full"			""		// Slot to activate the first time it's full
			}
		}
		
		"spells"	// Spells in the menu
		{
			"0"	// Sorted in number and ABC order
			{
				"name"		"RAGE"	// Name. Can use "name_en", etc. Uses the section name if left blank
				"delay"		"10.0"	// Initial cooldown
				"cooldown"	"30.0"	// Cooldown on use
				"global cooldown"	"30.0"	// Like 'cooldown', but applies to all spells
				"low"		"8"		// Lowest slot to activate. Uses "high" if left blank
				"high"		"8"		// Highest slot to activate. Uses "low" if left blank
				"flags"		"1"		// Casting flags
				// 1: Magic (Sapper effect prevents casting)
				// 2: Mind (Stun effects DOESN'T prevent casting)
				// 4: Summon (Requires a dead summonable player to cast)
				// 8: Partner (Requires a teammate boss alive to cast)
				// 16: Last Life (Requires a single life left to cast)
				// 32: Grounded (Requires being on the ground to cast)
				// 64: Priority (Will always appear when "limit" is on)
				
				"button"	""		// Button to cast it (attack, jump, duck, alt-fire, reload, special, medic)
				"mode"		"-1"	// Mode to show this spell in (-1=Always). See "rage_menu_mode". Can be a list, such as "1 ; 2"
				
				"cost"	// Contains two different methods
				{
					"0"		"100.0"	// Cost of Mana 0
					
					"0"
					{
						"cost"		"100.0"	// Cost of Mana 0
						"consume"	"1"		// Consumes mana cost
					}
				}
			}
		}
		
		"plugin_name"	"ff2r_spellmenu_abilities"
	}
	
	"rage_menu_mode"	// Changes the spells in the menu. Bosses start in mode 0
	{
		"slot"		"0"			// Ability slot
		"mode"		"-1"		// Mode to switch to (-1=The next one)
		"modes"		"2"			// Amount of modes to cycle through
		"low"		"8"			// Slot to activate in mode 0. Mode 1 uses the slot after it, and so on. None if left blank
		
		"plugin_name"	"ff2r_spellmenu_abilities"
	}
	
	"rage_mana"	// Changes the boss's mana
	{
		"slot"		"0"			// Ability slot
		"mana"		"0"			// Mana number from "manas"
		"multiply"	"1.0"		// Mana multiplier. "0.0 ; 2.0" picks a random number in that range
		"add"		"0.0"		// Mana to add after multiplying. Below 0 removes mana. Can be a range too
		
		"plugin_name"	"ff2r_spellmenu_abilities"
	}
	
	"ff2r_spellmenu_abilities"	// In data/freak_fortress_2/modifiers.cfg
	{
		"manarate"	"1.0"
		"nomana"	"0"
		"nomenu"	"0"
	}

	"rage_ability_management"	// Gives a list of spells that cost rage and activate slots
	{
		"slot"		"0"			// Ability slot, if 0, will override "ragemode" and "ragemin" values
		"altfire"	"false"		// Can use alt-fire to activate/cycle abilities
		"reload"	"true"		// Can use reload to activate/cycle abilities
		"special"	"true"		// Can use special attack to activate/cycle abilities
		"cycler"	"false"		// Force to use a cycler regardless of other factors
		
		"spells"	// Spells to choose from
		{
			"0"	// Sorted in number and ABC order
			{
				"name"		"RAGE"				// Name. Can use "name_en", etc. Uses the section name if left blank
				"desc"		"Use your magic"	// Description. Can use "desc_en", etc.
				"delay"		"10.0"				// Initial cooldown
				"cooldown"	"30.0"				// Cooldown on use
				"cost"		"100.0"				// RAGE cost to use
				"consume"	"true"				// Consumes RAGE on use
				"flags"		"3"			// Casting flags
				// 1: Magic (Sapper effect prevents casting)
				// 2: Mind (Stun effects DOESN'T prevent casting)
				// 4: Summon (Requires a dead summonable player to cast)
				// 8: Partner (Requires a teammate boss alive to cast)
				// 16: Last Life (Requires a single life left to cast)
				// 32: Grounded (Requires being on the ground to cast)
				
				"cast_low"	"8"	// Lowest slot to activate on cast. Uses "cast_high" if left blank
				"cast_high"	"8"	// Highest slot to activate on cast. Uses "cast_low" if left blank
				
				"nocast_low"	"9"	// Lowest slot to activate when unable to cast. Uses "nocast_high" if left blank
				"nocast_high"	"9"	// Highest slot to activate when unable to cast. Uses "nocast_low" if left blank
			}
		}
		
		"plugin_name"	"ff2r_spellmenu_abilities"
	}
*/

#include <sourcemod>
#include <sdktools>
#include <sdkhooks>
#include <adt_trie_sort>
#include <cfgmap>
#undef REQUIRE_EXTENSIONS
#undef REQUIRE_PLUGIN
#include <ff2r>

#pragma semicolon 1
#pragma newdecls required

#define PLUGIN_VERSION	"Custom"

#define ABILITY_NAME	"special_spell_menu"

#define MAXTF2PLAYERS	MAXPLAYERS+1
#define FAR_FUTURE		100000000.0


#define MAG_MAGIC		0x0001	// Can be blocked by sapper effect
#define MAG_MIND		0x0002	// Can't be blocked by stun effects
#define MAG_SUMMON		0x0004	// Require dead players to use
#define MAG_PARTNER		0x0008	// Require an teammate to use
#define MAG_LASTLIFE	0x0010	// Require having no extra lives left
#define MAG_GROUND		0x0020	// Require being on the ground
#define MAG_PRIORITY	0x0040	// Priority in spell swap

#define RAN_ONKILL		0x0001	// Refresh on kill
#define RAN_ONUSE		0x0002	// Refresh on usage
#define RAN_ONRAGE		0x0004	// Refresh on rage

bool Enabled;
bool DiedAsMinion[MAXTF2PLAYERS];	// FF2R forgets that a player is a minion before OnPlayerDeath
Handle SDKGetMaxHealth;
Handle MenuTimer[MAXTF2PLAYERS];
bool ViewingMenu[MAXTF2PLAYERS];
int ViewingPage[MAXTF2PLAYERS];
bool SetupMode[MAXTF2PLAYERS];
int PlayersAlive[4];
int SpellMode[MAXTF2PLAYERS];
int ButtonsHeld[MAXTF2PLAYERS];
float HudAt[MAXTF2PLAYERS];
Handle HudSync;

#include "freak_fortress_2/boss_config.sp"
#include "freak_fortress_2/slots.sp"
#include "freak_fortress_2/formula_parser.sp"
#include "freak_fortress_2/subplugin.sp"
#include "freak_fortress_2/tf2tools.sp"

#include "freak_fortress_2/abilities/ability_list.sp"

public Plugin myinfo =
{
	name		=	"Freak Fortress 2: Overtime - Spell Menu Abilities",
	author		=	"Batfoxkid, Autismobox",
	description	=	"A menu of spells with buttons, modes and text on screen",
	version		=	PLUGIN_VERSION,
	url		=	"https://github.com/Autismobox-TF2/Freak-Fortress-2-Overtime"
}

public void OnPluginStart()
{
	LoadTranslations("ff2_rewrite.phrases");
	LoadTranslations("core.phrases");
	if(!TranslationPhraseExists("Ability Delay"))
		SetFailState("Translation file \"ff2_rewrite.phrases\" is outdated");
	
	GameData gamedata = new GameData("sdkhooks.games");
	
	StartPrepSDKCall(SDKCall_Player);
	PrepSDKCall_SetFromConf(gamedata, SDKConf_Virtual, "GetMaxHealth");
	PrepSDKCall_SetReturnInfo(SDKType_PlainOldData, SDKPass_ByValue);
	SDKGetMaxHealth = EndPrepSDKCall();
	if(!SDKGetMaxHealth)
		LogError("[Gamedata] Could not find GetMaxHealth");
	
	delete gamedata;
	
	HookEvent("player_death", OnPlayerKilled, EventHookMode_Pre);
	HookEvent("player_death", OnPlayerDeath, EventHookMode_Post);
	HookEvent("player_hurt", OnPlayerHurt, EventHookMode_Post);
	HookEvent("object_deflected", OnObjectDeflected, EventHookMode_Post);
	
	AddCommandListener(OnVoiceMenu, "voicemenu");
	HudSync = CreateHudSynchronizer();
	AbilityList_PluginStart();
	
	Subplugin_PluginStart();
	TF2Tools_PluginStart();
}

void FF2R_PluginLoaded()
{
	Subplugin_CreateBosses();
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

public void FF2R_OnBossCreated(int client, BossData boss, bool setup)
{
	AbilityList_BossCreated(client, boss, setup);
	
	if((!setup || FF2R_GetGamemodeType() != 2) && !MenuTimer[client])
	{
		AbilityData ability = boss.GetAbility(ABILITY_NAME);
		if(ability.IsMyPlugin())
		{
			float tickrate = ability.GetFloat("tickrate");
			if(tickrate < 0.0)
				tickrate = 0.0;
			
			if(MenuTimer[client])
				KillTimer(MenuTimer[client]);
			
			bool wasInSetup = SetupMode[client];
			
			MenuTimer[client] = CreateTimer(tickrate, Timer_MenuTick, client, TIMER_REPEAT);
			SetupMode[client] = setup;
			SpellMode[client] = 0;
			HudAt[client] = 0.0;
			Enabled = true;
			
			if(!SetupMode[client])
			{
				int players;
				for(int i; i < 4; i++)
				{
					players += PlayersAlive[i];
				}
				
				char buffer[16];
				ConfigData manas = ability.GetSection("manas");
				if(manas)
				{
					StringMapSnapshot snap = manas.Snapshot();
					
					int entries = snap.Length;
					for(int i; i < entries; i++)
					{
						int length = snap.KeyBufferSize(i)+1;
						char[] key = new char[length];
						snap.GetKey(i, key, length);
						
						ConfigData mana = manas.GetSection(key);
						if(mana)
						{
							float start = SetFloatFromFormula(mana, "start", players);
							SetBossCharge(boss, key, start);
							
							FloatToString(start, buffer, sizeof(buffer));
							SetFloatFromFormula(mana, "display", players, buffer);
							SetFloatFromFormula(mana, "rolling", players);
							SetFloatFromFormula(mana, "maximum", players);
							SetFloatFromFormula(mana, "ontick", players);
							SetFloatFromFormula(mana, "onkill", players);
							SetFloatFromFormula(mana, "ondeath", players);
							SetFloatFromFormula(mana, "onallydeath", players);
							SetFloatFromFormula(mana, "onbossdeath", players);
							SetFloatFromFormula(mana, "onhurt", players);
							SetFloatFromFormula(mana, "ondamage", players);
							SetFloatFromFormula(mana, "onhit", players);
							SetFloatFromFormula(mana, "onairblast", players);
						}
					}
					
					delete snap;
				}
				
				ConfigData cfg = ability.GetSection("spells");
				if(cfg)
				{
					float gameTime = GetGameTime();
					StringMapSnapshot snap = cfg.Snapshot();
					
					int entries = snap.Length;
					for(int i; i < entries; i++)
					{
						int length = snap.KeyBufferSize(i)+1;
						char[] key = new char[length];
						snap.GetKey(i, key, length);
						
						ConfigData spell = cfg.GetSection(key);
						if(spell)
						{
							SetFloatFromFormula(spell, "cooldown", players);
							
							float delay = SetFloatFromFormula(spell, "delay", players);
							if(delay > 0.0)
								spell.SetFloat("delayfor", delay + gameTime);
							
							if(manas)
							{
								ConfigData cost = spell.GetSection("cost");
								if(cost)
								{
									SortedSnapshot snap2 = CreateSortedSnapshot(cost);
									
									int entries2 = snap2.Length;
									for(int a; a < entries2; a++)
									{
										length = snap2.KeyBufferSize(a)+1;
										char[] key2 = new char[length];
										snap2.GetKey(a, key2, length);
										
										ConfigData mana = cost.GetSection(key2);
										if(mana)
										{
											SetFloatFromFormula(mana, "cost", players);
										}
										else
										{
											SetFloatFromFormula(cost, key2, players);
										}
									}
									
									delete snap2;
								}
							}
						}
					}
					
					delete snap;
				}
			}
			
			if(!wasInSetup && ability.GetInt("limit") > 0)
				RefreshSpells(client, boss, ability);
		}
	}
}

float SetFloatFromFormula(ConfigData cfg, const char[] key, int players, const char[] defaul = NULL_STRING)
{
	static char buffer[1024];
	cfg.GetString(key, buffer, sizeof(buffer), defaul);
	float value = ParseExpr(buffer, Formula_BasicValue, float(players));
	cfg.SetFloat(key, value);
	return value;
}

public void FF2R_OnBossRemoved(int client)
{
	AbilityList_BossRemoved(client);
	
	if(MenuTimer[client])
	{
		KillTimer(MenuTimer[client]);
		MenuTimer[client] = null;
	}
	
	if(ViewingMenu[client])
		CancelClientMenu(client, false);
	
	SetupMode[client] = false;
	ViewingPage[client] = 0;
	
	for(int i = 1; i <= MaxClients; i++)
	{
		if(MenuTimer[i])
			return;
	}
	
	Enabled = false;
}

public void FF2R_OnAbility(int client, const char[] ability, AbilityData cfg)
{
	if(!StrContains(ability, "rage_ability_management", false))
	{
		AbilityList_Rage(client, cfg);
		return;
	}
	
	if(!StrContains(ability, "rage_menu_mode", false))
	{
		Rage_MenuMode(client, cfg);
		return;
	}
	
	if(!StrContains(ability, "rage_mana", false))
	{
		Rage_Mana(client, cfg);
		return;
	}
	
	if(cfg.GetInt("refresh") & RAN_ONRAGE)
		RefreshSpells(client, FF2R_GetBossData(client), cfg);
}

public void FF2R_OnAliveChanged(const int alive[4], const int total[4])
{
	AbilityList_AliveChanged(alive);
	
	for(int i; i < 4; i++)
	{
		PlayersAlive[i] = alive[i];
	}
}

public void FF2R_OnBossModifier(int client, ConfigData cfg)
{
	BossData boss = FF2R_GetBossData(client);
	
	AbilityList_BossModifier(boss, cfg);
	
	if(cfg.GetBool("nomenu"))
	{
		AbilityData ability = boss.GetAbility(ABILITY_NAME);
		if(ability.IsMyPlugin())
			boss.Remove(ABILITY_NAME);
	}
	else
	{
		float multi = cfg.GetBool("nomana") ? 0.0 : cfg.GetFloat("manarate", -1.0);
		if(multi >= 0.0 && multi != 1.0)
		{
			AbilityData ability = boss.GetAbility(ABILITY_NAME);
			if(ability.IsMyPlugin())
			{
				ConfigData manas = ability.GetSection("manas");
				if(manas)
				{
					StringMapSnapshot snap = manas.Snapshot();
					
					int entries = snap.Length;
					for(int i; i < entries; i++)
					{
						int length = snap.KeyBufferSize(i)+1;
						char[] key = new char[length];
						snap.GetKey(i, key, length);
						
						ConfigData mana = manas.GetSection(key);
						if(mana)
						{
							SetBossCharge(boss, key, GetBossCharge(boss, key) * multi);
							
							mana.SetFloat("ontick", mana.GetFloat("ontick") * multi);
							mana.SetFloat("onkill", mana.GetFloat("onkill") * multi);
							mana.SetFloat("ondeath", mana.GetFloat("ondeath") * multi);
							mana.SetFloat("onallydeath", mana.GetFloat("onallydeath") * multi);
							mana.SetFloat("onbossdeath", mana.GetFloat("onbossdeath") * multi);
							mana.SetFloat("onhurt", mana.GetFloat("onhurt") * multi);
							mana.SetFloat("ondamage", mana.GetFloat("ondamage") * multi);
							mana.SetFloat("onhit", mana.GetFloat("onhit") * multi);
							mana.SetFloat("onairblast", mana.GetFloat("onairblast") * multi);
						}
					}
					
					delete snap;
				}
			}
		}
	}
}

Action Timer_MenuTick(Handle timer, int client)
{
	if(IsClientInGame(client) && ShowMenuAll(client, !SetupMode[client]))
	{
		if(!SetupMode[client] && IsFakeClient(client) && GetURandomFloat() < 0.1)
			CastRandomSpell(client);
		
		return Plugin_Continue;
	}
	
	// This only happens if someone is being silly
	MenuTimer[client] = null;
	return Plugin_Stop;
}

public bool ShowMenuAll(int client, bool ticked)
{
	BossData boss = FF2R_GetBossData(client);
	if(boss)
	{
		AbilityData ability = boss.GetAbility(ABILITY_NAME);
		if(ability)
		{
			bool enabled = CanUseMenu(client, ability);
			
			if(ability.GetBool("hud", false))
			{
				if(enabled && ticked)
					TickManas(client, boss, ability);
				
				ShowHud(client, boss, ability, enabled);
				if(enabled && ticked)
					CheckFull(client, boss, ability);
				
				return true;
			}
			
			bool filled;
			if(enabled && (ViewingMenu[client] || GetClientMenu(client) == MenuSource_None))
			{
				ShowMenu(client, client, boss, ability, enabled, ticked);
				filled = ticked;
			}
			
			int team1 = GetClientTeam(client);
			for(int i = 1; i <= MaxClients; i++)
			{
				if(client != i && IsClientInGame(i) && IsClientObserver(i) && GetEntPropEnt(i, Prop_Send, "m_hObserverTarget") == client && (ViewingMenu[i] || (enabled && GetClientMenu(i) == MenuSource_None)))
				{
					int team2 = GetClientTeam(i);
					if(team2 == TFTeam_Spectator || team1 == team2)
						ShowMenu(i, client, boss, ability, enabled, false);
				}
			}
			
			// Last, because what a full mana sets off can draw the menu again
			if(filled)
				CheckFull(client, boss, ability);
			
			return true;
		}
	}
	
	return false;
}

public void ShowMenu(int target, int client, BossData boss, AbilityData ability, bool alive, bool ticked)
{
	int lang = GetClientLanguage(target);
	
	static char buffer1[256];
	if(!GetBossNameCfg(boss, buffer1, sizeof(buffer1), lang))
		GetClientName(client, buffer1, sizeof(buffer1));
	
	Format(buffer1, sizeof(buffer1), "%s\n%T\n", buffer1, "Boss HP", target, alive ? GetClientHealth(client) : 0, GetClientMaxHealth(client));
	
	int var1 = boss.GetInt("lives", 1);
	if(var1 > 1)
	{
		int lives = alive ? boss.GetInt("livesleft", 1) : 0;
		Format(buffer1, sizeof(buffer1), "%s%T\n", buffer1, "Boss Lives", target, lives, var1);
	}
	
	static char buffer2[64];
	ConfigData manas = ability.GetSection("manas");
	if(manas)
	{
		SortedSnapshot snap = CreateSortedSnapshot(manas);
		
		var1 = snap.Length;
		for(int i; i < var1; i++)
		{
			int length = snap.KeyBufferSize(i)+1;
			char[] key = new char[length];
			snap.GetKey(i, key, length);
			
			ConfigData mana = manas.GetSection(key);
			if(mana && InMode(client, mana))
			{
				float maximum = mana.GetFloat("maximum");
				float amount;
				if(alive && ticked)
				{
					amount = mana.GetFloat("ontick");
					if(amount)
					{
						amount += GetBossCharge(boss, key);
						if(amount < 0.0)
						{
							amount = 0.0;
						}
						else if(maximum > 0.0 && amount > maximum)
						{
							amount = maximum;
						}
						SetBossCharge(boss, key, amount);
					}
					else
					{
						amount = GetBossCharge(boss, key);
					}
					
					float rolling = mana.GetFloat("rolling");
					if(rolling > 0.0)
					{
						float current = mana.GetFloat("display");
						if(current > amount)
						{
							current -= rolling;
							if(current < amount)
								current = amount;
							
							mana.SetFloat("display", current);
							amount = current;
						}
						else if(current < amount)
						{
							current += rolling;
							if(current > amount)
								current = amount;
							
							mana.SetFloat("display", current);
							amount = current;
						}
					}
					else
					{
						mana.SetFloat("display", amount);
					}
				}
				else
				{
					amount = mana.GetFloat("display");
				}
				
				if(mana.GetBool("hidden", false))
					continue;
				
				if(!GetBossNameCfg(mana, buffer2, sizeof(buffer2), lang))
					strcopy(buffer2, sizeof(buffer2), key);
				
				if(maximum > 0.0)
				{
					Format(buffer1, sizeof(buffer1), "%s%d / %d %s\n", buffer1, RoundToFloor(amount), RoundToFloor(maximum), buffer2);
				}
				else
				{
					Format(buffer1, sizeof(buffer1), "%s%d %s\n", buffer1, RoundToFloor(amount), buffer2);
				}
			}
		}
		
		delete snap;
	}
	
	Menu menu = new Menu(client == target ? ShowMenuH : SpecMenuH);
	menu.SetTitle(buffer1);
	
	bool limited;
	var1 = 0;
	
	float tickrate = ability.GetFloat("tickrate");
	
	ConfigData cfg = ability.GetSection("spells");
	if(cfg)
	{
		SortedSnapshot snap = CreateSortedSnapshot(cfg);
		
		limited = view_as<bool>(ability.GetInt("limit"));
		
		int team1 = GetClientTeam(client);
		int summonable, allies;
		for(int i = 1; i <= MaxClients; i++)
		{
			if(i != client && IsClientInGame(i))
			{
				int team2 = GetClientTeam(i);

				if(FF2R_GetBossData(i))
				{
					if(IsPlayerAlive(i) && team1 == team2)
						allies++;
				}
				else if(team1 == team2 || team2 > TFTeam_Spectator)
				{
					if(team1 == team2 || !IsPlayerAlive(i))
						summonable++;
				}
			}
		}
		
		float gameTime = GetGameTime();
		
		int entries = snap.Length;
		for(int i; i < entries; i++)
		{
			int length = snap.KeyBufferSize(i)+1;
			char[] key = new char[length];
			snap.GetKey(i, key, length);
			
			ConfigData spell = cfg.GetSection(key);
			if(spell)
			{
				if(!InMode(client, spell))
					continue;
				
				if(spell.GetInt("disabled"))
				{
					if(!limited)
					{
						menu.AddItem(NULL_STRING, NULL_STRING, ITEMDRAW_DISABLED|ITEMDRAW_NOTEXT);
						var1++;
					}
					continue;
				}
				
				var1++;
				if(!GetBossNameCfg(spell, buffer1, sizeof(buffer1), lang))
					strcopy(buffer1, sizeof(buffer1), key);
				
				bool blocked = !alive;
				if(!blocked)
				{
					if(manas)
					{
						ConfigData cost = spell.GetSection("cost");
						if(cost)
						{
							SortedSnapshot snap2 = CreateSortedSnapshot(cost);
							
							int entries2 = snap2.Length;
							for(int a; a < entries2; a++)
							{
								length = snap2.KeyBufferSize(a)+1;
								char[] key2 = new char[length];
								snap2.GetKey(a, key2, length);
								
								float amount;
								ConfigData mana = cost.GetSection(key2);
								if(mana)
								{
									amount = mana.GetFloat("cost");
								}
								else
								{
									amount = cost.GetFloat(key2);
								}
								
								if(amount >= 0.0)
								{
									mana = manas.GetSection(key2);
									if(mana)
									{
										if(!GetBossNameCfg(mana, buffer2, sizeof(buffer2), lang))
											strcopy(buffer2, sizeof(buffer2), key2);
										
										if(mana.GetFloat("display") < amount || GetBossCharge(boss, key2) < amount)
											blocked = true;
									}
									else
									{
										strcopy(buffer2, sizeof(buffer2), key2);
									}
									
									Format(buffer1, sizeof(buffer1), "%s (%d %s)", buffer1, RoundToCeil(amount), buffer2);
								}
							}
							
							delete snap2;
						}
					}
				}
				
				if(SetupMode[client])
				{
					float cooldown = spell.GetFloat("delayfor") - gameTime;
					if(cooldown < 0.0)
						cooldown = 0.0;
					
					if(cooldown < 1000.0)
						Format(buffer1, sizeof(buffer1), "%s [%.1f]", buffer1, cooldown);
					
					blocked = true;
				}
				else
				{
					float cooldown = spell.GetFloat("delayfor") - gameTime;
					if(cooldown > 0.0)
					{
						if(cooldown < 1000.0)
							Format(buffer1, sizeof(buffer1), "%s [%.1f]", buffer1, cooldown);
						
						blocked = true;
					}
				}
				
				if(!blocked)
				{
					int flags = spell.GetInt("flags");
					if((flags & MAG_SUMMON) && !summonable)
					{
						blocked = true;
					}
					else if((flags & MAG_PARTNER) && !allies)
					{
						blocked = true;
					}
					else if((flags & MAG_LASTLIFE) && boss.GetInt("livesleft", 1) != 1)
					{
						blocked = true;
					}
					else if((flags & MAG_GROUND) && !(GetEntityFlags(client) & FL_ONGROUND))
					{
						blocked = true;
					}
					else if((flags & MAG_MAGIC) && TF2_IsPlayerInCondition(client, TFCond_Sapped))
					{
						blocked = true;
					}
					else if(!(flags & MAG_MIND) && TF2_IsPlayerInCondition(client, TFCond_Dazed))
					{
						blocked = true;
					}
				}
				
				if(blocked)
				{
					menu.AddItem(NULL_STRING, buffer1, ITEMDRAW_DISABLED);
				}
				else
				{
					menu.AddItem(key, buffer1);
				}
			}
		}
		
		delete snap;
	}
	
	if(!var1)
	{
		menu.AddItem(NULL_STRING, NULL_STRING, ITEMDRAW_SPACER);
	}
	else if(var1 > 10)
	{
		for(int i = 7; ; i += 10)
		{
			if(i == 7)
			{
				menu.InsertItem(i, NULL_STRING, NULL_STRING, ITEMDRAW_SPACER);	// 8. 
			}
			else
			{
				Format(buffer2, sizeof(buffer2), "%T", "Previous", target);
				
				if(i >= var1)	// Not enough items for a new page
				{
					while(i > var1)
					{
						menu.AddItem(NULL_STRING, NULL_STRING, ITEMDRAW_SPACER);	// 2-7. 
						var1++;
					}
					
					menu.AddItem("#", buffer2);	// 8. Back
					break;
				}
				else
				{
					menu.InsertItem(i, "#", buffer2);	// 8. Back
				}
			}
			
			Format(buffer2, sizeof(buffer2), "%T", "Next", target);
			menu.InsertItem(i + 1, "@", buffer2);		// 9. Next
			menu.InsertItem(i + 2, NULL_STRING, NULL_STRING, ITEMDRAW_SPACER);	// 0. 
			var1 += 3;
		}
	}
	else
	{
		ViewingPage[client] = 0;
	}
	
	// Without pagination, SourceMod always starts at the first item, so only the page to show is kept
	int page = (menu.ItemCount - 1) / 10;
	if(ViewingPage[client] > page)
		ViewingPage[client] = page;
	
	page = ViewingPage[client] * 10;
	while(menu.ItemCount > page + 10)
	{
		menu.RemoveItem(menu.ItemCount - 1);
	}
	
	for(int i; i < page; i++)
	{
		menu.RemoveItem(0);
	}
	
	menu.Pagination = 0;
	menu.ExitButton = false;
	menu.OptionFlags |= MENUFLAG_NO_SOUND;
	ViewingMenu[target] = menu.Display(target, RoundToCeil(tickrate + 0.1));
	if(!alive)
		ViewingMenu[target] = false;
}

public int SpecMenuH(Menu menu, MenuAction action, int client, int selection)
{
	switch(action)
	{
		case MenuAction_End:
		{
			delete menu;
		}
		case MenuAction_Cancel, MenuAction_Select:
		{
			ViewingMenu[client] = false;
		}
	}
	return 0;
}

public int ShowMenuH(Menu menu, MenuAction action, int client, int selection)
{
	switch(action)
	{
		case MenuAction_End:
		{
			delete menu;
		}
		case MenuAction_Cancel:
		{
			ViewingMenu[client] = false;
		}
		case MenuAction_Select:
		{
			BossData boss = FF2R_GetBossData(client);
			if(boss)
			{
				AbilityData ability = boss.GetAbility(ABILITY_NAME);
				if(ability)
				{
					if(!SetupMode[client] && CanUseMenu(client, ability))
					{
						char buffer[64];
						menu.GetItem(selection, buffer, sizeof(buffer));
						if(buffer[0] == '@')
						{
							ViewingPage[client]++;
						}
						else if(buffer[0] == '#')
						{
							ViewingPage[client]--;
						}
						else if(buffer[0])
						{
							Format(buffer, sizeof(buffer), "spells.%s", buffer);
							
							ConfigData spell = ability.GetSection(buffer);
							if(spell)
							{
								CastSpell(client, boss, ability, spell);
							}
						}
					}
				}
			}
			
			ShowMenuAll(client, false);
		}
	}
	return 0;
}

// Casts a spell if it is ready and can be paid for
bool CastSpell(int client, BossData boss, AbilityData ability, ConfigData spell)
{
	float gameTime = GetGameTime();
	if(spell.GetFloat("delayfor") >= gameTime || !InMode(client, spell))
		return false;
	
	int flags = spell.GetInt("flags");
	if(flags & (MAG_SUMMON|MAG_PARTNER))
	{
		int team1 = GetClientTeam(client);
		int summonable, allies;
		for(int i = 1; i <= MaxClients; i++)
		{
			if(i != client && IsClientInGame(i))
			{
				int team2 = GetClientTeam(i);
				if(FF2R_GetBossData(i))
				{
					if(IsPlayerAlive(i) && team1 == team2)
						allies++;
				}
				else if(team1 == team2 || team2 > TFTeam_Spectator)
				{
					if(team1 == team2 || !IsPlayerAlive(i))
						summonable++;
				}
			}
		}
		
		if((flags & MAG_SUMMON) && !summonable)
			return false;
		
		if((flags & MAG_PARTNER) && !allies)
			return false;
	}
	
	if((flags & MAG_LASTLIFE) && boss.GetInt("livesleft", 1) != 1)
		return false;
	
	if((flags & MAG_GROUND) && !(GetEntityFlags(client) & FL_ONGROUND))
		return false;
	
	if((flags & MAG_MAGIC) && TF2_IsPlayerInCondition(client, TFCond_Sapped))
		return false;
	
	if(!(flags & MAG_MIND) && TF2_IsPlayerInCondition(client, TFCond_Dazed))
		return false;
	
	ConfigData cost = spell.GetSection("cost");
	if(cost)
	{
		StringMapSnapshot snap = cost.Snapshot();
		int entries = snap.Length;
		
		// First look if everything can be paid, then pay it
		bool blocked;
		for(int pay; pay < 2 && !blocked; pay++)
		{
			for(int i; i < entries; i++)
			{
				int length = snap.KeyBufferSize(i)+1;
				char[] key = new char[length];
				snap.GetKey(i, key, length);
				
				ConfigData mana = cost.GetSection(key);
				float amount = mana ? mana.GetFloat("cost") : cost.GetFloat(key);
				if(pay)
				{
					if(!mana || mana.GetBool("consume", true))
						SetBossCharge(boss, key, GetBossCharge(boss, key) - amount);
				}
				else if(GetBossCharge(boss, key) < amount)
				{
					blocked = true;
					break;
				}
			}
		}
		
		delete snap;
		
		if(blocked)
			return false;
	}
	
	spell.SetFloat("delayfor", gameTime + spell.GetFloat("cooldown"));
	
	int slot = GetSlot(spell, "high", GetSlot(spell, "low"));
	if(slot != NO_SLOT)
		FF2R_DoBossSlot(client, GetSlot(spell, "low", slot), slot);
	
	if(ability.GetInt("refresh") & RAN_ONUSE)
		RefreshSpells(client, boss, ability);
	
	DelaySpells(ability, spell.GetFloat("global cooldown"));
	return true;
}

bool InMode(int client, ConfigData spell)
{
	char buffer[64], buffers[8][8];
	if(!spell.GetString("mode", buffer, sizeof(buffer)))
		return true;
	
	int count = ExplodeString(buffer, ";", buffers, sizeof(buffers), sizeof(buffers[]));
	for(int i; i < count; i++)
	{
		int mode = StringToInt(buffers[i]);
		if(mode < 0 || mode == SpellMode[client])
			return true;
	}
	return false;
}

public Action OnClientCommandKeyValues(int client, KeyValues kv)
{
	char command[64];
	kv.GetSectionName(command, sizeof(command));
	return AbilityList_CommandKeyValues(client, command) ? Plugin_Handled : Plugin_Continue;
}

public void OnPlayerRunCmdPost(int client, int buttons)
{
	AbilityList_RunCmdPost(client, buttons);
	
	if(!Enabled || !MenuTimer[client] || SetupMode[client])
		return;
	
	int pressed = buttons & ~ButtonsHeld[client];
	ButtonsHeld[client] = buttons;
	if(!pressed)
		return;
	
	static const int Buttons[] = { IN_ATTACK, IN_JUMP, IN_DUCK, IN_ATTACK2, IN_RELOAD, IN_ATTACK3 };
	static const char Names[][] = { "attack", "jump", "duck", "alt-fire", "reload", "special" };
	
	for(int i; i < sizeof(Buttons); i++)
	{
		if(pressed & Buttons[i])
			PressButton(client, Names[i]);
	}
}

Action OnVoiceMenu(int client, const char[] command, int args)
{
	if(!Enabled || !client || !MenuTimer[client] || SetupMode[client] || args != 2 || GetCmdArgInt(1) || GetCmdArgInt(2))
		return Plugin_Continue;
	
	return PressButton(client, "medic") ? Plugin_Handled : Plugin_Continue;
}

// Casts the spells of a button, true if there was any
bool PressButton(int client, const char[] button)
{
	BossData boss = FF2R_GetBossData(client);
	if(!boss)
		return false;
	
	AbilityData ability = boss.GetAbility(ABILITY_NAME);
	if(!ability.IsMyPlugin() || !CanUseMenu(client, ability))
		return false;
	
	ConfigData cfg = ability.GetSection("spells");
	if(!cfg)
		return false;
	
	bool found;
	int mode = SpellMode[client];
	StringMapSnapshot snap = cfg.Snapshot();
	int entries = snap.Length;
	for(int i; i < entries && mode == SpellMode[client]; i++)	// Not the spells of a mode it just went to
	{
		int length = snap.KeyBufferSize(i)+1;
		char[] key = new char[length];
		snap.GetKey(i, key, length);
		
		char buffer[16];
		ConfigData spell = cfg.GetSection(key);
		if(spell && !spell.GetBool("disabled") && InMode(client, spell) && spell.GetString("button", buffer, sizeof(buffer)) && StrEqual(buffer, button, false))
		{
			found = true;
			CastSpell(client, boss, ability, spell);
		}
	}
	delete snap;
	
	if(found)
	{
		HudAt[client] = 0.0;
		ShowMenuAll(client, false);
	}
	return found;
}

void TickManas(int client, BossData boss, AbilityData ability)
{
	ConfigData manas = ability.GetSection("manas");
	if(!manas)
		return;
	
	StringMapSnapshot snap = manas.Snapshot();
	int entries = snap.Length;
	for(int i; i < entries; i++)
	{
		int length = snap.KeyBufferSize(i)+1;
		char[] key = new char[length];
		snap.GetKey(i, key, length);
		
		ConfigData mana = manas.GetSection(key);
		if(!mana || !InMode(client, mana))
			continue;
		
		float amount = GetBossCharge(boss, key) + mana.GetFloat("ontick");
		float maximum = mana.GetFloat("maximum");
		if(maximum > 0.0 && amount > maximum)
			amount = maximum;
		
		if(amount < 0.0)
			amount = 0.0;
		
		SetBossCharge(boss, key, amount);
		mana.SetFloat("display", amount);
	}
	delete snap;
}

void CheckFull(int client, BossData boss, AbilityData ability)
{
	ConfigData manas = ability.GetSection("manas");
	if(!manas)
		return;
	
	// Gather them first: a slot can kill the boss, and its config goes with it
	ArrayList slots = new ArrayList();
	SortedSnapshot snap = CreateSortedSnapshot(manas);
	
	int entries = snap.Length;
	for(int i; i < entries; i++)
	{
		int length = snap.KeyBufferSize(i)+1;
		char[] key = new char[length];
		snap.GetKey(i, key, length);
		
		ConfigData mana = manas.GetSection(key);
		if(mana && InMode(client, mana))
		{
			int slot = TakeFull(mana, GetBossCharge(boss, key), mana.GetFloat("maximum"));
			if(slot >= 0)
				slots.Push(slot);
		}
	}
	
	delete snap;
	
	entries = slots.Length;
	for(int i; i < entries && FF2R_GetBossData(client); i++)
	{
		FF2R_DoBossSlot(client, slots.Get(i));
	}
	
	delete slots;
}

// The slot that this mana sets off now that it is full, or -1. Only once
int TakeFull(ConfigData mana, float amount, float maximum)
{
	int full = GetSlot(mana, "full", -1);
	if(full < 0 || maximum <= 0.0 || amount < maximum)
		return -1;
	
	mana.SetInt("full", -1);
	return full;
}

// Shows mana and spells as text, for the boss and those who watch it
void ShowHud(int client, BossData boss, AbilityData ability, bool enabled)
{
	float gameTime = GetGameTime();
	if(HudAt[client] > gameTime || !enabled || (GetClientButtons(client) & IN_SCORE))
		return;
	
	HudAt[client] = gameTime + 0.2;
	
	int color[3] = { 255, 255, 255 };
	char buffer[64], parts[3][8];
	if(ability.GetString("color", buffer, sizeof(buffer)) && ExplodeString(buffer, ";", parts, sizeof(parts), sizeof(parts[])) == 3)
	{
		for(int i; i < 3; i++)
		{
			color[i] = StringToInt(parts[i]);
		}
	}
	
	SetHudTextParams(ability.GetFloat("x", -1.0), ability.GetFloat("y", 0.72), 0.4, color[0], color[1], color[2], 255, 0, 0.0, 0.0, 0.0);
	
	for(int target = 1; target <= MaxClients; target++)
	{
		if(target != client && (!IsClientInGame(target) || !IsClientObserver(target) || GetEntPropEnt(target, Prop_Send, "m_hObserverTarget") != client))
			continue;
		
		static char text[256];
		HudText(client, target, boss, ability, text, sizeof(text));
		ShowSyncHudText(target, HudSync, "%s", text);
	}
}

void HudText(int client, int target, BossData boss, AbilityData ability, char[] text, int size)
{
	text[0] = 0;
	int lang = GetClientLanguage(target);
	char name[64];
	
	ConfigData manas = ability.GetSection("manas");
	if(manas)
	{
		SortedSnapshot snap = CreateSortedSnapshot(manas);
		int entries = snap.Length;
		for(int i; i < entries; i++)
		{
			int length = snap.KeyBufferSize(i)+1;
			char[] key = new char[length];
			snap.GetKey(i, key, length);
			
			ConfigData mana = manas.GetSection(key);
			if(!mana || mana.GetBool("hidden", false) || !InMode(client, mana))
				continue;
			
			if(!GetBossNameCfg(mana, name, sizeof(name), lang))
				strcopy(name, sizeof(name), key);
			
			Format(text, size, "%s%s: %d / %d\n", text, name, RoundToFloor(GetBossCharge(boss, key)), RoundToFloor(mana.GetFloat("maximum")));
		}
		delete snap;
	}
	
	ConfigData cfg = ability.GetSection("spells");
	if(!cfg)
		return;
	
	SortedSnapshot snap = CreateSortedSnapshot(cfg);
	int entries = snap.Length;
	for(int i; i < entries; i++)
	{
		int length = snap.KeyBufferSize(i)+1;
		char[] key = new char[length];
		snap.GetKey(i, key, length);
		
		ConfigData spell = cfg.GetSection(key);
		if(!spell || spell.GetBool("disabled") || !InMode(client, spell))
			continue;
		
		if(!GetBossNameCfg(spell, name, sizeof(name), lang))
			strcopy(name, sizeof(name), key);
		
		Format(text, size, "%s%s", text, name);
		
		ConfigData cost = spell.GetSection("cost");
		if(cost && manas)
		{
			SortedSnapshot snap2 = CreateSortedSnapshot(cost);
			int entries2 = snap2.Length;
			for(int a; a < entries2; a++)
			{
				length = snap2.KeyBufferSize(a)+1;
				char[] key2 = new char[length];
				snap2.GetKey(a, key2, length);
				
				ConfigData mana = cost.GetSection(key2);
				float amount = mana ? mana.GetFloat("cost") : cost.GetFloat(key2);
				if(amount <= 0.0)
					continue;
				
				mana = manas.GetSection(key2);
				if(mana && mana.GetBool("hidden", false))
				{
					float charge = GetBossCharge(boss, key2);
					int left = RoundToFloor(charge / amount), most = RoundToFloor(mana.GetFloat("maximum") / amount);
					Format(text, size, "%s [%d / %d]", text, left, most);
					if(left < most)
						Format(text, size, "%s [%d%%]", text, RoundToFloor((charge / amount - left) * 100.0));
				}
				else
				{
					Format(text, size, "%s (%d)", text, RoundToCeil(amount));
				}
			}
			delete snap2;
		}
		
		float cooldown = spell.GetFloat("delayfor") - GetGameTime();
		if(cooldown > 0.0)
			Format(text, size, "%s (%.1f)", text, cooldown);
		
		StrCat(text, size, "\n");
	}
	delete snap;
}

// Reads a number, or a range such as "0.5 ; 2.0"
float GetRange(ConfigData cfg, const char[] key, float usual)
{
	char buffer[64], buffers[2][16];
	if(!cfg.GetString(key, buffer, sizeof(buffer)))
		return usual;
	
	if(ExplodeString(buffer, ";", buffers, sizeof(buffers), sizeof(buffers[])) < 2)
		return StringToFloat(buffers[0]);
	
	return GetRandomFloat(StringToFloat(buffers[0]), StringToFloat(buffers[1]));
}

void Rage_Mana(int client, ConfigData cfg)
{
	BossData boss = FF2R_GetBossData(client);
	AbilityData ability = boss ? boss.GetAbility(ABILITY_NAME) : null;
	if(!ability)
		return;
	
	char key[16];
	cfg.GetString("mana", key, sizeof(key), "0");
	
	float amount = GetBossCharge(boss, key) * GetRange(cfg, "multiply", 1.0) + GetRange(cfg, "add", 0.0);
	
	ConfigData manas = ability.GetSection("manas");
	ConfigData mana = manas ? manas.GetSection(key) : null;
	if(mana)
	{
		float maximum = mana.GetFloat("maximum");
		if(maximum > 0.0 && amount > maximum)
			amount = maximum;
	}
	
	SetBossCharge(boss, key, amount < 0.0 ? 0.0 : amount);
}

void Rage_MenuMode(int client, ConfigData cfg)
{
	int mode = cfg.GetInt("mode", -1);
	if(mode < 0)
	{
		int modes = cfg.GetInt("modes", 2);
		mode = (SpellMode[client] + 1) % (modes > 0 ? modes : 1);
	}
	
	SpellMode[client] = mode;
	HudAt[client] = 0.0;
	
	int slot = GetSlot(cfg, "low", -99);
	if(slot != -99)
		FF2R_DoBossSlot(client, slot + mode, slot + mode);
}

// No spell can be cast for this long
void DelaySpells(AbilityData ability, float duration)
{
	ConfigData cfg = ability.GetSection("spells");
	if(!cfg)
		return;
	
	float time = GetGameTime() + duration;
	StringMapSnapshot snap = cfg.Snapshot();
	int entries = snap.Length;
	for(int i; i < entries; i++)
	{
		int length = snap.KeyBufferSize(i)+1;
		char[] key = new char[length];
		snap.GetKey(i, key, length);
		
		ConfigData spell = cfg.GetSection(key);
		if(spell && spell.GetFloat("delayfor") < time)
			spell.SetFloat("delayfor", time);
	}
	delete snap;
}

// Bots can't use the menu, so they cast one of the spells that are ready
void CastRandomSpell(int client)
{
	BossData boss = FF2R_GetBossData(client);
	AbilityData ability = boss.GetAbility(ABILITY_NAME);
	if(!CanUseMenu(client, ability))
		return;
	
	ConfigData cfg = ability.GetSection("spells");
	if(!cfg)
		return;
	
	StringMapSnapshot snap = cfg.Snapshot();
	int entries = snap.Length;
	int first = entries ? GetURandomInt() % entries : 0;
	for(int i; i < entries; i++)
	{
		int index = (first + i) % entries;
		int length = snap.KeyBufferSize(index)+1;
		char[] key = new char[length];
		snap.GetKey(index, key, length);
		
		ConfigData spell = cfg.GetSection(key);
		if(spell && !spell.GetBool("disabled") && CastSpell(client, boss, ability, spell))
			break;
	}
	delete snap;
}

public void TF2_OnConditionAdded(int client, TFCond condition)
{
	if(!Enabled || condition != TFCond_Jarated || !MenuTimer[client] || SetupMode[client])
		return;
	
	BossData boss = FF2R_GetBossData(client);
	if(!boss)
		return;
	
	AbilityData ability = boss.GetAbility(ABILITY_NAME);
	float duration = ability.IsMyPlugin() ? ability.GetFloat("jarate") : 0.0;
	if(duration <= 0.0)
		return;
	
	DelaySpells(ability, duration);
	FF2R_EmitBossSoundToAll("sound_jarated", client, _, client, SNDCHAN_VOICE, SNDLEVEL_TRAFFIC);
	ShowMenuAll(client, false);
}

// If the boss is alive and holds the weapon that shows the menu
bool CanUseMenu(int client, AbilityData ability)
{
	if(!IsPlayerAlive(client))
		return false;
	
	int slot = ability.GetInt("weapon", -1);
	if(slot < 0)
		return true;
	
	int weapon = GetEntPropEnt(client, Prop_Send, "m_hActiveWeapon");
	if(slot > 9)
		return weapon > MaxClients && IsValidEntity(weapon) && HasEntProp(weapon, Prop_Send, "m_iItemDefinitionIndex") && GetEntProp(weapon, Prop_Send, "m_iItemDefinitionIndex") == slot;
	
	return GetPlayerWeaponSlot(client, slot) == weapon;
}

public void RefreshSpells(int client, BossData boss, AbilityData ability)
{
	ConfigData cfg = ability.GetSection("spells");
	if(cfg)
	{
		int team = GetClientTeam(client);
		int allies;
		for(int i = 1; i <= MaxClients; i++)
		{
			if(i != client && IsClientInGame(i))
			{
				if(FF2R_GetBossData(i))
				{
					if(IsPlayerAlive(i) && GetClientTeam(i) == team)
						allies++;
				}
			}
		}
		
		int slots = ability.GetInt("limit");	
		float gameTime = GetGameTime();
		
		StringMapSnapshot snap = cfg.Snapshot();
		
		int rands;
		int entries = snap.Length;
		int[] rand = new int[entries];
		for(int i; i < entries; i++)
		{
			int length = snap.KeyBufferSize(i)+1;
			char[] key = new char[length];
			snap.GetKey(i, key, length);
			
			ConfigData spell = cfg.GetSection(key);
			if(spell)
			{
				int flags = spell.GetInt("flags");
				if(flags & MAG_PRIORITY)
				{
					spell.SetBool("disabled", false);
					slots--;
				}
				else
				{
					spell.SetBool("disabled", true);
					rand[rands++] = i;
				}
			}
		}
		
		if(slots > 0)
		{
			SortIntegers(rand, rands, Sort_Random);
			for(int i; i < rands; i++)
			{
				int length = snap.KeyBufferSize(rand[i])+1;
				char[] key = new char[length];
				snap.GetKey(rand[i], key, length);
				
				ConfigData spell = cfg.GetSection(key);
				if(spell)
				{
					int flags = spell.GetInt("flags");
					if((flags & MAG_PARTNER) && !allies)
						continue;
					
					if((flags & MAG_LASTLIFE) && boss.GetInt("livesleft", 1) != 1)
						continue;
					
					if(spell.GetFloat("delayfor") > gameTime)
						continue;
					
					spell.SetBool("disabled", false);
					if(--slots < 1)
						break;
				}
			}
		}
		
		if(slots > 0)
		{
			for(int i; i < rands; i++)
			{
				int length = snap.KeyBufferSize(rand[i])+1;
				char[] key = new char[length];
				snap.GetKey(rand[i], key, length);
				
				ConfigData spell = cfg.GetSection(key);
				if(spell && spell.GetBool("disabled"))
				{
					int flags = spell.GetInt("flags");
					if((flags & MAG_PARTNER) && !allies)
						continue;
					
					if((flags & MAG_LASTLIFE) && boss.GetInt("livesleft", 1) != 1)
						continue;
					
					spell.SetBool("disabled", false);
					if(--slots < 1)
						break;
				}
			}
		}
		
		if(slots > 0)
		{
			for(int i; i < rands; i++)
			{
				int length = snap.KeyBufferSize(rand[i])+1;
				char[] key = new char[length];
				snap.GetKey(rand[i], key, length);
				
				ConfigData spell = cfg.GetSection(key);
				if(spell && spell.GetBool("disabled"))
				{
					spell.SetBool("disabled", false);
					if(--slots < 1)
						break;
				}
			}
		}
		
		delete snap;
	}
}

Action OnPlayerKilled(Event event, const char[] name, bool dontBroadcast)
{
	int victim = GetClientOfUserId(event.GetInt("userid"));
	if(victim)
		DiedAsMinion[victim] = FF2R_GetClientMinion(victim) != 0;
	
	return Plugin_Continue;
}

void OnPlayerDeath(Event event, const char[] name, bool dontBroadcast)
{
	if(Enabled)
	{
		int victim = GetClientOfUserId(event.GetInt("userid"));
		if(victim)
		{
			int attacker = GetClientOfUserId(event.GetInt("attacker"));
			if(victim != attacker && attacker > 0 && attacker <= MaxClients)
			{
				if(MenuTimer[attacker] && !SetupMode[attacker])
				{
					BossData boss = FF2R_GetBossData(attacker);
					if(boss)
					{
						AbilityData ability = boss.GetAbility(ABILITY_NAME);
						if(ability)
						{
							bool found;
							ConfigData manas = ability.GetSection("manas");
							if(manas)
							{
								StringMapSnapshot snap = manas.Snapshot();
								
								int entries = snap.Length;
								for(int i; i < entries; i++)
								{
									int length = snap.KeyBufferSize(i)+1;
									char[] key = new char[length];
									snap.GetKey(i, key, length);
									
									ConfigData mana = manas.GetSection(key);
									if(mana && InMode(attacker, mana))
									{
										float amount = mana.GetFloat("onkill");
										if(amount)
										{
											amount += GetBossCharge(boss, key);
											
											if(amount < 0.0)
											{
												amount = 0.0;
											}
											else 
											{
												float maximum = mana.GetFloat("maximum");
												if(maximum > 0.0 && amount > maximum)
													amount = maximum;
											}
											
											SetBossCharge(boss, key, amount);
											found = true;
										}
									}
								}
								
								delete snap;
							}
							
							if(ability.GetInt("refresh") & RAN_ONKILL)
							{
								RefreshSpells(attacker, boss, ability);
								found = true;
							}
							
							if(found)
								ShowMenuAll(attacker, false);
						}
					}
				}
			}
			
			if(!(event.GetInt("death_flags") & TF_DEATHFLAG_DEADRINGER))
			{
				for(int i = 1; i <= MaxClients; i++)
				{
					if(i == victim || i == attacker || IsClientInGame(i))
					{
						AddManaEvent(i, "ondeath");
						
						if(FF2R_GetBossData(victim) && !DiedAsMinion[victim])
							AddManaEvent(i, "onbossdeath");
						
						if(i != victim && IsClientInGame(i) && IsClientInGame(victim) && GetClientTeam(i) == GetClientTeam(victim))
							AddManaEvent(i, "onallydeath");
					}
				}
			}
		}
	}
}

void OnPlayerHurt(Event event, const char[] name, bool dontBroadcast)
{
	if(Enabled)
	{
		int victim = GetClientOfUserId(event.GetInt("userid"));
		if(victim)
		{
			float damage = float(event.GetInt("damageamount"));	// If we get neagtive damage, not my fault!
			AddManaEvent(victim, "onhurt", damage);
			
			int attacker = GetClientOfUserId(event.GetInt("attacker"));
			if(victim != attacker && attacker > 0 && attacker <= MaxClients)
			{
				AddManaEvent(attacker, "ondamage", damage);
				AddManaEvent(attacker, "onhit");
			}
		}
	}
}

void OnObjectDeflected(Event event, const char[] name, bool dontBroadcast)
{
	if(Enabled && !event.GetInt("weaponid")) 
	{
		int client = GetClientOfUserId(event.GetInt("ownerid"));
		if(client > 0 && client <= MaxClients)
			AddManaEvent(client, "onairblast");
	}
}

void AddManaEvent(int client, const char[] event, float multi = 1.0)
{
	if(MenuTimer[client] && !SetupMode[client])
	{
		BossData boss = FF2R_GetBossData(client);
		if(boss)
		{
			AbilityData ability = boss.GetAbility(ABILITY_NAME);
			if(ability)
			{
				ConfigData manas = ability.GetSection("manas");
				if(manas)
				{
					StringMapSnapshot snap = manas.Snapshot();
					
					bool found;
					int entries = snap.Length;
					for(int i; i < entries; i++)
					{
						int length = snap.KeyBufferSize(i)+1;
						char[] key = new char[length];
						snap.GetKey(i, key, length);
						
						ConfigData mana = manas.GetSection(key);
						if(mana && InMode(client, mana))
						{
							float amount = mana.GetFloat(event);
							if(amount)
							{
								amount *= multi;
								amount += GetBossCharge(boss, key);
								
								if(amount < 0.0)
								{
									amount = 0.0;
								}
								else 
								{
									float maximum = mana.GetFloat("maximum");
									if(maximum > 0.0 && amount > maximum)
										amount = maximum;
								}
								
								SetBossCharge(boss, key, amount);
								found = true;
							}
						}
					}
					
					delete snap;
					
					if(found)
						ShowMenuAll(client, false);
				}
			}
		}
	}
}

int GetClientMaxHealth(int client)
{
	return SDKGetMaxHealth ? SDKCall(SDKGetMaxHealth, client) : GetEntProp(client, Prop_Data, "m_iMaxHealth");
}

void Formula_BasicValue(const char[] var_name, int var_name_len, float &f, any data)
{
	if(CharToLower(var_name[0]) == 'n' || CharToLower(var_name[0]) == 'x')
		f = data;
}
