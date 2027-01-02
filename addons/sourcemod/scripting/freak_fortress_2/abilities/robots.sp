/*
	What Mann vs. Machine robots have:
	"special_robot": robot sounds, and announcing who arrives
	"special_announcer": the Mann vs. Machine announcer
	"special_bomb_point": a bomb that has to be carried to the control point
	"special_minion_master": hits its own minions to get rage back, and stuns them when it dies
	"special_mvm_teleporter": minions spawn at the teleporter of an Engineer

	They are in one file because the announcer tells what happens to the others.
	Goes in a plugin that has boss_config.sp, tf2attributes.sp, morecolors and the optional native FF2_SetClientGlow

	void Robots_PluginStart()
	void Robots_MapStart()
	void Robots_MapEnd()
	void Robots_BossCreated(int client, BossData boss)
	void Robots_BossEquipped(int client, BossData boss, bool weapons)
	void Robots_BossRemoved(int client)
	void Robots_EntityCreated(int entity, const char[] classname)
	void Robots_ConditionRemoved(int client, TFCond condition)
*/

#pragma semicolon 1
#pragma newdecls required

enum
{
	Announce_Engineer,
	Announce_EngineerDead,
	Announce_Spy,
	Announce_SpyDead,
	Announce_SentryBuster,
	Announce_Destruction,
	Announce_BombReset,
	Announce_BombEntered,
	Announce_BombNearby,
	Announce_ControlPoint,
	Announce_Death,
	Announce_Win,
	Announce_Lose,

	Announce_MAX
}

static const char BotClassNames[][] =
{
	"",
	"scout",
	"sniper",
	"soldier",
	"demoman",
	"medic",
	"heavy",
	"pyro",
	"spy",
	"engineer"
};

static const char LoopingSounds[][] =
{
	"MVM.SentryBusterLoop",
	"MVM.GiantScoutLoop",
	"",
	"MVM.GiantSoldierLoop",
	"MVM.GiantDemomanLoop",
	"",
	"MVM.GiantHeavyLoop",
	"MVM.GiantPyroLoop",
	"",
	""
};

static const char EngineerSounds[][] =
{
	"another01",
	"another02",
	"arrive01",
	"arrive02",
	"arrive03",
	"dead_notele01",
	"dead_notele02",
	"dead_notele03",
	"dead_tele01",
	"dead_tele02"
};

static const char LoopingRawSounds[][] =
{
	"mvm/sentrybuster/mvm_sentrybuster_loop.wav",
	"mvm/giant_scout/giant_scout_loop.wav",
	"",
	"mvm/giant_soldier/giant_soldier_loop.wav",
	"mvm/giant_demoman/giant_demoman_loop.wav",
	"",
	")mvm/giant_heavy/giant_heavy_loop.wav",
	"mvm/giant_pyro/giant_pyro_loop.wav",
	"",
	""
};

static ConVar CvarFriendlyFire;
static ConVar CvarTags;

static int RobotSounds[MAXTF2PLAYERS];
static int RobotVIP[MAXTF2PLAYERS];
static Handle RobotRemoveTimer[MAXTF2PLAYERS];
static int PlayingRobotLoop[MAXTF2PLAYERS] = {-1, ...};
static bool Teleporters[MAXTF2PLAYERS];
static ArrayList TeleporterList;
static int BombEnabled[TFTeam_MAXLimit];
static int BombRef = -1;
static int BombCarrier;
static int BombLevel;
static float BombNextAt;
static Handle BombTimer;
static int PointsCapping;
static int TheAnnouncer = -1;
static bool AnnouncedBefore[Announce_MAX];
static Handle AnnounceTimer;
static ArrayList AnnounceList;

void Robots_PluginStart()
{
	CvarFriendlyFire = FindConVar("mp_friendlyfire");
	CvarTags = FindConVar("sv_tags");
	
	AddNormalSoundHook(OnRobotSound);

	HookEvent("player_death", OnRobotDeath, EventHookMode_Pre);
	HookEvent("post_inventory_application", OnInventoryApplication, EventHookMode_Post);
	HookEvent("teamplay_flag_event", OnFlagEvent, EventHookMode_Pre);
	HookEvent("teamplay_round_win", OnRobotRoundEnd, EventHookMode_Post);
}

