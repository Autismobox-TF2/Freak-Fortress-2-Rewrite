/*
	"rage_ability_management": spells on the boss's buttons that cost rage

	Goes in ff2r_spellmenu_abilities.sp, which has the MAG_ flags and the formulas

	void AbilityList_PluginStart()
	void AbilityList_BossCreated(int client, BossData boss, bool setup)
	void AbilityList_BossRemoved(int client)
	void AbilityList_BossModifier(BossData boss, ConfigData cfg)
	void AbilityList_Rage(int client, AbilityData cfg)
	void AbilityList_AliveChanged(const int alive[4])
	void AbilityList_RunCmdPost(int client, int buttons)
	bool AbilityList_CommandKeyValues(int client, const char[] command)
*/

#pragma semicolon 1
#pragma newdecls required

#define AMS_DENYUSE	"common/wpn_denyselect.wav"
#define AMS_SWITCH	"common/wpn_moveselect.wav"

static Handle SyncList;
static int AliveInTeam[4];
static int HasAbility[MAXTF2PLAYERS];
static bool PressedInspectKey[MAXTF2PLAYERS];

void AbilityList_PluginStart()
{
	SyncList = CreateHudSynchronizer();
}

void AbilityList_BossCreated(int client, BossData boss, bool setup)
{
	if(setup && FF2R_GetGamemodeType() == 2)
		return;
	
	if(!HasAbility[client])
	{
		AbilityData ability = boss.GetAbility("rage_ability_management");
		if(ability.IsMyPlugin())
		{
			HasAbility[client] = -1;
			
			PrintCenterText(client, "%t", "Boss AMS Description");
			PrintToChat(client, "%t", "Boss AMS Description");
			
			bool medic;
			int buttons;
			if(ability.GetInt("slot") == 0)
			{
				boss.SetInt("ragemode", 1);
				buttons++;
				medic = true;
			}
			
			int players;
			for(int i; i < 4; i++)
			{
				players += AliveInTeam[i];
			}
			
			if(ability.GetBool("altfire", false))
				buttons++;
			
			if(ability.GetBool("reload", true))
				buttons++;
			
			if(ability.GetBool("special", true))
				buttons++;
			
			ConfigData cfg = ability.GetSection("spells");
			if(cfg)
			{
				SortedSnapshot snap = CreateSortedSnapshot(cfg);
				
				int entries = snap.Length;
				if(entries)
				{
					float gameTime = GetGameTime();
					for(int i; i < entries; i++)
					{
						int length = snap.KeyBufferSize(i)+1;
						char[] key = new char[length];
						snap.GetKey(i, key, length);
						
						ConfigData spell = cfg.GetSection(key);
						if(spell)
						{
							SetFloatFromFormula(spell, "cooldown", players);
							float cost = SetFloatFromFormula(spell, "cost", players);
							
							float delay = SetFloatFromFormula(spell, "delay", players);
							if(delay > 0.0)
								spell.SetFloat("delayfor", delay + gameTime);
							
							if(medic && !i)
								boss.SetFloat("ragemin", cost);
						}
					}
					
					if(entries > buttons || ability.GetBool("cycler"))
					{
						HasAbility[client] = entries;
						ChangeAbility(client, boss, ability, cfg, snap, false);
					}

					delete snap;
					return;
				}
				
				delete snap;
			}
			
			HasAbility[client] = 0;
			
			char buffer[64];
			boss.GetString("filename", buffer, sizeof(buffer));
			LogError("[Boss] '%s' is missing 'spells' for 'rage_ability_management'", buffer);
		}
	}
}

void AbilityList_BossRemoved(int client)
{
	HasAbility[client] = 0;
	PressedInspectKey[client] = false;
}

void AbilityList_BossModifier(BossData boss, ConfigData cfg)
{
	if(cfg.GetBool("nopassive"))
	{
		AbilityData ability = boss.GetAbility("rage_ability_management");
		if(ability.IsMyPlugin())
			boss.Remove("rage_ability_management");
	}
}

void AbilityList_Rage(int client, AbilityData cfg)
{
	if(!HasAbility[client])
		return;
	
	ConfigData spells = cfg.GetSection("spells");
	if(spells)
	{
		bool hud;
		SortedSnapshot snap;
		
		if(HasAbility[client] != -1)
		{
			snap = CreateSortedSnapshot(spells);
			if(snap.Length >= HasAbility[client])
				hud = ActivateAbility(client, FF2R_GetBossData(client), spells, snap, HasAbility[client] - 1, GetGameTime(), _, _, cfg.GetInt("slot") == 0);	// Only the rage has taken "ragemin" already
		}
		else if(cfg.GetInt("slot") == 0)
		{
			snap = CreateSortedSnapshot(spells);
			hud = ActivateAbility(client, FF2R_GetBossData(client), spells, snap, 0, GetGameTime(), _, _, true);
		}
		
		delete snap;
		
		if(hud)
			cfg.SetFloat("hudin", 0.0);
	}
}

