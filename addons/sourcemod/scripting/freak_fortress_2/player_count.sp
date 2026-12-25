/*
	Settings that can be a formula, where n is the number of living enemies
*/

#pragma semicolon 1
#pragma newdecls required

static int PlayersAlive[TFTeam_MAXLimit];
static bool SpecTeam;
static ConVar CvarFriendlyFire;

public void FF2R_OnAliveChanged2(const int[] alive, const int[] total, int teams)
{
	for(int i; i < teams && i < sizeof(PlayersAlive); i++)
	{
		PlayersAlive[i] = alive[i];
	}
	
	SpecTeam = (total[TFTeam_Unassigned] || total[TFTeam_Spectator]);
}

// How many living players this one can fight
stock int CountEnemies(int client)
{
	if(!CvarFriendlyFire)
		CvarFriendlyFire = FindConVar("mp_friendlyfire");
	
	int team = (client && !CvarFriendlyFire.BoolValue) ? GetClientTeam(client) : -1;
	int amount;
	for(int i = SpecTeam ? TFTeam_Unassigned : TFTeam_Red; i < TFTeam_MAX; i++)
	{
		if(i != team)
			amount += PlayersAlive[i];
	}
	return amount;
}

stock float GetFormula(ConfigData cfg, const char[] key, int client, float usual = 0.0)
{
	static char buffer[1024];
	if(!cfg.GetString(key, buffer, sizeof(buffer)))
		return usual;
	
	return ParseExpr(buffer, Formula_Enemies, client);
}

stock void Formula_Enemies(const char[] var_name, int var_name_len, float &f, any data)
{
	f = float(CountEnemies(data));
}
