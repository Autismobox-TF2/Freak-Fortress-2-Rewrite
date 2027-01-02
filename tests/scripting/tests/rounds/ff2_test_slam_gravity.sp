/*
	"rage_slam" and "rage_gravity" at the same time: the slam has its own gravity until the boss lands, and "rage_gravity" lasts as long as it says
*/

#pragma semicolon 1
#pragma newdecls required

public void Steps_ff2_test_slam_gravity()
{
	AddStep(Step_GravityThenSlam);
	AddStep(Step_GravityDuringDrop);
	AddStep(Step_GravityAfterLanding);
	AddStep(Step_GravityOver);
	AddStep(Step_SlamThenGravity);
	AddStep(Step_SlamWithGravity);
	AddStep(Step_SlamGravityOver);
	AddStep(Step_SlamLanded);
}

static bool InMidair()
{
	return !(GetEntityFlags(Boss) & FL_ONGROUND);
}

static bool Step_GravityThenSlam()
{
	Bosses_UseSlot(Boss, 30, 30);
	CheckFloat(GetEntityGravity(Boss), 0.5, "gravity with \"rage_gravity\"");
	Bosses_UseSlot(Boss, 31, 31);
	Wait(1.0);
	return true;
}

static bool Step_GravityDuringDrop()
{
	Check(InMidair(), "the boss landed too early for this test");
	CheckFloat(GetEntityGravity(Boss), 0.1, "gravity while the slam drops");
	
	// Lands at once
	TeleportEntity(Boss, NULL_VECTOR, NULL_VECTOR, {0.0, 0.0, -2000.0});
	Wait(1.0);
	return true;
}

static bool Step_GravityAfterLanding()
{
	Check(!InMidair(), "the boss didn't land");
	CheckFloat(GetEntityGravity(Boss), 0.5, "gravity after landing, while \"rage_gravity\" still lasts");
	Wait(3.5);
	return true;
}

static bool Step_GravityOver()
{
	CheckFloat(GetEntityGravity(Boss), 1.0, "gravity after \"rage_gravity\"");
	Bosses_UseSlot(Boss, 31, 31);
	Wait(1.0);
	return true;
}

// The other way around
static bool Step_SlamThenGravity()
{
	Check(InMidair(), "the boss landed too early for this test the second time");
	CheckFloat(GetEntityGravity(Boss), 0.1, "gravity while the second slam drops");
	TeleportEntity(Boss, NULL_VECTOR, NULL_VECTOR, {0.0, 0.0, 300.0});	// More time before landing
	Bosses_UseSlot(Boss, 32, 32);
	Wait(0.1);
	return true;
}

static bool Step_SlamWithGravity()
{
	CheckFloat(GetEntityGravity(Boss), 0.1, "gravity while the slam drops, with a \"rage_gravity\" that started later");
	Wait(0.4);
	return true;
}

static bool Step_SlamGravityOver()
{
	Check(InMidair(), "the boss landed before \"rage_gravity\" ended");
	CheckFloat(GetEntityGravity(Boss), 0.1, "gravity while the slam drops, after that \"rage_gravity\" ended");
	TeleportEntity(Boss, NULL_VECTOR, NULL_VECTOR, {0.0, 0.0, -2000.0});
	Wait(1.0);
	return true;
}

static bool Step_SlamLanded()
{
	CheckFloat(GetEntityGravity(Boss), 1.0, "gravity after both have ended");
	return true;
}
