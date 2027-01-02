/*
	"damage" of "rage_danmaku_condition" and "critmulti" of "special_danmaku_soul" work without the plugin TFOnTakeDamage
*/

#pragma semicolon 1
#pragma newdecls required

public void Steps_ff2_test_danmaku_damage()
{
	AddStep(Step_DanmakuCritical);
	AddStep(Step_DanmakuCondition);
	AddStep(Step_DanmakuOver);
}

// The damage of a hit by the boss
static int DanmakuHit(float damage, int type)
{
	int client = FindEnemy();
	SetEntityHealth(client, 200);
	SDKHooks_TakeDamage(client, Boss, Boss, damage, type, -1, NULL_VECTOR, NULL_VECTOR, false);
	int lost = 200 - GetClientHealth(client);
	SetEntityHealth(client, 200);
	return lost;
}

static bool Step_DanmakuCritical()
{
	CheckInt(DanmakuHit(40.0, DMG_CLUB), 40, "damage of a normal hit");
	CheckInt(DanmakuHit(40.0, DMG_CLUB|DMG_CRIT), 60, "damage of a critical hit of 120 with half the damage");
	
	Bosses_UseSlot(Boss, 30, 30);
	return true;
}

static bool Step_DanmakuCondition()
{
	CheckInt(DanmakuHit(20.0, DMG_CLUB), 60, "damage of a hit with three times the damage");
	CheckInt(DanmakuHit(20.0, DMG_CLUB|DMG_CRIT), 90, "damage of a critical hit with both");
	Wait(1.2);
	return true;
}

static bool Step_DanmakuOver()
{
	CheckInt(DanmakuHit(20.0, DMG_CLUB), 20, "damage of a hit after the ability");
	return true;
}