void Robots_MapStart()
{
	PrecacheModel("models/props_td/atom_bomb.mdl");
	
	PrecacheScriptSound("MVM.BotStep");
	PrecacheScriptSound("MVM.GiantScoutStep");
	PrecacheScriptSound("MVM.GiantSoldierStep");
	PrecacheScriptSound("MVM.GiantPyroStep");
	PrecacheScriptSound("MVM.GiantDemomanStep");
	PrecacheScriptSound("MVM.GiantHeavyStep");
	PrecacheScriptSound("MVM.FallDamageBots");
	PrecacheScriptSound("MVM.GiantCommonExplodes");
	PrecacheScriptSound("MVM.GiantHeavyExplodes");

	PrecacheScriptSound("MVM.SentryBusterIntro");
	PrecacheScriptSound("MVM.SentryBusterStep");

	PrecacheScriptSound("MVM.Robot_Teleporter_Deliver");
	PrecacheScriptSound("MVM.BombExplodes");
	PrecacheScriptSound("MVM.BombWarning");
	PrecacheScriptSound("MVM.Warning");
	PrecacheScriptSound("Announcer.MVM_Another_Engineer_Teleport_Spawned");
	PrecacheScriptSound("Announcer.MVM_First_Engineer_Teleport_Spawned");
	PrecacheScriptSound("Announcer.MVM_An_Engineer_Bot_Is_Dead_But_Not_Teleporter");
	PrecacheScriptSound("Announcer.MVM_An_Engineer_Bot_Is_Dead");
	PrecacheScriptSound("Announcer.MVM_Spy_Alert");
	PrecacheScriptSound("Announcer.mvm_spybot_death_all");
	PrecacheScriptSound("Announcer.MVM_Sentry_Buster_Alert_Another");
	PrecacheScriptSound("Announcer.MVM_Sentry_Buster_Alert");
	PrecacheScriptSound("Announcer.MVM_General_Destruction");
	PrecacheScriptSound("Announcer.MVM_Bomb_Reset");
	PrecacheScriptSound("Announcer.MVM_Bomb_Alert_Entered");
	PrecacheScriptSound("Announcer.MVM_Bomb_Alert_Near_Hatch");
	PrecacheScriptSound("Announcer.MVM_All_Dead");
	PrecacheScriptSound("Announcer.MVM_Final_Wave_End");
	PrecacheScriptSound("Announcer.MVM_Game_Over_Loss");

	char buffer[PLATFORM_MAX_PATH];
	for(int i; i < sizeof(EngineerSounds); i++)
	{
		FormatEx(buffer, sizeof(buffer), "vo/announcer_mvm_engbot_%s.mp3", EngineerSounds[i]);
		PrecacheSound(buffer);
	}

	for(int i; i < sizeof(LoopingSounds); i++)
	{
		if(LoopingSounds[i][0])
			PrecacheScriptSound(LoopingSounds[i]);
	}
}

void Robots_MapEnd()
{
	OnRobotRoundEnd(null, NULL_STRING, false);
}

void Robots_BossCreated(int client, BossData boss)
{
	if(FF2R_GetGamemodeType() == 2)
	{
		int team = GetClientTeam(client);

		if(!BombEnabled[team])
		{
			AbilityData ability = boss.GetAbility("special_bomb_point");
			if(ability.IsMyPlugin())
			{
				if(!BombEnabled[0] && !BombEnabled[1] && !BombEnabled[2] && !BombEnabled[3])
					HookEntityOutput("tf_logic_arena", "OnCapEnabled", OnCapEnabled);
				
				BombEnabled[team] = ability.GetBool("minions") ? 2 : 1;
			}
		}

		if(TheAnnouncer == -1)
		{
			AbilityData ability = boss.GetAbility("special_announcer");
			if(ability.IsMyPlugin())
			{
				TheAnnouncer = team;
			}
		}
	}

	if(!Teleporters[client])
	{
		AbilityData ability = boss.GetAbility("special_mvm_teleporter");
		if(ability.IsMyPlugin())
		{
			Teleporters[client] = true;

			if(!TeleporterList)
				TeleporterList = new ArrayList();
		}
	}
}

void Robots_BossEquipped(int client, BossData boss, bool weapons)
{
	if((RobotRemoveTimer[client] || !RobotSounds[client]) && weapons)
	{
		AbilityData ability = boss.GetAbility("special_robot");
		if(ability.IsMyPlugin())
		{
			StopRobotSound(client);
			RobotSounds[client] = ability.GetInt("giant") + 1;
			RobotVIP[client] = ability.GetInt("vip");
			delete RobotRemoveTimer[client];
			SDKHook(client, SDKHook_TraceAttack, OnTraceAttack);

			if(RobotSounds[client] == 3)
			{
				PlayingRobotLoop[client] = 0;
				EmitGameSoundToAll(LoopingSounds[0], client);
			}
			else if(RobotSounds[client] == 2)
			{
				int class = view_as<int>(TF2_GetPlayerClass(client));
				if(LoopingSounds[class][0])
				{
					PlayingRobotLoop[client] = class;
					EmitGameSoundToAll(LoopingSounds[class], client);
				}

				SetEntPropFloat(client, Prop_Send, "m_flRageMeter", 100.0);
			}
			else
			{
				SetEntPropFloat(client, Prop_Send, "m_flRageMeter", 90.0);
			}

			if(RobotSounds[client] > 1)
				FF2_SetClientGlow(client, 0.0, 999.0);

			switch(RobotVIP[client])
			{
				case 1:
				{
					RequestAnnouncement(Announce_Engineer);
				}
				case 2:
				{
					RequestAnnouncement(Announce_Spy);
				}
				case 3:
				{
					RequestAnnouncement(Announce_SentryBuster);
				}
				case 4:
				{
					int maxhealth = boss.GetInt("maxhealth");
					if(maxhealth < 1)
						maxhealth = GetClientHealth(client);
					
					int maxlives = boss.GetInt("lives", 1);
					int team = GetClientTeam(client);

					EmitGameSoundToAll("MVM.TankStart");

					char buffer[256];

					int leader;
					int count;
					int[] targets = new int[MaxClients];
					for(int target = 1; target <= MaxClients; target++)
					{
						if(IsClientInGame(target) && !IsFakeClient(target))
						{
							SetGlobalTransTarget(target);
							GetBossNameCfg(boss, buffer, sizeof(buffer), GetClientLanguage(target));

							if(maxlives > 1)
							{
								Format(buffer, sizeof(buffer), "%t", "Boss Spawned As Lives", client, buffer, maxhealth, maxlives);
							}
							else
							{
								Format(buffer, sizeof(buffer), "%t", "Boss Spawned As", client, buffer, maxhealth);
							}

							FPrintToChatEx(target, client, buffer);
							CRemoveTags(buffer, sizeof(buffer));
							ShowGameText(target, "ico_notify_on_fire", team, buffer);

							if(GetClientTeam(target) == team)
							{
								if(!leader && client != target && !FF2R_GetClientMinion(target) && FF2R_GetBossData(target))
									leader = target;
							}

							targets[count++] = target;
						}
					}

					if(leader)
						FF2R_EmitBossSound(targets, count, "sound_mega_spawn", leader);
				}
			}
		}
	}
}

