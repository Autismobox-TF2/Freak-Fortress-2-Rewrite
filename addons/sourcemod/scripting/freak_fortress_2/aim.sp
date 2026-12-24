/*
	Finds the player a client is aiming at
*/

#pragma semicolon 1
#pragma newdecls required

static int AimClient;
static int AimTeam;

// Returns the player under the crosshair, 0 if there is none
// "width" makes aiming easier. World geometry always blocks the view, players of the ignored team never do
stock int Aim_GetTarget(int client, float distance = 10000.0, float width = 20.0, int ignoreTeam = -1)
{
	float start[3], angles[3], end[3];
	GetClientEyePosition(client, start);
	GetClientEyeAngles(client, angles);
	
	GetAngleVectors(angles, end, NULL_VECTOR, NULL_VECTOR);
	ScaleVector(end, distance);
	AddVectors(start, end, end);
	
	AimClient = client;
	AimTeam = ignoreTeam;
	
	TR_TraceRayFilter(start, end, MASK_SHOT, RayType_EndPoint, Aim_TraceFilter);
	int target = Aim_GetHitPlayer();
	if(target || width <= 0.0)
		return target;
	
	float maxs[3], mins[3];
	for(int i; i < sizeof(maxs); i++)
	{
		maxs[i] = width / 2.0;
		mins[i] = -maxs[i];
	}
	
	// Stop at the wall behind the crosshair, so the wider trace doesn't reach past it
	TR_GetEndPosition(end);
	TR_TraceHullFilter(start, end, mins, maxs, MASK_SHOT_HULL, Aim_TraceFilter);
	return Aim_GetHitPlayer();
}

static int Aim_GetHitPlayer()
{
	int target = TR_GetEntityIndex();
	return (TR_DidHit() && target > 0 && target <= MaxClients) ? target : 0;
}

static bool Aim_TraceFilter(int entity, int mask)
{
	if(entity > 0 && entity <= MaxClients)
		return entity != AimClient && GetClientTeam(entity) != AimTeam;
	
	return !entity;
}