void AbilityList_AliveChanged(const int alive[4])
{
	for(int i; i < 4; i++)
	{
		AliveInTeam[i] = alive[i];
	}
}

bool AbilityList_CommandKeyValues(int client, const char[] command)
{
	if(!HasAbility[client] || !IsPlayerAlive(client) || StrContains(command, "inspect_server") != 1)
		return false;
	
	PressedInspectKey[client] = command[0] == '+';
	return true;
}

void AbilityList_RunCmdPost(int client, int buttons)
{
	if(HasAbility[client] && IsPlayerAlive(client))
	{
		BossData boss = FF2R_GetBossData(client);
		AbilityData ability;
		ConfigData spells;
		if(boss && (ability = boss.GetAbility("rage_ability_management")) && (spells = ability.GetSection("spells")))
		{
			bool hud;
			float gameTime = GetGameTime();
			
			int summonable = -1;
			int allies = -1;
			int count = -1;
			static int button[4];
			SortedSnapshot snap;
			
			static int holding[MAXTF2PLAYERS];
			if(holding[client])
			{
				if(!(buttons & holding[client]))
					holding[client] = 0;
			}
			else if(buttons & IN_ATTACK2)
			{
				holding[client] = IN_ATTACK2;
				
				GetButtons(ability, HasAbility[client] != -1, count, button);
				for(int i; i < count; i++)
				{
					if(button[i] == 1)
					{
						snap = CreateSortedSnapshot(spells);
						
						int length = snap.Length;
						if(HasAbility[client] == -1 && length > i)
						{
							hud = ActivateAbility(client, boss, spells, snap, i, gameTime, summonable, allies);
						}
						else
						{
							hud = ChangeAbility(client, boss, ability, spells, snap, (i == count - 1));
						}
						break;
					}
				}
			}
			else if(buttons & IN_RELOAD)
			{
				holding[client] = IN_RELOAD;
				
				GetButtons(ability, HasAbility[client] != -1, count, button);
				for(int i; i < count; i++)
				{
					if(button[i] == 2)
					{
						snap = CreateSortedSnapshot(spells);
						
						int length = snap.Length;
						if(HasAbility[client] == -1 && length > i)
						{
							hud = ActivateAbility(client, boss, spells, snap, i, gameTime, summonable, allies);
						}
						else
						{
							hud = ChangeAbility(client, boss, ability, spells, snap, (i == count - 1));
						}
						break;
					}
				}
			}
			else if(buttons & IN_ATTACK3)
			{
				holding[client] = IN_ATTACK3;
				
				GetButtons(ability, HasAbility[client] != -1, count, button);
				for(int i; i < count; i++)
				{
					if(button[i] == 3)
					{
						snap = CreateSortedSnapshot(spells);
						
						int length = snap.Length;
						if(HasAbility[client] == -1 && length > i)
						{
							hud = ActivateAbility(client, boss, spells, snap, i, gameTime, summonable, allies);
						}
						else
						{
							hud = ChangeAbility(client, boss, ability, spells, snap, (i == count - 1));
						}
						break;
					}
				}
			}
			
			if(!(buttons & IN_SCORE) && GameRules_GetRoundState() != RoundState_TeamWin)
			{
				if(!hud)
				{
					static bool wasInspect[MAXTF2PLAYERS];
					if(PressedInspectKey[client])
					{
						if(!wasInspect[client])
						{
							hud = true;
							wasInspect[client] = true;
						}
					}
					else if(!wasInspect[client])
					{
						hud = true;
						wasInspect[client] = false;
					}
				}
				
				if(hud || ability.GetFloat("hudin") < gameTime)
				{
					ability.SetFloat("hudin", gameTime + 0.09);
					
					SetGlobalTransTarget(client);
					int lang = GetClientLanguage(client);
					
					static char buffer[512];
					static PackVal val;
					if(HasAbility[client] == -1)
					{
						GetButtons(ability, false, count, button);
						
						if(!snap)
							snap = CreateSortedSnapshot(spells);
						
						int entries = snap.Length;
						if(entries > count)
						{
							HasAbility[client] = 1;
							delete snap;
							return;
						}
						
						for(int i; i < entries; i++)
						{
							int length = snap.KeyBufferSize(i)+1;
							char[] key = new char[length];
							snap.GetKey(i, key, length);
							spells.GetArray(key, val, sizeof(val));
							
							if(val.tag == KeyValType_Section && val.cfg)
							{
								ConfigData cfg = view_as<ConfigData>(val.cfg);
								if(!PressedInspectKey[client] || !GetBossNameCfg(cfg, val.data, sizeof(val.data), lang, "desc"))
								{
									if(!GetBossNameCfg(cfg, val.data, sizeof(val.data), lang))
										strcopy(val.data, sizeof(val.data), key);
								}
								
								bool blocked = true;
								
								if(PressedInspectKey[client])
								{
									switch(button[i])
									{
										case 0:
											Format(val.data, sizeof(val.data), "[%t] %s", "Button E", val.data);
										
										case 1:
											Format(val.data, sizeof(val.data), "[%t] %s", "Button 11", val.data);
										
										case 2:
											Format(val.data, sizeof(val.data), "[%t] %s", "Button 13", val.data);
										
										case 3:
											Format(val.data, sizeof(val.data), "[%t] %s", "Button 25", val.data);
									}
									
									int cost = RoundToCeil(cfg.GetFloat("cost"));
									if(cost > 0)
										Format(val.data, sizeof(val.data), "%s (%d$)", val.data, cost);
								}
								else
								{
									switch(button[i])
									{
										case 0:
											Format(val.data, sizeof(val.data), "[%t] %s", "Short E", val.data);
										
										case 1:
											Format(val.data, sizeof(val.data), "[%t] %s", "Short 11", val.data);
										
										case 2:
											Format(val.data, sizeof(val.data), "[%t] %s", "Short 13", val.data);
										
										case 3:
											Format(val.data, sizeof(val.data), "[%t] %s", "Short 25", val.data);
									}
									
									int flags = cfg.GetInt("flags");
									if((flags & MAG_LASTLIFE) && boss.GetInt("livesleft", 1) != 1)
									{
										Format(val.data, sizeof(val.data), "%s (%t)", val.data, "Rage Needs One Life");
									}
									else if((flags & MAG_PARTNER) && GetDeadCount(client, summonable, allies) && !allies)
									{
										Format(val.data, sizeof(val.data), "%s (%t)", val.data, "Rage Needs Partner");
									}
									else if((flags & MAG_SUMMON) && GetDeadCount(client, summonable, allies) && !summonable)
									{
										Format(val.data, sizeof(val.data), "%s (%t)", val.data, "Rage Needs Summon");
									}
									else
									{
										float delay = cfg.GetFloat("delayfor");
										if(delay > gameTime)
										{
											Format(val.data, sizeof(val.data), "%s (%t)", val.data, "Ability Delay", delay - gameTime + 0.1);
										}
										else if((flags & MAG_GROUND) && !(GetEntityFlags(client) & FL_ONGROUND))
										{
											Format(val.data, sizeof(val.data), "%s (%t)", val.data, "Rage Needs Ground");
										}
										else
										{
											float fcost = cfg.GetFloat("cost");
											int cost = RoundToCeil(fcost);
											if(cost > 0)
												Format(val.data, sizeof(val.data), "%s (%d$)", val.data, cost);
											
											if(button[i] == 0 && GetBossCharge(boss, "0") >= fcost)
												blocked = false;
										}
									}
								}
								
								if(button[i] == 0)
									boss.SetInt("ragemode", blocked ? 2 : 1);
								
								if(i)
								{
									Format(buffer, sizeof(buffer), "%s\n%s", buffer, val.data);
								}
								else
								{
									strcopy(buffer, sizeof(buffer), val.data);
								}
							}
						}
						
						if(boss.GetInt("lives") < 2)
							entries--;
						
						SetHudTextParams(-1.0, 0.78 - (float(entries) * 0.05), 0.1, 255, 255, 255, 255, _, _, 0.01, 0.5);
					}
					else
					{
						if(!snap)
							snap = CreateSortedSnapshot(spells);
						
						int entries = snap.Length;
						if(!entries)
						{
							HasAbility[client] = 0;
							delete snap;
							return;
						}
						
						if(HasAbility[client] > entries)
							HasAbility[client] = 1;
						
						int length = snap.KeyBufferSize(HasAbility[client] - 1) + 1;
						char[] key = new char[length];
						snap.GetKey(HasAbility[client] - 1, key, length);
						spells.GetArray(key, val, sizeof(val));
						
						if(val.tag == KeyValType_Section && val.cfg)
						{
							ConfigData cfg = view_as<ConfigData>(val.cfg);
							if(!PressedInspectKey[client] || !GetBossNameCfg(cfg, val.data, sizeof(val.data), lang, "desc"))
							{
								if(!GetBossNameCfg(cfg, val.data, sizeof(val.data), lang))
									strcopy(val.data, sizeof(val.data), key);
							}
							
							GetButtons(ability, true, count, button);
							
							bool blocked = true;
							if((PressedInspectKey[client]) && count)
							{
								switch(button[0])
								{
									case 1:
										Format(buffer, sizeof(buffer), "[%t] -->", "Button 11");
									
									case 2:
										Format(buffer, sizeof(buffer), "[%t] -->", "Button 13");
									
									case 3:
										Format(buffer, sizeof(buffer), "[%t] -->", "Button 25");
									
									default:
										buffer[0] = 0;
								}
								
								if(count > 1)
								{
									switch(button[count - 1])
									{
										case 1:
											Format(buffer, sizeof(buffer), "<-- [%t] | %s", "Button 11", buffer);
										
										case 2:
											Format(buffer, sizeof(buffer), "<-- [%t] | %s", "Button 13", buffer);
										
										case 3:
											Format(buffer, sizeof(buffer), "<-- [%t] | %s", "Button 25", buffer);
									}
								}
								
								Format(buffer, sizeof(buffer), "%s\n%s", buffer, val.data);
							}
							else
							{
								if(count)
								{
									switch(button[0])
									{
										case 1:
											Format(val.data, sizeof(val.data), "%s [%t] -->", val.data, "Short 11");
										
										case 2:
											Format(val.data, sizeof(val.data), "%s [%t] -->", val.data, "Short 13");
										
										case 3:
											Format(val.data, sizeof(val.data), "%s [%t] -->", val.data, "Short 25");
									}
									
									if(count > 1)
									{
										switch(button[count - 1])
										{
											case 1:
												Format(val.data, sizeof(val.data), "<-- [%t] %s", "Short 11", val.data);
											
											case 2:
												Format(val.data, sizeof(val.data), "<-- [%t] %s", "Short 13", val.data);
											
											case 3:
												Format(val.data, sizeof(val.data), "<-- [%t] %s", "Short 25", val.data);
										}
									}
								}
								
								float fcost = cfg.GetFloat("cost");
								int cost = RoundToCeil(fcost);
								if(cost > 0)
								{
									Format(buffer, sizeof(buffer), "%t", "Boss Rage", cost);
								}
								else
								{
									buffer[0] = 0;
								}
								
								if(ability.GetInt("slot") == 0 && GetBossCharge(boss, "0") >= fcost)
									blocked = false;
								
								float delay = cfg.GetFloat("delayfor");
								if(delay > gameTime)
								{
									Format(buffer, sizeof(buffer), "%s (%t)", buffer, "Ability Delay", delay - gameTime + 0.1);
									blocked = true;
								}
								
								int flags = cfg.GetInt("flags");
								if((flags & MAG_LASTLIFE) && boss.GetInt("livesleft", 1) != 1)
								{
									Format(buffer, sizeof(buffer), "%s (%t)", buffer, "Rage Needs One Life");
									blocked = true;
								}
								
								if((flags & MAG_PARTNER) && GetDeadCount(client, summonable, allies) && !allies)
								{
									Format(buffer, sizeof(buffer), "%s (%t)", buffer, "Rage Needs Partner");
									blocked = true;
								}
								
								if((flags & MAG_SUMMON) && GetDeadCount(client, summonable, allies) && !summonable)
								{
									Format(buffer, sizeof(buffer), "%s (%t)", buffer, "Rage Needs Summon");
									blocked = true;
								}
								
								if((flags & MAG_GROUND) && !(GetEntityFlags(client) & FL_ONGROUND))
								{
									Format(buffer, sizeof(buffer), "%s (%t)", buffer, "Rage Needs Ground");
									blocked = true;
								}
								
								Format(buffer, sizeof(buffer), "%s\n%s", val.data, buffer);
							}
							
							if(ability.GetInt("slot") == 0)
								boss.SetInt("ragemode", blocked ? 2 : 1);
						}
						
						SetHudTextParams(-1.0, 0.68 - (boss.GetInt("lives") > 1 ? 0.05 : 0.0), 0.1, 255, 255, 255, 255, _, _, 0.01, 0.5);
					}
					
					ReplaceString(buffer, sizeof(buffer), "$", "%%");
					ShowSyncHudText(client, SyncList, buffer);
				}
			}
			
			delete snap;
		}
		else
		{
			HasAbility[client] = 0;
		}
	}
}