void Robots_BossRemoved(int client)
{
	Teleporters[client] = false;

	// Intentionally leak, used for non-boss minions
	if(!IsPlayerAlive(client))
		StopRobotSound(client);
}

void Robots_EntityCreated(int entity, const char[] classname)
{
	if(TeleporterList)
	{
		if(!StrContains(classname, "obj_teleporter", false))
			SDKHook(entity, SDKHook_SpawnPost, OnTeleporterSpawn);
	}
}

void Robots_ConditionRemoved(int client, TFCond condition)
{
	if(condition == TFCond_DisguisedAsDispenser)
	{
		if(TeleporterList && FF2R_GetClientMinion(client) && !FF2R_GetBossData(client))
		{
			int length = TeleporterList.Length;
			if(length > 0)
			{
				int entity = TeleporterList.Get(GetURandomInt() % length);
				
				float pos[3];
				GetEntPropVector(entity, Prop_Data, "m_vecOrigin", pos);
				pos[2] += 8.0;
				TeleportEntity(client, pos);
				SetEntProp(client, Prop_Send, "m_bDucked", 1);
				SetEntityFlags(client, GetEntityFlags(client)|FL_DUCKING);

				TF2Tools_RemoveCondition(client, TFCond_MegaHeal);
				TF2Tools_RemoveCondition(client, TFCond_UberchargedOnTakeDamage);
				EmitGameSoundToClient(client, "MVM.Robot_Teleporter_Deliver");
			}
		}
	}
}

static Action OnRobotDeath(Event event, const char[] name, bool dontBroadcast)
{
	int userid = event.GetInt("userid");
	int victim = GetClientOfUserId(userid);
	if(victim)
	{
		if(RobotSounds[victim] == 2)
		{
			if(TF2_GetPlayerClass(victim) == TFClass_Heavy)
			{
				EmitGameSoundToAll("MVM.GiantHeavyExplodes");
			}
			else
			{
				EmitGameSoundToAll("MVM.GiantCommonExplodes");
			}

			int attacker = GetClientOfUserId(event.GetInt("attacker"));
			if(attacker)
				ReactConcept(attacker, "TLK_MVM_GIANT_KILLED");
		}

		int team = GetClientTeam(victim);

		if(TheAnnouncer != team)
			RequestAnnouncement(Announce_Death, 1.25);

		if(!(event.GetInt("death_flags") & TF_DEATHFLAG_DEADRINGER))
		{
			// Announce dead class group
			if(TheAnnouncer != -1 && RobotVIP[victim])
			{
				bool foundOthers;
				
				for(int target = 1; target <= MaxClients; target++)
				{
					if(victim != target && RobotVIP[victim] == RobotVIP[target] && IsClientInGame(target) && IsPlayerAlive(target))
					{
						foundOthers = true;
						break;
					}
				}

				if(!foundOthers)
				{
					switch(RobotVIP[victim])
					{
						case 1:
							RequestAnnouncement(Announce_EngineerDead);
						
						case 2:
							RequestAnnouncement(Announce_SpyDead);
					}
				}
			}

			StopRobotSound(victim);

			// Transfer building ownership to the minion master
			for(int target = 1; target <= MaxClients; target++)
			{
				if(IsClientInGame(target) && IsPlayerAlive(target) && team == GetClientTeam(target))
				{
					BossData boss = FF2R_GetBossData(target);
					if(boss)
					{
						AbilityData ability = boss.GetAbility("special_minion_master");
						if(ability.IsMyPlugin())
						{
							int entity = -1;
							while((entity=FindEntityByClassname(entity, "obj_*")) != -1)
							{
								if(GetEntPropEnt(entity, Prop_Send, "m_hBuilder") == victim)
									SetEntPropEnt(entity, Prop_Send, "m_hBuilder", target);
							}

							break;
						}
					}
				}
			}

			BossData boss = FF2R_GetBossData(victim);
			if(boss)
			{
				// Stun minions on death
				AbilityData ability = boss.GetAbility("special_minion_master");
				if(ability.IsMyPlugin())
				{
					float stun = ability.GetFloat("stun on death");
					if(stun > 0.0)
					{
						for(int target = 1; target <= MaxClients; target++)
						{
							if(IsClientInGame(target) && IsPlayerAlive(target) && team == GetClientTeam(target) && FF2R_GetClientMinion(target))
								TF2Tools_StunPlayer(target, stun, 1.0, TF_STUNFLAGS_NORMALBONK);
						}
					}
				}

				if(!FF2R_GetClientMinion(victim) && TheAnnouncer == team)
				{
					RequestAnnouncement(Announce_Destruction);
					ReactConceptEnemy(team, "TLK_MVM_TAUNT");
				}
			}
		}
	}

	return Plugin_Continue;
}

static void OnInventoryApplication(Event event, const char[] name, bool dontBroadcast)
{
	int client = GetClientOfUserId(event.GetInt("userid"));
	if(client)
	{
		// Disable robot sounds (if leaked)
		StopRobotSound(client);
	}
}

