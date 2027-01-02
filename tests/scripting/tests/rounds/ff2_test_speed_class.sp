/*
	"rage_speed" with a part of the normal speed, on someone who became another class during the last one
*/

#pragma semicolon 1
#pragma newdecls required

static int Runner;

public void Steps_ff2_test_speed_class()
{
	AddStep(Step_SpeedFirst);
	AddStep(Step_SpeedDies);
	AddStep(Step_SpeedComesBack);
	AddStep(Step_SpeedAgain);
	AddStep(Step_SpeedOther);
	AddStep(Step_SpeedAlive);
	AddStep(Step_SpeedTwice);
}

static float GetSpeed()
{
	return GetEntPropFloat(Runner, Prop_Send, "m_flMaxspeed");
}

static bool Step_SpeedFirst()
{
	Runner = FindEnemy();
	TF2_SetPlayerClass(Runner, TFClass_Heavy, _, false);
	TF2_RegeneratePlayer(Runner);
	Wait(0.3);
	return true;
}

static bool Step_SpeedDies()
{
	static bool used;
	if(!used)
	{
		used = true;
		CheckFloat(GetSpeed(), 230.0, "speed of a Heavy");
		Bosses_UseSlot(Boss, 30, 30);
		Wait(0.3);
		return false;
	}
	
	CheckFloat(GetSpeed(), 115.0, "half the speed of a Heavy");
	ForcePlayerSuicide(Runner);
	Wait(0.3);
	return true;
}

static bool Step_SpeedComesBack()
{
	TF2_SetPlayerClass(Runner, TFClass_Scout, _, true);
	TF2_RespawnPlayer(Runner);
	Wait(0.5);
	return true;
}

static bool Step_SpeedAgain()
{
	Check(IsPlayerAlive(Runner), "the player didn't come back");
	CheckFloat(GetSpeed(), 400.0, "speed of a Scout");
	Bosses_UseSlot(Boss, 30, 30);
	Wait(0.3);
	return true;
}

static bool Step_SpeedOther()
{
	CheckFloat(GetSpeed(), 200.0, "half the speed of a Scout, who was a Heavy before");
	Bosses_UseSlot(Boss, 31, 31);
	Wait(0.3);
	return true;
}

// Still alive, and still slowed down as a Scout
static bool Step_SpeedAlive()
{
	Check(TF2_GetPlayerClass(Runner) == TFClass_Heavy, "\"rage_class\" didn't make the player a Heavy");
	Bosses_UseSlot(Boss, 30, 30);
	Wait(0.3);
	return true;
}

static bool Step_SpeedTwice()
{
	static bool again;
	CheckFloat(GetSpeed(), 115.0, again ? "half the speed of a Heavy, used twice" : "half the speed of a Heavy, who was a Scout before and didn't die");
	if(again)
		return true;
	
	again = true;
	Bosses_UseSlot(Boss, 30, 30);
	Wait(0.3);
	return false;
}
