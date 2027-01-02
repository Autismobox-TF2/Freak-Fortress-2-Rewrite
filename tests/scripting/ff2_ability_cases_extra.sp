// More for ff2_ability_cases.sp. Commands start with px_
int WaterLevel[MAXPLAYERS+1];
float WaterUntil[MAXPLAYERS+1];
int NewestPack = INVALID_ENT_REFERENCE;

void ExtraStart()
{
	RegServerCmd("px_calm", Px_Calm, "px_calm <boss>: full health, no conditions, no rage, normal gravity, no target");
	RegServerCmd("px_target", Px_Target, "px_target <boss> <client>: the target of the boss");
	RegServerCmd("px_hit", Px_Hit, "px_hit <victim> <attacker> <damage> [type] [custom]: with the weapon in hand");
	RegServerCmd("px_wear", Px_Wear, "px_wear <client>: writes their wearables");
	RegServerCmd("px_stun", Px_Stun, "px_stun <client> <seconds> <flags> <slowdown>: a real stun");
	RegServerCmd("px_stunflags", Px_StunFlags, "px_stunflags <client>: writes the stun flags");
	RegServerCmd("px_ally", Px_Ally, "px_ally <client> <boss>: joins the boss's team as a normal player, 100 units to the side");
	RegServerCmd("px_place", Px_Place, "px_place <client> <boss> <forward> <right> <up>");
	RegServerCmd("px_face", Px_Face, "px_face <client> <pitch> <yaw offset from the staged direction>");
	RegServerCmd("px_vel", Px_Vel, "px_vel <client> <x> <y> <z>");
	RegServerCmd("px_uber", Px_Meter, "px_uber <client> <prop> <value>: sets a float");
	RegServerCmd("px_prop", Px_Prop, "px_prop <client> <prop> <value>: sets a number");
	RegServerCmd("px_shoot", Px_Shoot, "px_shoot <client> <classname> <speed> <damage>: a projectile that flies where they look");
	RegServerCmd("px_giantgap", Px_GiantGap, "px_giantgap <boss> <attacker> <damage> <health>: hits at the first frame without the giant condition where the health is this or less");
	RegServerCmd("px_spawn", Px_Spawn, "px_spawn <client>: to a spawn point of their own team, and writes if that is in a spawn room");
	RegServerCmd("px_pack", Px_Pack, "px_pack <classname> <client>: spawns this under a player");
	RegServerCmd("px_dispenser", Px_Dispenser, "px_dispenser <builder> <client>: a working Dispenser next to a player");
	RegServerCmd("px_ammo", Px_Ammo, "px_ammo <client> <type> <count>");
	RegServerCmd("px_god", Px_God, "px_god <client> <0/1>: buddha, never dies");
	RegServerCmd("px_info", Px_Info, "px_info: every entity a part can make, with color, scale and speed");
	RegServerCmd("px_lives", Px_Lives, "px_lives <boss> <lives>");
	RegServerCmd("px_say", Px_Say, "px_say <word>: a note in the log");
	RegServerCmd("px_event", Px_Event, "px_event <name> <client> <other>: fires a game event");
	RegServerCmd("px_setup", Px_Setup, "px_setup <boss class>: gives every bot its part (boss, ally, keeper, enemies by class), takes bosses away, and new weapons for all");
	RegServerCmd("px_hp", Px_Hp, "px_hp <client> <part of full health>");
	RegServerCmd("px_health", Px_Health, "px_health <health>: every enemy of the keeper's team, not the keeper");
	RegServerCmd("px_sequence", Px_Sequence, "px_sequence <client>: the animation of a player and the weapon in hand");
	RegServerCmd("px_flying", Px_Flying, "px_flying <class>: how fast every entity of this class moves now, and how fast up");
	RegServerCmd("px_dump", Px_Dump, "px_dump <class>: every float from 100 bytes before m_hDeflectOwner to 300 after it, of the first entity of this class");
	RegServerCmd("px_melee", Px_Melee, "px_melee: everyone takes out the melee weapon");
	RegServerCmd("px_secondary", Px_Secondary, "px_secondary: everyone tries to take out the secondary weapon");
	RegServerCmd("px_ignite", Px_Ignite, "px_ignite <client> <by> <seconds>");
	RegServerCmd("px_guns", Px_Guns, "px_guns <builder>: where their Sentry Guns are");
	RegServerCmd("px_sentry_at", Px_PlaceSentry, "px_sentry_at <builder> <client> <in front> <right> <up>: their Sentry Gun");
	RegServerCmd("px_fuse", Px_Fuse, "px_fuse: writes where a pipe keeps its fuse");
	RegServerCmd("px_water", Px_Water, "px_water <client> <level> <seconds>: as if in water");
	RegServerCmd("px_world", Px_World, "px_world <client> <damage>: damage of the map");
	RegServerCmd("px_airblast", Px_Airblast, "px_airblast <pyro> <client>: the event of an airblast, and a push");
	RegServerCmd("px_unboss", Px_Unboss, "px_unboss <client>: no longer a boss, as at the start of a new round");
	RegServerCmd("px_own", Px_Own, "px_own <client> <class>: the newest projectile of this class is theirs, as after an airblast");
	RegServerCmd("px_hide", Px_Hide, "px_hide <client> <slot>: hides this weapon like a boss's config does");
	RegServerCmd("px_packed", Px_Packed, "px_packed <client>: each weapon entity on this player, also one that was taken off: 1 when the game doesn't draw it");
	RegServerCmd("px_look", Px_LookOf, "px_look <client>: how the player and each weapon is drawn");
	RegServerCmd("px_give", Px_Give, "px_give <client> <classname> <item index>: this weapon in hand, in place of the one in its slot");
	RegServerCmd("px_step", Px_Step, "px_step <client> <in front> <height>: a wide block to walk up, in the direction they look");
	RegServerCmd("px_stats", Px_Stats, "px_stats <client>: writes step size, rifle charge, uber and cloak");
	RegServerCmd("px_break", Px_Break, "px_break <attacker> <client> <damage> [distance]: hits what stands around this player");
	RegServerCmd("px_strange", Px_Strange, "px_strange <client>: the kill count of every weapon and cosmetic, from attribute 214");
	RegServerCmd("px_bleed", Px_Bleed, "px_bleed <client> <by> <seconds>");
	RegServerCmd("px_sound", Px_Sound, "px_sound <client> <file>: says it, as if by themselves");
	RegServerCmd("px_kill", Px_Kill, "px_kill <client>");
	RegServerCmd("px_killall", Px_KillAll, "px_killall <boss>: every enemy of the boss, by the boss");
	RegServerCmd("px_pack_go", Px_PackGo, "px_pack_go <client>: to the newest pack of px_pack");
	RegServerCmd("px_respawn", Px_Respawn, "px_respawn <client>");
	RegServerCmd("px_regen", Px_Regen, "px_regen: new weapons for everyone but bosses");
	RegServerCmd("px_fog", Px_Fog, "px_fog: writes the settings of every fog");
	RegServerCmd("px_ragdolls", Px_Ragdolls, "px_ragdolls: writes how every body looks");
	RegServerCmd("px_disguise", Px_Disguise, "px_disguise <client>: writes who they look like");
	RegServerCmd("px_undisguise", Px_Undisguise, "px_undisguise <client>");
	RegServerCmd("px_sentry", Px_Sentry, "px_sentry <builder> <shells/level/hp> <value>");
	RegServerCmd("px_marker", Px_Marker, "px_marker <medic>: heals the newest revive marker");
	RegServerCmd("px_weapons", Px_Weapons, "px_weapons <client>: writes everything about their weapons");
	RegServerCmd("px_arms", Px_Arms, "px_arms <client>: writes the models of the weapons in their own view");
	RegServerCmd("px_heal", Px_Heal, "px_heal <medic> <patient>: takes out the Medi Gun next to them and heals them for 3 seconds");
	RegServerCmd("px_mana", Px_Mana, "px_mana <boss> <slot>: writes the charge");
	RegServerCmd("px_shove", Px_Shove, "px_shove <class> <client> <speed>: the newest entity of this class flies at a player, from 150 units away with 0 speed it only gets put there");
	RegServerCmd("rv_own", Rv_Own, "rv_own <client>: the newest rocket is theirs, as after an airblast");
	RegServerCmd("rv_boss", Rv_Boss, "rv_boss <client> <title>");
	RegServerCmd("rv_strip", Rv_Strip, "rv_strip <client> <slot>");
	RegServerCmd("px_deadringer", Px_DeadRinger, "px_deadringer <spy> <attacker>: fakes a death");
}

