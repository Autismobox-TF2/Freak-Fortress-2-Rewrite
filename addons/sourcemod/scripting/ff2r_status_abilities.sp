/*
	Parts for conditions, health, shields, rage and other values of a player.
	The other parts are in the other ff2r_..._abilities plugins. Together they build an ability, whichever plugin they are from.
	
	The "rage_target_..." abilities pick the boss's target, and other parts work on it.
	Abilities in the same slot activate in no particular order. Use different slots when the order matters.
	
	Parts that affect players have a setting for each group: "boss", "target", "enemies" and "allies".
	Most of these also have "aimed enemy", "nearest enemy" and "random enemy": groups of one enemy, within "distance".
	Groups that are left out are not affected. The boss is not one of the allies.
	"distance" is how close to the boss enemies and allies have to be. If left blank, there is no limit.
	"angle" is how far from the boss's crosshair enemies and allies can be, in degrees. Needs line of sight. No max angle if left blank.
	"targets" chooses players and places in more detail, such as the 2 enemies closest to where the boss looks. See docs/targets.md.
	
	"rage_condition"	// Gives conditions, see https://wiki.teamfortress.com/wiki/Cheats#addcond. 22 ignites players and 25 makes them bleed. A duration of 0 removes the condition
	{
		"slot"			"0"				// Ability slot
		"boss"			"33 ; 5.0"		// Conditions and durations for the boss
		"target"		"50 ; 2.0"		// Conditions and durations for the target
		"enemies"		"30 ; 8.0"		// Conditions and durations for enemies
		"allies"		"16 ; 8.0"		// Conditions and durations for allies
		"aimed enemy"	""				// Conditions and durations for the enemy under the crosshair
		"nearest enemy"	""				// Conditions and durations for the nearest enemy
		"random enemy"	""				// Conditions and durations for a random enemy
		"distance"		"800.0"			// Max distance of enemies and allies
		"targets"		""				// Section that chooses the players instead of these settings, with an "amount" in each part, see docs/targets.md
		"chance"		"100.0"			// Chance per condition and player, in percent
		"remove"		"false"			// If to remove the conditions instead. Ignores the durations
		
		"plugin_name"	"ff2r_status_abilities"
	}
	
	"special_condition"	// Permanent conditions, or conditions toggled with a button for rage. Use other names for up to four, such as "special_condition_fast"
	{
		"start"			"5 ; 3.0"	// Conditions and durations on spawn
		"always"		"57 ; 64"	// Conditions without durations. Only while toggled on if "button" is set. 17 is a shield charge, which only speeds up Demomen
		"button"		"0"			// Toggle button (0=None, 11=M2, 13=Reload, 25=M3)
		"hold"			"true"		// If the button has to be held. Pressing again turns it off if false
		"minimum"		"20.0"		// Minimum rage to turn it on
		"cost"			"0.0"		// Rage cost to turn it on
		"drain"			"2.5"		// Rage cost per second
		"drain from"	"0.0"		// Minimum rage to drain. Stays on for free below this
		"drain to"		"0.0"		// Maximum rage to drain. Stays on for free above this. 0 means no limit
		"cooldown"		"0.0"		// Cooldown after turning it on
		"low"			""			// Lowest slot to activate when turned on. Uses "high" if left blank
		"high"			""			// Highest slot to activate when turned on. Uses "low" if left blank
		"end_low"		""			// Lowest slot to activate when turned off. Uses "end_high" if left blank
		"end_high"		""			// Highest slot to activate when turned off. Uses "end_low" if left blank
		
		"plugin_name"	"ff2r_status_abilities"
	}
	
	"special_immune"	// Makes the boss immune to conditions
	{
		"conditions"	"22 ; 25"	// 15=Stun, 22=Fire, 24=Jarate, 25=Bleeding, 27=Mad Milk
		"while"			""			// Condition the boss needs for this to work, such as 4 for cloaked. Always works if left blank
		"outline"		"true"		// If players can see the boss's outline. Always off if false
		
		"plugin_name"	"ff2r_status_abilities"
	}
	
	"rage_immune"	// Makes players immune to conditions for a while. Ends on death. Use "special_immune" for a boss who is always immune
	{
		"slot"			"0"			// Ability slot
		"conditions"	"22 ; 25"	// Up to 16 conditions, 15=Stun, 22=Fire, 24=Jarate, 25=Bleeding, 27=Mad Milk
		"duration"		"10.0"		// Duration. 0 lasts the rest of the round
		"boss"			"true"		// If to affect the boss
		"target"		"false"		// If to affect the target
		"enemies"		"false"		// If to affect enemies
		"allies"		"false"		// If to affect allies
		"aimed enemy"	"false"		// If to affect the enemy under the crosshair
		"nearest enemy"	"false"		// If to affect the nearest enemy
		"random enemy"	"false"		// If to affect a random enemy
		"distance"		""			// Max distance of enemies and allies. No max range if left blank
		"targets"		""			// Section that chooses the players instead of these settings, see docs/targets.md
		
		"plugin_name"	"ff2r_status_abilities"
	}
	
	"rage_heal"	// Heals players
	{
		"slot"			"0"			// Ability slot
		"amount"		"0.1"		// Amount, as a fraction of max health (0.1=10%). Above 1 heals a fixed amount. Below 0 deals non-lethal damage
		"overheal"		"1.0"		// Max health to heal up to, as a multiplier of max health
		"boss"			"true"		// If to heal the boss
		"target"		"false"		// If to heal the target
		"enemies"		"false"		// If to heal enemies
		"allies"		"false"		// If to heal allies
		"aimed enemy"	"false"		// If to heal the enemy under the crosshair
		"nearest enemy"	"false"		// If to heal the nearest enemy
		"random enemy"	"false"		// If to heal a random enemy
		"distance"		""			// Max distance of enemies and allies
		"targets"		""			// Section that chooses the players instead of these settings, see docs/targets.md
		
		// Old settings that still work. Use "rage_repeat" instead
		"repeat"		"0"			// Extra times to repeat the heal. Heals everyone in range at that moment. -1 stops active repeats
		"interval"		"1.0"		// Time between repeats
		
		"plugin_name"	"ff2r_status_abilities"
	}
	
	"rage_shield"	// A shield that reduces or blocks damage
	{
		"slot"			"0"			// Ability slot
		"duration"		"10.0"		// Duration (0=Until it breaks or the round ends)
		"damage"		"0.0"		// Damage multiplier (0.0=None, 0.25=A quarter)
		"fight back"	""			// Damage multiplier for attackers who were hurt by the player during this. Uses "damage" if left blank
		"types"			"bullet ; blast ; fire ; melee"	// Damage types to block. Blocks everything if left blank
		"backstab"		"false"		// If it works on backstabs
		"angle"			"180.0"		// Max angle to each side (60=Only the front, 180=All around)
		"health"		"0.0"		// Damage it can block before breaking (0=Doesn't break)
		"heal"			"0.0"		// Fraction of the blocked damage that heals
		"reflect"		"0.0"		// Fraction of the damage reflected to attackers
		"chance"		"1.0"		// Block chance per hit (0.0 to 1.0)
		"layer"			"0"			// Shield layer (0 to 3). Replaces an active shield on the same layer. Lower layers block first
		"boss"			"true"		// If the boss gets it
		"target"		"false"		// If the target gets it
		"enemies"		"false"		// If enemies get it
		"allies"		"false"		// If allies get it
		"aimed enemy"	"false"		// If the enemy under the crosshair gets it
		"nearest enemy"	"false"		// If the nearest enemy gets it
		"random enemy"	"false"		// If a random enemy gets it
		"distance"		""			// Max distance of enemies and allies
		"targets"		""			// Section that chooses the players instead of these settings, see docs/targets.md
		"low"			""			// Lowest slot to activate when it ends. Uses "high" if left blank
		"high"			""			// Highest slot to activate when it ends. Uses "low" if left blank
		
		"plugin_name"	"ff2r_status_abilities"
	}

	"sound_shield_block"
	{
		"weapons/fx/rics/arrow_impact_metal.wav"	""
	}

	"sound_shield_break"
	{
		"player/spy_shield_break.wav"	""
	}
	
	"rage_attributes"	// Gives players attributes for a while, see https://wiki.teamfortress.com/wiki/List_of_item_attributes. Most weapon attributes affect all their weapons
	{
		"slot"			"0"			// Ability slot
		"attributes"	"2 ; 1.5"	// Attributes and values
		"duration"		"10.0"		// Duration
		"boss"			"true"		// If to change the boss
		"target"		"false"		// If to change the target
		"enemies"		"false"		// If to change enemies
		"allies"		"false"		// If to change allies
		"aimed enemy"	"false"		// If to change the enemy under the crosshair
		"nearest enemy"	"false"		// If to change the nearest enemy
		"random enemy"	"false"		// If to change a random enemy
		"distance"		""			// Max distance of enemies and allies
		"targets"		""			// Section that chooses the players instead of these settings, see docs/targets.md
		
		"plugin_name"	"ff2r_status_abilities"
	}
	
	"rage_charge"	// Adds, removes or sets rage
	{
		"slot"			"4"			// Ability slot
		"amount"		"10.0"		// Rage to add. Below 0 removes rage. Formulas supported, "n" is the amount of living enemies
		"set"			"false"		// If the boss's rage becomes "amount" instead of adding it
		"block"			"0.0"		// Time the boss can't gain rage after this
		
		"plugin_name"	"ff2r_status_abilities"
	}
	
	"rage_lives"	// Gives the boss more lives
	{
		"slot"			"0"			// Ability slot
		"amount"		"1"			// Amount of lives
		"limit"			"true"		// If capped at the starting amount of lives
		"maximum"		"0"			// Max lives. Can be higher than the starting amount. 0 uses "limit"
		"delay"			"0.0"		// Delay before gaining the lives
		"increase"		"0.0"		// Delay added after each use
		"text"			""			// Text shown to the boss when gaining the lives
		
		"plugin_name"	"ff2r_status_abilities"
	}

	"sound_lives"
	{
		"items/medshot4.wav"	""
	}
	
	"special_rage_regen"	// Regenerates rage when the boss hasn't used any for a while
	{
		"delay"			"3.0"		// Delay after using rage
		"amount"		"20.0"		// Rage per second
		"ground"		"false"		// If the boss has to be on the ground
		"health"		"0.0"		// Health fraction below which "delay" is shorter, such as 0.5 for half
		"faster"		"2.0"		// Divides the delay at low health. 2.0 halves it
		
		"low"			""			// Lowest slot to activate at low health. Uses "high" if left blank
		"high"			""			// Highest slot to activate at low health. Uses "low" if left blank
		
		"plugin_name"	"ff2r_status_abilities"
	}

	"sound_rage_regen"	// When it starts
	{
		"items/suitchargeok1.wav"	""
	}
	
	"special_rage_gain"	// Passive rage gain that increases with fewer enemies left
	{
		"amount"		"2.0"		// Rage per second with one enemy left
		"players"		"5"			// Enemies left to start gaining rage
		
		"plugin_name"	"ff2r_status_abilities"
	}
	
	"special_class_damage"	// Changes how much damage each class deals to the boss
	{
		"scout"			""			// Damage multipliers for primary ; secondary ; melee ; sentry. Uses 1.0 if left blank
		"soldier"		""			// Same for the other classes. Doesn't affect backstabs
		"pyro"			""			// Same for Pyros
		"demoman"		""			// Same for Demomen
		"heavy"			""			// Same for Heavies
		"engineer"		"1.0 ; 1.0 ; 1.0 ; 0.5"	// Same for Engineers
		"medic"			""			// Same for Medics
		"sniper"		""			// Same for Snipers
		"spy"			""			// Same for Spies
		
		"plugin_name"	"ff2r_status_abilities"
	}
	
	"special_water_weakness"	// Water hurts the boss
	{
		"damage"		"50.0"		// Damage per hit
		"interval"		"0.5"		// Time between hits
		"overlay"		""			// Overlay while in water, such as "effects/tvscreen_noise002a"
		"sound interval"	"15.0"	// Time between sounds
		
		"plugin_name"	"ff2r_status_abilities"
	}

	"sound_water_weakness"
	{
		"items/powerup_pickup_reduced_damage.wav"	""
	}
	
	"rage_feign"	// The next hit fakes the boss's death and turns the boss invisible
	{
		"slot"			"0"			// Ability slot
		"duration"		"5.0"		// Invisibility duration
		"damage"		"0.1"		// Damage multiplier for that hit and while invisible
		"delay"			"1.5"		// Attack delay after it ends
		
		"plugin_name"	"ff2r_status_abilities"
	}
	
	"rage_meters"	// Randomizes player meters, such as cloak and ÜberCharge
	{
		"slot"			"0"			// Ability slot
		"uber"			"0.0 ; 100.0"	// Minimum and maximum ÜberCharge of Medics in percent. No change if left blank
		"cloak"			"0.0 ; 100.0"	// Cloak of Spies
		"charge"		"0.0 ; 100.0"	// Shield charge of Demomen
		"hype"			"0.0 ; 100.0"	// Boost and hype of Scouts
		"rage"			"0.0 ; 100.0"	// Banner of Soldiers and Mmmph of Pyros
		"boss"			"false"		// If to affect the boss
		"target"		"false"		// If to affect the target
		"enemies"		"true"		// If to affect enemies
		"allies"		"false"		// If to affect allies
		"aimed enemy"	"false"		// If to affect the enemy under the crosshair
		"nearest enemy"	"false"		// If to affect the nearest enemy
		"random enemy"	"false"		// If to affect a random enemy
		"distance"		""			// Max distance of enemies and allies
		"targets"		""			// Section that chooses the players instead of these settings, see docs/targets.md
		
		"plugin_name"	"ff2r_status_abilities"
	}
	
	"rage_steal_conditions"	// Steals conditions from the target, such as Mannpower powerups
	{
		"slot"			"0"			// Ability slot
		"conditions"	"90 ; 91 ; 92 ; 93 ; 94 ; 95 ; 96 ; 97 ; 103 ; 109 ; 110 ; 111"	// Conditions to steal
		"extra"			"65"		// Conditions to steal along with the others. Not stolen on their own
		"duration"		"20.0"		// Duration on the boss
		"target"		"true"		// If to steal from the target
		"enemies"		"false"		// If to steal from a random one of the enemies in range
		"allies"		"false"		// If to steal from a random ally in range
		"aimed enemy"	"false"		// If to steal from the enemy under the crosshair
		"nearest enemy"	"false"		// If to steal from the nearest enemy
		"random enemy"	"false"		// If to steal from a random enemy
		"distance"		""			// Max distance of enemies and allies
		"targets"		""			// Section that chooses the players instead of these settings, see docs/targets.md
		
		"plugin_name"	"ff2r_status_abilities"
	}

	"rage_danmaku_condition"	// Gives conditions and a damage boost
	{
		"slot"		"0"		// Ability slot
		"damage"	"1.5"	// Damage multiplier
		"duration"	"15.0"	// Damage multiplier duration
		"scare"		"400.0"	// Victim reaction range

		"conditions"	// Conditions for the boss
		{
			"28"	"15.0"	// Index and Duration
		}
		
		"plugin_name"	"ff2r_status_abilities"
	}


	"sound_danmaku_reaction"
	{
		"vo/heavy_sf13_magic_reac01.mp3"	"heavy"
	}
*/

