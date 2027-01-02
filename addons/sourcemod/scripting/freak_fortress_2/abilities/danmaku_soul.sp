/*
	"special_danmaku_soul": changes the boss's class and weapons during the round, with levels of difficulty
	"rage_danmaku_resupply": gives new ones of these weapons, and can raise the difficulty

	Goes in a plugin that has boss_config.sp, danmaku_records.sp, formula_parser.sp, player_count.sp and tf2items.sp

	void DanmakuSoul_PluginStart()
	void DanmakuSoul_PutInServer(int client)
	void DanmakuSoul_BossPrecached(BossData boss)
	void DanmakuSoul_BossCreated(int client, BossData boss, bool setup)
	void DanmakuSoul_BossEquipped(int client, bool weapons)
	void DanmakuSoul_BossRemoved(int client)
	void DanmakuSoul_Resupply(int client, const char[] name, AbilityData ability)
*/

#tryinclude <tf_ontakedamage>

#pragma semicolon 1
#pragma newdecls required

#if !defined __tf_ontakedamage_included
enum CritType
{
	CritType_None = 0,
	CritType_MiniCrit,
	CritType_Crit
};
#endif

static int CurrentDifficulty;
static int CurrentWave;
static Handle EquipBossTimer[MAXTF2PLAYERS];
static float CritDamageMulti[MAXTF2PLAYERS] = {1.0, ...};
static int RenderModelRef[MAXTF2PLAYERS] = {-1, ...};

void DanmakuSoul_PluginStart()
{
	HookEvent("player_death", OnSoulDeath, EventHookMode_Pre);
	HookEvent("teamplay_round_win", OnSoulRoundEnd, EventHookMode_Post);

	AddCommandListener(OnSoulSuicide, "explode");
	AddCommandListener(OnSoulSuicide, "kill");
	AddCommandListener(OnSoulSuicide, "spectate");
	AddCommandListener(OnSoulSuicide, "jointeam");
	AddCommandListener(OnSoulSuicide, "autoteam");
}

void DanmakuSoul_BossPrecached(BossData boss)
{
	AbilityData ability = boss.GetAbility("special_danmaku_soul");
	if(ability.IsMyPlugin())
	{
		ConfigData cfg = ability.GetSection("difficulty");
		if(cfg)
		{
			int tracker = cfg.GetInt("tracker");
			if(tracker)
			{
				char buffer[PLATFORM_MAX_PATH];
				boss.GetString("filename", buffer, sizeof(buffer));
				DanmakuRecords_CacheRank(buffer, tracker);
			}
		}
	}
}

void DanmakuSoul_BossCreated(int client, BossData boss, bool setup)
{
	AbilityData ability = boss.GetAbility("special_danmaku_soul");
	if(ability.IsMyPlugin())
	{
		CritDamageMulti[client] = ability.GetFloat("critmulti", 1.0);

		int difficulty;

		ConfigData cfg = ability.GetSection("difficulty");
		if(cfg)
		{
			char buffer[PLATFORM_MAX_PATH];
			boss.GetString("filename", buffer, sizeof(buffer));
			if(buffer[0])
			{
				if(setup)
				{
					int tracker = cfg.GetInt("tracker");
					if(tracker)
						DanmakuRecords_CacheRank(buffer, tracker, DBPrio_High);
				}
				else
				{
					DanmakuRecords_GetRank(buffer, difficulty);
				}
			}
		}

		if(!setup)
		{
			if(cfg)
			{
				difficulty += cfg.GetInt("basediff", 1);
				ChangeDifficulty(client, difficulty);
			}
			
			RemoveRenderMode(client, true);

			delete EquipBossTimer[client];
			EquipBossTimer[client] = CreateTimer(0.1, RequipTimer, client);
		}
	}
}

