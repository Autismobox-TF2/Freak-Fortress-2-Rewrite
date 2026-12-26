/*
	Functions that tf2attributes.sp, tf2items.sp and tf2utils.sp need
*/

#pragma semicolon 1
#pragma newdecls required

static Handle SDKGetMaxHealth;
static Handle SDKEquipWearable;

void ItemTools_PluginStart()
{
	GameData gamedata = new GameData("sdkhooks.games");
	StartPrepSDKCall(SDKCall_Player);
	PrepSDKCall_SetFromConf(gamedata, SDKConf_Virtual, "GetMaxHealth");
	PrepSDKCall_SetReturnInfo(SDKType_PlainOldData, SDKPass_ByValue);
	SDKGetMaxHealth = EndPrepSDKCall();
	if(!SDKGetMaxHealth)
		LogError("[Gamedata] Could not find GetMaxHealth");
	
	delete gamedata;
	
	StartPrepSDKCall(SDKCall_Player);
	if(TF2Tools_Loaded())
	{
		gamedata = new GameData("sm-tf2.games");
		PrepSDKCall_SetVirtual(gamedata.GetOffset("RemoveWearable") - 1);
	}
	else
	{
		gamedata = new GameData("ff2");
		PrepSDKCall_SetVirtual(gamedata.GetOffset("CBasePlayer::EquipWearable"));
	}
	
	PrepSDKCall_AddParameter(SDKType_CBaseEntity, SDKPass_Pointer);
	SDKEquipWearable = EndPrepSDKCall();
	if(!SDKEquipWearable)
		LogError("[Gamedata] Could not find EquipWearable");
	
	delete gamedata;
}

stock int SDKCall_GetMaxHealth(int client)
{
	return SDKGetMaxHealth ? SDKCall(SDKGetMaxHealth, client) : GetEntProp(client, Prop_Data, "m_iMaxHealth");
}

stock void SDKCall_EquipWearable(int client, int entity)
{
	if(SDKEquipWearable)
	{
		SDKCall(SDKEquipWearable, client, entity);
	}
	else
	{
		RemoveEntity(entity);
	}
}

stock bool TF2_GetItem(int client, int &weapon, int &pos)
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
