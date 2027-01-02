/*
	"special_interval": activates slots again and again, with a random time in between

	Goes in a plugin that has formula_parser.sp

	void Interval_BossCreated(int client, BossData boss, bool setup)
	void Interval_BossRemoved(int client)
	void Interval_BossModifier(BossData boss, ConfigData cfg)
	void Interval_AliveChanged(const int[] alive, int teams)
	void Interval_RoundEnd()
*/

#pragma semicolon 1
#pragma newdecls required

#define INTERVAL_MAX_PLAYERS	32	// Formulas such as "40-n" would reach 0 on servers with more places

static Handle IntervalTimer[MAXTF2PLAYERS];
static bool IntervalStopped[MAXTF2PLAYERS];	// Since the last time it activated slots
static int IntervalAlive[TFTeam_MAXLimit];

void Interval_BossCreated(int client, BossData boss, bool setup)
{
	if(setup || IntervalTimer[client])
		return;
	
	AbilityData ability = boss.GetAbility("special_interval");
	if(ability.IsMyPlugin())
		StartInterval(client, ability);
}

void Interval_BossRemoved(int client)
{
	delete IntervalTimer[client];
	IntervalStopped[client] = true;
}

void Interval_BossModifier(BossData boss, ConfigData cfg)
{
	if(cfg.GetBool("nopassive"))
	{
		if(boss.GetAbility("special_interval").IsMyPlugin())
			boss.Remove("special_interval");
	}
}

void Interval_AliveChanged(const int[] alive, int teams)
{
	for(int i; i < teams && i < sizeof(IntervalAlive); i++)
	{
		IntervalAlive[i] = alive[i];
	}
}

void Interval_RoundEnd()
{
	for(int client = 1; client <= MaxClients; client++)
	{
		delete IntervalTimer[client];
		IntervalStopped[client] = true;
	}
}

static void StartInterval(int client, AbilityData ability)
{
	int players;
	for(int i; i < TFTeam_MAX; i++)
	{
		players += IntervalAlive[i];
	}
	
	if(players > INTERVAL_MAX_PLAYERS)
		players = INTERVAL_MAX_PLAYERS;
	
	float mintime, maxtime;
	GetMinMaxFromFormula(mintime, maxtime, ability, "time", players, "0.2");
	IntervalTimer[client] = CreateTimer(GetRandomFloat(mintime, maxtime), Interval_Timer, client);
}

static Action Interval_Timer(Handle timer, int client)
{
	IntervalTimer[client] = null;	// It ends by itself, so nothing else may stop it
	
	AbilityData ability = FF2R_GetBossData(client).GetAbility("special_interval");
	if(ability)
	{
		if(IsPlayerAlive(client))
		{
			int high = GetSlot(ability, "high", GetSlot(ability, "low"));
			int low = GetSlot(ability, "low", high);
			if(high != NO_SLOT)
			{
				if(ability.GetBool("rand"))
					low = high = GetRandomInt(low, high);
				
				IntervalStopped[client] = false;
				DoSlot(client, low, high);
				
				// An ability on that slot changed or removed the boss, or ended the round. A new boss has a timer of its own
				if(IntervalStopped[client])
					return Plugin_Continue;
			}
		}

		StartInterval(client, ability);
	}

	return Plugin_Continue;
}

static void GetMinMaxFromFormula(float &minn, float &maxx, ConfigData cfg, const char[] key, int players, const char[] defaul = NULL_STRING)
{
	static char key2[64], buffer1[512], buffer2[512];

	Format(key2, sizeof(key2), "min%s", key);
	cfg.GetString(key2, buffer1, sizeof(buffer1), ";");

	Format(key2, sizeof(key2), "max%s", key);
	cfg.GetString(key2, buffer2, sizeof(buffer2), ";");

	if(buffer1[0] == ';')
	{
		if(buffer2[0] == ';')
			strcopy(buffer2, sizeof(buffer2), defaul);
		
		maxx = ParseExpr(buffer2, Formula_BasicValue, float(players));
		minn = maxx;
	}
	else if(buffer2[0] == ';')
	{
		minn = ParseExpr(buffer1, Formula_BasicValue, float(players));
		maxx = minn;
	}
	else
	{
		minn = ParseExpr(buffer1, Formula_BasicValue, float(players));
		maxx = ParseExpr(buffer2, Formula_BasicValue, float(players));
	}
}

static void Formula_BasicValue(const char[] var_name, int var_name_len, float &f, any data)
{
	if(CharToLower(var_name[0]) == 'n' || CharToLower(var_name[0]) == 'x')
		f = data;
}