void DanmakuSoul_BossEquipped(int client, bool weapons)
{
	if(weapons)
	{
		BossData boss = FF2R_GetBossData(client);
		AbilityData ability = boss.GetAbility("special_danmaku_soul");
		if(ability.IsMyPlugin() && ability.GetInt("__currentdiff", -1) != -1)
		{
			RemoveRenderMode(client, true);
			
			delete EquipBossTimer[client];
			EquipBossTimer[client] = CreateTimer(0.1, RequipTimer, client);
		}
	}
}

void DanmakuSoul_BossRemoved(int client)
{
	RemoveRenderMode(client, false);
	
	CritDamageMulti[client] = 1.0;
	delete EquipBossTimer[client];
}

void DanmakuSoul_Resupply(int client, const char[] name, AbilityData ability)
{
	int difficulty = ability.GetInt("difficulty");
	if(difficulty)
	{
		AbilityData soul = FF2R_GetBossData(client).GetAbility("special_danmaku_soul");
		if(soul.IsMyPlugin())
			ChangeDifficulty(client, soul.GetInt("__currentdiff") + difficulty);
	}

	int length = strlen(name) + 2;
	char[] buffer = new char[length];
	ability.GetString("section", buffer, length, "weapons");
	EquipBoss(client, buffer);

	strcopy(buffer, length, name);
	ReplaceString(buffer, length, "rage_", "sound_", false);

	char classname[16];
	TF2Tools_GetClassName(TF2_GetPlayerClass(client), classname, sizeof(classname));
	FF2R_EmitBossSoundToAll(buffer, client, classname);

	float duration = ability.GetFloat("reequip");
	if(duration > 0.0)
	{
		delete EquipBossTimer[client];
		EquipBossTimer[client] = CreateTimer(duration, RequipTimer, client);
	}
}

// From "special_danmaku_waves", when a wave ends
public void FF2R_OnDanmakuResupply(int client)
{
	BossData boss = FF2R_GetBossData(client);
	AbilityData ability;
	if(boss && (ability = boss.GetAbility("special_danmaku_soul")) && ability.IsMyPlugin())
		EquipBoss(client);
}

void DanmakuSoul_PutInServer(int client)
{
	SDKHook(client, SDKHook_OnTakeDamage, OnSoulDamage);
}

// The forward below only exists with the plugin TFOnTakeDamage
static Action OnSoulDamage(int victim, int &attacker, int &inflictor, float &damage, int &damagetype, int &weapon, float damageForce[3], float damagePosition[3], int damagecustom)
{
	if(LibraryExists("tf_ontakedamage"))
		return Plugin_Continue;

	CritType crit = (damagetype & DMG_CRIT) ? CritType_Crit : CritType_None;
	return TF2_OnTakeDamage(victim, attacker, inflictor, damage, damagetype, weapon, damageForce, damagePosition, damagecustom, crit);
}

public Action TF2_OnTakeDamage(int victim, int &attacker, int &inflictor, float &damage, int &damagetype, int &weapon, float damageForce[3], float damagePosition[3], int damagecustom, CritType &critType)
{
	if(attacker > 0 && attacker <= MaxClients && (damagetype & DMG_CRIT) && CritDamageMulti[attacker] != 1.0)
	{
		damage *= CritDamageMulti[attacker];
		return Plugin_Changed;
	}
	
	return Plugin_Continue;
}

// No kill binds for tracker bosses
static Action OnSoulSuicide(int client, const char[] command, int args)
{
	if(client && IsClientInGame(client) && IsPlayerAlive(client))
	{
		BossData boss = FF2R_GetBossData(client);
		if(boss)
		{
			AbilityData ability = boss.GetAbility("special_danmaku_soul");
			if(ability.IsMyPlugin() && ability.GetInt("difficulty.tracker"))
				return Plugin_Handled;
		}
	}

	return Plugin_Continue;
}