static Action OnFlagEvent(Event event, const char[] name, bool dontBroadcast)
{
	if(IsValidEntity(BombRef))
	{
		event.BroadcastDisabled = true;
		return Plugin_Changed;
	}
	
	return Plugin_Continue;
}

static void OnRobotRoundEnd(Event event, const char[] name, bool dontBroadcast)
{
	delete TeleporterList;

	for(int i; i < sizeof(AnnouncedBefore); i++)
	{
		AnnouncedBefore[i] = false;
	}

	for(int i; i < sizeof(BombEnabled); i++)
	{
		BombEnabled[i] = 0;
	}

	if(event && TheAnnouncer != -1)
	{
		RequestAnnouncement(event.GetInt("team") == (TheAnnouncer == 3 ? 2 : 3) ? Announce_Win : Announce_Lose, 6.0, true);
	}

	if(IsValidEntity(BombRef) && BombCarrier)
	{
		Attrib_Remove(BombCarrier, "move speed penalty", 54);
		Attrib_Remove(BombCarrier, "increase player capture value", 68);

		// Explode the bomb on win
		if(event && event.GetInt("winreason") == 1)
		{
			float pos[3];
			GetEntPropVector(BombCarrier, Prop_Send, "m_vecOrigin", pos);
			TE_Particle("mvm_hatch_destroy", pos);
			EmitGameSoundToAll("MVM.BombExplodes", BombCarrier);
			ForcePlayerSuicide(BombCarrier);
		}

		RemoveEntity(BombRef);
	}
}

static Action OnRobotSound(int clients[MAXPLAYERS], int &numClients, char sample[PLATFORM_MAX_PATH], int &entity, int &channel, float &volume, int &level, int &pitch, int &flags, char soundEntry[PLATFORM_MAX_PATH], int &seed)
{
	if(entity > 0 && entity <= MaxClients)
	{
		if(!IsClientInGame(entity))	// A sound can come from a player who just left
			return Plugin_Continue;
		
		int client = entity;
		if(TF2_IsPlayerInCondition(entity, TFCond_Disguised))
		{
			for(int i; i < numClients; i++)
			{
				if(clients[i] == entity)	// Get the sound from the Spy/enemies to avoid teammates hearing it
				{
					client = GetEntPropEnt(entity, Prop_Send, "m_hDisguiseTarget");
					if(client == -1 || view_as<TFClassType>(GetEntProp(entity, Prop_Send, "m_nDisguiseClass")) != TF2_GetPlayerClass(client))
						client = entity;
					
					break;
				}
			}
		}

		if(RobotSounds[client])
		{
			TFClassType class = TF2_GetPlayerClass(client);
			
			if(StrContains(sample, "mvm/", false) != -1)
			{
			}
			else if(StrContains(sample, "vo/", false) != -1)
			{
				if(RobotSounds[client] == 3)
					return Plugin_Stop;
				
				static char buffer[PLATFORM_MAX_PATH];
				if(RobotSounds[client] == 2 && class != TFClass_Sniper && class != TFClass_Engineer && class != TFClass_Medic && class != TFClass_Spy)
				{
					ReplaceString(sample, sizeof(sample), "vo/", "vo/mvm/mght/", false);
					Format(buffer, sizeof(buffer), "%s_mvm_m", BotClassNames[view_as<int>(class)]);
				}
				else
				{
					ReplaceString(sample, sizeof(sample), "vo/", "vo/mvm/norm/", false);
					Format(buffer, sizeof(buffer), "%s_mvm", BotClassNames[view_as<int>(class)]);
				}
				
				ReplaceString(sample, sizeof(sample), BotClassNames[view_as<int>(class)], buffer);
				
				Format(buffer, sizeof(buffer), "sound/%s", sample);
				if(FileExists(buffer, true))
				{
					PrecacheSound(sample);
					return Plugin_Changed;
				}
			}
			else if(StrContains(sample, "player/footsteps/", false) != -1)
			{
				if(RobotSounds[client] == 3)
				{
					EmitGameSoundToAll("MVM.SentryBusterStep", entity, flags);
					return Plugin_Stop;
				}

				if(RobotSounds[client] == 2)
				{
					switch(class)
					{
						case TFClass_Scout:
						{
							EmitGameSoundToAll("MVM.GiantScoutStep", entity, flags);
							return Plugin_Stop;
						}
						case TFClass_Soldier:
						{
							EmitGameSoundToAll("MVM.GiantSoldierStep", entity, flags);
							return Plugin_Stop;
						}
						case TFClass_Pyro:
						{
							EmitGameSoundToAll("MVM.GiantPyroStep", entity, flags);
							return Plugin_Stop;
						}
						case TFClass_DemoMan:
						{
							EmitGameSoundToAll("MVM.GiantDemomanStep", entity, flags);
							return Plugin_Stop;
						}
						case TFClass_Heavy:
						{
							EmitGameSoundToAll("MVM.GiantHeavyStep", entity, flags);
							return Plugin_Stop;
						}
					}
				}

				if(class != TFClass_Medic)
					EmitGameSoundToAll("MVM.BotStep", entity, flags);
				
				return Plugin_Stop;
			}
			else if(StrContains(sample, "player/pl_fallpain.wav", false) != -1)
			{
				EmitGameSoundToAll("MVM.FallDamageBots", entity, flags);
				return Plugin_Stop;
			}
		}
	}
	else if(!StrContains(sample, "vo/intel_", false))
	{
		if(IsValidEntity(BombRef))
			return Plugin_Stop;
	}

	return Plugin_Continue;
}

