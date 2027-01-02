/*
	"special_mvm_teleporter" works with the Teleporters of players, and leaves one that nobody built alone
*/

#pragma semicolon 1
#pragma newdecls required

static int TeleporterPushes;

public void Steps_ff2_test_teleporter()
{
	AddStep(Step_TeleporterNobody);
	AddStep(Step_TeleporterBoss);
}

// The ability makes a "trigger_push" at each Teleporter that it uses
static int CountPushes()
{
	int count;
	int entity = -1;
	while((entity = FindEntityByClassname(entity, "trigger_push")) != -1)
		count++;
	return count;
}

static void MakeTeleporter(int builder)
{
	float pos[3];
	GetClientAbsOrigin(FindEnemy(), pos);
	int entity = CreateEntityByName("obj_teleporter");
	TeleportEntity(entity, pos);
	SetEntProp(entity, Prop_Send, "m_iTeamNum", GetClientTeam(Boss));
	if(builder)
		SetEntPropEnt(entity, Prop_Send, "m_hBuilder", builder);
	DispatchSpawn(entity);
}

static bool Step_TeleporterNobody()
{
	TeleporterPushes = CountPushes();
	MakeTeleporter(0);	// Used to give an error, which fails the round
	CheckInt(CountPushes(), TeleporterPushes, "places to start, with a Teleporter that nobody built");
	return true;
}

static bool Step_TeleporterBoss()
{
	MakeTeleporter(Boss);
	CheckInt(CountPushes(), TeleporterPushes + 1, "places to start, with a Teleporter of the boss");
	return true;
}