int Role(int number)
{
	// 0 boss, 1 ally, 2 keeper, 3 and up enemies
	for(int i = 1; i <= MaxClients; i++)
	{
		if(IsClientInGame(i) && IsFakeClient(i) && !IsClientSourceTV(i) && !IsClientReplay(i) && !number--)
			return i;
	}
	return 0;
}

void Join(int client, int team)
{
	if(GetClientTeam(client) == team)
		return;
	SetEntProp(client, Prop_Send, "m_lifeState", 2);
	ChangeClientTeam(client, team);
	SetEntProp(client, Prop_Send, "m_lifeState", 0);
}

Action Px_Setup(int args)
{
	static const TFClassType classes[] = { TFClass_Soldier, TFClass_Soldier, TFClass_Scout, TFClass_Soldier, TFClass_Heavy, TFClass_Pyro, TFClass_Medic, TFClass_Sniper, TFClass_Engineer, TFClass_DemoMan, TFClass_Scout, TFClass_Spy };
	char list[128];
	for(int i; i < sizeof(classes); i++)
	{
		int client = Role(i);
		if(!client)
			break;
		Format(list, sizeof(list), "%s %d", list, client);
		if(FF2R_GetBossData(client))
			FF2R_CreateBoss(client, null);
		if(FF2R_GetClientMinion(client))
			FF2R_SetClientMinion(client, 0);
		Join(client, i ? 2 : 3);
		TFClassType class = i ? classes[i] : view_as<TFClassType>(GetCmdArgInt(1));
		if(TF2_GetPlayerClass(client) != class)
			TF2_SetPlayerClass(client, class);
		if(!IsPlayerAlive(client))
			TF2_RespawnPlayer(client);
		for(int cond; cond < 131; cond++)
		{
			if(TF2_IsPlayerInCondition(client, view_as<TFCond>(cond)))
				TF2_RemoveCondition(client, view_as<TFCond>(cond));
		}
		SetEntityMoveType(client, MOVETYPE_WALK);
		SetEntityGravity(client, 1.0);
		SetEntProp(client, Prop_Data, "m_takedamage", i == 2 ? 0 : 2);
		TF2_RegeneratePlayer(client);
		PressUntil[client] = 0.0;
		LookAt[client] = 0;
		FloatUntil[client] = 0.0;
		WaterUntil[client] = 0.0;
		BigHealth[client] = 0;
		Turned[client] = false;
	}
	Keeper = Role(2);
	if(Log)
	{
		Log.WriteLine("%.3f ROLES%s", GetGameTime(), list);
		Log.Flush();
	}
	return Plugin_Handled;
}

Action Px_Hp(int args)
{
	int client;
	if(GetPlayer(1, client))
	{
		BossData boss = FF2R_GetBossData(client);
		int full = boss ? boss.MaxHealth : GetEntProp(client, Prop_Data, "m_iMaxHealth");
		SetEntityHealth(client, RoundToCeil(full * GetCmdArgFloat(2)));
	}
	return Plugin_Handled;
}

Action Px_Health(int args)
{
	for(int i = 1; i <= MaxClients; i++)
	{
		BigHealth[i] = 0;
		if(IsClientInGame(i) && i != Keeper && IsPlayerAlive(i) && !FF2R_GetBossData(i) && GetClientTeam(i) == 2 && GetCmdArgInt(1))
		{
			BigHealth[i] = GetCmdArgInt(1);
			SetEntityHealth(i, BigHealth[i]);
		}
	}
	return Plugin_Handled;
}

Action OnMaxHealth(int client, int &health)
{
	if(!BigHealth[client] || FF2R_GetBossData(client))
		return Plugin_Continue;
	health = BigHealth[client];
	return Plugin_Changed;
}

void TakeOut(int client, int slot)
{
	int weapon = GetPlayerWeaponSlot(client, slot);
	char class[64];
	if(weapon != -1 && GetEntityClassname(weapon, class, sizeof(class)))
		FakeClientCommand(client, "use %s", class);
}

Action Px_Melee(int args)
{
	for(int i = 1; i <= MaxClients; i++)
	{
		if(IsClientInGame(i) && IsPlayerAlive(i))
			TakeOut(i, 2);
	}
	return Plugin_Handled;
}

Action Px_Secondary(int args)
{
	for(int i = 1; i <= MaxClients; i++)
	{
		if(!IsClientInGame(i) || !IsPlayerAlive(i))
			continue;
		TakeOut(i, 1);
		int active = GetEntPropEnt(i, Prop_Send, "m_hActiveWeapon"), slot = -1;
		for(int a; a < 6; a++)
		{
			if(active != -1 && GetPlayerWeaponSlot(i, a) == active)
				slot = a;
		}
		Write("HOLDS %d %d", i, slot);
	}
	return Plugin_Handled;
}

Action Px_Guns(int args)
{
	int client;
	if(!GetPlayer(1, client))
		return Plugin_Handled;
	int entity = -1;
	char list[512];
	while((entity = FindEntityByClassname(entity, "obj_sentrygun")) != -1)
	{
		if(GetEntPropEnt(entity, Prop_Send, "m_hBuilder") != client)
			continue;
		float pos[3];
		GetEntPropVector(entity, Prop_Send, "m_vecOrigin", pos);
		Format(list, sizeof(list), "%s %d:%.0f:%.0f:%.0f", list, entity, pos[0], pos[1], pos[2]);
	}
	Write("GUNS %d%s", client, list);
	return Plugin_Handled;
}

Action Px_PlaceSentry(int args)
{
	int client, boss;
	if(!GetPlayer(1, client) || !GetPlayer(2, boss))
		return Plugin_Handled;
	int entity = -1;
	while((entity = FindEntityByClassname(entity, "obj_sentrygun")) != -1)
	{
		if(GetEntPropEnt(entity, Prop_Send, "m_hBuilder") == client)
		{
			PlaceAt(entity, boss, GetCmdArgFloat(3), GetCmdArgFloat(4), GetCmdArgFloat(5));
			float pos1[3], pos2[3];
			GetClientEyePosition(boss, pos1);
			GetEntPropVector(entity, Prop_Send, "m_vecOrigin", pos2);
			Write("PLACED %d at %.0f %.0f %.0f, %.0f units from the eyes of %d at %.0f %.0f %.0f", entity, pos2[0], pos2[1], pos2[2], GetVectorDistance(pos1, pos2), boss, pos1[0], pos1[1], pos1[2]);
		}
	}
	return Plugin_Handled;
}

// Looks for where a pipe keeps the time at which it explodes
Action Px_Fuse(int args)
{
	int entity = CreateEntityByName("tf_projectile_pipe");
	DispatchSpawn(entity);
	float now = GetGameTime();
	Write("FUSE named %d type %d critical %d deflect %d group %d", FindDataMapInfo(entity, "m_flDetonateTime"), FindSendPropInfo("CTFGrenadePipebombProjectile", "m_iType"), FindSendPropInfo("CTFGrenadePipebombProjectile", "m_bCritical"), FindSendPropInfo("CTFGrenadePipebombProjectile", "m_hDeflectOwner"), GetEntProp(entity, Prop_Send, "m_CollisionGroup"));
	for(int offset = 400; offset < 2400; offset += 4)
	{
		float value = GetEntDataFloat(entity, offset);
		if((value > now + 0.3 && value < now + 5.0) || (value > 1.5 && value < 2.6))
			Write("FUSE at %d is %.3f, now %.3f", offset, value, now);
	}
	RemoveEntity(entity);
	entity = CreateEntityByName("tf_projectile_rocket");
	DispatchSpawn(entity);
	Write("FUSE rocket group %d", GetEntProp(entity, Prop_Send, "m_CollisionGroup"));
	RemoveEntity(entity);
	return Plugin_Handled;
}