static Action OnTraceAttack(int victim, int &attacker, int &inflictor, float &damage, int &damagetype, int &ammotype, int hitbox, int hitgroup)
{
	if(attacker > 0 && attacker <= MaxClients && GetClientTeam(victim) == GetClientTeam(attacker) && !CvarFriendlyFire.BoolValue)
	{
		if(victim != BombCarrier)
		{
			// Can only effect non-boss minions (including bomb carriers)
			if(RobotVIP[victim] > 2 || !FF2R_GetClientMinion(victim))
				return Plugin_Continue;
		}

		BossData boss = FF2R_GetBossData(attacker);
		if(boss)
		{
			AbilityData ability = boss.GetAbility("special_minion_master");
			if(ability.IsMyPlugin())
			{
				BossData minion = FF2R_GetBossData(victim);
				if(minion)
				{
					float refund = ability.GetFloat("boss refund");
					if(refund > 0.0)
					{
						if(ability.GetBool("refund by health", false))
						{
							int maxhealth = minion.GetInt("maxhealth");
							int health = GetClientHealth(victim) + maxhealth * (minion.GetInt("livesleft", 1) - 1);
							maxhealth *= minion.GetInt("lives", 1);
							
							if(maxhealth > 0 && health < maxhealth)
								refund *= float(health > 0 ? health : 0) / float(maxhealth);
						}
						
						SetBossCharge(boss, "0", GetBossCharge(boss, "0") + refund);
						PrintHintText(attacker, "%t", "Gray Mann Refund", RoundFloat(refund));
					}
				}

				int weapon = GetEntPropEnt(attacker, Prop_Send, "m_hActiveWeapon");

				int fflags = CvarFriendlyFire.Flags;
				CvarFriendlyFire.Flags = fflags & ~FCVAR_NOTIFY;

				int tflags = CvarTags.Flags;
				CvarTags.Flags = tflags & ~FCVAR_NOTIFY;
				
				CvarFriendlyFire.BoolValue = true;
				SDKHooks_TakeDamage(victim, inflictor, attacker, 3333.0, DMG_CRIT, weapon);
				CvarFriendlyFire.BoolValue = false;

				CvarFriendlyFire.Flags = fflags;
				CvarTags.Flags = tflags;

				FakeClientCommand(victim, "kill");
			}
		}
	}
	
	return Plugin_Continue;
}

static void OnCapEnabled(const char[] output, int caller, int activator, float delay)
{
	UnhookEntityOutput("tf_logic_arena", "OnCapEnabled", OnCapEnabled);
	if(BombEnabled[0] || BombEnabled[1] || BombEnabled[2] || BombEnabled[3])
	{
		if(!IsValidEntity(BombRef))
		{
			static float pos[3];

			RequestAnnouncement(Announce_BombEntered);

			int entity = -1;
			while((entity=FindEntityByClassname(entity, "func_respawnroom")) != -1)
			{
				AcceptEntityInput(entity, "Kill");
			}

			int count;
			int boss;
			int[] targets = new int[MaxClients];
			for(int client = 1; client <= MaxClients; client++)
			{
				if(IsClientInGame(client))
				{
					StopSound(client, 7, "vo/announcer_AM_CapEnabled01.mp3");
					StopSound(client, 7, "vo/announcer_AM_CapEnabled02.mp3");
					StopSound(client, 7, "vo/announcer_AM_CapEnabled03.mp3");
					StopSound(client, 7, "vo/announcer_AM_CapEnabled04.mp3");

					if(IsPlayerAlive(client))
					{
						ShowGameText(client, "ico_notify_flag_moving_alt", _, "%t", "Gray Mann Bomb Spawned");

						// Backup spawn position
						if(GetEntityFlags(client) & FL_ONGROUND)
							GetEntPropVector(client, Prop_Send, "m_vecOrigin", pos);
						
						if(!boss && FF2R_GetBossData(client) && BombEnabled[GetClientTeam(client)])
							boss = client;
						
						if(OnBombTouch(0, client) == Plugin_Continue)
							targets[count++] = client;
					}
				}
			}

			if(count)
			{
				int target = targets[GetURandomInt() % count];
				GetEntPropVector(target, Prop_Send, "m_vecOrigin", pos);

				if(boss)
					FF2R_EmitBossSound(targets, count, "sound_bomb_spawn", boss);
			}

			ReactConceptEnemy(-1, "TLK_MVM_FIRST_BOMB_PICKUP");

			BombRef = CreateEntityByName("item_teamflag");
			if(BombRef != -1)
			{
				TeleportEntity(BombRef, pos, NULL_VECTOR, NULL_VECTOR);
				DispatchKeyValue(BombRef, "Angles", "0 0 0");
				DispatchKeyValue(BombRef, "TeamNum", (BombEnabled[0] || BombEnabled[1] || BombEnabled[2]) ? ((BombEnabled[0] || BombEnabled[1] || BombEnabled[3]) ? "0" : "2") : "3");
				DispatchKeyValue(BombRef, "StartDisabled", "0");
				DispatchKeyValue(BombRef, "ReturnTime", "30");
				DispatchKeyValue(BombRef, "flag_model", "models/props_td/atom_bomb.mdl");
				DispatchKeyValue(BombRef, "trail_effect", "3");
				DispatchSpawn(BombRef);
				AcceptEntityInput(BombRef, "Enable");

				SDKHook(BombRef, SDKHook_Touch, OnBombTouch);

				HookSingleEntityOutput(BombRef, "OnPickup1", OnBombPickup);
				HookSingleEntityOutput(BombRef, "OnDrop1", OnBombDropped);
				HookSingleEntityOutput(BombRef, "OnReturn", OnBombReturn);

				BombRef = EntIndexToEntRef(BombRef);
			}

			PointsCapping = 0;

			entity = -1;
			while((entity = FindEntityByClassname(entity, "trigger_capture_area")) != -1)
			{
				SDKHook(entity, SDKHook_StartTouch, OnPointTouch);
				SDKHook(entity, SDKHook_Touch, OnPointTouch);
				HookSingleEntityOutput(entity, "OnStartCap", OnPointStartCap);
				HookSingleEntityOutput(entity, "OnBreakCap", OnPointBreakCap);
			}
		}
	}
}