#include <sourcemod>
#include <sdkhooks>
#include <sdktools>
#include <tf2_stocks>
#include <cfgmap>
#undef REQUIRE_PLUGIN
#include <tf2attributes>
#define REQUIRE_PLUGIN
#undef REQUIRE_EXTENSIONS
#undef REQUIRE_PLUGIN
#include <ff2r>

#pragma semicolon 1
#pragma newdecls required

#define PLUGIN_VERSION	"Custom"

#define MAXTF2PLAYERS	MAXPLAYERS+1

#include "freak_fortress_2/formula_parser.sp"
#include "freak_fortress_2/parts.sp"
#include "freak_fortress_2/subplugin.sp"
#include "freak_fortress_2/tf2tools.sp"
#include "freak_fortress_2/abilities/danmaku_condition.sp"

#define NO_VALUE	-987654.0	// No attribute has this

int AttributeCount;	// Never starts over, so that an old timer doesn't end a new attribute
StringMap AttributeUses;
StringMap AttributeBefore;
StringMap AttributeBy;	// User id of the boss

int BossLife[MAXTF2PLAYERS];	// Changes whenever a boss is removed, so old timers can tell

#define MAX_CONDITIONS	4
#define SHIELD_LAYERS	4
int ConditionsCount[MAXTF2PLAYERS];
char ConditionsAbility[MAXTF2PLAYERS][MAX_CONDITIONS][64];
bool ConditionsOn[MAXTF2PLAYERS][MAX_CONDITIONS];
float ConditionsAt[MAXTF2PLAYERS][MAX_CONDITIONS];	// When they were last checked
float ConditionsReadyAt[MAXTF2PLAYERS][MAX_CONDITIONS];
bool ConditionsHeld[MAXTF2PLAYERS][MAX_CONDITIONS];	// If the button was down at the last check
int ConditionsButtons[MAXTF2PLAYERS];

int ImmuneCount[MAXTF2PLAYERS];
int ImmuneWhile[MAXTF2PLAYERS];	// Condition the boss needs for it, -1 for always
TFCond Immune[MAXTF2PLAYERS][16];
bool HidesOutline[MAXTF2PLAYERS];

// From "rage_immune". Not only bosses can have these
#define MAX_GIVEN_IMMUNE	16
int GivenImmuneCount[MAXTF2PLAYERS];
TFCond GivenImmune[MAXTF2PLAYERS][MAX_GIVEN_IMMUNE];
float GivenImmuneUntil[MAXTF2PLAYERS][MAX_GIVEN_IMMUNE];	// 0.0 for no end
int GivenImmuneBy[MAXTF2PLAYERS][MAX_GIVEN_IMMUNE];	// Userid of the boss