Action Px_Ignite(int args)
{
	int client, by;
	if(GetPlayer(1, client) && GetPlayer(2, by))
		TF2_IgnitePlayer(client, by, GetCmdArgFloat(3));
	return Plugin_Handled;
}

Action Px_Water(int args)
{
	int client;
	if(GetPlayer(1, client))
	{
		WaterLevel[client] = GetCmdArgInt(2);
		WaterUntil[client] = GetGameTime() + GetCmdArgFloat(3);
		SDKUnhook(client, SDKHook_PreThink, WaterThink);
		SDKUnhook(client, SDKHook_PostThink, WaterThink);
		SDKHook(client, SDKHook_PreThink, WaterThink);
		SDKHook(client, SDKHook_PostThink, WaterThink);
	}
	return Plugin_Handled;
}

void WaterThink(int client)
{
	if(WaterUntil[client] > GetGameTime())
	{
		SetEntProp(client, Prop_Send, "m_nWaterLevel", WaterLevel[client]);
		SetEntityFlags(client, GetEntityFlags(client) | FL_INWATER);
	}
	else
	{
		SDKUnhook(client, SDKHook_PreThink, WaterThink);
		SDKUnhook(client, SDKHook_PostThink, WaterThink);
	}
}

Action Px_World(int args)
{
	int client;
	if(GetPlayer(1, client))
	{
		int entity = FindEntityByClassname(-1, "trigger_hurt");
		if(entity == -1)
			entity = CreateEntityByName("trigger_hurt");
		SDKHooks_TakeDamage(client, entity, entity, GetCmdArgFloat(2), DMG_GENERIC, _, _, _, false);
	}
	return Plugin_Handled;
}

Action Px_Airblast(int args)
{
	int pyro, client;
	if(GetPlayer(1, pyro) && GetPlayer(2, client))
	{
		Event event = CreateEvent("object_deflected", true);
		event.SetInt("userid", GetClientUserId(pyro));
		event.SetInt("ownerid", GetClientUserId(client));
		event.SetInt("weaponid", 0);
		event.SetInt("object_entindex", client);
		event.Fire();
	}
	return Plugin_Handled;
}

Action Px_Strange(int args)
{
	int client;
	if(!GetPlayer(1, client))
		return Plugin_Handled;
	int entity = -1;
	while((entity = FindEntityByClassname(entity, "tf_wea*")) != -1)
	{
		if(GetEntPropEnt(entity, Prop_Send, "m_hOwnerEntity") != client || !HasEntProp(entity, Prop_Send, "m_iItemDefinitionIndex"))
			continue;
		char class[64];
		GetEntityClassname(entity, class, sizeof(class));
		Address address = TF2Attrib_GetByDefIndex(entity, 214);
		int value = address ? view_as<int>(TF2Attrib_GetValue(address)) : 0;
		Write("STRANGE %d %s %d %s raw=%d float=%.0f", client, class, GetEntProp(entity, Prop_Send, "m_iItemDefinitionIndex"), address ? "has" : "none", value, view_as<float>(value));
	}
	return Plugin_Handled;
}

Action Px_Bleed(int args)
{
	int client, by;
	if(GetPlayer(1, client) && GetPlayer(2, by))
		TF2_MakeBleed(client, by, GetCmdArgFloat(3));
	return Plugin_Handled;
}

Action Px_Sound(int args)
{
	int client;
	if(!GetPlayer(1, client))
		return Plugin_Handled;

	char path[PLATFORM_MAX_PATH];
	GetCmdArg(2, path, sizeof(path));
	PrecacheSound(path);
	EmitSoundToAll(path, client, SNDCHAN_VOICE);
	return Plugin_Handled;
}

Action Px_Kill(int args)
{
	int client;
	if(GetPlayer(1, client) && IsPlayerAlive(client))
	{
		SetEntProp(client, Prop_Data, "m_takedamage", 2);
		BossData boss = FF2R_GetBossData(client);
		if(boss)
			boss.Lives = 1;
		ForcePlayerSuicide(client);
		if(IsPlayerAlive(client))	// The game allows it once every few seconds
			SDKHooks_TakeDamage(client, 0, 0, 999999.0, DMG_PREVENT_PHYSICS_FORCE);
		Write("KILL %d %d", client, IsPlayerAlive(client));
	}
	return Plugin_Handled;
}

Action Px_KillAll(int args)
{
	int boss;
	if(!GetPlayer(1, boss))
		return Plugin_Handled;
	for(int i = 1; i <= MaxClients; i++)
	{
		if(IsClientInGame(i) && IsPlayerAlive(i) && GetClientTeam(i) != GetClientTeam(boss))
		{
			SetEntProp(i, Prop_Data, "m_takedamage", 2);
			SDKHooks_TakeDamage(i, boss, boss, 99999.0, DMG_CLUB, _, _, _, false);
		}
	}
	return Plugin_Handled;
}

Action Px_PackGo(int args)
{
	int client;
	int entity = EntRefToEntIndex(NewestPack);
	if(GetPlayer(1, client) && entity > MaxClients)
	{
		float pos[3];
		GetEntPropVector(entity, Prop_Data, "m_vecAbsOrigin", pos);
		TeleportEntity(client, pos, NULL_VECTOR, view_as<float>({0.0, 0.0, 0.0}));
	}
	return Plugin_Handled;
}

Action Px_Respawn(int args)
{
	int client;
	if(GetPlayer(1, client))
		TF2_RespawnPlayer(client);
	return Plugin_Handled;
}

Action Px_Regen(int args)
{
	for(int i = 1; i <= MaxClients; i++)
	{
		if(IsClientInGame(i) && IsPlayerAlive(i) && !FF2R_GetBossData(i))
			TF2_RegeneratePlayer(i);
	}
	return Plugin_Handled;
}

Action Px_Fog(int args)
{
	int entity = -1;
	while((entity = FindEntityByClassname(entity, "env_fog_controller")) != -1)
	{
		int color = GetEntProp(entity, Prop_Send, "m_fog.colorPrimary");
		Write("FOG color=%d,%d,%d start=%.0f end=%.0f density=%.2f enabled=%d", color & 255, (color >> 8) & 255, (color >> 16) & 255, GetEntPropFloat(entity, Prop_Send, "m_fog.start"), GetEntPropFloat(entity, Prop_Send, "m_fog.end"), GetEntPropFloat(entity, Prop_Send, "m_fog.maxdensity"), GetEntProp(entity, Prop_Send, "m_fog.enable"));
	}
	return Plugin_Handled;
}

Action Px_Ragdolls(int args)
{
	int entity = -1;
	while((entity = FindEntityByClassname(entity, "tf_ragdoll")) != -1)
	{
		Write("RAGDOLL %d gib=%d burning=%d electro=%d ash=%d gold=%d ice=%d cloaked=%d", entity, GetEntProp(entity, Prop_Send, "m_bGib"), GetEntProp(entity, Prop_Send, "m_bBurning"), GetEntProp(entity, Prop_Send, "m_bElectrocuted"), GetEntProp(entity, Prop_Send, "m_bBecomeAsh"), GetEntProp(entity, Prop_Send, "m_bGoldRagdoll"), GetEntProp(entity, Prop_Send, "m_bIceRagdoll"), GetEntProp(entity, Prop_Send, "m_bCloaked"));
	}
	return Plugin_Handled;
}

Action Px_Disguise(int args)
{
	int client;
	if(GetPlayer(1, client))
		Write("DISGUISE class=%d team=%d target=%d", GetEntProp(client, Prop_Send, "m_nDisguiseClass"), GetEntProp(client, Prop_Send, "m_nDisguiseTeam"), GetEntPropEnt(client, Prop_Send, "m_hDisguiseTarget"));
	return Plugin_Handled;
}