static void OnBombPickup(const char[] output, int caller, int activator, float delay)
{
	delete BombTimer;
	BombTimer = CreateTimer(1.0, Timer_BombThink, _, TIMER_REPEAT);
	BombCarrier = activator;
	BombLevel = 0;
	BombNextAt = GetGameTime() + 4.5;
	SetControlPoint(true);

	if(activator > 0 && activator <= MaxClients)
	{
		PrintCenterText(activator, "%t", "Gray Mann Bomb Hint");
		
		if(FF2R_GetBossData(activator))
		{
			ReactConceptEnemy(GetClientTeam(activator), "TLK_MVM_GIANT_HAS_BOMB");
		}
		else
		{
			Attrib_Set(activator, "move speed penalty", 54, 0.5);
			Attrib_Set(activator, "increase player capture value", 68, 1.01);
			TF2Tools_AddCondition(activator, TFCond_Dazed, 0.01);

			ReactConceptEnemy(GetClientTeam(activator), "TLK_MVM_BOMB_PICKUP");
		}
	}
}

static void OnBombDropped(const char[] output, int caller, int activator, float delay)
{
	delete BombTimer;
	BombCarrier = 0;
	SetControlPoint(false);

	if(activator > 0 && activator <= MaxClients)
	{
		Attrib_Remove(activator, "move speed penalty", 54);
		Attrib_Remove(activator, "increase player capture value", 68);
		TF2Tools_AddCondition(activator, TFCond_Dazed, 0.01);

		ReactConceptEnemy(GetClientTeam(activator), "TLK_MVM_BOMB_DROPPED");
	}
}

static void OnBombReturn(const char[] output, int caller, int activator, float delay)
{
	delete BombTimer;
	BombCarrier = 0;
	SetControlPoint(true);
	RequestAnnouncement(Announce_BombReset);

	// The bomb itself is the activator here. It has no team when both teams can carry it
	int team = GetEntProp(caller, Prop_Send, "m_iTeamNum");
	RemoveEntity(BombRef);

	ReactConceptEnemy(team, "TLK_MVM_BOMB_DROPPED");
}

static Action OnBombTouch(int entity, int client)
{
	if(client > 0 && client <= MaxClients)
	{
		int setting = BombEnabled[GetClientTeam(client)];
		if(!setting || (setting == 2 && !FF2R_GetClientMinion(client)))
			return Plugin_Handled;
	}
	
	return Plugin_Continue;
}

static Action Timer_BombThink(Handle timer)
{
	if(!IsValidEntity(BombRef) || !BombCarrier)
	{
		BombTimer = null;
		return Plugin_Stop;
	}

	if(!FF2R_GetBossData(BombCarrier))
	{
		if(PointsCapping > 0)
		{
			float gameTime = GetGameTime();
			if(Fabs(BombNextAt - gameTime) > 4.0)
			{
				BombNextAt = gameTime;
				EmitGameSoundToAll("MVM.BombWarning");
			}
		}
		else if(BombLevel < 3)
		{
			float gameTime = GetGameTime();
			if(BombNextAt < gameTime)
			{
				BombNextAt = gameTime + 14.5;
				BombLevel++;

				FakeClientCommand(BombCarrier, "taunt");
				TF2Tools_AddCondition(BombCarrier, TFCond_HalloweenKartNoTurn, 3.0);
				EmitGameSoundToAll("MVM.Warning");
			}
		}

		if(BombLevel > 0)
		{
			int team = GetClientTeam(BombCarrier);
			float pos1[3], pos2[3];
			GetEntPropVector(BombCarrier, Prop_Send, "m_vecOrigin", pos1);
			for(int target = 1; target <= MaxClients; target++)
			{
				if(IsClientInGame(target) && IsPlayerAlive(target) && GetClientTeam(target) == team && !FF2R_GetBossData(target))
				{
					GetEntPropVector(target, Prop_Send, "m_vecOrigin", pos2);
					if(GetVectorDistance(pos1, pos2, true) < 90000.0)
						TF2Tools_AddCondition(target, TFCond_DefenseBuffNoCritBlock, 1.1);
				}
			}

			if(BombLevel > 1)
				TF2Tools_AddCondition(BombCarrier, TFCond_HalloweenQuickHeal, 1.1);

			if(BombLevel > 2)
				TF2Tools_AddCondition(BombCarrier, TFCond_HalloweenCritCandy, 1.1);
		}
	}
	return Plugin_Continue;
}

static Action OnPointTouch(int entity, int client)
{
	if(client > 0 && client <= MaxClients)
	{
		if(IsValidEntity(BombRef))
		{
			if(BombCarrier != client)
				return Plugin_Handled;
		}
		else if(BombEnabled[GetClientTeam(client)])
		{
			return Plugin_Handled;
		}
	}
	
	return Plugin_Continue;
}