bool WasGiant[MAXTF2PLAYERS];
int GiantHealth[MAXTF2PLAYERS];	// Health one moment ago, 0 when not known

int LivesDelays[MAXTF2PLAYERS];	// How often "rage_lives" was used

float RageBlockedUntil[MAXTF2PLAYERS];	// Until then, the boss can't have more rage than this
float RageBlockedAt[MAXTF2PLAYERS];

int ShieldBy[MAXTF2PLAYERS][SHIELD_LAYERS];	// Boss who gave the shield
float ShieldUntil[MAXTF2PLAYERS][SHIELD_LAYERS];	// 0.0 when there is no shield
float ShieldHealth[MAXTF2PLAYERS][SHIELD_LAYERS];
float ShieldSoundAt[MAXTF2PLAYERS];
bool ShieldHurt[MAXTF2PLAYERS][MAXTF2PLAYERS];	// Who the player with the shield hurt since they got it
char ShieldAbility[MAXTF2PLAYERS][SHIELD_LAYERS][64];
int RepeatStop[MAXTF2PLAYERS];	// Goes up when the repeated parts of a boss have to end
bool Reflecting;	// While a shield gives damage back

bool HasRageRegen[MAXTF2PLAYERS];
float RegenLast[MAXTF2PLAYERS];	// Rage one moment ago, to notice when it is used
float RegenAt[MAXTF2PLAYERS];
bool RegenBusy[MAXTF2PLAYERS];
bool RegenFast[MAXTF2PLAYERS];

bool HasWaterWeakness[MAXTF2PLAYERS];
bool InWater[MAXTF2PLAYERS];
char WaterOverlay[MAXTF2PLAYERS][PLATFORM_MAX_PATH];	// What was put on the screen in the water
float WaterHurtAt[MAXTF2PLAYERS];
float WaterSoundAt[MAXTF2PLAYERS];

// In the order of TFClassType
static const char ClassNames[][] = { "", "scout", "sniper", "soldier", "demoman", "medic", "heavy", "pyro", "spy", "engineer" };

bool HasRageGain[MAXTF2PLAYERS];
float RageGainAt[MAXTF2PLAYERS];

bool HasClassDamage[MAXTF2PLAYERS];

bool FeignReady[MAXTF2PLAYERS];
char FeignAbility[MAXTF2PLAYERS][64];
float FeignUntil[MAXTF2PLAYERS];	// 0.0 when the boss isn't playing dead
float FeignDamage[MAXTF2PLAYERS];

public Plugin myinfo =
{
	name		=	"Freak Fortress 2: Overtime - Status Abilities",
	author		=	"Batfoxkid, Autismobox",
	description	=	"Parts for conditions, health, shields, rage and other values of a player",
	version		=	PLUGIN_VERSION,
	url			=	"https://github.com/Autismobox-TF2/Freak-Fortress-2-Overtime"
};

public void OnPluginStart()
{
	AttributeUses = new StringMap();
	AttributeBefore = new StringMap();
	AttributeBy = new StringMap();

	HookEvent("player_death", OnPlayerDeath);

	TF2Tools_PluginStart();

	for(int client = 1; client <= MaxClients; client++)
	{
		if(IsClientInGame(client))
			OnClientPutInServer(client);
	}

	Subplugin_PluginStart();
}

void FF2R_PluginLoaded()
{
	Subplugin_CreateBosses();
}

public void OnPluginEnd()
{
	for(int client = 1; client <= MaxClients; client++)
	{
		if(IsClientInGame(client))
			StopConditions(client);
	}
}

public void OnMapEnd()
{
	for(int client = 1; client <= MaxClients; client++)
	{
		ForgetConditions(client);
		ForgetShields(client);
		GivenImmuneCount[client] = 0;
		ShieldSoundAt[client] = 0.0;	// The clock starts over on the next map
		RegenAt[client] = 0.0;
	}
}

public void OnClientPutInServer(int client)
{
	DanmakuCondition_PutInServer(client);

	SDKHook(client, SDKHook_OnTakeDamage, PlayerTakeDamage);

	SDKHook(client, SDKHook_OnTakeDamageAlive, FeignTakeDamage);
	SDKHook(client, SDKHook_GetMaxHealth, GiantMaxHealth);
	SDKHook(client, SDKHook_OnTakeDamageAlivePost, GiantTakeDamagePost);
	WasGiant[client] = false;
	GiantHealth[client] = 0;
}

// The game gives giants ten times the max health, which leaves a boss with a health bar that starts at a tenth
Action GiantMaxHealth(int client, int &maxhealth)
{
	if(!TF2_IsPlayerInCondition(client, TFCond_HalloweenGiant))
		return Plugin_Continue;
	
	BossData boss = FF2R_GetBossData(client);
	if(!boss || boss.MaxHealth < 1 || boss.MaxHealth >= maxhealth)
		return Plugin_Continue;
	
	maxhealth = boss.MaxHealth;
	return Plugin_Changed;
}

void GiantTakeDamagePost(int victim, int attacker, int inflictor, float damage, int damagetype, int weapon, const float damageForce[3], const float damagePosition[3], int damagecustom)
{
	KeepGiantHealth(victim);
	
	if(damage > 0.0 && attacker > 0 && attacker <= MaxClients && attacker != victim && HasShield(attacker))
		ShieldHurt[attacker][victim] = true;
}

// The game replaces the health of a player who becomes a giant or stops being one, so a boss gets the health from before back
void KeepGiantHealth(int client)
{
	if(!IsPlayerAlive(client))
	{
		WasGiant[client] = false;
		GiantHealth[client] = 0;
		return;
	}
	
	bool giant = TF2_IsPlayerInCondition(client, TFCond_HalloweenGiant);
	if(giant != WasGiant[client])
	{
		WasGiant[client] = giant;
		if(GiantHealth[client] > 0 && FF2R_GetBossData(client))
			SetEntityHealth(client, GiantHealth[client]);
	}
	
	GiantHealth[client] = GetClientHealth(client);
}

public void OnClientDisconnect(int client)
{
	ForgetConditions(client);
	ForgetShields(client);
	GivenImmuneCount[client] = 0;
}

public void FF2R_OnBossCreated(int client, BossData cfg, bool setup)
{
	GiantHealth[client] = 0;
	
	StopConditions(client);
	FindConditions(client, cfg);
	
	if(setup)
		LivesDelays[client] = 0;

	FindImmune(client, cfg.GetAbility("special_immune"));
	
	HasRageRegen[client] = cfg.GetAbility("special_rage_regen").IsMyPlugin();
	if(setup)
		RegenFast[client] = false;

	HasWaterWeakness[client] = cfg.GetAbility("special_water_weakness").IsMyPlugin();
	WaterHurtAt[client] = 0.0;
	WaterSoundAt[client] = 0.0;

	HasRageGain[client] = cfg.GetAbility("special_rage_gain").IsMyPlugin();
	RageGainAt[client] = 0.0;
	
	HasClassDamage[client] = cfg.GetAbility("special_class_damage").IsMyPlugin();
}

public void FF2R_OnBossEquipped(int client, bool weapons)
{
	if(!weapons || !ConditionsCount[client])
		return;
	
	char buffer[256];
	BossData boss = FF2R_GetBossData(client);
	for(int i; i < ConditionsCount[client]; i++)
	{
		if(boss.GetAbility(ConditionsAbility[client][i]).GetString("start", buffer, sizeof(buffer)))
			AddConditions(client, buffer, client);
	}
}

public void FF2R_OnBossRemoved(int client)
{
	DanmakuCondition_BossRemoved(client);
	
	StopConditions(client);
	EndShields(client);
	EndAttributesOf(client);
	EndImmuneOf(client);
	ConditionsCount[client] = 0;
	
	BossLife[client]++;
	HasRageRegen[client] = false;
	ImmuneCount[client] = 0;
	HidesOutline[client] = false;

	if(InWater[client])
	{
		InWater[client] = false;
		EndOverlay(client, WaterOverlay[client]);
	}
	HasWaterWeakness[client] = false;

	HasRageGain[client] = false;
	HasClassDamage[client] = false;

	if(FeignUntil[client])
		EndFeign(client);

	ForgetBoss(client);
}

