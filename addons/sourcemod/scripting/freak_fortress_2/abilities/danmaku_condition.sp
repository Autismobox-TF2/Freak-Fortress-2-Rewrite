/*
	"rage_danmaku_condition": conditions together with more damage

	void DanmakuCondition_PutInServer(int client)
	void DanmakuCondition_Rage(int client, AbilityData ability)
	void DanmakuCondition_BossRemoved(int client)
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

static float DamageMulti[MAXTF2PLAYERS];
static float DamageMultiFor[MAXTF2PLAYERS];

void DanmakuCondition_Rage(int client, AbilityData ability)
{
	DamageMulti[client] = ability.GetFloat("damage", 1.0);
	DamageMultiFor[client] = GetGameTime() + ability.GetFloat("duration");

	float scare = ability.GetFloat("scare");
	if(scare > 0.0)
	{
		scare *= scare;

		int team = GetClientTeam(client);
		char classname[16];
		float pos1[3], pos2[3];
		GetClientAbsOrigin(client, pos1);
		for(int target = 1; target <= MaxClients; target++)
		{
			if(client != target && IsClientInGame(target) && !FF2R_GetBossData(target) && IsPlayerAlive(target) && !IsInvuln(target) && GetClientTeam(target) != team)
			{
				GetClientEyePosition(target, pos2);
				if(GetVectorDistance(pos1, pos2, true) < scare)
				{
					TF2Tools_GetClassName(TF2_GetPlayerClass(target), classname, sizeof(classname));
					FF2R_EmitBossSoundToAll("sound_danmaku_reaction", client, classname, target, SNDCHAN_VOICE, 90);
				}
			}
		}
	}

	ConfigData conds = ability.GetSection("conditions");
	if(conds)
	{
		StringMapSnapshot snap = conds.Snapshot();

		int length = snap.Length;
		for(int i; i < length; i++)
		{
			int size = snap.KeyBufferSize(i) + 1;
			char[] key = new char[size];
			snap.GetKey(i, key, size);

			TF2Tools_AddCondition(client, view_as<TFCond>(StringToInt(key)), conds.GetFloat(key, TFCondDuration_Infinite));
		}

		delete snap;
	}
}

void DanmakuCondition_BossRemoved(int client)
{
	DamageMultiFor[client] = 0.0;
}

void DanmakuCondition_PutInServer(int client)
{
	SDKHook(client, SDKHook_OnTakeDamage, OnConditionDamage);
}

// The forward below only exists with the plugin TFOnTakeDamage
static Action OnConditionDamage(int victim, int &attacker, int &inflictor, float &damage, int &damagetype, int &weapon, float damageForce[3], float damagePosition[3], int damagecustom)
{
	if(LibraryExists("tf_ontakedamage"))
		return Plugin_Continue;

	CritType crit = (damagetype & DMG_CRIT) ? CritType_Crit : CritType_None;
	return TF2_OnTakeDamage(victim, attacker, inflictor, damage, damagetype, weapon, damageForce, damagePosition, damagecustom, crit);
}

public Action TF2_OnTakeDamage(int victim, int &attacker, int &inflictor, float &damage, int &damagetype, int &weapon, float damageForce[3], float damagePosition[3], int damagecustom, CritType &critType)
{
	if(attacker > 0 && attacker <= MaxClients && DamageMultiFor[attacker] > GetGameTime())
	{
		damage *= DamageMulti[attacker];
		return Plugin_Changed;
	}
	
	return Plugin_Continue;
}

static bool IsInvuln(int client)
{
	return (TF2_IsPlayerInCondition(client, TFCond_Ubercharged) ||
		TF2_IsPlayerInCondition(client, TFCond_UberchargedCanteen) ||
		TF2_IsPlayerInCondition(client, TFCond_UberchargedHidden) ||
		TF2_IsPlayerInCondition(client, TFCond_UberchargedOnTakeDamage) ||
		TF2_IsPlayerInCondition(client, TFCond_Bonked) ||
		TF2_IsPlayerInCondition(client, TFCond_HalloweenGhostMode) ||
		!GetEntProp(client, Prop_Data, "m_takedamage"));
}