static void OnSoulRoundEnd(Event event, const char[] namee, bool dontBroadcast)
{
	static ConVar CvarRankLose;
	if(!CvarRankLose)
		CvarRankLose = FindConVar("ff2_game_ranks_lose");

	int winner = event.GetInt("team");
	if(winner > TFTeam_Spectator)
	{
		float lose = (CvarRankLose ? CvarRankLose.FloatValue : 1.0);
		if(lose < 0.8)
			lose = 0.8;

		for(int client = 1; client <= MaxClients; client++)
		{
			if(IsClientInGame(client))
			{
				BossData boss = FF2R_GetBossData(client);
				AbilityData ability = boss.GetAbility("special_danmaku_soul");
				if(ability.IsMyPlugin())
				{
					ConfigData cfgDiff = ability.GetSection("difficulty");
					if(cfgDiff)
					{
						int tracker = cfgDiff.GetInt("tracker");
						if(tracker)
						{
							char name[64], message[64], map[64], buffer[PLATFORM_MAX_PATH];

							if(tracker > 1)
							{
								strcopy(buffer, sizeof(buffer), "_any");
							}
							else
							{
								GetCurrentMap(buffer, sizeof(buffer));
								GetMapDisplayName(buffer, map, sizeof(map));
								int pos = FindCharInString(map, '_');
								strcopy(map, sizeof(map), map[pos+1]);
								map[0] = CharToUpper(map[0]);
							}

							int change;
							int health, par;
							
							if(winner != GetClientTeam(client))
							{
								// Lost the round, increase by 1
								change = 1;
								strcopy(message, sizeof(message), "Danmaku Rank Increased");
							}
							else if(lose < 1.0)
							{
								// Only decrease if high health
								float maxhealth = float(boss.MaxHealth * boss.MaxLives);
								if(maxhealth < 1.0)
									maxhealth = 1.0;
								
								health = RoundToCeil((GetClientHealth(client) + (boss.MaxHealth * (boss.Lives - 1))) / maxhealth * 100.0);
								par = RoundToCeil((float(boss.MaxHealth * boss.MaxLives) * (1.0 - lose)) / maxhealth * 100.0);

								if(health >= par)
								{
									change = -1;
									strcopy(message, sizeof(message), "Danmaku Rank Decreased Score");
								}
								else
								{
									strcopy(message, sizeof(message), "Danmaku Rank Saved Score");
								}
							}
							else
							{
								change = -RoundToCeil(lose - 0.01);
								strcopy(message, sizeof(message), "Danmaku Rank Decreased");
							}

							if(tracker < 2)
								StrCat(message, sizeof(message), " Map");

							boss.GetString("filename", buffer, sizeof(buffer));

							if(change)
								DanmakuRecords_ChangeRank(buffer, tracker, change);
							
							int value;
							if(DanmakuRecords_GetRank(buffer, value))
							{
								IntToString(value + cfgDiff.GetInt("basediff", 1), name, sizeof(name));
								cfgDiff = cfgDiff.GetSection(name);

								if(cfgDiff)
								{
									for(int i = 1; i <= MaxClients; i++)
									{
										if(IsClientInGame(i) && !IsFakeClient(i))
										{
											int lang = GetClientLanguage(i);
											if(GetBossNameCfg(boss, name, sizeof(name), lang) && GetBossNameCfg(cfgDiff, buffer, sizeof(buffer), lang))
											{
												if(tracker < 2)
												{
													FPrintToChatEx(i, client, "%t", message, name, map, buffer, health, par);
												}
												else
												{
													FPrintToChatEx(i, client, "%t", message, name, buffer, health, par);
												}
											}
										}
									}
								}
							}
						}
					}
				}
			}
		}
	}
}

