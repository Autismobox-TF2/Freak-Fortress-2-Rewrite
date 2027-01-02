/*
	"special_damage_multi" with 0: the boss can't hurt anyone or anything
*/

#pragma semicolon 1
#pragma newdecls required

public void Steps_ff2_test_no_damage()
{
	AddStep(Step_NoDamagePlayer);
	AddStep(Step_NoDamageBuilding);
}

static bool Step_NoDamagePlayer()
{
	int client = FindEnemy();
	int health = GetClientHealth(client);
	Hurt(client, Boss, 20.0);
	CheckInt(GetClientHealth(client), health, "health of a player after a hit of a boss that does no damage");
	return true;
}

static bool Step_NoDamageBuilding()
{
	int client = FindEnemy();
	float pos[3];
	GetClientAbsOrigin(client, pos);
	int entity = CreateEntityByName("obj_dispenser");
	TeleportEntity(entity, pos);
	SetEntProp(entity, Prop_Send, "m_iTeamNum", GetClientTeam(client));
	DispatchSpawn(entity);
	SetEntityHealth(entity, 100);
	Hurt(entity, Boss, 20.0);
	CheckInt(GetEntProp(entity, Prop_Send, "m_iHealth"), 100, "health of a building after a hit of a boss that does no damage");
	RemoveEntity(entity);
	return true;
}