Action Px_Undisguise(int args)
{
	int client;
	if(GetPlayer(1, client))
		TF2_RemovePlayerDisguise(client);
	return Plugin_Handled;
}

Action Px_Sentry(int args)
{
	int client, value = GetCmdArgInt(3);
	char what[16];
	GetCmdArg(2, what, sizeof(what));
	int entity = -1;
	while(GetPlayer(1, client) && (entity = FindEntityByClassname(entity, "obj_sentrygun")) != -1)
	{
		if(GetEntPropEnt(entity, Prop_Send, "m_hBuilder") != client)
			continue;
		if(StrEqual(what, "shells"))
		{
			SetEntProp(entity, Prop_Send, "m_iAmmoShells", value);
		}
		else if(StrEqual(what, "level"))
		{
			SetEntProp(entity, Prop_Send, "m_iUpgradeLevel", value);
			SetEntProp(entity, Prop_Send, "m_iHighestUpgradeLevel", value);
		}
		else
		{
			SetVariantInt(value);
			AcceptEntityInput(entity, "SetHealth");
		}
	}
	return Plugin_Handled;
}

Action Px_Marker(int args)
{
	int medic, entity = -1, newest = -1;
	while((entity = FindEntityByClassname(entity, "entity_revive_marker")) != -1)
		newest = entity;
	if(!GetPlayer(1, medic) || newest == -1)
		return Plugin_Handled;
	float pos[3], eyes[3], ang[3];
	GetEntPropVector(newest, Prop_Data, "m_vecAbsOrigin", pos);
	pos[0] += 90.0;
	TeleportEntity(medic, pos, NULL_VECTOR, view_as<float>({0.0, 0.0, 0.0}));
	pos[0] -= 90.0;
	pos[2] += 15.0;
	GetClientEyePosition(medic, eyes);
	SubtractVectors(pos, eyes, eyes);
	GetVectorAngles(eyes, ang);
	if(ang[0] > 180.0)
		ang[0] -= 360.0;
	TeleportEntity(medic, NULL_VECTOR, ang, NULL_VECTOR);
	Pitch[medic] = ang[0];
	Turned[medic] = true;
	TakeOut(medic, 1);
	Buttons[medic] = IN_ATTACK;
	PressUntil[medic] = GetGameTime() + 5.0;
	return Plugin_Handled;
}

Action Px_Stun(int args)
{
	int client;
	if(GetPlayer(1, client))
		TF2_StunPlayer(client, GetCmdArgFloat(2), GetCmdArgFloat(4), GetCmdArgInt(3));
	return Plugin_Handled;
}

Action Px_StunFlags(int args)
{
	int client;
	if(GetPlayer(1, client))
		Write("STUNFLAGS %d %d", client, GetEntProp(client, Prop_Send, "m_iStunFlags"));
	return Plugin_Handled;
}

Action Px_Wear(int args)
{
	int client;
	if(!GetPlayer(1, client))
		return Plugin_Handled;
	int entity = -1;
	while((entity = FindEntityByClassname(entity, "tf_wearable*")) != -1)
	{
		if(GetEntPropEnt(entity, Prop_Send, "m_hOwnerEntity") != client)
			continue;
		char class[32];
		GetEntityClassname(entity, class, sizeof(class));
		Write("WEARABLE %d %s index=%d", client, class, GetEntProp(entity, Prop_Send, "m_iItemDefinitionIndex"));
	}
	return Plugin_Handled;
}

Action Px_Weapons(int args)
{
	int client;
	if(!GetPlayer(1, client))
		return Plugin_Handled;
	for(int i; i < GetEntPropArraySize(client, Prop_Send, "m_hMyWeapons"); i++)
	{
		int weapon = GetEntPropEnt(client, Prop_Send, "m_hMyWeapons", i);
		if(weapon == -1)
			continue;
		char class[64], model[128], attribs[300];
		GetEntityClassname(weapon, class, sizeof(class));
		int world = GetEntProp(weapon, Prop_Send, "m_iWorldModelIndex");
		int table = FindStringTable("modelprecache");
		if(world > 0)
			ReadStringTable(table, world, model, sizeof(model));
		int ids[20], r, g, b, a;
		float values[20];
		int count = TF2Attrib_Static(weapon, ids, values);
		for(int x; x < count; x++)
			Format(attribs, sizeof(attribs), "%s%s%d:%.2f", attribs, x ? "," : "", ids[x], values[x]);
		GetEntityRenderColor(weapon, r, g, b, a);
		Write("WEAPON %d %s index=%d level=%d quality=%d color=%d,%d,%d,%d render=%d scale=%.2f attributes=%s model=%s", client, class, GetEntProp(weapon, Prop_Send, "m_iItemDefinitionIndex"), GetEntProp(weapon, Prop_Send, "m_iEntityLevel"), GetEntProp(weapon, Prop_Send, "m_iEntityQuality"), r, g, b, a, GetEntProp(weapon, Prop_Send, "m_nRenderMode"), GetEntPropFloat(weapon, Prop_Send, "m_flModelScale"), attribs, model);
	}
	return Plugin_Handled;
}

int TF2Attrib_Static(int weapon, int ids[20], float values[20])
{
	if(GetFeatureStatus(FeatureType_Native, "TF2Attrib_ListDefIndices") != FeatureStatus_Available)
		return 0;
	int count = TF2Attrib_ListDefIndices(weapon, ids, sizeof(ids));
	if(count > sizeof(ids))
		count = sizeof(ids);
	for(int i; i < count; i++)
	{
		Address address = TF2Attrib_GetByDefIndex(weapon, ids[i]);
		values[i] = address ? view_as<float>(TF2Attrib_GetValue(address)) : 0.0;
	}
	return count;
}

Action Px_Arms(int args)
{
	int client;
	if(!GetPlayer(1, client))
		return Plugin_Handled;
	int table = FindStringTable("modelprecache");
	for(int i; i < GetEntPropArraySize(client, Prop_Send, "m_hMyWeapons"); i++)
	{
		int weapon = GetEntPropEnt(client, Prop_Send, "m_hMyWeapons", i);
		if(weapon == -1)
			continue;
		char model[128];
		int index = GetEntProp(weapon, Prop_Send, "m_nCustomViewmodelModelIndex");
		if(index > 0)
			ReadStringTable(table, index, model, sizeof(model));
		Write("ARMS %d %d %s", client, weapon, model);
	}
	return Plugin_Handled;
}

Action Px_Mana(int args)
{
	int client;
	if(GetPlayer(1, client))
	{
		BossData boss = FF2R_GetBossData(client);
		if(boss)
			Write("MANA %d %d %.3f", client, GetCmdArgInt(2), boss.GetCharge(GetCmdArgInt(2)));
	}
	return Plugin_Handled;
}

Action Px_DeadRinger(int args)
{
	int spy, attacker;
	if(GetPlayer(1, spy) && GetPlayer(2, attacker))
	{
		SetEntPropFloat(spy, Prop_Send, "m_flCloakMeter", 100.0);
		SetEntProp(spy, Prop_Send, "m_bFeignDeathReady", 1);
		SDKHooks_TakeDamage(spy, attacker, attacker, 40.0, DMG_CLUB, _, _, _, false);
	}
	return Plugin_Handled;
}


Action Px_Calm(int args)
{
	int client;
	if(!GetPlayer(1, client))
		return Plugin_Handled;
	for(int cond; cond < 131; cond++)
	{
		if(TF2_IsPlayerInCondition(client, view_as<TFCond>(cond)))
			TF2_RemoveCondition(client, view_as<TFCond>(cond));
	}
	BossData boss = FF2R_GetBossData(client);
	if(boss)
	{
		SetEntityHealth(client, boss.MaxHealth);
		boss.SetCharge(0, 0.0);
		boss.SetInt("target userid", 0);
	}
	else
	{
		SetEntityGravity(client, 1.0);
	}
	return Plugin_Handled;
}

Action Px_Target(int args)
{
	int client = GetCmdArgInt(1), target = GetCmdArgInt(2);
	BossData boss = FF2R_GetBossData(client);
	if(boss)
		boss.SetInt("target userid", target ? GetClientUserId(target) : 0);
	return Plugin_Handled;
}