static void OnPointStartCap(const char[] output, int caller, int activator, float delay)
{
	PointsCapping++;
	RequestAnnouncement(Announce_BombNearby);
}

static void OnPointBreakCap(const char[] output, int caller, int activator, float delay)
{
	PointsCapping--;
}

static void StopRobotSound(int client)
{
	delete RobotRemoveTimer[client];
	RobotRemoveTimer[client] = CreateTimer(0.1, StopRobotSoundTimer, client);

	if(PlayingRobotLoop[client] != -1)
	{
		StopSound(client, SNDCHAN_STATIC, LoopingRawSounds[PlayingRobotLoop[client]]);
		PlayingRobotLoop[client] = -1;
	}
}

static Action StopRobotSoundTimer(Handle timer, int client)
{
	SDKUnhook(client, SDKHook_TraceAttack, OnTraceAttack);
	RobotSounds[client] = 0;
	RobotVIP[client] = 0;
	RobotRemoveTimer[client] = null;
	return Plugin_Continue;
}

static void OnTeleporterSpawn(int building)
{
	if(TeleporterList)
	{
		int client = GetEntPropEnt(building, Prop_Send, "m_hBuilder");
		if(client > 0 && client <= MaxClients && Teleporters[client])	// Maps and other plugins make ones without a builder
		{
			int particle = CreateEntityByName("trigger_push");
			if(particle != -1)
			{
				float pos[3];
				GetEntPropVector(building, Prop_Data, "m_vecOrigin", pos);
				TeleportEntity(particle, pos);
				
				DataPack pack = new DataPack();
				CreateTimer(2.0, Timer_ParticleWait, pack, TIMER_REPEAT);
				pack.WriteCell(EntIndexToEntRef(particle));
				pack.WriteCell(EntIndexToEntRef(building));
			}
		}
	}
}

static Action Timer_ParticleWait(Handle timer, DataPack pack)
{
	pack.Reset();
	int ref = pack.ReadCell();
	int particle = EntRefToEntIndex(ref);
	if(particle != -1)
	{
		if(TeleporterList)
		{
			int building = EntRefToEntIndex(pack.ReadCell());
			if(building != -1)
			{
				if(GetEntProp(building, Prop_Send, "m_bCarried") || GetEntProp(building, Prop_Send, "m_bPlacing") || GetEntProp(building, Prop_Send, "m_bDisabled") || GetEntPropFloat(building, Prop_Send, "m_flPercentageConstructed")<1)
					return Plugin_Continue;
				
				float pos[3];
				GetEntPropVector(building, Prop_Data, "m_vecOrigin", pos);
				TeleportEntity(particle, pos);
				TE_Particle("teleported_mvm_bot", pos, _, _, particle, 1, 0);
				CreateTimer(0.5, Timer_ParticleActive, pack, TIMER_REPEAT|TIMER_FLAG_NO_MAPCHANGE|TIMER_DATA_HNDL_CLOSE);

				// Particle effect ends after 5 seconds, spawn a new one
				CreateTimer(5.0, Timer_ParticleRespawn, ref, TIMER_REPEAT|TIMER_FLAG_NO_MAPCHANGE);

				TeleporterList.Push(EntIndexToEntRef(particle));
				return Plugin_Stop;
			}
		}

		RemoveEntity(particle);
	}

	delete pack;
	return Plugin_Stop;
}

static Action Timer_ParticleActive(Handle timer, DataPack pack)
{
	pack.Reset();
	int ref = pack.ReadCell();
	int particle = EntRefToEntIndex(ref);
	if(particle != -1)
	{
		if(TeleporterList)
		{
			int building = EntRefToEntIndex(pack.ReadCell());
			if(building != -1)
			{
				float pos[3];
				GetEntPropVector(building, Prop_Data, "m_vecOrigin", pos);
				TeleportEntity(particle, pos);
				return Plugin_Continue;
			}
		}

		RemoveEntity(particle);
	}

	if(TeleporterList)
		TeleporterList.Erase(TeleporterList.FindValue(ref));
	
	return Plugin_Stop;
}

static Action Timer_ParticleRespawn(Handle timer, int ref)
{
	int particle = EntRefToEntIndex(ref);
	if(particle != -1)
	{
		float pos[3];
		GetEntPropVector(particle, Prop_Data, "m_vecOrigin", pos);
		TE_Particle("teleported_mvm_bot", pos, _, _, particle, 1, 0);
		return Plugin_Continue;
	}

	return Plugin_Stop;
}

// TF2 only knows the names of these sounds on maps of Mann vs. Machine. On other maps, play one of their files
static void EmitEngineerSound(const int[] clients, int count, const char[] name, const char[] file)
{
	if(!count || EmitGameSound(clients, count, name))
		return;

	int chosen;
	int found;
	for(int i; i < sizeof(EngineerSounds); i++)
	{
		if(!StrContains(EngineerSounds[i], file) && GetURandomInt() % ++found == 0)
			chosen = i;
	}

	char buffer[PLATFORM_MAX_PATH];
	FormatEx(buffer, sizeof(buffer), "vo/announcer_mvm_engbot_%s.mp3", EngineerSounds[chosen]);
	EmitSound(clients, count, buffer);
}

static void RequestAnnouncement(int sound, float delay = 0.2, bool override = false)
{
	if(TheAnnouncer == -1)
		return;
	
	if(override)
	{
		delete AnnounceTimer;
		delete AnnounceList;
	}

	if(!AnnounceTimer)
		AnnounceTimer = CreateTimer(delay, AnnounceDelay);
	
	if(!AnnounceList)
		AnnounceList = new ArrayList();
	
	AnnounceList.Push(sound);
}

