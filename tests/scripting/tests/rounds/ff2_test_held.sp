/*
	Players who are held by several abilities at the same time: they can move after the last one, not after the first
*/

#pragma semicolon 1
#pragma newdecls required

public void Steps_ff2_test_held()
{
	AddStep(Step_HeldFreeze);
	AddStep(Step_HeldAll);
	AddStep(Step_HeldAfterHold);
	AddStep(Step_HeldAfterTime);
	AddStep(Step_HeldFree);
	AddStep(Step_HeldFly);
	AddStep(Step_HeldFlyStopped);
	AddStep(Step_HeldFlyLong);
	AddStep(Step_HeldFlyAgain);
	AddStep(Step_HeldFlyOver);
}

static void CheckMove(MoveType expected, const char[] when)
{
	CheckInt(view_as<int>(GetEntityMoveType(FindEnemy())), view_as<int>(expected), "way of moving (0 can't, 2 walks, 4 flies) %s", when);
}

static bool Step_HeldFreeze()
{
	Bosses_UseSlot(Boss, 30, 30);
	Wait(0.3);
	return true;
}

static bool Step_HeldAll()
{
	CheckMove(MOVETYPE_NONE, "in the ice");
	Bosses_UseSlot(Boss, 31, 31);	// Until 0.8
	Bosses_UseSlot(Boss, 32, 32);	// Until 1.3
	Wait(0.75);
	return true;
}

static bool Step_HeldAfterHold()
{
	CheckMove(MOVETYPE_NONE, "after \"rage_hold\", in the ice and with the time stopped");
	Wait(0.55);
	return true;
}

static bool Step_HeldAfterTime()
{
	CheckMove(MOVETYPE_NONE, "after \"rage_time_stop\", still in the ice");
	Wait(1.0);
	return true;
}

static bool Step_HeldFree()
{
	CheckMove(MOVETYPE_WALK, "after the ice, the last of three");
	Bosses_UseSlot(Boss, 33, 33);
	Wait(0.2);
	return true;
}

// Flying ends while the time stands still
static bool Step_HeldFly()
{
	CheckMove(MOVETYPE_FLY, "with \"rage_fly\"");
	Bosses_UseSlot(Boss, 32, 32);
	Wait(0.6);
	return true;
}

static bool Step_HeldFlyStopped()
{
	CheckMove(MOVETYPE_NONE, "with the time stopped");
	Wait(1.0);
	return true;
}

static bool Step_HeldFlyLong()
{
	CheckMove(MOVETYPE_WALK, "after \"rage_fly\" ended while the time stood still");
	Bosses_UseSlot(Boss, 34, 34);
	Wait(0.2);
	Bosses_UseSlot(Boss, 32, 32);
	Wait(1.3);
	return true;
}

static bool Step_HeldFlyAgain()
{
	CheckMove(MOVETYPE_FLY, "after the time started again, while \"rage_fly\" still goes on");
	Wait(1.0);
	return true;
}

static bool Step_HeldFlyOver()
{
	CheckMove(MOVETYPE_WALK, "after everything");
	return true;
}
