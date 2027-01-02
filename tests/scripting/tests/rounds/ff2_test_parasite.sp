/*
	"rage_parasite" hurts invulnerable players, who stay invulnerable for as long as they would without it
*/

#pragma semicolon 1
#pragma newdecls required

static int ParasiteHealth[MAXTF2PLAYERS];

public void Steps_ff2_test_parasite()
{
	AddStep(Step_ParasiteStart);
	AddStep(Step_ParasiteHurts);
	AddStep(Step_ParasiteOver);
}

static bool IsParasiteEnemy(int client)
{
	return IsClientInGame(client) && IsPlayerAlive(client) && !Client(client).IsBoss && GetClientTeam(client) == Gamemode_MercTeam();
}

static bool Step_ParasiteStart()
{
	for(int client = 1; client <= MaxClients; client++)
	{
		if(IsParasiteEnemy(client))
		{
			ParasiteHealth[client] = GetClientHealth(client);
			TF2_AddCondition(client, TFCond_Ubercharged, 3.0);
		}
	}
	
	Bosses_UseSlot(Boss, 30, 30);
	Wait(2.0);
	return true;
}

static bool Step_ParasiteHurts()
{
	int hurt;
	for(int client = 1; client <= MaxClients; client++)
	{
		if(!IsParasiteEnemy(client))
			continue;
		
		Check(TF2_IsPlayerInCondition(client, TFCond_Ubercharged), "a player isn't invulnerable anymore after 2 of the 3 seconds");
		if(GetClientHealth(client) < ParasiteHealth[client])
			hurt++;
	}
	
	CheckInt(hurt, 1, "players that the parasite hurt");
	Wait(2.5);
	return true;
}

static bool Step_ParasiteOver()
{
	for(int client = 1; client <= MaxClients; client++)
	{
		if(IsParasiteEnemy(client))
			Check(!TF2_IsPlayerInCondition(client, TFCond_Ubercharged), "a player is still invulnerable 4.5 seconds after getting it for 3 seconds");
	}
	return true;
}