static Action OnSoulDeath(Event event, const char[] name, bool dontBroadcast)
{
	int victim = GetClientOfUserId(event.GetInt("userid"));
	if(victim && !(event.GetInt("death_flags") & TF_DEATHFLAG_DEADRINGER))
		RemoveRenderMode(victim, true);

	int attacker = GetClientOfUserId(event.GetInt("attacker"));
	if(!attacker || victim == attacker)
		return Plugin_Continue;
	
	BossData boss = FF2R_GetBossData(attacker);
	if(!boss)
		return Plugin_Continue;
	
	AbilityData ability = boss.GetAbility("special_danmaku_soul");
	if(!ability.IsMyPlugin())
		return Plugin_Continue;
	
	char buffer[64];

	if(event.GetInt("damagebits") & (DMG_CLUB|DMG_SLASH))
	{
		ability.GetString("killmelee", buffer, sizeof(buffer));
	}
	else
	{
		ability.GetString("killrange", buffer, sizeof(buffer));
	}

	if(buffer[0])
		event.SetString("weapon", buffer);
	
	event.SetString("weapon_logclassname", "special_danmaku_soul");

	float rage = ability.GetFloat("rageonkill");
	if(rage > 0.0)
	{
		float current = GetBossCharge(boss, "0");
		float maxrage = boss.RageMax;
		if(current < maxrage)
		{
			current += rage;
			if(current > maxrage)
				current = maxrage;
			
			SetBossCharge(boss, "0", current);
		}
	}
	return Plugin_Changed;
}

static int FindWave()
{
	for(int client = 1; client <= MaxClients; client++)
	{
		if(!IsClientInGame(client))
			continue;
		
		BossData boss = FF2R_GetBossData(client);
		AbilityData ability;
		if(boss && (ability = boss.GetAbility("special_danmaku_waves")))
			return ability.GetInt("__wave");
	}
	
	return 0;
}

static void Formula_Soul(const char[] var_name, int var_name_len, float &f, any data)
{
	if(CharToLower(var_name[0]) == 'n')
	{
		f = float(CountEnemies(data));
	}
	else if(CharToLower(var_name[0]) == 'd')
	{
		f = float(CurrentDifficulty);
	}
	else if(CharToLower(var_name[0]) == 'w')
	{
		f = float(CurrentWave);
	}
}

static void RemoveRenderMode(int client, bool models)
{
	if(RenderModelRef[client] != -1)
	{
		int entity = EntRefToEntIndex(RenderModelRef[client]);
		if(entity != -1)
			TF2Tools_RemoveWearable(client, entity);
		
		if(models)
		{
			BossData boss = FF2R_GetBossData(client);
			if(boss)
			{
				char model[PLATFORM_MAX_PATH];
				boss.GetString("model", model, sizeof(model));
				if(model[0])
				{
					SetVariantString(model);
					AcceptEntityInput(client, "SetCustomModelWithClassAnimations");
				}
			}
		}

		SetEntityRenderFx(client, RENDERFX_NONE);
		RenderModelRef[client] = -1;
	}
}

static void ChangeDifficulty(int client, int changediff)
{
	BossData boss = FF2R_GetBossData(client);
	AbilityData ability = boss.GetAbility("special_danmaku_soul");

	int newdiff = changediff;
	if(newdiff < 0)
		newdiff = 0;
	
	int difficulty = ability.GetInt("__currentdiff", -1);
	if(difficulty != newdiff)
	{
		ConfigData cfg = ability.GetSection("difficulty");
		if(cfg)
		{
			char name[64];

			// difficulty.1
			for(int a = newdiff; a >= 0; a--)
			{
				IntToString(a, name, sizeof(name));
				ConfigData cfgDiff = cfg.GetSection(name);
				if(cfgDiff)
				{
					if(difficulty != a)
					{
						ability.SetInt("__currentdiff", a);

						char buffer[256];
						for(int i = 1; i <= MaxClients; i++)
						{
							if(IsClientInGame(i) && !IsFakeClient(i))
							{
								int lang = GetClientLanguage(i);
								if(GetBossNameCfg(boss, name, sizeof(name), lang) && GetBossNameCfg(cfgDiff, buffer, sizeof(buffer), lang))
								{
									SetGlobalTransTarget(i);
									Format(buffer, sizeof(buffer), "%t", difficulty == -1 ? "Danmaku Difficulty Set" : (a > difficulty) ? "Danmaku Difficulty Increased" : "Danmaku Difficulty Decreased", name, buffer);
									FPrintToChatEx(i, client, buffer);

									CRemoveTags(buffer, sizeof(buffer));

									if(difficulty == -1)
									{
										DataPack pack;
										CreateDataTimer(2.5, DelayedGameText, pack, TIMER_FLAG_NO_MAPCHANGE);
										pack.WriteCell(GetClientUserId(i));
										pack.WriteString(buffer);
									}
									else
									{
										ShowGameText(i, "ico_notify_on_fire", 0, buffer);
									}
								}
							}
						}

						if(difficulty == -1)
						{
							float health = cfgDiff.GetFloat("health", 1.0);
							if(health != 1.0)
							{
								int maxhealth = RoundFloat(boss.MaxHealth * health);
								boss.MaxHealth = maxhealth;
								SetEntityHealth(client, maxhealth);
								FF2R_UpdateBossAttributes(client);
							}
						}
						else
						{
							FF2R_EmitBossSoundToAll("sound_danmaku_difficulty", client);
						}
					}

					return;
				}
			}
		}
	}
}