Action Px_Break(int args)
{
	int attacker, client;
	if(!GetPlayer(1, attacker) || !GetPlayer(2, client))
		return Plugin_Handled;
	float pos[3], other[3];
	GetClientAbsOrigin(client, pos);
	int entity = -1;
	while((entity = FindEntityByClassname(entity, "prop_*")) != -1)
	{
		char class[32];
		GetEntityClassname(entity, class, sizeof(class));
		bool trap = StrEqual(class, "prop_dynamic") && GetEntPropEnt(entity, Prop_Send, "m_hOwnerEntity") > 0;
		if(!trap && StrContains(class, "prop_physics") != 0)
			continue;
		GetEntPropVector(entity, Prop_Data, "m_vecAbsOrigin", other);
		if(trap)
			other[2] = pos[2];	// A trap hangs above the floor
		if(GetVectorDistance(pos, other) < (args > 3 ? GetCmdArgFloat(4) : 60.0))
		{
			SDKHooks_TakeDamage(entity, attacker, attacker, GetCmdArgFloat(3), DMG_BULLET, -1, NULL_VECTOR, NULL_VECTOR, false);
			Write("BREAK %d", entity);
		}
	}
	return Plugin_Handled;
}

Action Px_Hit(int args)
{
	int victim, attacker;
	if(GetPlayer(1, victim) && GetPlayer(2, attacker))
	{
		if(IsPlayerAlive(victim) && IsPlayerAlive(attacker))
			Write("HIT %d %d", victim, attacker);

		int weapon = GetEntPropEnt(attacker, Prop_Send, "m_hActiveWeapon");
		float pos[3];
		GetClientAbsOrigin(victim, pos);
		pos[2] += 45.0;
		SDKHooks_TakeDamage(victim, attacker, attacker, GetCmdArgFloat(3), args > 3 ? GetCmdArgInt(4) : DMG_CLUB, weapon, view_as<float>({0.0, 0.0, 1.0}), pos, false);
	}
	return Plugin_Handled;
}

Action Px_Ally(int args)
{
	int client, boss;
	if(GetPlayer(1, client) && GetPlayer(2, boss))
	{
		if(GetClientTeam(client) != GetClientTeam(boss))
		{
			SetEntProp(client, Prop_Send, "m_lifeState", 2);
			ChangeClientTeam(client, GetClientTeam(boss));
			SetEntProp(client, Prop_Send, "m_lifeState", 0);
			TF2_RespawnPlayer(client);	// Without it the weapons are gone
		}
		if(!IsPlayerAlive(client))
			TF2_RespawnPlayer(client);
		SetEntityHealth(client, GetEntProp(client, Prop_Data, "m_iMaxHealth"));
		for(int cond; cond < 131; cond++)
		{
			if(TF2_IsPlayerInCondition(client, view_as<TFCond>(cond)))
				TF2_RemoveCondition(client, view_as<TFCond>(cond));
		}
		PlaceAt(client, boss, 0.0, 120.0, 0.0);
	}
	return Plugin_Handled;
}

void PlaceAt(int client, int boss, float fore, float right, float up)
{
	float pos[3], ang[3], f[3], r[3];
	GetClientAbsOrigin(boss, pos);
	GetClientEyeAngles(boss, ang);
	ang[0] = 0.0;
	ang[2] = 0.0;
	GetAngleVectors(ang, f, r, NULL_VECTOR);
	for(int i; i < 3; i++)
		pos[i] += f[i] * fore + r[i] * right;
	pos[2] += up;
	TeleportEntity(client, pos, NULL_VECTOR, view_as<float>({0.0, 0.0, 0.0}));
}

Action Px_GiantGap(int args)
{
	int victim, attacker;
	if(!GetPlayer(1, victim) || !GetPlayer(2, attacker))
		return Plugin_Handled;
	
	DataPack pack = new DataPack();
	pack.WriteCell(victim);
	pack.WriteCell(attacker);
	pack.WriteFloat(GetCmdArgFloat(3));
	pack.WriteCell(GetCmdArgInt(4));
	pack.WriteFloat(GetGameTime() + 60.0);
	pack.WriteCell(false);
	RequestFrame(GiantGap_Frame, pack);
	return Plugin_Handled;
}

void GiantGap_Frame(DataPack pack)
{
	pack.Reset();
	int victim = pack.ReadCell();
	int attacker = pack.ReadCell();
	float damage = pack.ReadFloat();
	int low = pack.ReadCell();
	float until = pack.ReadFloat();
	DataPackPos at = pack.Position;
	bool was = pack.ReadCell();
	
	if(!IsClientInGame(victim) || !IsPlayerAlive(victim) || !IsClientInGame(attacker) || GetGameTime() > until)
	{
		PrintToServer("GIANTGAP missed: %.3f", GetGameTime());
		delete pack;
		return;
	}
	
	bool giant = TF2_IsPlayerInCondition(victim, TFCond_HalloweenGiant);
	int health = GetClientHealth(victim);
	if(was && !giant)
	{
		if(health <= low)
			SDKHooks_TakeDamage(victim, attacker, attacker, damage, DMG_BULLET, _, _, _, false);
		
		PrintToServer("GIANTGAP %s: health %d, after the hit %d, alive %d, time %.3f", health <= low ? "caught" : "not there", health, GetClientHealth(victim), IsPlayerAlive(victim), GetGameTime());
		delete pack;
		return;
	}
	
	pack.Position = at;
	pack.WriteCell(giant);
	RequestFrame(GiantGap_Frame, pack);
}

Action Px_Spawn(int args)
{
	int client;
	if(!GetPlayer(1, client))
		return Plugin_Handled;
	
	int entity = -1;
	while((entity = FindEntityByClassname(entity, "info_player_teamspawn")) != -1)
	{
		if(GetEntProp(entity, Prop_Send, "m_iTeamNum") != GetClientTeam(client) || GetEntProp(entity, Prop_Data, "m_bDisabled"))
			continue;
		
		float pos[3];
		GetEntPropVector(entity, Prop_Data, "m_vecAbsOrigin", pos);
		TeleportEntity(client, pos, NULL_VECTOR, view_as<float>({0.0, 0.0, 0.0}));
		PrintToServer("SPAWNED %d %.0f %.0f %.0f", client, pos[0], pos[1], pos[2]);
		break;
	}
	return Plugin_Handled;
}

Action Px_Place(int args)
{
	int client, boss;
	if(GetPlayer(1, client) && GetPlayer(2, boss))
		PlaceAt(client, boss, GetCmdArgFloat(3), GetCmdArgFloat(4), GetCmdArgFloat(5));
	return Plugin_Handled;
}

Action Px_Face(int args)
{
	int client;
	if(GetPlayer(1, client))
	{
		float ang[3];
		GetClientEyeAngles(client, ang);
		ang[0] = GetCmdArgFloat(2);
		ang[1] += GetCmdArgFloat(3);
		ang[2] = 0.0;
		TeleportEntity(client, NULL_VECTOR, ang, NULL_VECTOR);
	}
	return Plugin_Handled;
}

Action Px_Shove(int args)
{
	int client;
	if(!GetPlayer(2, client))
		return Plugin_Handled;
	char classname[64];
	GetCmdArg(1, classname, sizeof(classname));
	int newest = -1;
	for(int entity = -1; (entity = FindEntityByClassname(entity, classname)) != -1;)
		newest = entity;
	if(newest == -1)
		return Plugin_Handled;
	float pos[3], goal[3], vel[3], speed = GetCmdArgFloat(3);
	GetClientAbsOrigin(client, goal);
	goal[2] += 45.0;
	pos = goal;
	pos[1] += 150.0;
	SubtractVectors(goal, pos, vel);
	NormalizeVector(vel, vel);
	ScaleVector(vel, speed);
	TeleportEntity(newest, pos, NULL_VECTOR, vel);
	return Plugin_Handled;
}