public void FF2R_OnAbility(int client, const char[] ability, AbilityData cfg)
{
	if(!StrContains(ability, "rage_danmaku_condition", false))
		DanmakuCondition_Rage(client, cfg);
	else if(!StrContains(ability, "rage_meters", false))
		Rage_Meters(client, cfg);
	else if(!StrContains(ability, "rage_steal_conditions", false))
		Rage_StealConditions(client, cfg);
	else if(!StrContains(ability, "rage_condition", false))
		Rage_Condition(client, cfg);
	else if(!StrContains(ability, "rage_heal", false))
	{
		if(StartRepeat(client, ability, cfg))
			DoHeal(client, cfg);
	}
	else if(!StrContains(ability, "rage_shield", false))
		Rage_Shield(client, ability, cfg);
	else if(!StrContains(ability, "rage_immune", false))
		Rage_Immune(client, cfg);
	else if(!StrContains(ability, "rage_attributes", false))
		Rage_Attributes(client, cfg);
	else if(!StrContains(ability, "rage_charge", false))
	{
		BossData boss = FF2R_GetBossData(client);
		char amount[256];
		float rage = cfg.GetString("amount", amount, sizeof(amount)) ? ParseExpr(amount, Formula_Enemies, client) : cfg.GetFloat("amount", 10.0);	// 0 when left blank
		if(!cfg.GetBool("set", false))
			rage += boss.GetFloat("charge0");
		
		float maximum = boss.RageMax;
		rage = rage < 0.0 ? 0.0 : rage > maximum ? maximum : rage;
		boss.SetFloat("charge0", rage);
		
		float block = cfg.GetFloat("block");
		if(block > 0.0)
		{
			RageBlockedUntil[client] = GetGameTime() + block;
			RageBlockedAt[client] = rage;
		}
	}
	else if(!StrContains(ability, "rage_lives", false))
		Rage_Lives(client, ability, cfg);

	if(!StrContains(ability, "rage_feign", false))
	{
		if(!FeignUntil[client])
		{
			strcopy(FeignAbility[client], sizeof(FeignAbility[]), ability);
			FeignReady[client] = true;
		}
	}
}

public void OnLibraryAdded(const char[] name)
{
	Subplugin_LibraryAdded(name);
	TF2Tools_LibraryAdded(name);
}

public void OnLibraryRemoved(const char[] name)
{
	Subplugin_LibraryRemoved(name);
	TF2Tools_LibraryRemoved(name);
}

public void OnPlayerRunCmdPost(int client, int buttons)
{
	KeepGiantHealth(client);
	
	// One frame late, so an ability of another plugin on the same button takes its rage first
	for(int i; i < ConditionsCount[client]; i++)
	{
		HoldConditions(client, i, ConditionsButtons[client]);
	}
	ConditionsButtons[client] = buttons;
	
	for(int i; i < ImmuneCount[client]; i++)
	{
		if(TF2_IsPlayerInCondition(client, Immune[client][i]) && (ImmuneWhile[client] < 0 || TF2_IsPlayerInCondition(client, view_as<TFCond>(ImmuneWhile[client]))))
			TF2Tools_RemoveCondition(client, Immune[client][i]);
	}
	
	if(GivenImmuneCount[client])
		KeepImmune(client);
	
	if(HidesOutline[client] && GetEntProp(client, Prop_Send, "m_bGlowEnabled"))
		SetEntProp(client, Prop_Send, "m_bGlowEnabled", false);

	for(int layer; layer < SHIELD_LAYERS; layer++)
	{
		if(ShieldUntil[client][layer] && GetGameTime() > ShieldUntil[client][layer])
			FinishShield(client, layer);
	}
	
	if(RageBlockedUntil[client])
	{
		BossData boss = FF2R_GetBossData(client);
		if(!boss || GetGameTime() > RageBlockedUntil[client])
			RageBlockedUntil[client] = 0.0;
		else if(boss.GetFloat("charge0") > RageBlockedAt[client])
			boss.SetFloat("charge0", RageBlockedAt[client]);
		else
			RageBlockedAt[client] = boss.GetFloat("charge0");	// Spells can still use it
	}

	if(HasRageRegen[client])
		RageRegen(client);

	if(HasWaterWeakness[client])
		CheckWaterWeakness(client);

	if(HasRageGain[client])
		GainRage(client);

	if(FeignUntil[client] && (GetGameTime() >= FeignUntil[client] || !IsPlayerAlive(client)))
		EndFeign(client);
}

void OnPlayerDeath(Event event, const char[] name, bool dontBroadcast)
{
	int client = GetClientOfUserId(event.GetInt("userid"));
	if(client && !(event.GetInt("death_flags") & TF_DEATHFLAG_DEADRINGER))
	{
		EndShields(client);
		GivenImmuneCount[client] = 0;
	}
}

void Rage_Meters(int client, ConfigData cfg)
{
	int players[MAXTF2PLAYERS];
	for(int group; group < Group_MAX; group++)
	{
		if(!IsChosen(cfg, group, Group_Enemies))
			continue;
		
		int count = GetGroup(client, group, cfg, players);
		for(int i; i < count; i++)
		{
			float amount;
			switch(TF2_GetPlayerClass(players[i]))
			{
				case TFClass_Spy:
				{
					if(GetRandomAmount(cfg, "cloak", amount))
						SetEntPropFloat(players[i], Prop_Send, "m_flCloakMeter", amount);
				}
				case TFClass_Medic:
				{
					int weapon = GetPlayerWeaponSlot(players[i], TFWeaponSlot_Secondary);
					if(weapon != -1 && HasEntProp(weapon, Prop_Send, "m_flChargeLevel") && GetRandomAmount(cfg, "uber", amount))
						SetEntPropFloat(weapon, Prop_Send, "m_flChargeLevel", amount / 100.0);
				}
				case TFClass_DemoMan:
				{
					if(GetRandomAmount(cfg, "charge", amount))
						SetEntPropFloat(players[i], Prop_Send, "m_flChargeMeter", amount);
				}
				case TFClass_Scout:
				{
					if(GetRandomAmount(cfg, "hype", amount))
						SetEntPropFloat(players[i], Prop_Send, "m_flHypeMeter", amount);
				}
				case TFClass_Soldier, TFClass_Pyro:
				{
					if(GetRandomAmount(cfg, "rage", amount))
						SetEntPropFloat(players[i], Prop_Send, "m_flRageMeter", amount);
				}
			}
		}
	}
}

// Reads "least ; most", false when it is blank
bool GetRandomAmount(ConfigData cfg, const char[] key, float &amount)
{
	char buffer[32], parts[2][16];
	if(!cfg.GetString(key, buffer, sizeof(buffer)))
		return false;
	
	float least = StringToFloat(buffer);
	float most = ExplodeString(buffer, ";", parts, sizeof(parts), sizeof(parts[])) == 2 ? StringToFloat(parts[1]) : least;
	amount = GetRandomFloat(least, most);
	return true;
}

void Rage_StealConditions(int client, ConfigData cfg)
{
	int target = GetOnePlayer(client, cfg);
	if(!target)
		return;
	
	char buffer[256], parts[32][8];
	cfg.GetString("conditions", buffer, sizeof(buffer), "90 ; 91 ; 92 ; 93 ; 94 ; 95 ; 96 ; 97 ; 103 ; 109 ; 110 ; 111");
	float duration = cfg.GetFloat("duration", 20.0);
	
	bool found;
	for(int pass; pass < 2; pass++)
	{
		int count = ExplodeString(buffer, ";", parts, sizeof(parts), sizeof(parts[]));
		for(int i; i < count; i++)
		{
			TFCond condition = view_as<TFCond>(StringToInt(parts[i]));
			if(TF2_IsPlayerInCondition(target, condition))
			{
				TF2_RemoveCondition(target, condition);
				TF2_AddCondition(client, condition, duration, client);
				found = true;
			}
		}
		
		if(!found || !cfg.GetString("extra", buffer, sizeof(buffer), "65"))
			break;
	}
}

void Rage_Condition(int client, ConfigData cfg)
{
	char buffer[256];
	int players[MAXTF2PLAYERS];
	Targets found;
	float chance = cfg.GetFloat("chance", 100.0) / 100.0;
	bool remove = cfg.GetBool("remove", false);
	for(int group; group < Group_MAX; group++)
	{
		if(!HasAmount(cfg, group))
			continue;
		
		int count = GetAmountGroup(client, group, cfg, players, found);
		for(int i; i < count; i++)
		{
			if(GetAmount(cfg, group, players[i], found, buffer, sizeof(buffer)))
				AddConditions(players[i], buffer, client, chance, remove);
		}
	}
}

// Reads "condition ; duration ; condition ; duration"
void AddConditions(int client, const char[] list, int inflictor, float chance = 1.0, bool remove = false)
{
	KeepGiantHealth(client);
	
	char buffers[32][16];
	int count = ExplodeString(list, ";", buffers, sizeof(buffers), sizeof(buffers[]));
	for(int i; i + 1 < count; i += 2)
	{
		TFCond condition = view_as<TFCond>(StringToInt(buffers[i]));
		float duration = StringToFloat(buffers[i + 1]);
		if(chance < 1.0 && GetURandomFloat() >= chance)
			continue;
		
		if(remove)
		{
			TF2Tools_RemoveCondition(client, condition);
			continue;
		}
		
		// These two only show an effect without the damage when given as a condition
		if(condition == TFCond_OnFire)
		{
			TF2_IgnitePlayer(client, inflictor, duration);
		}
		else if(condition == TFCond_Bleeding)
		{
			TF2Tools_MakeBleed(client, inflictor, duration);
		}
		else
		{
			if(duration == 0.0)
				TF2Tools_RemoveCondition(client, condition);
			else
				TF2Tools_AddCondition(client, condition, duration, inflictor);
		}
	}
	
	KeepGiantHealth(client);
}