static bool ActivateAbility(int client, BossData boss, ConfigData spells, SortedSnapshot snap, int index, float gameTime, int &summonable = -2, int &allies = -2, bool refund = false)
{
	int length = snap.KeyBufferSize(index)+1;
	char[] key = new char[length];
	snap.GetKey(index, key, length);
	
	static PackVal val;
	spells.GetArray(key, val, sizeof(val));
	if(val.tag == KeyValType_Section && val.cfg)
	{
		ConfigData cfg = view_as<ConfigData>(val.cfg);
		if(cfg.GetFloat("delayfor") < gameTime)
		{
			int flags = cfg.GetInt("flags");
			if((flags & MAG_SUMMON) && GetDeadCount(client, summonable, allies) && !summonable)
			{
			}
			else if((flags & MAG_PARTNER) && GetDeadCount(client, summonable, allies) && !allies)
			{
			}
			else if((flags & MAG_LASTLIFE) && boss.GetInt("livesleft", 1) != 1)
			{
			}
			else if((flags & MAG_GROUND) && !(GetEntityFlags(client) & FL_ONGROUND))
			{
			}
			else
			{
				float rage = GetBossCharge(boss, "0") + (refund ? boss.GetFloat("ragemin") : 0.0);
				float cost = cfg.GetFloat("cost");
				if(rage >= cost)
				{
					if(cfg.GetBool("consume", true))
					{
						SetBossCharge(boss, "0", rage - cost);
					}
					else if(refund)
					{
						SetBossCharge(boss, "0", rage);
					}
					
					cfg.SetFloat("delayfor", gameTime + cfg.GetFloat("cooldown"));
					
					int slot = GetSlot(cfg, "cast_high", GetSlot(cfg, "cast_low"));
					if(slot != NO_SLOT)
						FF2R_DoBossSlot(client, GetSlot(cfg, "cast_low", slot), slot);
					return true;
				}
				
				if(refund)
				{
					SetBossCharge(boss, "0", rage);
					refund = false;
				}
			}
		}
		
		if(refund)
			SetBossCharge(boss, "0", GetBossCharge(boss, "0") + boss.GetFloat("ragemin"));
		
		int slot = GetSlot(cfg, "nocast_high", GetSlot(cfg, "nocast_low"));
		if(slot != NO_SLOT)
		{
			FF2R_DoBossSlot(client, GetSlot(cfg, "nocast_low", slot), slot);
			return true;
		}
	}
	
	ClientCommand(client, "playgamesound " ... AMS_DENYUSE);
	return false;
}

