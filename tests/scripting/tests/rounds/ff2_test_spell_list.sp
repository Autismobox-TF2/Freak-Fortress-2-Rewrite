/*
	The rage that "rage_ability_management" takes when it isn't on the slot of the rage
*/

#pragma semicolon 1
#pragma newdecls required

public void Steps_ff2_test_spell_list()
{
	AddStep(Step_SpellListCasts);
	AddStep(Step_SpellListAgain);
	AddStep(Step_SpellListTooLittle);
}

static bool Step_SpellListCasts()
{
	Client(Boss).SetCharge(0, 50.0);
	Bosses_UseSlot(Boss, 41, 41);
	CheckInt(Uses("special_test_cast"), 1, "uses of a spell that costs 20");
	CheckFloat(Client(Boss).GetCharge(0), 30.0, "rage of 50 after a spell that costs 20");
	Wait(0.2);	// A spell works once in a moment, also without a cooldown
	return true;
}

static bool Step_SpellListAgain()
{
	Bosses_UseSlot(Boss, 41, 41);
	CheckInt(Uses("special_test_cast"), 2, "uses after the second time");
	CheckFloat(Client(Boss).GetCharge(0), 10.0, "rage after the second time");
	Wait(0.2);
	return true;
}

static bool Step_SpellListTooLittle()
{
	Client(Boss).SetCharge(0, 10.0);
	Bosses_UseSlot(Boss, 41, 41);
	CheckInt(Uses("special_test_cast"), 2, "uses with too little rage");
	CheckInt(Uses("special_test_nocast"), 1, "uses of the slot for too little rage");
	CheckFloat(Client(Boss).GetCharge(0), 10.0, "rage after a spell that couldn't be used");
	return true;
}