// Keeps the conditions of special_condition on the boss, and takes the rage they cost
void HoldConditions(int client, int index, int buttons)
{
	BossData boss = FF2R_GetBossData(client);
	AbilityData cfg;
	if(boss)
		cfg = boss.GetAbility(ConditionsAbility[client][index]);
	
	if(!cfg || !IsPlayerAlive(client))
	{
		StopCondition(client, index);
		return;
	}
	
	int button = cfg.GetInt("button");
	bool down = button > 0 && (buttons & (1 << button));
	bool pressed = down && !ConditionsHeld[client][index];
	ConditionsHeld[client][index] = down;
	
	float time = GetGameTime();
	bool on = ConditionsOn[client][index];
	bool wanted = button <= 0 || (cfg.GetBool("hold", true) ? down : on != pressed);
	
	// Only the button is checked every frame
	float passed = time - ConditionsAt[client][index];
	if(on == wanted && passed >= 0.0 && passed < 0.1)
		return;
	
	ConditionsAt[client][index] = time;
	
	if(button > 0)
	{
		if(on && wanted)
		{
			float rage = boss.GetFloat("charge0");
			float from = cfg.GetFloat("drain from");
			float to = cfg.GetFloat("drain to");
			if((from <= 0.0 || rage > from) && (to <= 0.0 || rage < to))
			{
				// Not too much after a freeze
				rage -= cfg.GetFloat("drain") * (passed < 0.0 || passed > 0.5 ? 0.1 : passed);
				boss.SetFloat("charge0", rage > 0.0 ? rage : 0.0);
				wanted = rage > 0.0 || cfg.GetFloat("drain") <= 0.0;
			}
		}
		else if(wanted)
		{
			float rage = boss.GetFloat("charge0");
			float cost = cfg.GetFloat("cost");
			wanted = rage >= cfg.GetFloat("minimum") && rage >= cost && time >= ConditionsReadyAt[client][index];
			if(wanted)
				boss.SetFloat("charge0", rage - cost);
		}
		
		if(!wanted)
		{
			StopCondition(client, index);
			return;
		}
	}
	
	SetConditions(client, cfg, true);
	if(!on)
	{
		ConditionsOn[client][index] = true;
		ConditionsReadyAt[client][index] = time + cfg.GetFloat("cooldown");
		DoSlots(client, cfg, "low", "high");
	}
}

void StopConditions(int client)
{
	for(int i; i < ConditionsCount[client]; i++)
	{
		StopCondition(client, i);
	}
}

void StopCondition(int client, int index)
{
	if(!ConditionsOn[client][index])
		return;
	
	ConditionsOn[client][index] = false;
	
	BossData boss = Subplugin_GetBossData(client);
	if(boss)
	{
		AbilityData cfg = boss.GetAbility(ConditionsAbility[client][index]);
		if(cfg)
		{
			SetConditions(client, cfg, false);
			if(IsPlayerAlive(client))
				DoSlots(client, cfg, "end_low", "end_high");
		}
	}
}

void ForgetConditions(int client)
{
	for(int i; i < MAX_CONDITIONS; i++)
	{
		ConditionsOn[client][i] = false;
	}
}

void FindConditions(int client, BossData cfg)
{
	ConditionsCount[client] = 0;
	ForgetConditions(client);
	
	StringMapSnapshot snap = cfg.Snapshot();
	int length = snap.Length;
	for(int i; i < length && ConditionsCount[client] < MAX_CONDITIONS; i++)
	{
		char key[64];
		snap.GetKey(i, key, sizeof(key));
		if(!StrContains(key, "special_condition", false) && cfg.GetAbility(key).IsMyPlugin())
		{
			ConditionsReadyAt[client][ConditionsCount[client]] = 0.0;
			strcopy(ConditionsAbility[client][ConditionsCount[client]++], sizeof(ConditionsAbility[][]), key);
		}
	}
	delete snap;
}

void SetConditions(int client, ConfigData cfg, bool on, const char[] key = "always")
{
	char list[256], buffers[32][8];
	cfg.GetString(key, list, sizeof(list));
	int count = ExplodeString(list, ";", buffers, sizeof(buffers), sizeof(buffers[]));
	for(int i; i < count; i++)
	{
		TFCond condition = view_as<TFCond>(StringToInt(buffers[i]));
		
		// A Demoman's charge ends when the meter is empty
		if(on && condition == TFCond_Charging)
			SetEntPropFloat(client, Prop_Send, "m_flChargeMeter", 100.0);
		
		if(condition <= view_as<TFCond>(0) || TF2_IsPlayerInCondition(client, condition) == on)
			continue;
		
		if(on)
		{
			TF2Tools_AddCondition(client, condition, TFCondDuration_Infinite, client);
		}
		else
		{
			TF2Tools_RemoveCondition(client, condition);
		}
	}
}

// Does the same part again a few times, for parts with "repeat" and "interval"
bool StartRepeat(int client, const char[] ability, ConfigData cfg)
{
	StartTargets(cfg);
	
	int count = cfg.GetInt("repeat");
	if(count < 0)
	{
		RepeatStop[client]++;
		return false;
	}
	
	if(count > 0)
	{
		DataPack pack;
		CreateDataTimer(cfg.GetFloat("interval", 0.5), Timer_Repeat, pack, TIMER_FLAG_NO_MAPCHANGE|TIMER_REPEAT);
		pack.WriteCell(GetClientUserId(client));
		pack.WriteCell(BossLife[client]);
		pack.WriteCell(RepeatStop[client]);
		pack.WriteString(ability);
		pack.WriteCell(count);
	}
	return true;
}

Action Timer_Repeat(Handle timer, DataPack pack)
{
	pack.Reset();
	int client = GetClientOfUserId(pack.ReadCell());
	if(!client || pack.ReadCell() != BossLife[client] || pack.ReadCell() != RepeatStop[client] || !IsPlayerAlive(client))
		return Plugin_Stop;
	
	char ability[64];
	pack.ReadString(ability, sizeof(ability));
	
	BossData boss = FF2R_GetBossData(client);
	AbilityData cfg;
	if(boss)
		cfg = boss.GetAbility(ability);
	
	if(!cfg)
		return Plugin_Stop;
	
	DataPackPos pos = pack.Position;
	int left = pack.ReadCell() - 1;
	pack.Position = pos;
	pack.WriteCell(left);
	
	if(!StrContains(ability, "rage_heal", false))
		DoHeal(client, cfg);
	
	return left > 0 ? Plugin_Continue : Plugin_Stop;
}

void Rage_Shield(int client, const char[] ability, ConfigData cfg)
{
	float duration = cfg.GetFloat("duration", 10.0);
	int layer = cfg.GetInt("layer");
	if(layer < 0 || layer >= SHIELD_LAYERS)
		layer = 0;
	
	int players[MAXTF2PLAYERS];
	for(int group; group < Group_MAX; group++)
	{
		if(!IsChosen(cfg, group, Group_Boss))
			continue;
		
		int count = GetGroup(client, group, cfg, players, false);	// "angle" is that of the shield here
		for(int i; i < count; i++)
		{
			int target = players[i];
			if(!HasShield(target))
			{
				for(int a; a < sizeof(ShieldHurt[]); a++)
				{
					ShieldHurt[target][a] = false;
				}
				SDKHook(target, SDKHook_OnTakeDamageAlive, ShieldTakeDamage);
			}
			
			ShieldBy[target][layer] = client;
			strcopy(ShieldAbility[target][layer], sizeof(ShieldAbility[][]), ability);
			ShieldHealth[target][layer] = cfg.GetFloat("health");
			ShieldUntil[target][layer] = GetGameTime() + (duration > 0.0 ? duration : 99999.0);
		}
	}
}

bool HasShield(int client)
{
	for(int layer; layer < SHIELD_LAYERS; layer++)
	{
		if(ShieldUntil[client][layer])
			return true;
	}
	return false;
}

void ForgetShields(int client)
{
	for(int layer; layer < SHIELD_LAYERS; layer++)
	{
		ShieldUntil[client][layer] = 0.0;
	}
}

void EndShield(int client, int layer)
{
	if(ShieldUntil[client][layer])
	{
		ShieldUntil[client][layer] = 0.0;
		if(!HasShield(client))
			SDKUnhook(client, SDKHook_OnTakeDamageAlive, ShieldTakeDamage);
	}
}

void EndShields(int client)
{
	for(int layer; layer < SHIELD_LAYERS; layer++)
	{
		EndShield(client, layer);
	}
}

// Ends it and activates the slots for that
void FinishShield(int client, int layer)
{
	EndShield(client, layer);
	
	BossData boss = FF2R_GetBossData(client);
	if(!boss || ShieldBy[client][layer] != client)
		return;
	
	AbilityData cfg = boss.GetAbility(ShieldAbility[client][layer]);
	if(cfg)
		DoSlots(client, cfg, "low", "high");
}