Action Px_Vel(int args)
{
	int client;
	if(GetPlayer(1, client))
	{
		float vel[3];
		for(int i; i < 3; i++)
			vel[i] = GetCmdArgFloat(i + 2);
		TeleportEntity(client, NULL_VECTOR, NULL_VECTOR, vel);
	}
	return Plugin_Handled;
}

Action Px_Meter(int args)
{
	int client;
	if(!GetPlayer(1, client))
		return Plugin_Handled;
	char prop[64];
	GetCmdArg(2, prop, sizeof(prop));
	int entity = client;
	if(StrEqual(prop, "m_flChargeLevel"))
		entity = GetPlayerWeaponSlot(client, 1);
	if(entity > 0 && HasEntProp(entity, Prop_Send, prop))
		SetEntPropFloat(entity, Prop_Send, prop, GetCmdArgFloat(3));
	return Plugin_Handled;
}

Action Px_Prop(int args)
{
	int client;
	char prop[64];
	GetCmdArg(2, prop, sizeof(prop));
	if(GetPlayer(1, client) && HasEntProp(client, Prop_Send, prop))
		SetEntProp(client, Prop_Send, prop, GetCmdArgInt(3));
	return Plugin_Handled;
}

Action Px_Shoot(int args)
{
	int client;
	if(!GetPlayer(1, client))
		return Plugin_Handled;
	char class[64];
	GetCmdArg(2, class, sizeof(class));
	float pos[3], ang[3], fwd[3];
	GetClientEyePosition(client, pos);
	GetClientEyeAngles(client, ang);
	GetAngleVectors(ang, fwd, NULL_VECTOR, NULL_VECTOR);
	for(int i; i < 3; i++)
	{
		pos[i] += fwd[i] * 60.0;
		fwd[i] *= GetCmdArgFloat(3);
	}
	int entity = CreateEntityByName(class);
	if(entity == -1)
		return Plugin_Handled;
	SetEntPropEnt(entity, Prop_Send, "m_hOwnerEntity", client);
	SetEntProp(entity, Prop_Send, "m_iTeamNum", GetClientTeam(client));
	if(HasEntProp(entity, Prop_Send, "m_hThrower"))
		SetEntPropEnt(entity, Prop_Send, "m_hThrower", client);
	int weapon = GetEntPropEnt(client, Prop_Send, "m_hActiveWeapon");
	if(HasEntProp(entity, Prop_Send, "m_hOriginalLauncher"))
		SetEntPropEnt(entity, Prop_Send, "m_hOriginalLauncher", weapon);
	if(HasEntProp(entity, Prop_Send, "m_hLauncher"))
		SetEntPropEnt(entity, Prop_Send, "m_hLauncher", weapon);
	if(HasEntProp(entity, Prop_Send, "m_iDeflected"))
		SetEntDataFloat(entity, FindSendPropInfo("CTFProjectile_Rocket", "m_iDeflected") + 4, GetCmdArgFloat(4), true);
	DispatchSpawn(entity);
	TeleportEntity(entity, pos, ang, fwd);
	Write("SHOT %d %d %s", client, entity, class);
	return Plugin_Handled;
}

Action Px_Pack(int args)
{
	int client;
	char class[64];
	GetCmdArg(1, class, sizeof(class));
	if(GetPlayer(2, client))
	{
		float pos[3];
		GetClientAbsOrigin(client, pos);
		int entity = CreateEntityByName(class);
		DispatchKeyValue(entity, "AutoMaterialize", "0");
		DispatchKeyValueVector(entity, "origin", pos);
		DispatchSpawn(entity);
		NewestPack = EntIndexToEntRef(entity);
		Write("PACK %d %s", entity, class);
	}
	return Plugin_Handled;
}

Action Px_Dispenser(int args)
{
	int builder, client;
	if(!GetPlayer(1, builder) || !GetPlayer(2, client))
		return Plugin_Handled;
	float pos[3];
	GetClientAbsOrigin(client, pos);
	pos[1] += 60.0;
	int team = GetClientTeam(builder);
	char class[32] = "obj_dispenser";
	if(GetCmdArgs() > 2)
		GetCmdArg(3, class, sizeof(class));	// obj_teleporter
	int entity = CreateEntityByName(class);
	DispatchKeyValueVector(entity, "origin", pos);
	SetEntProp(entity, Prop_Send, "m_iUpgradeLevel", 1);
	SetEntProp(entity, Prop_Send, "m_iHighestUpgradeLevel", 1);
	SetEntProp(entity, Prop_Data, "m_spawnflags", 4);
	SetEntProp(entity, Prop_Send, "m_iTeamNum", team);
	DispatchSpawn(entity);
	SetVariantInt(team);
	AcceptEntityInput(entity, "SetTeam");
	ActivateEntity(entity);	// Without a builder it counts as one of the map, which works at once
	SetEntPropEnt(entity, Prop_Send, "m_hBuilder", builder);
	SetEntPropFloat(entity, Prop_Send, "m_flPercentageConstructed", 1.0);
	Write("DISPENSER %d %d", builder, entity);
	return Plugin_Handled;
}

Action Px_Ammo(int args)
{
	int client;
	if(GetPlayer(1, client))
		SetEntProp(client, Prop_Send, "m_iAmmo", GetCmdArgInt(3), _, GetCmdArgInt(2));
	return Plugin_Handled;
}

Action Px_God(int args)
{
	int client;
	if(GetPlayer(1, client))
		SetEntProp(client, Prop_Data, "m_takedamage", GetCmdArgInt(2) ? 1 : 2);
	return Plugin_Handled;
}

Action Px_Lives(int args)
{
	int client;
	if(GetPlayer(1, client))
	{
		BossData boss = FF2R_GetBossData(client);
		if(boss)
			boss.Lives = GetCmdArgInt(2);
	}
	return Plugin_Handled;
}

Action Px_Say(int args)
{
	char word[128];
	GetCmdArgString(word, sizeof(word));
	Write("NOTE %s", word);
	return Plugin_Handled;
}

Action Px_Event(int args)
{
	char name[64];
	GetCmdArg(1, name, sizeof(name));
	Event event = CreateEvent(name, true);
	if(event)
	{
		int client = GetCmdArgInt(2), other = GetCmdArgInt(3);
		if(client) event.SetInt("userid", GetClientUserId(client));
		if(client) event.SetInt("ownerid", GetClientUserId(client));
		if(GetCmdArgs() > 3) event.SetInt("object", GetCmdArgInt(4));
		if(!StrContains(name, "player_upgraded"))
		{
			int entity = -1;
			while((entity = FindEntityByClassname(entity, "obj_sentrygun")) != -1)
			{
				if(GetEntPropEnt(entity, Prop_Send, "m_hBuilder") == client)
					event.SetInt("index", entity);
			}
		}
		if(other) event.SetInt("attacker", GetClientUserId(other));
		event.Fire();
	}
	return Plugin_Handled;
}