static Action DelayedGameText(Handle timer, DataPack pack)
{
	pack.Reset();
	int client = GetClientOfUserId(pack.ReadCell());
	if(client)
	{
		char buffer[256];
		pack.ReadString(buffer, sizeof(buffer));
		ShowGameText(client, "ico_notify_on_fire", 0, buffer);
	}

	return Plugin_Continue;
}

static Action RequipTimer(Handle timer, int client)
{
	EquipBossTimer[client] = null;
	if(IsPlayerAlive(client))
		EquipBoss(client, _, false);
	
	return Plugin_Continue;
}

static void EquipBoss(int client, const char[] section = "", bool dissolve = true)
{
	BossData boss = FF2R_GetBossData(client);
	AbilityData ability = boss.GetAbility("special_danmaku_soul");

	if(dissolve && ability.GetBool("projectiles", true))
		DissolveProjectiles(client);

	CurrentDifficulty = ability.GetInt("__currentdiff");
	CurrentWave = FindWave();
	char classname[32], buffer[PLATFORM_MAX_PATH];
	
	ConfigData cfg = ability.GetSection("classes");
	if(cfg)
	{
		StringMapSnapshot snap = cfg.Snapshot();
		int length = snap.Length;
		if(length)
		{
			snap.GetKey(GetURandomInt() % length, classname, sizeof(classname));
			TFClassType class = TF2Tools_GetClass(classname);
			if(class != TF2_GetPlayerClass(client))
			{
				TF2_SetPlayerClass(client, class, false, false);
				FF2R_UpdateBossAttributes(client);

				cfg.GetString(classname, buffer, sizeof(buffer));
				if(strlen(buffer) > 4)
				{
					SetVariantString(buffer);
					AcceptEntityInput(client, "SetCustomModelWithClassAnimations");
				}
				else
				{
					if(!IsValidEntity(RenderModelRef[client]))
					{
						GetClientModel(client, buffer, sizeof(buffer));
						if(buffer[0])
						{
							// Apply a fake playermodel
							static WeaponData data;
							if(data.Index == 0)
								data.Setup("tf_wearable", -1);

							data.Worldmodel = PrecacheModel(buffer);
							int wearable = TF2Items_CreateFromStruct(client, data);
							if(wearable != -1)
							{
								SetEntityModel(wearable, buffer);
								SetEntityRenderFx(client, RENDERFX_FADE_FAST);
								RenderModelRef[client] = EntIndexToEntRef(wearable);
							}
						}
					}

					SetVariantString(NULL_STRING);
					AcceptEntityInput(client, "SetCustomModelWithClassAnimations");
				}
			}
		}

		delete snap;
	}

	cfg = ability.GetSection(section[0] ? section : "weapons");
	if(!cfg && section[0])
		cfg = ability.GetSection("weapons");
	
	if(cfg)
	{
		ConfigData cfgDiff = ability.GetSection("difficulty");
		if(cfgDiff)
		{
			// difficulty.1
			IntToString(CurrentDifficulty, buffer, sizeof(buffer));
			cfgDiff = cfgDiff.GetSection(buffer);
		}
		
		TF2_RemoveAllItems(client);

		if(!classname[0])
			TF2Tools_GetClassName(TF2_GetPlayerClass(client), classname, sizeof(classname));

		bool equip = true;
		SortedSnapshot snapSlots = CreateSortedSnapshot(cfg);
		int lengthSlots = snapSlots.Length;
		for(int a; a < lengthSlots; a++)
		{
			snapSlots.GetKey(a, buffer, sizeof(buffer));

			// weapons.1
			ConfigData cfgSlot = cfg.GetSection(buffer);
			if(cfgSlot)
			{
				// weapons.1.medic
				ConfigData cfgWeapon = cfgSlot.GetSection(classname);

				if(!cfgWeapon)
				{
					StringMapSnapshot snap = cfgSlot.Snapshot();
					int length = snap.Length;
					if(length)
					{
						snap.GetKey(GetURandomInt() % length, buffer, sizeof(buffer));
						cfgWeapon = cfgSlot.GetSection(buffer);
					}

					delete snap;
				}

				if(cfgWeapon)
				{
					ArrayList cfgs = new ArrayList();
					cfgs.Push(cfgWeapon);

					static WeaponData data;
					TF2Items_StructFromCfg(data, "", cfgWeapon, true, equip, Formula_Soul);

					if(cfgDiff)
					{
						// difficulty.1.tf_weapon
						ConfigData cfgMods = cfgDiff.GetSection(data.Classname);
						if(!cfgMods)
						{
							IntToString(data.Index, buffer, sizeof(buffer));
							cfgMods = cfgDiff.GetSection(buffer);
						}

						if(cfgMods)
						{
							cfgs.Push(cfgMods);
							TF2Items_StructFromCfg(data, data.Classname, cfgMods, false, equip, Formula_Soul);
						}
					}

					TF2Items_CreateFromStruct(client, data, cfgs);
					delete cfgs;
					equip = data.Equip;
				}
			}
		}

		delete snapSlots;
	}
}