Action ShieldTakeDamage(int victim, int &attacker, int &inflictor, float &damage, int &damagetype, int &weapon, float damageForce[3], float damagePosition[3], int damagecustom)
{
	if(damage <= 0.0 || attacker < 1 || attacker > MaxClients || attacker == victim)
		return Plugin_Continue;
	
	Action result = Plugin_Continue;
	for(int layer; layer < SHIELD_LAYERS && damage > 0.0; layer++)
	{
		if(!ShieldUntil[victim][layer])
			continue;
		
		Action action = ShieldBlock(victim, layer, attacker, inflictor, damage, damagetype, damagecustom);
		if(action > result)
			result = action;
	}
	return result;
}

Action ShieldBlock(int victim, int layer, int attacker, int inflictor, float &damage, int damagetype, int damagecustom)
{
	int by = ShieldBy[victim][layer];
	BossData boss = FF2R_GetBossData(by);
	AbilityData cfg;
	if(boss)
		cfg = boss.GetAbility(ShieldAbility[victim][layer]);
	
	if(!cfg || !IsShieldedFrom(cfg, damagetype, damagecustom))
		return Plugin_Continue;
	
	float angle = cfg.GetFloat("angle", 180.0);
	if(angle < 180.0 && !IsInFront(victim, attacker, inflictor, angle))
		return Plugin_Continue;
	
	float chance = cfg.GetFloat("chance", 1.0);
	if(chance < 1.0 && GetURandomFloat() >= chance)
		return Plugin_Continue;
	
	float reflect = cfg.GetFloat("reflect");
	if(reflect > 0.0 && !Reflecting && IsPlayerAlive(attacker))
	{
		// Two players with this don't keep throwing it back
		Reflecting = true;
		SDKHooks_TakeDamage(attacker, victim, victim, damage * reflect, damagetype | DMG_PREVENT_PHYSICS_FORCE);
		Reflecting = false;
	}
	
	float through = cfg.GetFloat("damage");
	if(attacker > 0 && attacker <= MaxClients && ShieldHurt[victim][attacker])
	{
		char buffer[16];
		if(cfg.GetString("fight back", buffer, sizeof(buffer)))
			through = StringToFloat(buffer);
	}
	
	float heal = cfg.GetFloat("heal");
	if(heal > 0.0)
	{
		int current = GetClientHealth(victim);
		int health = current + RoundToCeil(damage * (1.0 - through) * heal);
		BossData own = FF2R_GetBossData(victim);
		int maximum = own ? own.MaxHealth : GetEntProp(victim, Prop_Data, "m_iMaxHealth");
		if(health > maximum)
			health = maximum;
		
		if(health > current)	// Somebody can have more than their maximum
			SetEntityHealth(victim, health);
	}
	
	if(ShieldHealth[victim][layer] > 0.0)
	{
		ShieldHealth[victim][layer] -= damage * (1.0 - through);
		if(ShieldHealth[victim][layer] <= 0.0)
		{
			FF2R_EmitBossSoundToAll("sound_shield_break", by, _, victim, _, SNDLEVEL_TRAFFIC);
			ShieldSoundAt[victim] = GetGameTime() + 0.1;
			FinishShield(victim, layer);
		}
	}
	
	if(ShieldSoundAt[victim] < GetGameTime())
	{
		ShieldSoundAt[victim] = GetGameTime() + 0.1;
		FF2R_EmitBossSoundToAll("sound_shield_block", by, _, victim, _, SNDLEVEL_TRAFFIC);
	}
	
	damage *= through;
	return through > 0.0 ? Plugin_Changed : Plugin_Handled;
}

bool IsShieldedFrom(ConfigData cfg, int damagetype, int damagecustom)
{
	if(damagecustom == TF_CUSTOM_BACKSTAB)
		return cfg.GetBool("backstab", false);
	
	char types[64];
	if(!cfg.GetString("types", types, sizeof(types)))
		return true;
	
	return ((damagetype & (DMG_BULLET|DMG_BUCKSHOT)) && StrContains(types, "bullet", false) != -1)
		|| ((damagetype & DMG_BLAST) && StrContains(types, "blast", false) != -1)
		|| ((damagetype & (DMG_BURN|DMG_IGNITE)) && StrContains(types, "fire", false) != -1)
		|| ((damagetype & DMG_CLUB) && StrContains(types, "melee", false) != -1);
}

// Compares where the boss looks with where the attacker, or their sentry, stands
bool IsInFront(int client, int attacker, int inflictor, float angle)
{
	float pos[3], other[3], ang[3];
	GetClientAbsOrigin(client, pos);
	if(inflictor > MaxClients && HasEntProp(inflictor, Prop_Send, "m_hBuilder"))
	{
		GetEntPropVector(inflictor, Prop_Send, "m_vecOrigin", other);
	}
	else
	{
		GetClientAbsOrigin(attacker, other);
	}
	
	GetClientEyeAngles(client, ang);
	SubtractVectors(other, pos, other);
	GetVectorAngles(other, other);
	
	float difference = FloatAbs(other[1] - ang[1]);
	while(difference > 360.0)
	{
		difference -= 360.0;
	}
	if(difference > 180.0)
		difference = 360.0 - difference;
	
	return difference <= angle;
}

void Rage_Attributes(int client, ConfigData cfg)
{
	if(!LibraryExists("tf2attributes"))
	{
		LogError("[Boss] \"rage_attributes\" needs TF2Attributes");
		return;
	}
	
	char buffer[256];
	cfg.GetString("attributes", buffer, sizeof(buffer));
	char list[20][32];
	int amount = ExplodeString(buffer, ";", list, sizeof(list), sizeof(list[])) / 2;
	float duration = cfg.GetFloat("duration", 10.0);
	
	int players[MAXTF2PLAYERS];
	for(int group; group < Group_MAX; group++)
	{
		if(!IsChosen(cfg, group, Group_Boss))
			continue;
		
		int count = GetGroup(client, group, cfg, players);
		for(int i; i < count; i++)
		{
			for(int a; a < amount; a++)
			{
				int index = StringToInt(list[a * 2]);
				if(index < 1)
					continue;
				
				float value = StringToFloat(list[a * 2 + 1]);
				Address attribute = TF2Attrib_GetByDefIndex(players[i], index);
				float before = attribute == Address_Null ? NO_VALUE : TF2Attrib_GetValue(attribute);
				
				// Used again while it still works: the first one knows what was there before
				char key[24];
				FormatEx(key, sizeof(key), "%d ; %d", GetClientUserId(players[i]), index);
				int uses;
				bool running = AttributeUses.GetValue(key, uses);
				uses = ++AttributeCount;
				AttributeUses.SetValue(key, uses);
				if(!running)
					AttributeBefore.SetValue(key, before);
				
				AttributeBy.SetValue(key, GetClientUserId(client));
				TF2Attrib_SetByDefIndex(players[i], index, value);
				
				DataPack pack;
				CreateDataTimer(duration, Timer_Attribute, pack);
				pack.WriteCell(GetClientUserId(players[i]));
				pack.WriteCell(index);
				pack.WriteCell(uses);
			}
			
			ForgetAttributeValues(players[i]);
			
			// Speed only changes when the game looks at it again
			TF2Tools_AddCondition(players[i], TFCond_SpeedBuffAlly, 0.001);
		}
	}
}

// A weapon that was used before keeps the values that the game worked out then, also those that come from the player
void ForgetAttributeValues(int client)
{
	TF2Attrib_ClearCache(client);
	
	int length = GetEntPropArraySize(client, Prop_Send, "m_hMyWeapons");
	for(int i; i < length; i++)
	{
		int weapon = GetEntPropEnt(client, Prop_Send, "m_hMyWeapons", i);
		if(weapon != -1)
			TF2Attrib_ClearCache(weapon);
	}
}

Action Timer_Attribute(Handle timer, DataPack pack)
{
	pack.Reset();
	int userid = pack.ReadCell();
	int index = pack.ReadCell();
	
	char key[24];
	FormatEx(key, sizeof(key), "%d ; %d", userid, index);
	int uses;
	if(AttributeUses.GetValue(key, uses) && uses == pack.ReadCell())
		EndAttribute(key, userid, index);
	
	return Plugin_Continue;
}

// Those that a boss gave to anyone
void EndAttributesOf(int client)
{
	int user = GetClientUserId(client);
	StringMapSnapshot list = AttributeBy.Snapshot();
	for(int i; i < list.Length; i++)
	{
		char key[24], parts[2][12];
		list.GetKey(i, key, sizeof(key));
		int by;
		if(AttributeBy.GetValue(key, by) && by == user && ExplodeString(key, " ; ", parts, sizeof(parts), sizeof(parts[])) == 2)
			EndAttribute(key, StringToInt(parts[0]), StringToInt(parts[1]));
	}
	delete list;
}