static bool ChangeAbility(int client, BossData boss, ConfigData ability, ConfigData spells, SortedSnapshot snap, bool backwards)
{
	int length = snap.Length;
	if(length == 1)
		return false;
	
	if(backwards)
	{
		if(--HasAbility[client] < 1)
			HasAbility[client] = length;
	}
	else if(++HasAbility[client] > length)
	{
		HasAbility[client] = 1;
	}
	
	if(ability.GetInt("slot") == 0)
	{
		length = snap.KeyBufferSize(HasAbility[client] - 1) + 1;
		char[] key = new char[length];
		snap.GetKey(HasAbility[client] - 1, key, length);
		
		static PackVal val;
		spells.GetArray(key, val, sizeof(val));
		if(val.tag != KeyValType_Section || !val.cfg)
			return false;
		
		boss.SetFloat("ragemin", view_as<ConfigData>(val.cfg).GetFloat("cost"));
	}
	
	ClientCommand(client, "playgamesound " ... AMS_SWITCH);
	return true;
}

static bool GetDeadCount(int client, int &summonable, int &allies)
{
	if(summonable < 0 || allies < 0)
	{
		summonable = 0;
		allies = 0;
		
		int team1 = GetClientTeam(client);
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
				else if(team1 == team2 || team2 > view_as<int>(TFTeam_Spectator))
				{
					if(team1 == team2 || !IsPlayerAlive(i))
						summonable++;
				}
			}
		}
	}
	return true;
}

static void GetButtons(ConfigData ability, bool cycle, int &count, int button[4])
{
	if(count == -1)
	{
		count = 0;
		
		if(!cycle && ability.GetInt("slot") == 0)
			button[count++] = 0;
		
		if(ability.GetBool("altfire", false))
			button[count++] = 1;
		
		if(ability.GetBool("reload", true))
			button[count++] = 2;
		
		if(ability.GetBool("special", true))
			button[count++] = 3;
	}
}