Action Px_Info(int args)
{
	for(int entity = MaxClients + 1; entity < MAX_ENTITIES; entity++)
	{
		if(!IsValidEntity(entity))
			continue;
		char class[64], model[128];
		GetEntityClassname(entity, class, sizeof(class));
		if(StrContains(class, "tf_projectile") && StrContains(class, "prop_") && StrContains(class, "obj_") && StrContains(class, "item_") && StrContains(class, "tf_weapon") && StrContains(class, "env_") && StrContains(class, "info_particle") && StrContains(class, "tf_generic") && StrContains(class, "entity_") && StrContains(class, "base_boss") && StrContains(class, "tf_ammo") && StrContains(class, "info_target"))
			continue;
		int r, g, b, a;
		if(HasEntProp(entity, Prop_Send, "m_clrRender"))
			GetEntityRenderColor(entity, r, g, b, a);
		if(HasEntProp(entity, Prop_Data, "m_ModelName"))
			GetEntPropString(entity, Prop_Data, "m_ModelName", model, sizeof(model));
		if(HasEntProp(entity, Prop_Send, "m_nModelIndexOverrides") && GetEntProp(entity, Prop_Send, "m_nModelIndexOverrides", _, 0) > 0)
			ReadStringTable(FindStringTable("modelprecache"), GetEntProp(entity, Prop_Send, "m_nModelIndexOverrides", _, 0), model, sizeof(model));
		float pos[3], vel[3], ang[3];
		if(HasEntProp(entity, Prop_Data, "m_vecAbsOrigin")) GetEntPropVector(entity, Prop_Data, "m_vecAbsOrigin", pos);
		int parent = HasEntProp(entity, Prop_Data, "m_pParent") ? GetEntPropEnt(entity, Prop_Data, "m_pParent") : -1;
		if(parent != -1)
		{
			// The game only works out where it is once someone asks
			float local[3];
			GetEntPropVector(parent, Prop_Data, "m_vecAbsOrigin", pos);
			GetEntPropVector(entity, Prop_Data, "m_vecOrigin", local);
			AddVectors(pos, local, pos);
		}
		if(HasEntProp(entity, Prop_Data, "m_vecAbsVelocity")) GetEntPropVector(entity, Prop_Data, "m_vecAbsVelocity", vel);
		if(HasEntProp(entity, Prop_Data, "m_angAbsRotation")) GetEntPropVector(entity, Prop_Data, "m_angAbsRotation", ang);
		Write("INFO %d %s color=%d,%d,%d,%d scale=%.2f skin=%d speed=%.0f owner=%d team=%d hp=%d pos=%.0f,%.0f,%.0f ang=%.0f,%.0f crit=%d model=%s", entity, class, r, g, b, a, HasEntProp(entity, Prop_Send, "m_flModelScale") ? GetEntPropFloat(entity, Prop_Send, "m_flModelScale") : 1.0, HasEntProp(entity, Prop_Send, "m_nSkin") ? GetEntProp(entity, Prop_Send, "m_nSkin") : 0, GetVectorLength(vel),
			HasEntProp(entity, Prop_Send, "m_hOwnerEntity") ? GetEntPropEnt(entity, Prop_Send, "m_hOwnerEntity") : -1, HasEntProp(entity, Prop_Send, "m_iTeamNum") ? GetEntProp(entity, Prop_Send, "m_iTeamNum") : 0, HasEntProp(entity, Prop_Data, "m_iHealth") ? GetEntProp(entity, Prop_Data, "m_iHealth") : 0, pos[0], pos[1], pos[2], ang[0], ang[1], HasEntProp(entity, Prop_Send, "m_bCritical") ? GetEntProp(entity, Prop_Send, "m_bCritical") : -1, model);
	}
	return Plugin_Handled;
}

// Colors, width and ends of beams, which "EFFECT" leaves out
Action OnBeamDetail(const char[] te, const int[] clients, int count, float delay)
{
	if(!Recording)
		return Plugin_Continue;
	float a[3], b[3];
	float width = TE_ReadFloat("m_fWidth"), life = TE_ReadFloat("m_fLife");
	int start, end;
	if(StrEqual(te, "BeamRingPoint"))
	{
		TE_ReadVector("m_vecCenter", a);
		b[0] = TE_ReadFloat("m_flStartRadius");
		b[1] = TE_ReadFloat("m_flEndRadius");
	}
	else if(StrEqual(te, "BeamPoints"))
	{
		TE_ReadVector("m_vecStartPoint", a);
		TE_ReadVector("m_vecEndPoint", b);
	}
	else
	{
		start = TE_ReadNum("m_nStartEntity") & 0xFFF;
		end = TE_ReadNum("m_nEndEntity") & 0xFFF;
	}
	Write("BEAM %s color=%d,%d,%d,%d width=%.1f life=%.2f from=%.0f,%.0f,%.0f to=%.0f,%.0f,%.0f ents=%d,%d count=%d", te, TE_ReadNum("r"), TE_ReadNum("g"), TE_ReadNum("b"), TE_ReadNum("a"), width, life, a[0], a[1], a[2], b[0], b[1], b[2], start, end, count);
	return Plugin_Continue;
}

Action Px_Heal(int args)
{
	int medic, patient;
	if(!GetPlayer(1, medic) || !GetPlayer(2, patient))
		return Plugin_Handled;
	TakeOut(medic, 1);
	PlaceNear(medic, patient);
	LookAt[medic] = patient;
	Turned[medic] = false;
	Buttons[medic] = IN_ATTACK;
	PressUntil[medic] = GetGameTime() + 3.0;
	return Plugin_Handled;
}

void PlaceNear(int client, int target)
{
	float pos[3];
	GetClientAbsOrigin(target, pos);
	pos[0] += 80.0;
	TeleportEntity(client, pos, NULL_VECTOR, view_as<float>({0.0, 0.0, 0.0}));
}

Action Px_Sequence(int args)
{
	int client;
	if(!GetPlayer(1, client))
		return Plugin_Handled;
	
	char classname[64] = "none";
	int index = -1;
	int weapon = GetEntPropEnt(client, Prop_Send, "m_hActiveWeapon");
	if(weapon != -1)
	{
		GetEntityClassname(weapon, classname, sizeof(classname));
		if(HasEntProp(weapon, Prop_Send, "m_iItemDefinitionIndex"))
			index = GetEntProp(weapon, Prop_Send, "m_iItemDefinitionIndex");
	}
	Write("SEQUENCE %d %d class=%d active=%s:%d ground=%d", client, GetEntProp(client, Prop_Send, "m_nSequence"), GetEntProp(client, Prop_Send, "m_iClass"), classname, index, GetEntityFlags(client) & FL_ONGROUND ? 1 : 0);
	return Plugin_Handled;
}

Action Px_Flying(int args)
{
	char class[64];
	GetCmdArg(1, class, sizeof(class));
	int entity = -1;
	while((entity = FindEntityByClassname(entity, class)) != -1)
	{
		float speed[3];
		GetEntPropVector(entity, Prop_Data, "m_vecAbsVelocity", speed);
		Write("FLYING %d %.0f %.0f", entity, GetVectorLength(speed), speed[2]);
	}
	return Plugin_Handled;
}

Action Px_Dump(int args)
{
	char class[64];
	GetCmdArg(1, class, sizeof(class));
	int entity = FindEntityByClassname(-1, class);
	if(entity == -1)
	{
		Write("DUMP none");
		return Plugin_Handled;
	}
	
	int base = FindSendPropInfo("CTFGrenadePipebombProjectile", "m_hDeflectOwner");
	Write("DUMP %s damage=%.2f type=%d", class, GetEntPropFloat(entity, Prop_Data, "m_flDamage"), GetEntProp(entity, Prop_Send, "m_iType"));
	for(int i = -100; i <= 300; i += 4)
	{
		float value = GetEntDataFloat(entity, base + i);
		if(value > 0.001 && value < 100000.0)
			Write("DUMP %d %.3f", i, value);
	}
	return Plugin_Handled;
}


Action Px_Give(int args)
{
	int client;
	if(!GetPlayer(1, client))
		return Plugin_Handled;
	char class[64];
	GetCmdArg(2, class, sizeof(class));
	int weapon = CreateEntityByName(class);
	if(weapon == -1)
		return Plugin_Handled;
	SetEntProp(weapon, Prop_Send, "m_iItemDefinitionIndex", GetCmdArgInt(3));
	SetEntProp(weapon, Prop_Send, "m_bInitialized", 1);
	SetEntProp(weapon, Prop_Send, "m_iEntityQuality", 6);
	SetEntProp(weapon, Prop_Send, "m_iEntityLevel", 1);
	DispatchSpawn(weapon);
	int slot = StrContains(class, "jar") != -1 || StrContains(class, "cleaver") != -1 ? 1 : StrEqual(class, "tf_weapon_compound_bow") ? 0 : 2;
	TF2_RemoveWeaponSlot(client, slot);
	EquipPlayerWeapon(client, weapon);
	SetEntPropEnt(client, Prop_Send, "m_hActiveWeapon", weapon);
	int type = GetEntProp(weapon, Prop_Send, "m_iPrimaryAmmoType");
	if(type > 0)
		SetEntProp(client, Prop_Send, "m_iAmmo", slot ? 1 : 12, _, type);
	return Plugin_Handled;
}