static void DissolveProjectiles(int owner)
{
	int dissolver = CreateEntityByName("env_entity_dissolver");
	if(dissolver != -1)
	{
		DispatchKeyValue(dissolver, "dissolvetype", "3");
		DispatchKeyValue(dissolver, "magnitude", "1");
		DispatchKeyValue(dissolver, "target", "blitzedfromthestart");

		int entity = -1;
		while((entity = FindEntityByClassname(entity, "tf_proj*")) != -1)
		{
			if(GetEntPropEnt(entity, Prop_Send, "m_hOwnerEntity") == owner)
				DispatchKeyValue(entity, "targetname", "blitzedfromthestart");
		}

		AcceptEntityInput(dissolver, "Dissolve");
		AcceptEntityInput(dissolver, "Kill");
	}
}

static void ShowGameText(int client, const char[] icon = "leaderboard_streak", int color = 0, const char[] buffer, any ...)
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
		
		bf.WriteString(message);
		bf.WriteString(icon);
		bf.WriteByte(color);
		EndMessage();
	}
}

static void FPrintToChatEx(int client, int author, const char[] message, any ...)
{
	CCheckTrie();
	char buffer[MAX_BUFFER_LENGTH], buffer2[MAX_BUFFER_LENGTH];
	SetGlobalTransTarget(client);
	Format(buffer, sizeof(buffer), "\x01%t%s", "Prefix", message);
	VFormat(buffer2, sizeof(buffer2), buffer, 4);
	CReplaceColorCodes(buffer2, author);
	CSendMessage(client, buffer2, author);
}