void EndAttribute(const char[] key, int userid, int index)
{
	float before = NO_VALUE;
	AttributeBefore.GetValue(key, before);
	AttributeUses.Remove(key);
	AttributeBefore.Remove(key);
	AttributeBy.Remove(key);
	
	int client = GetClientOfUserId(userid);
	if(client && LibraryExists("tf2attributes"))
	{
		if(before == NO_VALUE)
		{
			TF2Attrib_RemoveByDefIndex(client, index);
		}
		else
		{
			TF2Attrib_SetByDefIndex(client, index, before);
		}
		
		ForgetAttributeValues(client);
		
		if(IsPlayerAlive(client))
			TF2Tools_AddCondition(client, TFCond_SpeedBuffAlly, 0.001);
	}
}

void DoHeal(int client, ConfigData cfg)
{
	float amount = cfg.GetFloat("amount", 0.1);
	float overheal = cfg.GetFloat("overheal", 1.0);
	
	int players[MAXTF2PLAYERS];
	for(int group; group < Group_MAX; group++)
	{
		if(!IsChosen(cfg, group, Group_Boss))
			continue;
		
		int count = GetGroup(client, group, cfg, players);
		for(int i; i < count; i++)
		{
			int target = players[i];
			BossData boss = FF2R_GetBossData(target);
			int maximum = boss ? boss.MaxHealth : GetEntProp(target, Prop_Data, "m_iMaxHealth");
			int limit = RoundFloat(maximum * overheal);
			int before = GetClientHealth(target);
			int health = before + RoundToCeil((amount > 1.0 || amount < -1.0) ? amount : maximum * amount);
			if(amount < 0.0)
			{
				if(health < before)
					SetEntityHealth(target, health < 1 ? 1 : health);
				
				continue;
			}
			
			if(health > limit)
				health = limit;
			
			if(health > before)
			{
				SetEntityHealth(target, health);
				
				Event event = CreateEvent("player_healonhit", true);
				event.SetInt("entindex", target);
				event.SetInt("amount", health - before);
				event.Fire();
			}
		}
	}
}

void FindImmune(int client, AbilityData cfg)
{
	ImmuneCount[client] = 0;
	HidesOutline[client] = false;
	if(!cfg.IsMyPlugin())
		return;
	
	HidesOutline[client] = !cfg.GetBool("outline", true);
	ImmuneWhile[client] = cfg.GetInt("while", -1);
	
	char list[128], buffers[sizeof(Immune[])][8];
	cfg.GetString("conditions", list, sizeof(list));
	int count = ExplodeString(list, ";", buffers, sizeof(buffers), sizeof(buffers[]));
	for(int i; i < count; i++)
	{
		int condition = StringToInt(buffers[i]);
		if(condition > 0)
			Immune[client][ImmuneCount[client]++] = view_as<TFCond>(condition);
	}
}

void Rage_Immune(int client, ConfigData cfg)
{
	char list[128], buffers[MAX_GIVEN_IMMUNE][8];
	cfg.GetString("conditions", list, sizeof(list));
	int amount = ExplodeString(list, ";", buffers, sizeof(buffers), sizeof(buffers[]));
	
	float duration = cfg.GetFloat("duration", 10.0);
	float until = duration > 0.0 ? GetGameTime() + duration : 0.0;
	
	int players[MAXTF2PLAYERS];
	for(int group; group < Group_MAX; group++)
	{
		if(!IsChosen(cfg, group, Group_Boss))
			continue;
		
		int count = GetGroup(client, group, cfg, players);
		for(int i; i < count; i++)
		{
			for(int a; a < amount; a++)
			{
				int condition = StringToInt(buffers[a]);
				if(condition > 0)
					GiveImmune(players[i], view_as<TFCond>(condition), until, GetClientUserId(client));
			}
			KeepImmune(players[i]);
		}
	}
}

void GiveImmune(int client, TFCond condition, float until, int by)
{
	for(int i; i < GivenImmuneCount[client]; i++)
	{
		if(GivenImmune[client][i] != condition)
			continue;
		
		// The one that lasts the longest counts
		if(GivenImmuneUntil[client][i] && (!until || until > GivenImmuneUntil[client][i]))
		{
			GivenImmuneUntil[client][i] = until;
			GivenImmuneBy[client][i] = by;
		}
		return;
	}
	
	if(GivenImmuneCount[client] >= MAX_GIVEN_IMMUNE)
		return;
	
	int place = GivenImmuneCount[client]++;
	GivenImmune[client][place] = condition;
	GivenImmuneUntil[client][place] = until;
	GivenImmuneBy[client][place] = by;
}

void KeepImmune(int client)
{
	for(int i = GivenImmuneCount[client] - 1; i >= 0; i--)
	{
		if(GivenImmuneUntil[client][i] && GetGameTime() >= GivenImmuneUntil[client][i])
		{
			ForgetImmune(client, i);
		}
		else if(TF2_IsPlayerInCondition(client, GivenImmune[client][i]))
		{
			TF2Tools_RemoveCondition(client, GivenImmune[client][i]);
		}
	}
}

void ForgetImmune(int client, int place)
{
	int last = --GivenImmuneCount[client];
	GivenImmune[client][place] = GivenImmune[client][last];
	GivenImmuneUntil[client][place] = GivenImmuneUntil[client][last];
	GivenImmuneBy[client][place] = GivenImmuneBy[client][last];
}

// What a boss gave to anyone
void EndImmuneOf(int client)
{
	int user = GetClientUserId(client);
	for(int target = 1; target <= MaxClients; target++)
	{
		for(int i = GivenImmuneCount[target] - 1; i >= 0; i--)
		{
			if(GivenImmuneBy[target][i] == user)
				ForgetImmune(target, i);
		}
	}
}

void Rage_Lives(int client, const char[] ability, ConfigData cfg)
{
	float delay = cfg.GetFloat("delay") + cfg.GetFloat("increase") * LivesDelays[client];
	LivesDelays[client]++;
	if(delay <= 0.0)
	{
		GiveLives(client, cfg);
		return;
	}
	
	DataPack pack;
	CreateDataTimer(delay, Timer_Lives, pack, TIMER_FLAG_NO_MAPCHANGE);
	pack.WriteCell(GetClientUserId(client));
	pack.WriteCell(BossLife[client]);
	pack.WriteString(ability);
}

Action Timer_Lives(Handle timer, DataPack pack)
{
	pack.Reset();
	int client = GetClientOfUserId(pack.ReadCell());
	if(!client || pack.ReadCell() != BossLife[client] || !IsPlayerAlive(client))
		return Plugin_Continue;
	
	char ability[64];
	pack.ReadString(ability, sizeof(ability));
	
	BossData boss = FF2R_GetBossData(client);
	AbilityData cfg;
	if(boss)
		cfg = boss.GetAbility(ability);
	
	if(cfg)
		GiveLives(client, cfg);
	
	return Plugin_Continue;
}

void GiveLives(int client, ConfigData cfg)
{
	BossData boss = FF2R_GetBossData(client);
	if(!boss)
		return;
	
	int lives = boss.Lives + cfg.GetInt("amount", 1);
	int maximum = cfg.GetInt("maximum");
	if(maximum < 1 && cfg.GetBool("limit", true))
		maximum = boss.MaxLives;
	
	if(maximum > 0 && lives > maximum)
		lives = maximum;
	
	if(lives <= boss.Lives)
		return;
	
	boss.Lives = lives;
	if(boss.MaxLives < lives)
		boss.MaxLives = lives;
	
	FF2R_EmitBossSoundToAll("sound_lives", client, _, client, _, SNDLEVEL_TRAFFIC);
	
	char buffer[128];
	if(cfg.GetString("text", buffer, sizeof(buffer)))
		PrintHintText(client, "%s", buffer);
}

void RageRegen(int client)
{
	BossData boss = FF2R_GetBossData(client);
	AbilityData cfg;
	if(boss)
		cfg = boss.GetAbility("special_rage_regen");
	
	if(!cfg || !IsPlayerAlive(client))
		return;
	
	float time = GetGameTime();
	float health = cfg.GetFloat("health");
	if(!RegenFast[client] && health > 0.0 && GetClientHealth(client) < boss.MaxHealth * health)
	{
		RegenFast[client] = true;
		DoSlots(client, cfg, "low", "high");
	}
	
	float rage = boss.GetFloat("charge0");
	if(rage < RegenLast[client] - 0.01)
	{
		float faster = cfg.GetFloat("faster", 2.0);
		RegenAt[client] = time + cfg.GetFloat("delay", 3.0) / (RegenFast[client] && faster > 0.0 ? faster : 1.0);
		RegenBusy[client] = false;
	}
	
	float limit = boss.GetFloat("ragemax", 100.0);
	if(rage < limit && time >= RegenAt[client] && (!cfg.GetBool("ground", false) || (GetEntityFlags(client) & FL_ONGROUND)))
	{
		if(!RegenBusy[client])
		{
			RegenBusy[client] = true;
			FF2R_EmitBossSoundToAll("sound_rage_regen", client, _, client, _, SNDLEVEL_NORMAL);
		}
		
		rage += cfg.GetFloat("amount", 20.0) * GetTickInterval();
		if(rage > limit)
			rage = limit;
		
		boss.SetFloat("charge0", rage);
	}
	
	RegenLast[client] = rage;
}