Action Px_Step(int args)
{
	int client;
	if(!GetPlayer(1, client))
		return Plugin_Handled;
	float pos[3], ang[3], fwd[3], mins[3] = {-60.0, -60.0, 0.0}, maxs[3] = {60.0, 60.0, 0.0};
	GetClientAbsOrigin(client, pos);
	GetClientEyeAngles(client, ang);
	ang[0] = 0.0;
	GetAngleVectors(ang, fwd, NULL_VECTOR, NULL_VECTOR);
	ScaleVector(fwd, GetCmdArgFloat(2) + 60.0);
	AddVectors(pos, fwd, pos);
	maxs[2] = GetCmdArgFloat(3);
	int entity = CreateEntityByName("prop_dynamic_override");
	DispatchKeyValue(entity, "model", "models/props_gameplay/resupply_locker.mdl");
	DispatchKeyValue(entity, "solid", "2");
	TeleportEntity(entity, pos, {0.0, 0.0, 0.0}, NULL_VECTOR);
	DispatchSpawn(entity);
	SetEntProp(entity, Prop_Send, "m_nSolidType", 2);
	SetEntPropVector(entity, Prop_Send, "m_vecMins", mins);
	SetEntPropVector(entity, Prop_Send, "m_vecMaxs", maxs);
	SetEntProp(entity, Prop_Send, "m_usSolidFlags", 0);
	SetEntProp(entity, Prop_Send, "m_CollisionGroup", 0);
	CreateTimer(5.0, Px_StepEnd, EntIndexToEntRef(entity));
	return Plugin_Handled;
}

Action Px_StepEnd(Handle timer, int ref)
{
	int entity = EntRefToEntIndex(ref);
	if(entity != -1)
		RemoveEntity(entity);
	return Plugin_Stop;
}

Action Px_Stats(int args)
{
	int client;
	if(!GetPlayer(1, client))
		return Plugin_Handled;
	int medigun = GetPlayerWeaponSlot(client, 1), rifle = GetPlayerWeaponSlot(client, 0);
	Write("STATS %d step=%.1f rifle=%.0f uber=%.2f cloak=%.0f", client, GetEntPropFloat(client, Prop_Send, "m_flStepSize"),
		rifle != -1 && HasEntProp(rifle, Prop_Send, "m_flChargedDamage") ? GetEntPropFloat(rifle, Prop_Send, "m_flChargedDamage") : -1.0,
		medigun != -1 && HasEntProp(medigun, Prop_Send, "m_flChargeLevel") ? GetEntPropFloat(medigun, Prop_Send, "m_flChargeLevel") : -1.0,
		GetEntPropFloat(client, Prop_Send, "m_flCloakMeter"));
	char list[300];
	int ids[20], count = TF2Attrib_ListDefIndices(client, ids);
	for(int i; i < count && i < sizeof(ids); i++)
	{
		Address attribute = TF2Attrib_GetByDefIndex(client, ids[i]);
		if(attribute != Address_Null)
			Format(list, sizeof(list), "%s%d:%.2f ", list, ids[i], TF2Attrib_GetValue(attribute));
	}
	Write("ATTRIBS %d %s", client, list);
	return Plugin_Handled;
}


Action Px_Own(int args)
{
	int client;
	if(!GetPlayer(1, client))
		return Plugin_Handled;
	char class[64];
	GetCmdArg(2, class, sizeof(class));
	int entity = -1, newest = -1;
	while((entity = FindEntityByClassname(entity, class)) != -1)
	{
		if(newest == -1 || EntIndexToEntRef(entity) > EntIndexToEntRef(newest))
			newest = entity;
	}
	if(newest == -1)
		return Plugin_Handled;
	SetEntPropEnt(newest, Prop_Send, "m_hOwnerEntity", client);
	SetEntProp(newest, Prop_Send, "m_iTeamNum", GetClientTeam(client));
	Write("OWN %d %d", newest, client);
	return Plugin_Handled;
}

Action Px_Hide(int args)
{
	int client;
	if(!GetPlayer(1, client))
		return Plugin_Handled;
	int weapon = GetPlayerWeaponSlot(client, GetCmdArgInt(2));
	if(weapon != -1)
	{
		SetEntityRenderMode(weapon, RENDER_ENVIRONMENTAL);
		SetEntityRenderColor(weapon, 255, 255, 255, 255);
	}
	return Plugin_Handled;
}

Action Px_LookOf(int args)
{
	int client;
	if(!GetPlayer(1, client))
		return Plugin_Handled;
	char list[128];
	int r, g, b, a;
	GetEntityRenderColor(client, r, g, b, a);
	FormatEx(list, sizeof(list), "%d/%d", GetEntityRenderMode(client), a);
	for(int slot; slot < 3; slot++)
	{
		int weapon = GetPlayerWeaponSlot(client, slot);
		if(weapon == -1)
		{
			StrCat(list, sizeof(list), " none");
			continue;
		}
		GetEntityRenderColor(weapon, r, g, b, a);
		Format(list, sizeof(list), "%s %d/%d", list, GetEntityRenderMode(weapon), a);
	}
	Write("LOOKS %d %s", client, list);
	return Plugin_Handled;
}


Action Px_Unboss(int args)
{
	int client;
	if(GetPlayer(1, client))
		FF2R_CreateBoss(client);
	return Plugin_Handled;
}

Action Px_Packed(int args)
{
	int client;
	if(!GetPlayer(1, client))
		return Plugin_Handled;
	char list[512], classname[64];
	int entity = -1;
	while((entity = FindEntityByClassname(entity, "tf_weapon_*")) != -1)
	{
		int parent = GetEntPropEnt(entity, Prop_Data, "m_hMoveParent");
		if(parent != client && GetEntPropEnt(entity, Prop_Send, "m_hOwner") != client)
			continue;
		bool has;
		for(int i; i < GetEntPropArraySize(client, Prop_Send, "m_hMyWeapons"); i++)
		{
			if(GetEntPropEnt(client, Prop_Send, "m_hMyWeapons", i) == entity)
				has = true;
		}
		GetEntityClassname(entity, classname, sizeof(classname));
		Format(list, sizeof(list), "%s %s:%s:hidden=%d:state=%d:on=%d:own=%d:sent=%s%s", list, classname, has ? "has" : "off", (GetEntProp(entity, Prop_Send, "m_fEffects") & 32) ? 1 : 0, GetEntProp(entity, Prop_Send, "m_iState"), parent == client, GetEntPropEnt(entity, Prop_Send, "m_hOwner") == client, (GetEdictFlags(entity) & FL_EDICT_DONTSEND) ? "never" : (GetEdictFlags(entity) & FL_EDICT_ALWAYS) ? "always" : "near", GetEntPropEnt(client, Prop_Send, "m_hActiveWeapon") == entity ? ":active" : "");
	}
	Write("PACKED %d%s", client, list);
	return Plugin_Handled;
}

Action Rv_Own(int args)
{
	int client = GetCmdArgInt(1), newest = -1;
	for(int entity = -1; (entity = FindEntityByClassname(entity, "tf_projectile_rocket")) != -1;)
		newest = entity;
	if(newest != -1)
	{
		SetEntPropEnt(newest, Prop_Send, "m_hOwnerEntity", client);
		SetEntProp(newest, Prop_Send, "m_iTeamNum", GetClientTeam(client));
		SetEntProp(newest, Prop_Send, "m_iDeflected", 1);
	}
	return Plugin_Handled;
}
Action Rv_Boss(int args)
{
	char title[64];
	GetCmdArg(2, title, sizeof(title));
	ServerCommand("ff2_makeboss \"#%d\" \"%s\" 2", GetClientUserId(GetCmdArgInt(1)), title);
	return Plugin_Handled;
}
Action Rv_Strip(int args)
{
	TF2_RemoveWeaponSlot(GetCmdArgInt(1), GetCmdArgInt(2));
	return Plugin_Handled;
}
