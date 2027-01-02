/*
	"rage_next_hit" with slots that hurt someone: that damage isn't one of the next hits
*/

#pragma semicolon 1
#pragma newdecls required

public void Steps_ff2_test_next_hit()
{
	AddStep(Step_NextHitFirst);
	AddStep(Step_NextHitSecond);
	AddStep(Step_NextHitThird);
	AddStep(Step_NextHitFourth);
	AddStep(Step_NextHitDone);
}

static bool Step_NextHitFirst()
{
	Bosses_UseSlot(Boss, 30, 30);
	Hurt(FindEnemy(), Boss, 5.0);
	Wait(0.5);
	return true;
}

static bool Step_NextHitSecond()
{
	CheckInt(Uses("special_test_next_hit"), 1, "uses of the slot after one hit");
	Hurt(FindEnemy(), Boss, 5.0);
	Wait(0.5);
	return true;
}

static bool Step_NextHitThird()
{
	CheckInt(Uses("special_test_next_hit"), 2, "uses of the slot after two hits");
	Hurt(FindEnemy(), Boss, 5.0);
	Wait(0.5);
	return true;
}

static bool Step_NextHitFourth()
{
	CheckInt(Uses("special_test_next_hit"), 3, "uses of the slot after three hits");
	Hurt(FindEnemy(), Boss, 5.0);
	Wait(0.5);
	return true;
}

static bool Step_NextHitDone()
{
	CheckInt(Uses("special_test_next_hit"), 3, "uses of the slot after a hit more than \"hits\"");
	return true;
}