// A living player who is not on this team
int RandomPlayer(int notTeam)
{
	int count;
	int[] players = new int[MaxClients];
	for(int target = 1; target <= MaxClients; target++)
	{
		if(IsClientInGame(target) && IsPlayerAlive(target) && GetClientTeam(target) != notTeam)
			players[count++] = target;
	}
	return count ? players[GetRandomInt(0, count - 1)] : 0;
}

void CheckWaterWeakness(int client)
{
	BossData boss = FF2R_GetBossData(client);
	AbilityData cfg;
	if(boss)
		cfg = boss.GetAbility("special_water_weakness");
	
	if(!cfg)
		return;
	
	bool wet = IsPlayerAlive(client) && GetEntProp(client, Prop_Send, "m_nWaterLevel") > 0;
	if(wet != InWater[client])
	{
		InWater[client] = wet;
		if(!wet)
			EndOverlay(client, WaterOverlay[client]);
		else if(cfg.GetString("overlay", WaterOverlay[client], sizeof(WaterOverlay[])))
			SetOverlay(client, WaterOverlay[client]);
	}
	
	if(!wet)
		return;
	
	float time = GetGameTime();
	if(time >= WaterSoundAt[client])
	{
		WaterSoundAt[client] = time + cfg.GetFloat("sound interval", 15.0);
		FF2R_EmitBossSoundToAll("sound_water_weakness", client, _, client, _, SNDLEVEL_TRAFFIC);
	}
	
	if(time >= WaterHurtAt[client])
	{
		WaterHurtAt[client] = time + cfg.GetFloat("interval", 0.5);
		int attacker = RandomPlayer(GetClientTeam(client));	// Someone has to get the kill
		if(attacker)
			SDKHooks_TakeDamage(client, attacker, attacker, cfg.GetFloat("damage", 50.0), DMG_GENERIC|DMG_PREVENT_PHYSICS_FORCE);
	}
}

// The settings of an ability that goes on, or null when it is not there anymore
AbilityData GetSettings(int client, const char[] ability)
{
	BossData boss = FF2R_GetBossData(client);
	return boss ? boss.GetAbility(ability) : null;
}

void Formula_Enemies(const char[] name, int length, float &value, any client)
{
	value = float(CountEnemies(client));
}

int CountEnemies(int client)
{
	int count, team = GetClientTeam(client);
	for(int target = 1; target <= MaxClients; target++)
	{
		if(IsClientInGame(target) && IsPlayerAlive(target) && GetClientTeam(target) != team)
			count++;
	}
	return count;
}

Action PlayerTakeDamage(int victim, int &attacker, int &inflictor, float &damage, int &damagetype, int &weapon, float damageForce[3], float damagePosition[3], int damagecustom)
{
	KeepGiantHealth(victim);	// Before the damage, or it can kill a boss whose health was just replaced
	
	bool player = attacker > 0 && attacker <= MaxClients;
	if(!player)
		return Plugin_Continue;
	
	if(attacker == victim || GetClientTeam(attacker) == GetClientTeam(victim))
		return Plugin_Continue;

	if(HasClassDamage[victim] && damagecustom != TF_CUSTOM_BACKSTAB)
	{
		float multiply = GetClassDamage(victim, attacker, inflictor, weapon);
		if(multiply != 1.0)
		{
			damage *= multiply;
			return Plugin_Changed;
		}
	}
	return Plugin_Continue;
}

void GainRage(int client)
{
	float time = GetGameTime();
	if(time < RageGainAt[client])
		return;
	
	RageGainAt[client] = time + 1.0;
	
	RoundState state = GameRules_GetRoundState();
	if(!IsPlayerAlive(client) || (state != RoundState_RoundRunning && state != RoundState_Stalemate))
		return;
	
	BossData boss = FF2R_GetBossData(client);
	AbilityData cfg = GetSettings(client, "special_rage_gain");
	if(!cfg)
		return;
	
	int players = cfg.GetInt("players", 5);
	int left = CountEnemies(client);
	if(players < 1 || !left || left > players)
		return;
	
	float rage = boss.GetFloat("charge0") + cfg.GetFloat("amount", 2.0) * float(players - left + 1) / float(players);
	boss.SetFloat("charge0", rage > boss.RageMax ? boss.RageMax : rage);
}

float GetClassDamage(int client, int attacker, int inflictor, int weapon)
{
	AbilityData cfg = GetSettings(client, "special_class_damage");
	char buffer[64], buffers[4][12];
	if(!cfg || !cfg.GetString(ClassNames[TF2_GetPlayerClass(attacker)], buffer, sizeof(buffer)))
		return 1.0;
	
	int place = -1;
	if(inflictor > MaxClients)
	{
		char classname[32];
		GetEntityClassname(inflictor, classname, sizeof(classname));
		if(StrEqual(classname, "obj_sentrygun") || StrEqual(classname, "tf_projectile_sentryrocket"))
			place = 3;
	}
	
	for(int i; i < 3 && place == -1; i++)
	{
		if(weapon != -1 && weapon == GetPlayerWeaponSlot(attacker, i))
			place = i;
	}
	
	int count = ExplodeString(buffer, ";", buffers, sizeof(buffers), sizeof(buffers[]));
	return (place == -1 || place >= count) ? 1.0 : StringToFloat(buffers[place]);
}

void ForgetBoss(int client)
{
	BossLife[client]++;
	for(int target = 1; target <= MaxClients; target++)
	{
		for(int layer; layer < SHIELD_LAYERS; layer++)
		{
			if(ShieldBy[target][layer] == client)
				EndShield(target, layer);	// Also of others
		}
	}
	FeignReady[client] = false;
	FeignUntil[client] = 0.0;
}

Action FeignTakeDamage(int victim, int &attacker, int &inflictor, float &damage, int &damagetype, int &weapon, float damageForce[3], float damagePosition[3], int damagecustom)
{
	if(FeignReady[victim] && damage > 0.0)
	{
		FeignReady[victim] = false;
		StartFeign(victim);
	}

	if(!FeignUntil[victim])
		return Plugin_Continue;
	
	damage *= FeignDamage[victim];
	return Plugin_Changed;
}

void StartFeign(int client)
{
	BossData boss = FF2R_GetBossData(client);
	AbilityData cfg;
	if(boss)
		cfg = boss.GetAbility(FeignAbility[client]);
	
	if(!cfg)
		return;
	
	float duration = cfg.GetFloat("duration", 5.0);
	FeignUntil[client] = GetGameTime() + duration;
	FeignDamage[client] = cfg.GetFloat("damage", 0.1);
	
	int entity = CreateEntityByName("tf_ragdoll");
	if(entity != -1)
	{
		float pos[3], vel[3];
		GetClientAbsOrigin(client, pos);
		GetEntPropVector(client, Prop_Data, "m_vecVelocity", vel);
		TeleportEntity(entity, pos);
		SetEntPropVector(entity, Prop_Send, "m_vecRagdollOrigin", pos);
		SetEntPropVector(entity, Prop_Send, "m_vecRagdollVelocity", vel);
		if(HasEntProp(entity, Prop_Send, "m_iPlayerIndex"))
			SetEntProp(entity, Prop_Send, "m_iPlayerIndex", client);
		else
			SetEntPropEnt(entity, Prop_Send, "m_hPlayer", client);
		
		SetEntProp(entity, Prop_Send, "m_iTeam", GetClientTeam(client));
		SetEntProp(entity, Prop_Send, "m_iClass", view_as<int>(TF2_GetPlayerClass(client)));
		SetEntProp(entity, Prop_Send, "m_nForceBone", 1);
		DispatchSpawn(entity);
		
		SetVariantString("OnUser1 !self:Kill::15:1");
		AcceptEntityInput(entity, "AddOutput");
		AcceptEntityInput(entity, "FireUser1");
	}
	
	TF2Tools_RemoveCondition(client, TFCond_OnFire);
	TF2Tools_RemoveCondition(client, TFCond_Bleeding);
	TF2Tools_RemoveCondition(client, TFCond_MarkedForDeath);
	TF2Tools_AddCondition(client, TFCond_StealthedUserBuffFade, duration);
	DelayAttacks(client, duration + cfg.GetFloat("delay", 1.5));
}

void EndFeign(int client)
{
	FeignUntil[client] = 0.0;
	if(IsClientInGame(client) && IsPlayerAlive(client))
	{
		TF2Tools_RemoveCondition(client, TFCond_StealthedUserBuffFade);
		EmitSoundToAll("player/spy_uncloak_feigndeath.wav", client, _, SNDLEVEL_TRAFFIC);
	}
}

void DelayAttacks(int client, float duration)
{
	float time = GetGameTime() + duration;
	for(int slot; slot <= TFWeaponSlot_Melee; slot++)
	{
		int weapon = GetPlayerWeaponSlot(client, slot);
		if(weapon != -1)
		{
			SetEntPropFloat(weapon, Prop_Send, "m_flNextPrimaryAttack", time);
			SetEntPropFloat(weapon, Prop_Send, "m_flNextSecondaryAttack", time);
		}
	}
}
