/*
	How many slots "rage_random_slot" activates, also when "count" is more than there are
*/

#pragma semicolon 1
#pragma newdecls required

public void Steps_ff2_test_random_slot()
{
	AddStep(Step_RandomSlots);
}

// Returns how many slots were used, and the most that one of them was
static int UseRandom(int slot, int &most)
{
	static const char abilities[][] = {"special_test_random_1", "special_test_random_2", "special_test_random_3"};
	
	int before[sizeof(abilities)];
	for(int i; i < sizeof(abilities); i++)
	{
		before[i] = Uses(abilities[i]);
	}
	
	Bosses_UseSlot(Boss, slot, slot);
	
	int total;
	most = 0;
	for(int i; i < sizeof(abilities); i++)
	{
		int uses = Uses(abilities[i]) - before[i];
		total += uses;
		if(uses > most)
			most = uses;
	}
	return total;
}

static bool Step_RandomSlots()
{
	int most;
	
	// Reading past the last slot also logs an error, which fails the whole run
	CheckInt(UseRandom(30, most), 3, "uses of 3 slots with a \"count\" of 5");
	CheckInt(most, 1, "most uses of one of 3 slots with a \"count\" of 5");
	
	CheckInt(UseRandom(31, most), 2, "uses of 3 slots with a \"count\" of 2");
	CheckInt(most, 1, "most uses of one of 3 slots with a \"count\" of 2");
	
	CheckInt(UseRandom(32, most), 5, "uses of 3 slots with a \"count\" of 5 and \"repeat\"");
	return true;
}
