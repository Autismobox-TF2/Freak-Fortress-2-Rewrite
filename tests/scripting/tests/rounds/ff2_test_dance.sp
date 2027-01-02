/*
	"rage_explosive_dance" makes the boss stand still, but never longer than the explosions last
*/

#pragma semicolon 1
#pragma newdecls required

public void Steps_ff2_test_dance()
{
	AddStep(Step_DanceOnce);
	AddStep(Step_DanceOnceStands);
	AddStep(Step_DanceTwice);
	AddStep(Step_DanceTwiceAgain);
	AddStep(Step_DanceTwiceStands);
	AddStep(Step_DanceNoclip);
	AddStep(Step_DanceLongNoclip);
	AddStep(Step_DanceLongNoclipFlies);
	AddStep(Step_DanceRemoved);
	AddStep(Step_DanceStays);
}

static bool Stands()
{
	return GetEntityMoveType(Boss) == MOVETYPE_NONE;
}

static bool Step_DanceOnce()
{
	Bosses_UseSlot(Boss, 30, 30);
	Wait(0.5);
	return true;
}

static bool Step_DanceOnceStands()
{
	Check(Stands(), "the boss can walk during the explosions");
	Wait(1.5);
	return true;
}

static bool Step_DanceTwice()
{
	Check(!Stands(), "the boss can't walk after the explosions");
	Bosses_UseSlot(Boss, 30, 30);
	Wait(0.5);
	return true;
}

// Another one before the first has ended
static bool Step_DanceTwiceAgain()
{
	Bosses_UseSlot(Boss, 30, 30);
	Wait(0.8);
	return true;
}

static bool Step_DanceTwiceStands()
{
	Check(Stands(), "the boss can walk during the second explosions, after the first have ended");
	Wait(1.5);
	return true;
}

// Flying through walls ends during the explosions
static bool Step_DanceNoclip()
{
	Check(!Stands(), "the boss can't walk after using it twice");
	SetEntityMoveType(Boss, MOVETYPE_WALK);
	
	Bosses_UseSlot(Boss, 32, 32);
	Bosses_UseSlot(Boss, 30, 30);
	Wait(2.0);
	return true;
}

// The explosions end first, so the boss flies on
static bool Step_DanceLongNoclip()
{
	Check(GetEntityMoveType(Boss) == MOVETYPE_WALK, "the boss still flies through walls after \"rage_noclip\" ended during the explosions");
	SetEntityMoveType(Boss, MOVETYPE_WALK);
	
	Bosses_UseSlot(Boss, 33, 33);
	Bosses_UseSlot(Boss, 30, 30);
	Wait(2.0);
	return true;
}

static bool Step_DanceLongNoclipFlies()
{
	Check(GetEntityMoveType(Boss) == MOVETYPE_NOCLIP, "the boss doesn't fly through walls anymore after the explosions, while \"rage_noclip\" still goes on");
	Wait(1.5);
	return true;
}

static bool Step_DanceRemoved()
{
	Check(GetEntityMoveType(Boss) == MOVETYPE_WALK, "the boss still flies through walls after \"rage_noclip\" ended");
	SetEntityMoveType(Boss, MOVETYPE_WALK);	// So that the next check is only about being removed
	
	Bosses_UseSlot(Boss, 30, 30);
	Bosses_UseSlot(Boss, 31, 31);
	Check(!Client(Boss).IsBoss, "the boss is still there after an ability removed it");
	Wait(2.0);
	return true;
}

static bool Step_DanceStays()
{
	Check(!Stands(), "the player can't walk after the boss is removed during the explosions");
	
	// Nobody is the boss anymore, so this ends the round
	ForcePlayerSuicide(Boss);
	return true;
}