static Action AnnounceDelay(Handle timer)
{
	AnnounceTimer = null;

	if(TheAnnouncer != -1 && AnnounceList && AnnounceList.Length)
	{
		int item = AnnounceList.Get(0);
		AnnounceList.Erase(0);

		int dupes;
		int pos;
		while((pos=AnnounceList.FindValue(item)) != -1)
		{
			dupes++;
			AnnounceList.Erase(pos);
		}

		int count;
		int[] targets = new int[MaxClients];
		for(int target = 1; target <= MaxClients; target++)
		{
			if(IsClientInGame(target) && IsPlayerAlive(target) && TheAnnouncer != GetClientTeam(target))
			{
				targets[count++] = target;

				switch(item)
				{
					case Announce_Engineer:
					{
						ShowGameText(target, "ico_metal", _, "%t", "Gray Mann Engineer Bot Spawned");
					}
					case Announce_Spy:
					{
						ShowGameText(target, "hud_spy_disguise_menu_icon", _, "%t", "Gray Mann Spy Bots Spawned");
					}
					case Announce_SentryBuster:
					{
						ShowGameText(target, "ico_demolish", _, "%t", "Gray Mann Sentry Buster Spawned");
						ReactConcept(target, "TLK_MVM_SENTRY_BUSTER");
					}
					case Announce_ControlPoint:
					{
						ShowGameText(target, "ico_notify_flag_moving_alt", TheAnnouncer == 3 ? 2 : 3, "%t", "Point Unlocked");
					}
				}
			}
		}

		switch(item)
		{
			case Announce_Engineer:
			{
				if(AnnouncedBefore[item])
				{
					EmitEngineerSound(targets, count, "Announcer.MVM_Another_Engineer_Teleport_Spawned", "another");
				}
				else
				{
					EmitEngineerSound(targets, count, "Announcer.MVM_First_Engineer_Teleport_Spawned", "arrive");
				}
			}
			case Announce_EngineerDead:
			{
				if(TeleporterList && TeleporterList.Length)
				{
					EmitEngineerSound(targets, count, "Announcer.MVM_An_Engineer_Bot_Is_Dead_But_Not_Teleporter", "dead_tele");
				}
				else
				{
					EmitEngineerSound(targets, count, "Announcer.MVM_An_Engineer_Bot_Is_Dead", "dead_notele");
				}
			}
			case Announce_Spy:
			{
				EmitGameSound(targets, count, "Announcer.MVM_Spy_Alert");
			}
			case Announce_SpyDead:
			{
				EmitGameSound(targets, count, "Announcer.mvm_spybot_death_all");
			}
			case Announce_SentryBuster:
			{
				if(AnnouncedBefore[item])
				{
					EmitGameSound(targets, count, "Announcer.MVM_Sentry_Buster_Alert_Another");
				}
				else
				{
					EmitGameSound(targets, count, "Announcer.MVM_Sentry_Buster_Alert");
				}
			}
			case Announce_Destruction:
			{
				EmitGameSoundToAll("Announcer.MVM_General_Destruction");
			}
			case Announce_BombReset:
			{
				EmitGameSoundToAll("Announcer.MVM_Bomb_Reset");
				AnnounceList.Push(Announce_ControlPoint);
			}
			case Announce_BombEntered:
			{
				EmitGameSound(targets, count, "Announcer.MVM_Bomb_Alert_Entered");
			}
			case Announce_BombNearby:
			{
				EmitGameSound(targets, count, "Announcer.MVM_Bomb_Alert_Near_Hatch");
			}
			case Announce_ControlPoint:
			{
				EmitGameSound(targets, count, "Announcer.AM_CapEnabledRandom");
			}
			case Announce_Death:
			{
				if(dupes > 2)
					EmitGameSound(targets, count, "Announcer.MVM_All_Dead");
			}
			case Announce_Win:
			{
				TheAnnouncer = -1;
				EmitGameSoundToAll("Announcer.MVM_Final_Wave_End");
			}
			case Announce_Lose:
			{
				TheAnnouncer = -1;
				EmitGameSoundToAll("Announcer.MVM_Game_Over_Loss");
			}
		}

		AnnouncedBefore[item] = true;

		if(TheAnnouncer != -1)
		{
			AnnounceTimer = CreateTimer(4.0, AnnounceDelay);
			return Plugin_Continue;
		}
	}

	delete AnnounceList;
	return Plugin_Continue;
}

static float Fabs(float value)
{
	if(value < 0.0)
		return -value;
	
	return value;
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

static void SetControlPoint(bool enable)
{
	if(enable)
	{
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
		int entity = MaxClients + 1;
		while((entity = FindEntityByClassname(entity, "team_control_point")) != -1)
		{
			AcceptEntityInput(entity, "HideModel");
			SetVariantInt(1);
			AcceptEntityInput(entity, "SetLocked");
		}
	}
}

static void ReactConcept(int client, const char[] string)
{
	SetVariantString("IsMvMDefender:1");
	AcceptEntityInput(client, "AddContext");
	SetVariantString(string);
	AcceptEntityInput(client, "SpeakResponseConcept");
	AcceptEntityInput(client, "ClearContext");
}

static void ReactConceptEnemy(int notTeam, const char[] string)
{
	for(int target = 1; target <= MaxClients; target++)
	{
		if(IsClientInGame(target) && IsPlayerAlive(target) && GetClientTeam(target) != notTeam)
		{
			ReactConcept(target, string);
		}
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
