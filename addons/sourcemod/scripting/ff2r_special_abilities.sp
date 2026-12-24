/*
	Small parts for unusual bosses: swallowing players, diving from the sky, late deaths and rage from other places. Combine them to build an ability.
	
	The groups "boss", "target", "enemies" and "allies" work as in "ff2r_basic_abilities".
	The target is shared: "rage_target_aim" picks it.
	
	
	"special_kill_streak"	// Activates slots when the boss kills enemies quickly after each other
	{
		"kills"			"3"			// How many kills
		"time"			"8.0"		// Longest time between two of them
		"low"			"10"		// Lowest slot to activate. If left blank, "high" is used
		"high"			"10"		// Highest slot to activate. If left blank, "low" is used
		
		"plugin_name"	"ff2r_special_abilities"
	}
	
	
	"special_rage_gain"	// The boss slowly gets rage, more when fewer enemies are left
	{
		"amount"		"2.0"		// Rage every second with one enemy left
		"players"		"5"			// It starts when this many enemies are left, with a small part of the amount
		
		"plugin_name"	"ff2r_special_abilities"
	}
	
	
	"rage_pierce"	// Hits of the boss take away what protects enemies, such as an ÜberCharge
	{
		"slot"			"0"			// Ability slot
		"duration"		"8.0"		// How long it lasts
		"conditions"	"5 ; 8 ; 14 ; 26 ; 42 ; 51 ; 52 ; 57 ; 58 ; 59 ; 60 ; 67 ; 68 ; 69 ; 70"	// Conditions to take away
		
		"plugin_name"	"ff2r_special_abilities"
	}
	
	
	"rage_swallow"	// The boss breathes in enemies, holds who it touches inside, and spits them out in the end
	{
		"slot"			"0"			// Ability slot
		"duration"		"5.0"		// How long it lasts. 0 until the same part with "end" is activated
		"end"			"false"		// If this ends it instead
		"radius"		"1000.0"	// How far away it pulls enemies
		"pull"			"750.0"		// Speed that enemies next to the boss gain ten times a second, less when further away
		"speed"			"1500.0"	// It doesn't make enemies faster than this
		"reach"			"48.0"		// How close they have to be to get swallowed
		"damage"		"7.0"		// Damage for every second inside, all at once in the end
		"max damage"	"120.0"		// The most damage it does
		"throw"			"900.0"		// Speed at which they come out, where they look
		"safe"			"5.0"		// Time after that in which the map can't hurt them. A pit brings them back to where they came out
		"overlay"		""			// Picture on their screens while inside
		"sound interval"	"5.0"	// Time between the sounds
		
		"plugin_name"	"ff2r_special_abilities"
	}
	
	"sound_swallow"
	{
		"ambient/wind/wind_hit2.wav"	""
	}
	
	
	"special_late_kill"	// Enemies don't die right away from the boss: they stand still for a while first
	{
		"delay"			"3.0"		// Time until they die
		"particle"		""			// Particle effect on them
		"hit duration"	"0.0"		// How long the particle effect shows on enemies who survive a hit
		"gib"			"true"		// If they fall apart
		"minimum"		"1.0"		// Every hit of the boss does its damage times a random number, from this
		"maximum"		"1.0"		// to this
		"crit chance"	"0.0"		// Chance of a crit with every hit, in percent
		
		"plugin_name"	"ff2r_special_abilities"
	}
	
	"sound_late_kill"	// The value is the class number of who dies (1=Scout, 2=Sniper, 3=Soldier, 4=Demoman, 5=Medic, 6=Heavy, 7=Pyro, 8=Spy, 9=Engineer)
	{
		"vo/scout_apexofjump01.mp3"	"1"
	}
	
	
	"rage_sky_dive"	// The boss falls from high above the map as a bomb it can steer, and comes back after the hit
	{
		"slot"			"0"			// Ability slot
		"height"		"5000.0"	// How high it starts, through ceilings
		"duration"		"10.0"		// Longest time until it hits
		"speed"			"600.0"		// Speed at the start
		"end speed"		"950.0"		// Speed at the end
		"angle"			"60.0"		// How far it can turn from straight down (0-90)
		"button"		"11"		// Button to hit (11=M2, 13=Reload, 25=M3)
		"arm"			"1.0"		// Time from the button to the hit
		"airblast"		"true"		// If an airblast makes it hit right away
		"safe"			"1.0"		// Time the boss can't be hurt after it is back
		"outline"		"true"		// If the boss sees enemies through walls
		"decoy"			""			// Model that stands where the boss was
		"decoy push"	"100.0"		// Speed at which it pushes enemies away
		"decoy radius"	"100.0"		// How close enemies have to be for that
		"text"			"Look to steer, ALT-FIRE to hit"	// Text shown to the boss. Can use "text_en", etc.
		"low"			"10"		// Lowest slot to activate at the hit, such as with "rage_strike". If left blank, "high" is used
		"high"			"10"		// Highest slot to activate at the hit. If left blank, "low" is used
		"end_low"		""			// Lowest slot to activate when the boss is back. If left blank, "end_high" is used
		"end_high"		""			// Highest slot to activate when the boss is back. If left blank, "end_low" is used
		
		"plugin_name"	"ff2r_special_abilities"
	}
	
	"sound_dive_arm"
	{
		"weapons/sentry_spot.wav"	""
	}
	
	
	"rage_target_class"	// Activates other slots by the class of an enemy, who becomes the target
	{
		"slot"			"0"			// Ability slot
		"closest"		"true"		// If to pick the closest enemy. Otherwise the target the boss already has
		"scout"			""			// Slot to activate when it is a Scout
		"soldier"		""			// And so on for every class
		"pyro"			""
		"demoman"		""
		"heavy"			""
		"engineer"		""
		"medic"			""
		"sniper"		""
		"spy"			""
		
		"plugin_name"	"ff2r_special_abilities"
	}
	
	
	"rage_next_hit"	// The next hits of the boss activate slots. Whoever is hit becomes the target
	{
		"slot"			"0"			// Ability slot
		"hits"			"1"			// How many hits
		"add"			"true"		// If they are added to the hits that are left
		"low"			"10"		// Lowest slot to activate. If left blank, "high" is used
		"high"			"10"		// Highest slot to activate. If left blank, "low" is used
		
		"plugin_name"	"ff2r_special_abilities"
	}
	
	
	"special_stabbed"	// Activates slots when a Spy stabs the boss in the back, who becomes the target
	{
		"low"			"10"		// Lowest slot to activate. If left blank, "high" is used
		"high"			"10"		// Highest slot to activate. If left blank, "low" is used
		
		"plugin_name"	"ff2r_special_abilities"
	}
	
	
	"special_round_end"	// Activates slots at the end of the round, also when the boss is dead
	{
		"win_low"		""			// Lowest slot to activate when the boss wins. If left blank, "win_high" is used
		"win_high"		""			// Highest slot to activate when the boss wins. If left blank, "win_low" is used
		"lose_low"		""			// Lowest slot to activate when the boss loses. If left blank, "lose_high" is used
		"lose_high"		""			// Highest slot to activate when the boss loses. If left blank, "lose_low" is used
		
		"plugin_name"	"ff2r_special_abilities"
	}
	
	
	"special_class_damage"	// Changes how much the weapons of a class hurt the boss
	{
		"scout"			""			// Damage times this: primary ; secondary ; melee ; sentry. Left out ones stay 1.0
		"soldier"		""			// And so on for every class. Backstabs stay the same
		"pyro"			""
		"demoman"		""
		"heavy"			""
		"engineer"		"1.0 ; 1.0 ; 1.0 ; 0.5"
		"medic"			""
		"sniper"		""
		"spy"			""
		
		"plugin_name"	"ff2r_special_abilities"
	}
	
	
	"rage_choice"	// A button goes through a list, and the rage activates the slot of the chosen line. Use more than one with other names
	{
		"slot"			"0"			// Ability slot
		"button"		"13"		// Button to choose the next one (11=M2, 13=Reload, 25=M3)
		"names"			"First ; Second"	// The names to choose from
		"low"			"10"		// Slot of the first one. The next one has the slot after that, and so on
		"costs"			""			// Rage used up by each, such as "0 ; 25". Without enough rage, nothing happens
		"text"			"RELOAD: %s"	// Shows the chosen one. Can use "text_en", etc.
		"y"				"0.68"		// Height on the screen (0.0-1.0)
		
		"plugin_name"	"ff2r_special_abilities"
	}
	
	
	"special_countdown"	// A clock on everyone's screen, that activates slots in the end
	{
		"time"			"180"		// Time in seconds
		"text"			"%s"		// Text with the time. Can use "text_en", etc.
		"y"				"0.25"		// Height on the screen (0.0-1.0)
		"low"			""			// Lowest slot to activate in the end. If left blank, "high" is used
		"high"			""			// Highest slot to activate in the end. If left blank, "low" is used
		
		"plugin_name"	"ff2r_special_abilities"
	}
	
	
	"rage_bad_pickups"	// Random health and ammo packs hurt the next enemy who takes them, once
	{
		"slot"			"0"			// Ability slot
		"count"			"8"			// How many packs
		"duration"		"8.0"		// How long they stay bad. 0 until someone takes them
		"health"		"1.0"		// Damage of a health pack, as a part of what it would heal
		"ammo"			"1.0"		// Part of the ammo that a small ammo pack takes
		"color"			"0 ; 0 ; 0 ; 255"	// Color of these packs
		
		"plugin_name"	"ff2r_special_abilities"
	}
	
	
	"rage_bad_dispensers"	// Dispensers hurt enemies instead of healing them
	{
		"slot"			"0"			// Ability slot
		"duration"		"8.0"		// How long it lasts
		"damage"		"6.0"		// Damage of every hit, for each Dispenser
		"interval"		"0.1"		// Time between hits
		"color"			"0 ; 0 ; 0 ; 255"	// Color of the Dispensers
		
		"plugin_name"	"ff2r_special_abilities"
	}
	
	
	"rage_lock_up"	// Something that swims after enemies through the air, and locks up the first one it touches
	{
		"slot"			"0"			// Ability slot
		"speed"			"600.0"		// How fast it is
		"turn"			"150.0"		// How many degrees it can turn in a second
		"duration"		"20.0"		// When it is gone, with someone inside or not
		"reach"			"40.0"		// How close it has to be
		"damage"		"3.0"		// Damage of every hit inside
		"interval"		"0.5"		// Time between hits
		"heal"			"false"		// If players inside can be healed
		"hurt"			"false"		// If players inside can be hurt by something else
		"uber"			"true"		// If an ÜberCharge ends it
		"hide"			"true"		// If players inside can't be seen
		"model"			"models/props_halloween/halloween_gift.mdl"	// Model while it looks for someone
		"trap model"	""			// Model with someone inside. If left blank, the same
		"sound interval"	"1.0"	// Time between the sounds with someone inside
		
		"plugin_name"	"ff2r_special_abilities"
	}
	
	"sound_trap"
	{
		"weapons/bear_claw_strike.wav"	""
	}
	
	"sound_trap_loop"
	{
		"player/pl_fleshbreak.wav"	""
	}
	
	
	"rage_light_cross"	// Beams of light from the boss to the left, the right and the sky
	{
		"slot"			"0"			// Ability slot
		"duration"		"3.0"		// How long they stay
		"side"			"700.0"		// Longest beam to the sides
		"up"			"1250.0"	// Length of the beam up
		"width"			"100.0"		// Width of the beams
		"color"			"255 ; 186 ; 1 ; 255"	// Color
		
		"plugin_name"	"ff2r_special_abilities"
	}
	
	
	"special_rope"	// A rope with a hook to swing and climb on, thrown in midair. Forward and back swing, crouch goes down, jump lets go
	{
		"button"		"11"		// Button that throws it, and that climbs while it is held (11=Alt-fire, 13=Reload, 25=Special attack)
		"cost"			"0.0"		// Rage used up by a throw
		"cooldown"		"1.5"		// Time after it ends before the next throw
		"duration"		"10.0"		// Longest time on one rope
		"steepest"		"-45.0"		// The boss has to look up at least this far, in degrees. -90.0 is straight up, 90.0 allows every direction
		"up"			"400.0"		// Speed of climbing
		"down"			"400.0"		// Speed of going down
		"swing"			"600.0"		// Highest speed from swinging with forward and back
		"sway"			"0.7"		// How hard the rope pulls the boss below the hook, for its length
		"pull"			"1.0"		// How hard a rope that is too long pulls the boss in
		"fall"			"0.65"		// How much of the speed of a fall stays when the rope gets tight, 20 times per second
		"model"			"models/weapons/c_models/c_grapple_proj/c_grapple_proj.mdl"	// Model of the hook
		"material"		"materials/cable/rope.vmt"	// Material of the rope
		"width"			"1.0"		// Width of the rope
		"text"			"Rope: ALT-FIRE in midair"	// Text while it can be thrown. Also "text_en" and so on
		"rope text"		"ALT-FIRE: up   CROUCH: down   JUMP: let go"	// Text on the rope
		
		"plugin_name"	"ff2r_special_abilities"
	}
	
	"sound_rope"
	{
		"weapons/grappling_hook_shoot.wav"	""
	}
	
	
	"rage_debris"	// The boss throws up small things, one after another, that hurt whoever they fall on
	{
		"slot"			"0"			// Ability slot
		"end"			"false"		// If this ends the one that is going on, and does nothing else
		"duration"		"5.0"		// Duration, 0.0 until an "end"
		"interval"		"0.1"		// Time between two of them
		"damage"		"40.0"		// Damage of each
		"reach"			"30.0"		// How close they have to be to a player
		"lifetime"		"3.5"		// When they are gone
		"minimum speed"	"400.0"		// Lowest speed
		"maximum speed"	"1500.0"	// Highest speed
		"minimum pitch"	"-75.0"		// Highest direction, in degrees. -90.0 is straight up
		"maximum pitch"	"-15.0"		// Lowest direction
		"spread"		"65.0"		// How far to the left and right of where the boss looks they can go, in degrees. 180.0 is all around
		"height"		"30.0"		// How far above the boss's feet they start
		"hold"			"false"		// If the boss can't walk or jump meanwhile
		"colors"		"false"		// If each has a random color
		"model"			"models/gibs/hgibs.mdl"	// Model. It needs physics
		
		"plugin_name"	"ff2r_special_abilities"
	}
	
	"sound_debris"
	{
		"weapons/shovel_swing.wav"	""
	}
	
	
	"rage_blink_ball"	// A slow ball that goes through enemies and hurts them. The boss teleports to it on a button, or when it hits a wall
	{
		"slot"			"0"			// Ability slot. Using it again while there is a ball teleports too
		"button"		"25"		// Button that teleports (11=Alt-fire, 13=Reload, 25=Special attack, -1=None)
		"damage"		"130.0"		// Damage, once for every enemy
		"speed"			"850.0"		// Speed
		"radius"		"30.0"		// Size
		"model"			"models/props_halloween/halloween_gift.mdl"	// Model
		"color"			"255 ; 255 ; 255 ; 255"	// Color of the model
		"particle"		"ghost_smoke"	// Particle effect where the boss arrives
		"low"			""			// Lowest slot to activate after the teleport. If left blank, "high" is used
		"high"			""			// Highest slot to activate after the teleport. If left blank, "low" is used
		"text"			"SPECIAL ATTACK: teleport to the ball"	// Text while there is a ball. Also "text_en" and so on
		
		"plugin_name"	"ff2r_special_abilities"
	}
	
	"sound_blink_ball"
	{
		"misc/halloween/spell_fireball_cast.wav"	""
	}
	
	"sound_blink"
	{
		"misc/halloween/spell_teleport.wav"	""
	}
	
	
	"special_airblast"	// Activates slots when the boss airblasts an enemy, who becomes the target
	{
		"low"			"10"		// Lowest slot to activate. If left blank, "high" is used
		"high"			"10"		// Highest slot to activate. If left blank, "low" is used
		
		"plugin_name"	"ff2r_special_abilities"
	}
	
	
	"special_burning_damage"	// Hits of the boss do more damage to players who are on fire
	{
		"multiply"		"1.5"		// How many times the damage
		"melee"			"true"		// If only hits with a melee weapon count
		
		"plugin_name"	"ff2r_special_abilities"
	}
	
	
	"rage_hold_button"	// Waits until a button is let go, and activates slots by how long that took. Start it with a "special_button" on the same button
	{
		"slot"			"0"			// Ability slot
		"button"		"0"			// Button (0=Attack, 11=Alt-fire, 13=Reload, 25=Special attack)
		"low"			"10"		// Slot when it was short
		"half"			"0.75"		// Time for the second one
		"half low"		""			// Slot when it was at least that long. If left blank, the same as "low"
		"full"			"2.0"		// Time for the third one
		"full low"		""			// Slot when it was at least that long. If left blank, the same as "half low"
		"maximum"		"0.0"		// After this time it counts as let go, 0.0 for no limit
		"sound delay"	"1.0"		// Time until "sound_hold_button"
		"loop delay"	"3.9"		// Time until "sound_hold_button_loop"
		"loop interval"	"1.35"		// Time between those
		
		"plugin_name"	"ff2r_special_abilities"
	}
	
	"sound_hold_button"
	{
		"weapons/cow_mangler_over_charge.wav"	""
	}
	
	"sound_hold_button_loop"
	{
		"weapons/cow_mangler_idle.wav"	""
	}
	
	
	"rage_class_damage"	// Changes how much the boss hurts each class, until it is used again
	{
		"slot"			"0"			// Ability slot
		"duration"		"0.0"		// Duration, 0.0 for the rest of the round
		"scout"			"1.0"		// How many times the damage. Classes that are not here get the usual damage
		"heavy"			"2.0"		// Class names are "scout", "sniper", "soldier", "demoman", "medic", "heavy", "pyro", "spy" and "engineer"
		
		"plugin_name"	"ff2r_special_abilities"
	}
	
	
	"special_power"	// The boss gets power from every enemy who dies, from 0.0 to 1.0. Each level of power activates its own slot
	{
		"half"			"0.5"		// Part of the enemies that has to be dead for a power of 0.5
		"full"			"0.85"		// Part of the enemies that has to be dead for a power of 1.0
		"levels"		"0.0 ; 0.5 ; 1.0"	// Power of each level, up to 16 levels
		"low"			"10"		// Slot of the first level, also used at the start. The next one has the slot after that, and so on
		"text"			"Power: %d%"	// Text with the power. Also "text_en" and so on
		"y"				"0.02"		// Height on the screen (0.0-1.0)
		
		"plugin_name"	"ff2r_special_abilities"
	}
	
	
	"rage_power"	// Activates a slot by the power of "special_power", and uses power up
	{
		"slot"			"0"			// Ability slot
		"levels"		"0.0 ; 0.5 ; 1.0"	// Power of each level
		"low"			"20"		// Slot of the first level. The next one has the slot after that, and so on
		"use"			"0.0"		// Part of the power that is used up (1.0=All)
		
		"plugin_name"	"ff2r_special_abilities"
	}
	
	
	"rage_change_setting"	// Changes a setting of another ability of the boss, for the rest of the round. Use more than one with other names
	{
		"slot"			"0"			// Ability slot
		"ability"		"special_mobility"	// Name of the ability
		"setting"		"options"	// Name of the setting. Only settings that are used while the round goes on make a difference
		"value"			"2"			// New value
		
		"plugin_name"	"ff2r_special_abilities"
	}
*/

#include <sourcemod>
#include <sdkhooks>
#include <sdktools>
#include <tf2_stocks>
#include <cfgmap>
#undef REQUIRE_PLUGIN
#include <ff2r>

#pragma semicolon 1
#pragma newdecls required

#define PLUGIN_VERSION	"Custom"

#define MAXTF2PLAYERS	MAXPLAYERS+1

#define MAX_CHOICES		4

// In the order of TFClassType
static const char ClassNames[][] = { "", "scout", "sniper", "soldier", "demoman", "medic", "heavy", "pyro", "spy", "engineer" };

#include "freak_fortress_2/parts.sp"
#include "freak_fortress_2/subplugin.sp"
#include "freak_fortress_2/tf2tools.sp"

int BossLife[MAXTF2PLAYERS];	// Changes whenever a boss is removed, so old effects can tell

bool HasKillStreak[MAXTF2PLAYERS];
int StreakKills[MAXTF2PLAYERS];
float StreakAt[MAXTF2PLAYERS];

bool HasRageGain[MAXTF2PLAYERS];
float RageGainAt[MAXTF2PLAYERS];

float PierceUntil[MAXTF2PLAYERS];
char PierceAbility[MAXTF2PLAYERS][64];

float SwallowUntil[MAXTF2PLAYERS];	// 0.0 when this boss doesn't breathe in
float SwallowPullAt[MAXTF2PLAYERS];
float SwallowSoundAt[MAXTF2PLAYERS];
float SwallowPos[MAXTF2PLAYERS][3];	// Last place where the boss stood, which has room for a player
char SwallowAbility[MAXTF2PLAYERS][64];
int SwallowedBy[MAXTF2PLAYERS];
float SwallowedSince[MAXTF2PLAYERS];
float SafeUntil[MAXTF2PLAYERS];
float SafePos[MAXTF2PLAYERS][3];
Handle CollideTimer[MAXTF2PLAYERS];

bool HasLateKill[MAXTF2PLAYERS];
int DoomedBy[MAXTF2PLAYERS];
float DoomedAt[MAXTF2PLAYERS];
bool DoomedGib[MAXTF2PLAYERS];
float DoomShownUntil[MAXTF2PLAYERS];

float DiveSince[MAXTF2PLAYERS];	// 0.0 when the boss is not diving
float DiveHitAt[MAXTF2PLAYERS];
bool DiveArmed[MAXTF2PLAYERS];
bool DiveHeld[MAXTF2PLAYERS];
float DiveTextAt[MAXTF2PLAYERS];
float DiveBack[MAXTF2PLAYERS][3];
float DivePos[MAXTF2PLAYERS][3];
int DiveDecoy[MAXTF2PLAYERS] = { INVALID_ENT_REFERENCE, ... };
char DiveAbility[MAXTF2PLAYERS][64];
Handle DiveSafeTimer[MAXTF2PLAYERS];
Handle SyncText;

bool HasStabbed[MAXTF2PLAYERS];
bool HasClassDamage[MAXTF2PLAYERS];

int NextHits[MAXTF2PLAYERS];
char NextHitAbility[MAXTF2PLAYERS][64];

int ChoiceCount[MAXTF2PLAYERS];
char ChoiceAbility[MAXTF2PLAYERS][MAX_CHOICES][64];
int ChoiceAt[MAXTF2PLAYERS][MAX_CHOICES];
int ChoiceButtons[MAXTF2PLAYERS];
float ChoiceTextAt[MAXTF2PLAYERS];
Handle SyncChoice[MAX_CHOICES];

int CountdownBoss;	// Userid of the boss with a clock
int CountdownLife;
int CountdownLeft;
float CountdownAt;
Handle SyncCountdown;

float DispensersUntil;	// 0.0 when Dispensers are normal
float DispensersAt;
int DispensersBoss;	// Userid
float DispensersDamage;
float DispensersInterval;

int BeamSprite;

enum struct Pickup
{
	int ref;
	int client;
	float until;
	float health;
	float ammo;
}

enum struct Trap
{
	int client;
	int life;
	int ref;
	int target;	// Userid of who it follows or holds
	bool holds;
	float pos[3];
	float ang[3];
	float until;
	float hurtAt;
	float soundAt;
	int health;	// Of who it holds, without healing
	char ability[64];
}

ArrayList PickupList;
ArrayList TrapList;
enum struct Debris
{
	int client;
	int life;
	int ref;
	float until;
	float damage;
	float reach;
}

ArrayList DebrisList;
float DebrisUntil[MAXTF2PLAYERS];	// 0.0 when this boss doesn't throw
float DebrisAt[MAXTF2PLAYERS];
char DebrisAbility[MAXTF2PLAYERS][64];

int BallRef[MAXTF2PLAYERS] = { INVALID_ENT_REFERENCE, ... };
float BallPos[MAXTF2PLAYERS][3];
float BallSpeed[MAXTF2PLAYERS][3];
float BallSafe[MAXTF2PLAYERS][3];	// Last place with room for the boss
float BallTextAt[MAXTF2PLAYERS];
int BallButtons[MAXTF2PLAYERS];
bool BallHit[MAXTF2PLAYERS][MAXTF2PLAYERS];
char BallAbility[MAXTF2PLAYERS][64];

bool HasAirblast[MAXTF2PLAYERS];
bool HasBurningDamage[MAXTF2PLAYERS];

float HoldSince[MAXTF2PLAYERS];	// 0.0 when no button is held
float HoldSoundAt[MAXTF2PLAYERS];
bool HoldLoops[MAXTF2PLAYERS];
char HoldAbility[MAXTF2PLAYERS][64];

bool HasDamageByClass[MAXTF2PLAYERS];
float DamageByClassUntil[MAXTF2PLAYERS];
float DamageByClass[MAXTF2PLAYERS][10];

#define MAX_LEVELS	16

bool HasPower[MAXTF2PLAYERS];
int PowerDead[MAXTF2PLAYERS];	// Enemies who died
float PowerUsed[MAXTF2PLAYERS];
int PowerLevel[MAXTF2PLAYERS];
float PowerAt[MAXTF2PLAYERS];
Handle SyncPower;

int TrappedCount[MAXTF2PLAYERS];
bool TrapHurts;

#define ROPE_INTERVAL	0.05	// Time between changes of the speed on a rope
#define ROPE_SLACK		100.0	// How much closer than its length the boss has to be for the rope to hang loose

bool HasRope[MAXTF2PLAYERS];
bool OnRope[MAXTF2PLAYERS];
int RopeButtons[MAXTF2PLAYERS];
float RopeReadyAt[MAXTF2PLAYERS];
float RopeUntil[MAXTF2PLAYERS];
float RopeLength[MAXTF2PLAYERS];
float RopeMovedAt[MAXTF2PLAYERS];
float RopeTextAt[MAXTF2PLAYERS];
float RopePos[MAXTF2PLAYERS][3];
int RopeHook[MAXTF2PLAYERS] = { INVALID_ENT_REFERENCE, ... };
int RopeBeams[MAXTF2PLAYERS][2];

public Plugin myinfo =
{
	name		=	"Freak Fortress 2: Rewrite - Special Abilities",
	author		=	"Autismobox",
	description	=	"Small parts for unusual bosses",
	version		=	PLUGIN_VERSION,
	url			=	"https://github.com/Autismobox-TF2/Freak-Fortress-2-Rewrite"
}

public void OnPluginStart()
{
	SyncText = CreateHudSynchronizer();
	SyncCountdown = CreateHudSynchronizer();
	SyncPower = CreateHudSynchronizer();
	for(int i; i < sizeof(SyncChoice); i++)
	{
		SyncChoice[i] = CreateHudSynchronizer();
	}
	
	PickupList = new ArrayList(sizeof(Pickup));
	TrapList = new ArrayList(sizeof(Trap));
	DebrisList = new ArrayList(sizeof(Debris));
	
	HookEvent("player_death", OnPlayerDeath);
	HookEvent("object_deflected", OnAirblast);
	HookEvent("teamplay_round_start", OnRoundStart, EventHookMode_PostNoCopy);
	HookEvent("teamplay_round_win", OnRoundEnd);
	
	static const char Packs[][] = { "item_healthkit_small", "item_healthkit_medium", "item_healthkit_full", "item_ammopack_small" };
	for(int i; i < sizeof(Packs); i++)
	{
		HookEntityOutput(Packs[i], "OnPlayerTouch", OnPickup);
	}
	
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
	for(int client = 1; client <= MaxClients; client++)
	{
		if(IsClientInGame(client))
		{
			BossData cfg = FF2R_GetBossData(client);
			if(cfg)
				FF2R_OnBossCreated(client, cfg, false);
		}
	}
}

public void OnPluginEnd()
{
	ClearAll();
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

public void OnMapStart()
{
	BeamSprite = PrecacheModel("materials/sprites/laserbeam.vmt");
}

public void OnMapEnd()
{
	PickupList.Clear();
	TrapList.Clear();
	DebrisList.Clear();
	CountdownBoss = 0;
	DispensersUntil = 0.0;
	for(int client = 1; client <= MaxClients; client++)
	{
		ForgetClient(client);
	}
}

public void OnClientPutInServer(int client)
{
	SDKHook(client, SDKHook_OnTakeDamage, PlayerTakeDamage);
	SDKHook(client, SDKHook_OnTakeDamageAlive, PlayerTakeDamageAlive);
	SDKHook(client, SDKHook_OnTakeDamagePost, PlayerTakeDamagePost);
}

public void OnClientDisconnect(int client)
{
	for(int target = 1; target <= MaxClients; target++)
	{
		if(SwallowedBy[target] == client && target != client)
			SpitOut(target);
	}
	
	ForgetClient(client);
}

void ForgetClient(int client)
{
	delete CollideTimer[client];
	delete DiveSafeTimer[client];
	SwallowUntil[client] = 0.0;
	SwallowedBy[client] = 0;
	SafeUntil[client] = 0.0;
	DoomedBy[client] = 0;
	DoomShownUntil[client] = 0.0;
	DiveSince[client] = 0.0;
	PierceUntil[client] = 0.0;
	HasRope[client] = false;
	HasPower[client] = false;
	HasDamageByClass[client] = false;
	HoldSince[client] = 0.0;
	EndRope(client);
	DebrisUntil[client] = 0.0;
	RemoveBall(client);
	
	int entity = EntRefToEntIndex(DiveDecoy[client]);
	if(entity != INVALID_ENT_REFERENCE)
		RemoveEntity(entity);
	
	DiveDecoy[client] = INVALID_ENT_REFERENCE;
	TrappedCount[client] = 0;
}

// Ends everything that is going on
void ClearAll()
{
	CountdownBoss = 0;
	if(DispensersUntil)
		EndDispensers();
	
	for(int i = PickupList.Length - 1; i >= 0; i--)
	{
		EndPickup(i);
	}
	
	for(int i = TrapList.Length - 1; i >= 0; i--)
	{
		EndTrap(i);
	}
	
	for(int i = DebrisList.Length - 1; i >= 0; i--)
	{
		EndDebris(i);
	}
	
	for(int client = 1; client <= MaxClients; client++)
	{
		DebrisUntil[client] = 0.0;
		RemoveBall(client);
		if(IsClientInGame(client))
		{
			if(SwallowUntil[client])
				EndSwallow(client);
			
			if(DiveSince[client])
				EndDive(client, false);
			
			EndRope(client);
		}
		
		DoomedBy[client] = 0;
	}
}

void OnRoundStart(Event event, const char[] name, bool dontBroadcast)
{
	ClearAll();
}

void OnPlayerDeath(Event event, const char[] name, bool dontBroadcast)
{
	int client = GetClientOfUserId(event.GetInt("userid"));
	if(!client || (event.GetInt("death_flags") & TF_DEATHFLAG_DEADRINGER))
		return;
	
	DoomedBy[client] = 0;
	if(SwallowedBy[client])
		SpitOut(client);
	
	if(SwallowUntil[client])
		EndSwallow(client);
	
	if(DiveSince[client])
		EndDive(client, false);
	
	for(int boss = 1; boss <= MaxClients; boss++)
	{
		if(HasPower[boss] && boss != client && GetClientTeam(boss) != GetClientTeam(client))
			PowerDead[boss]++;
	}
	
	int attacker = GetClientOfUserId(event.GetInt("attacker"));
	if(attacker && attacker != client && HasKillStreak[attacker] && GetClientTeam(attacker) != GetClientTeam(client))
		CountKill(attacker);
}

public void FF2R_OnBossCreated(int client, BossData cfg, bool setup)
{
	HasKillStreak[client] = cfg.GetAbility("special_kill_streak").IsMyPlugin();
	StreakKills[client] = 0;
	
	HasRageGain[client] = cfg.GetAbility("special_rage_gain").IsMyPlugin();
	RageGainAt[client] = 0.0;
	
	HasLateKill[client] = cfg.GetAbility("special_late_kill").IsMyPlugin();
	HasStabbed[client] = cfg.GetAbility("special_stabbed").IsMyPlugin();
	HasClassDamage[client] = cfg.GetAbility("special_class_damage").IsMyPlugin();
	NextHits[client] = 0;
	
	EndRope(client);
	HasRope[client] = cfg.GetAbility("special_rope").IsMyPlugin();
	RopeReadyAt[client] = 0.0;
	RopeTextAt[client] = 0.0;
	
	HasAirblast[client] = cfg.GetAbility("special_airblast").IsMyPlugin();
	HasBurningDamage[client] = cfg.GetAbility("special_burning_damage").IsMyPlugin();
	
	HoldSince[client] = 0.0;
	HasDamageByClass[client] = false;
	HasPower[client] = cfg.GetAbility("special_power").IsMyPlugin();
	PowerDead[client] = 0;
	PowerUsed[client] = 0.0;
	PowerLevel[client] = -1;
	PowerAt[client] = 0.0;
	
	AbilityData ability = cfg.GetAbility("special_countdown");
	if(ability.IsMyPlugin() && !CountdownBoss)
	{
		CountdownBoss = GetClientUserId(client);
		CountdownLife = BossLife[client];
		CountdownLeft = ability.GetInt("time", 180);
		CountdownAt = 0.0;
	}
	
	ChoiceCount[client] = 0;
	StringMapSnapshot snap = cfg.Snapshot();
	int entries = snap.Length;
	for(int i; i < entries && ChoiceCount[client] < MAX_CHOICES; i++)
	{
		char key[64];
		snap.GetKey(i, key, sizeof(key));
		if(!StrContains(key, "rage_choice", false) && cfg.GetAbility(key).IsMyPlugin())
		{
			ChoiceAt[client][ChoiceCount[client]] = 0;
			strcopy(ChoiceAbility[client][ChoiceCount[client]++], sizeof(ChoiceAbility[][]), key);
		}
	}
	delete snap;
}

public void FF2R_OnBossRemoved(int client)
{
	BossLife[client]++;
	HasKillStreak[client] = false;
	HasRageGain[client] = false;
	HasLateKill[client] = false;
	HasStabbed[client] = false;
	HasClassDamage[client] = false;
	NextHits[client] = 0;
	ChoiceCount[client] = 0;
	PierceUntil[client] = 0.0;
	
	EndRope(client);
	HasRope[client] = false;
	HasAirblast[client] = false;
	HasBurningDamage[client] = false;
	HasDamageByClass[client] = false;
	HasPower[client] = false;
	HoldSince[client] = 0.0;
	DebrisUntil[client] = 0.0;
	RemoveBall(client);
	
	if(SwallowUntil[client])
		EndSwallow(client);
	
	if(DiveSince[client])
		EndDive(client, false);
	
	for(int target = 1; target <= MaxClients; target++)
	{
		if(DoomedBy[target] == client)
			FinishDoom(target);
	}
}

public void FF2R_OnAbility(int client, const char[] ability, AbilityData cfg)
{
	if(!StrContains(ability, "rage_pierce", false))
	{
		PierceUntil[client] = GetGameTime() + cfg.GetFloat("duration", 8.0);
		strcopy(PierceAbility[client], sizeof(PierceAbility[]), ability);
	}
	else if(!StrContains(ability, "rage_swallow", false))
	{
		if(cfg.GetBool("end", false))
		{
			if(SwallowUntil[client])
				EndSwallow(client);
		}
		else
		{
			StartSwallow(client, ability, cfg);
		}
	}
	else if(!StrContains(ability, "rage_sky_dive", false))
	{
		StartDive(client, ability, cfg);
	}
	else if(!StrContains(ability, "rage_target_class", false))
	{
		Rage_TargetClass(client, cfg);
	}
	else if(!StrContains(ability, "rage_next_hit", false))
	{
		int hits = cfg.GetInt("hits", 1);
		NextHits[client] = cfg.GetBool("add", true) ? NextHits[client] + hits : hits;
		strcopy(NextHitAbility[client], sizeof(NextHitAbility[]), ability);
	}
	else if(!StrContains(ability, "rage_choice", false))
	{
		for(int i; i < ChoiceCount[client]; i++)
		{
			if(StrEqual(ChoiceAbility[client][i], ability, false))
			{
				if(PayChoice(client, cfg, ChoiceAt[client][i]))
				{
					int slot = cfg.GetInt("low", 10) + ChoiceAt[client][i];
					FF2R_DoBossSlot(client, slot, slot);
				}
				break;
			}
		}
	}
	else if(!StrContains(ability, "rage_bad_pickups", false))
	{
		Rage_BadPickups(client, cfg);
	}
	else if(!StrContains(ability, "rage_bad_dispensers", false))
	{
		Rage_BadDispensers(client, cfg);
	}
	else if(!StrContains(ability, "rage_lock_up", false))
	{
		Rage_Trap(client, ability, cfg);
	}
	else if(!StrContains(ability, "rage_light_cross", false))
	{
		Rage_LightCross(client, cfg);
	}
	else if(!StrContains(ability, "rage_debris", false))
	{
		DebrisUntil[client] = 0.0;
		if(!cfg.GetBool("end", false))
		{
			float duration = cfg.GetFloat("duration", 5.0);
			DebrisUntil[client] = GetGameTime() + (duration > 0.0 ? duration : 9999.0);
			DebrisAt[client] = 0.0;
			strcopy(DebrisAbility[client], sizeof(DebrisAbility[]), ability);
			FF2R_EmitBossSoundToAll("sound_debris", client, _, client, _, SNDLEVEL_TRAFFIC);
		}
	}
	else if(!StrContains(ability, "rage_blink_ball", false))
	{
		if(BallRef[client] == INVALID_ENT_REFERENCE)
		{
			ThrowBall(client, ability, cfg);
		}
		else
		{
			Blink(client);
		}
	}
	else if(!StrContains(ability, "rage_hold_button", false))
	{
		float time = GetGameTime();
		HoldSince[client] = time;
		HoldSoundAt[client] = time + cfg.GetFloat("sound delay", 1.0);
		HoldLoops[client] = false;
		strcopy(HoldAbility[client], sizeof(HoldAbility[]), ability);
	}
	else if(!StrContains(ability, "rage_class_damage", false))
	{
		float duration = cfg.GetFloat("duration");
		HasDamageByClass[client] = true;
		DamageByClassUntil[client] = duration > 0.0 ? GetGameTime() + duration : 0.0;
		for(int i = 1; i < sizeof(ClassNames); i++)
		{
			DamageByClass[client][i] = cfg.GetFloat(ClassNames[i], 1.0);
		}
	}
	else if(!StrContains(ability, "rage_power", false))
	{
		float power = GetPower(client);
		int level = GetLevel(cfg, power);
		if(level >= 0)
		{
			float use = cfg.GetFloat("use");
			if(use > 0.0)
			{
				PowerUsed[client] += GetPowerShare(client) * use;
				PowerAt[client] = 0.0;
			}
			
			int slot = cfg.GetInt("low", 20) + level;
			FF2R_DoBossSlot(client, slot, slot);
		}
	}
	else if(!StrContains(ability, "rage_change_setting", false))
	{
		char name[64], setting[64], value[256];
		BossData boss = FF2R_GetBossData(client);
		if(boss && cfg.GetString("ability", name, sizeof(name)) && cfg.GetString("setting", setting, sizeof(setting)) && cfg.GetString("value", value, sizeof(value)))
		{
			AbilityData other = boss.GetAbility(name);
			if(other)
				other.Set(setting, value);
		}
	}
}

public void OnGameFrame()
{
	float time = GetGameTime();
	for(int client = 1; client <= MaxClients; client++)
	{
		if(DoomedBy[client] && time >= DoomedAt[client])
			FinishDoom(client);
		
		if(SwallowUntil[client])
			RunSwallow(client, time);
		
		if(DebrisUntil[client])
			ThrowDebris(client, time);
		
		if(BallRef[client] != INVALID_ENT_REFERENCE)
			RunBall(client, time);
	}
	
	for(int i = DebrisList.Length - 1; i >= 0; i--)
	{
		// A hit can end the round, and with it all of them
		if(i < DebrisList.Length)
			RunDebris(i, time);
	}
	
	if(CountdownBoss && time >= CountdownAt)
		RunCountdown(time);
	
	if(DispensersUntil && time >= DispensersAt)
		RunDispensers(time);
	
	for(int i = PickupList.Length - 1; i >= 0; i--)
	{
		float until = PickupList.Get(i, Pickup::until);
		if(until && time >= until)
			EndPickup(i);
	}
	
	for(int i = TrapList.Length - 1; i >= 0; i--)
	{
		RunTrap(i, time);
	}
}

public Action OnPlayerRunCmd(int client, int &buttons, int &impulse, float vel[3])
{
	if(!SwallowedBy[client])
	{
		if(!DebrisUntil[client])
			return Plugin_Continue;
		
		AbilityData cfg = GetSettings(client, DebrisAbility[client]);
		if(!cfg || !cfg.GetBool("hold", false))
			return Plugin_Continue;
		
		buttons &= ~IN_JUMP;
		vel[0] = 0.0;
		vel[1] = 0.0;
		return Plugin_Changed;
	}
	
	buttons = 0;
	vel[0] = 0.0;
	vel[1] = 0.0;
	return Plugin_Changed;
}

public void OnPlayerRunCmdPost(int client, int buttons)
{
	if(DiveSince[client])
		RunDive(client, buttons);
	
	if(HasRageGain[client])
		GainRage(client);
	
	if(ChoiceCount[client])
		RunChoices(client, buttons);
	
	if(HasRope[client])
		RunRope(client, buttons);
	
	if(HoldSince[client])
		RunHold(client, buttons);
	
	if(HasPower[client])
		RunPower(client);
	
	if(BallRef[client] != INVALID_ENT_REFERENCE)
	{
		int pressed = buttons & ~BallButtons[client];
		BallButtons[client] = buttons;
		AbilityData cfg = GetSettings(client, BallAbility[client]);
		int button = cfg ? cfg.GetInt("button", 25) : -1;
		if(button >= 0 && (pressed & (1 << button)))
			Blink(client);
	}
}

// The settings of an ability that goes on, or null when it is not there anymore
AbilityData GetSettings(int client, const char[] ability)
{
	BossData boss = FF2R_GetBossData(client);
	return boss ? boss.GetAbility(ability) : null;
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
	if(DiveSince[victim] || SwallowedBy[victim])
		return Plugin_Handled;
	
	if(TrappedCount[victim] && !TrapHurts && IsTrapSafe(victim))
		return Plugin_Handled;
	
	bool player = attacker > 0 && attacker <= MaxClients;
	if(!player)
	{
		if(SafeUntil[victim] > GetGameTime())
		{
			// Back out of a pit
			if(!(damagetype & DMG_FALL))
				TeleportEntity(victim, SafePos[victim], NULL_VECTOR, {0.0, 0.0, 0.0});
			
			return Plugin_Handled;
		}
		return Plugin_Continue;
	}
	
	if(attacker == victim || GetClientTeam(attacker) == GetClientTeam(victim))
		return Plugin_Continue;
	
	if(PierceUntil[attacker] > GetGameTime())
		Pierce(attacker, victim);
	
	bool changed;
	if(HasDamageByClass[attacker] && (!DamageByClassUntil[attacker] || DamageByClassUntil[attacker] > GetGameTime()))
	{
		damage *= DamageByClass[attacker][TF2_GetPlayerClass(victim)];
		changed = true;
	}
	
	if(HasBurningDamage[attacker] && TF2_IsPlayerInCondition(victim, TFCond_OnFire) && !(damagetype & DMG_BURN))
	{
		AbilityData cfg = GetSettings(attacker, "special_burning_damage");
		if(cfg && (!cfg.GetBool("melee", true) || (weapon != -1 && weapon == GetPlayerWeaponSlot(attacker, TFWeaponSlot_Melee))))
		{
			damage *= cfg.GetFloat("multiply", 1.5);
			changed = true;
		}
	}
	
	if(HasLateKill[attacker] && !DoomedBy[victim])
	{
		AbilityData cfg = GetSettings(attacker, "special_late_kill");
		if(cfg)
		{
			damage *= GetRandomFloat(cfg.GetFloat("minimum", 1.0), cfg.GetFloat("maximum", 1.0));
			if(GetURandomFloat() * 100.0 < cfg.GetFloat("crit chance"))
				damagetype |= DMG_CRIT;
			
			return Plugin_Changed;
		}
	}
	
	if(HasClassDamage[victim] && damagecustom != TF_CUSTOM_BACKSTAB)
	{
		float multiply = GetClassDamage(victim, attacker, inflictor, weapon);
		if(multiply != 1.0)
		{
			damage *= multiply;
			return Plugin_Changed;
		}
	}
	return changed ? Plugin_Changed : Plugin_Continue;
}

void PlayerTakeDamagePost(int victim, int attacker, int inflictor, float damage, int damagetype, int weapon, const float damageForce[3], const float damagePosition[3], int damagecustom)
{
	static bool active;	// What this activates can hurt players too
	if(active || damage <= 0.0 || attacker < 1 || attacker > MaxClients || attacker == victim || GetClientTeam(attacker) == GetClientTeam(victim))
		return;
	
	active = true;
	if(HasStabbed[victim] && damagecustom == TF_CUSTOM_BACKSTAB && IsPlayerAlive(victim))
	{
		AbilityData cfg = GetSettings(victim, "special_stabbed");
		if(cfg)
		{
			SetTarget(victim, attacker);
			DoSlots(victim, cfg, "low", "high");
		}
	}
	
	if(NextHits[attacker] > 0 && IsPlayerAlive(victim) && IsPlayerAlive(attacker))
	{
		AbilityData cfg = GetSettings(attacker, NextHitAbility[attacker]);
		NextHits[attacker] = cfg ? NextHits[attacker] - 1 : 0;
		if(cfg)
		{
			SetTarget(attacker, victim);
			DoSlots(attacker, cfg, "low", "high");
		}
	}
	active = false;
}

// Here the damage is what it takes from the health
Action PlayerTakeDamageAlive(int victim, int &attacker, int &inflictor, float &damage, int &damagetype, int &weapon, float damageForce[3], float damagePosition[3], int damagecustom)
{
	if(DoomedBy[victim])
		return Plugin_Handled;
	
	if(attacker < 1 || attacker > MaxClients || attacker == victim || !HasLateKill[attacker] || GetClientTeam(attacker) == GetClientTeam(victim))
		return Plugin_Continue;
	
	AbilityData cfg = GetSettings(attacker, "special_late_kill");
	if(!cfg)
		return Plugin_Continue;
	
	if(damage < float(GetClientHealth(victim)))
	{
		ShowDoom(victim, cfg, cfg.GetFloat("hit duration"));
		return Plugin_Continue;
	}
	
	StartDoom(attacker, victim, cfg);
	damage = 0.0;
	return Plugin_Handled;
}

/*
	Kill streaks, rage and piercing
*/

void CountKill(int client)
{
	AbilityData cfg = GetSettings(client, "special_kill_streak");
	if(!cfg)
		return;
	
	float time = GetGameTime();
	if(time > StreakAt[client] + cfg.GetFloat("time", 8.0))
		StreakKills[client] = 0;
	
	StreakAt[client] = time;
	if(++StreakKills[client] < cfg.GetInt("kills", 3))
		return;
	
	StreakKills[client] = 0;
	DoSlots(client, cfg, "low", "high");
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

void Pierce(int client, int victim)
{
	char list[256];
	AbilityData cfg = GetSettings(client, PierceAbility[client]);
	if(!cfg)
		return;
	
	if(!cfg.GetString("conditions", list, sizeof(list)))
		strcopy(list, sizeof(list), "5 ; 8 ; 14 ; 26 ; 42 ; 51 ; 52 ; 57 ; 58 ; 59 ; 60 ; 67 ; 68 ; 69 ; 70");
	
	char buffers[32][8];
	int count = ExplodeString(list, ";", buffers, sizeof(buffers), sizeof(buffers[]));
	for(int i; i < count; i++)
	{
		TFCond condition = view_as<TFCond>(StringToInt(buffers[i]));
		if(TF2_IsPlayerInCondition(victim, condition))
			TF2Tools_RemoveCondition(victim, condition);
	}
}

/*
	Swallowing
*/

void StartSwallow(int client, const char[] ability, ConfigData cfg)
{
	float time = GetGameTime();
	float duration = cfg.GetFloat("duration", 5.0);
	SwallowUntil[client] = time + (duration > 0.0 ? duration : 9999.0);
	SwallowPullAt[client] = time;
	SwallowSoundAt[client] = time;
	GetClientAbsOrigin(client, SwallowPos[client]);
	strcopy(SwallowAbility[client], sizeof(SwallowAbility[]), ability);
}

void RunSwallow(int client, float time)
{
	AbilityData cfg = GetSettings(client, SwallowAbility[client]);
	if(!cfg || !IsPlayerAlive(client) || time >= SwallowUntil[client])
	{
		EndSwallow(client);
		return;
	}
	
	if(!(GetEntityFlags(client) & FL_DUCKING))
		GetClientAbsOrigin(client, SwallowPos[client]);
	
	if(time >= SwallowSoundAt[client])
	{
		SwallowSoundAt[client] = time + cfg.GetFloat("sound interval", 5.0);
		
		char slot[12];
		IntToString(cfg.GetInt("slot"), slot, sizeof(slot));
		if(!FF2R_EmitBossSoundToAll("sound_swallow", client, slot, client, _, SNDLEVEL_TRAFFIC))
			FF2R_EmitBossSoundToAll("sound_swallow", client, _, client, _, SNDLEVEL_TRAFFIC);
	}
	
	bool pull = time >= SwallowPullAt[client];
	if(pull)
		SwallowPullAt[client] = time + 0.1;
	
	float reach = cfg.GetFloat("reach", 48.0);
	float radius = cfg.GetFloat("radius", 1000.0);
	float strength = cfg.GetFloat("pull", 750.0);
	float limit = cfg.GetFloat("speed", 1500.0);
	
	float pos[3], other[3], vec[3], vel[3];
	GetClientAbsOrigin(client, pos);
	int team = GetClientTeam(client);
	for(int target = 1; target <= MaxClients; target++)
	{
		if(!IsClientInGame(target) || !IsPlayerAlive(target))
			continue;
		
		if(SwallowedBy[target] == client)
		{
			TeleportEntity(target, pos, NULL_VECTOR, {0.0, 0.0, 0.0});
			continue;
		}
		
		if(SwallowedBy[target] || GetClientTeam(target) == team || DoomedBy[target])
			continue;
		
		GetClientAbsOrigin(target, other);
		SubtractVectors(pos, other, vec);
		if(FloatAbs(vec[2]) < 83.0 && SquareRoot(vec[0] * vec[0] + vec[1] * vec[1]) <= reach)
		{
			Swallow(client, target, cfg);
			continue;
		}
		
		if(!pull)
			continue;
		
		vec[2] += 20.0;
		float distance = NormalizeVector(vec, vec);
		if(distance >= radius)
			continue;
		
		GetEntPropVector(target, Prop_Data, "m_vecVelocity", vel);
		float before = GetVectorLength(vel);
		ScaleVector(vec, strength * (1.0 - distance / radius));
		AddVectors(vel, vec, vel);
		float after = GetVectorLength(vel);
		if(after > before && after > limit)
			ScaleVector(vel, limit / after);
		
		TeleportEntity(target, NULL_VECTOR, NULL_VECTOR, vel);
	}
}

void Swallow(int client, int target, ConfigData cfg)
{
	SwallowedBy[target] = client;
	SwallowedSince[target] = GetGameTime();
	delete CollideTimer[target];
	
	SetEntityMoveType(target, MOVETYPE_NONE);
	SetEntProp(target, Prop_Send, "m_CollisionGroup", 2);	// Only triggers
	TF2Tools_AddCondition(target, TFCond_StealthedUserBuffFade, 9999.0, client);
	
	char overlay[PLATFORM_MAX_PATH];
	if(cfg.GetString("overlay", overlay, sizeof(overlay)))
	{
		SetVariantString(overlay);
		AcceptEntityInput(target, "SetScriptOverlayMaterial", target, target);
	}
}

void EndSwallow(int client)
{
	SwallowUntil[client] = 0.0;
	for(int target = 1; target <= MaxClients; target++)
	{
		if(SwallowedBy[target] == client)
			SpitOut(target);
	}
}

void SpitOut(int target)
{
	int client = SwallowedBy[target];
	SwallowedBy[target] = 0;
	if(!IsClientInGame(target))
		return;
	
	SetVariantString("");
	AcceptEntityInput(target, "SetScriptOverlayMaterial", target, target);
	TF2Tools_RemoveCondition(target, TFCond_StealthedUserBuffFade);
	
	if(!IsPlayerAlive(target))
		return;
	
	SetEntityMoveType(target, MOVETYPE_WALK);
	delete CollideTimer[target];
	CollideTimer[target] = CreateTimer(1.0, Timer_Collide, target);
	
	AbilityData cfg = IsClientInGame(client) ? GetSettings(client, SwallowAbility[client]) : null;
	float ang[3], vel[3];
	GetClientEyeAngles(target, ang);
	ang[0] = 0.0;
	GetAngleVectors(ang, vel, NULL_VECTOR, NULL_VECTOR);
	ScaleVector(vel, cfg ? cfg.GetFloat("throw", 900.0) : 300.0);
	vel[2] = 450.0;
	TeleportEntity(target, SwallowPos[client], NULL_VECTOR, vel);
	SafePos[target] = SwallowPos[client];
	
	if(!cfg)
		return;
	
	SafeUntil[target] = GetGameTime() + cfg.GetFloat("safe", 5.0);
	
	float damage = cfg.GetFloat("damage", 7.0) * (GetGameTime() - SwallowedSince[target]);
	float maximum = cfg.GetFloat("max damage", 120.0);
	if(damage > maximum)
		damage = maximum;
	
	if(damage > 0.0)
		SDKHooks_TakeDamage(target, client, client, ConfigDamage(client, damage), DMG_GENERIC|DMG_PREVENT_PHYSICS_FORCE);
}

Action Timer_Collide(Handle timer, int client)
{
	CollideTimer[client] = null;
	if(IsClientInGame(client) && IsPlayerAlive(client))
		SetEntProp(client, Prop_Send, "m_CollisionGroup", 5);	// Players
	
	return Plugin_Continue;
}

/*
	Late deaths
*/

void StartDoom(int client, int victim, ConfigData cfg)
{
	float delay = cfg.GetFloat("delay", 3.0);
	DoomedBy[victim] = client;
	DoomedAt[victim] = GetGameTime() + delay;
	DoomedGib[victim] = cfg.GetBool("gib", true);
	
	TF2Tools_RemoveCondition(victim, TFCond_OnFire);
	TF2Tools_RemoveCondition(victim, TFCond_Bleeding);
	TF2_StunPlayer(victim, delay + 0.2, 0.0, TF_STUNFLAG_BONKSTUCK|TF_STUNFLAG_NOSOUNDOREFFECT, client);
	ShowDoom(victim, cfg, delay + 0.1);
	
	char class[4];
	IntToString(view_as<int>(TF2_GetPlayerClass(victim)), class, sizeof(class));
	FF2R_EmitBossSoundToAll("sound_late_kill", client, class, victim, _, SNDLEVEL_TRAFFIC);
}

void ShowDoom(int victim, ConfigData cfg, float duration)
{
	float time = GetGameTime();
	char particle[64];
	if(duration <= 0.0 || time < DoomShownUntil[victim] || !cfg.GetString("particle", particle, sizeof(particle)))
		return;
	
	DoomShownUntil[victim] = time + duration;
	AttachParticle(victim, particle, duration, 70.0);
}

void FinishDoom(int victim)
{
	int client = DoomedBy[victim];
	DoomedBy[victim] = 0;
	if(!IsClientInGame(victim) || !IsPlayerAlive(victim))
		return;
	
	if(!IsClientInGame(client))
	{
		ForcePlayerSuicide(victim);
		return;
	}
	
	TF2Tools_RemoveCondition(victim, TFCond_Ubercharged);
	TF2Tools_RemoveCondition(victim, TFCond_Bonked);
	TF2Tools_RemoveCondition(victim, TFCond_DefenseBuffMmmph);
	TF2Tools_RemoveCondition(victim, TFCond_DefenseBuffed);
	
	// Without the settings, or the hit would only doom them again
	bool late = HasLateKill[client];
	HasLateKill[client] = false;
	SDKHooks_TakeDamage(victim, client, client, 9000.0, DMG_GENERIC|DMG_PREVENT_PHYSICS_FORCE|(DoomedGib[victim] ? DMG_ALWAYSGIB : DMG_NEVERGIB));
	HasLateKill[client] = late;
}

/*
	Diving from the sky
*/

void StartDive(int client, const char[] ability, ConfigData cfg)
{
	if(DiveSince[client])
		return;
	
	if(SwallowUntil[client])
		EndSwallow(client);
	
	float time = GetGameTime();
	delete DiveSafeTimer[client];
	DiveSince[client] = time;
	DiveHitAt[client] = time + cfg.GetFloat("duration", 10.0);
	DiveArmed[client] = false;
	DiveHeld[client] = true;
	DiveTextAt[client] = 0.0;
	strcopy(DiveAbility[client], sizeof(DiveAbility[]), ability);
	
	float ang[3];
	GetClientAbsOrigin(client, DiveBack[client]);
	GetClientEyeAngles(client, ang);
	DivePos[client] = DiveBack[client];
	DivePos[client][2] += cfg.GetFloat("height", 5000.0);
	
	char model[PLATFORM_MAX_PATH];
	if(cfg.GetString("decoy", model, sizeof(model)) && PrecacheModel(model))
	{
		int entity = CreateEntityByName("prop_dynamic_override");
		if(entity != -1)
		{
			ang[0] = 0.0;
			DispatchKeyValue(entity, "model", model);
			DispatchKeyValue(entity, "solid", "0");
			TeleportEntity(entity, DiveBack[client], ang);
			DispatchSpawn(entity);
			DiveDecoy[client] = EntIndexToEntRef(entity);
		}
	}
	
	SetEntityMoveType(client, MOVETYPE_NONE);
	SetEntProp(client, Prop_Send, "m_CollisionGroup", 1);	// Debris
	ShowViewModel(client, false);
	
	ang[0] = 89.0;
	TeleportEntity(client, DivePos[client], ang, {0.0, 0.0, 0.0});
	
	if(cfg.GetBool("outline", true))
		OutlineEnemies(client, true);
}

void RunDive(int client, int buttons)
{
	AbilityData cfg = GetSettings(client, DiveAbility[client]);
	if(!cfg)
	{
		EndDive(client, false);
		return;
	}
	
	float time = GetGameTime();
	if(time >= DiveHitAt[client])
	{
		EndDive(client, true);
		return;
	}
	
	// Steer
	float ang[3], vec[3];
	GetClientEyeAngles(client, ang);
	float lowest = 90.0 - cfg.GetFloat("angle", 60.0);
	bool wrong = ang[0] < lowest;
	if(wrong)
		ang[0] = lowest;
	
	float duration = cfg.GetFloat("duration", 10.0);
	float part = duration > 0.0 ? (time - DiveSince[client]) / duration : 1.0;
	float start = cfg.GetFloat("speed", 600.0);
	GetAngleVectors(ang, vec, NULL_VECTOR, NULL_VECTOR);
	ScaleVector(vec, (start + (cfg.GetFloat("end speed", 950.0) - start) * (part > 1.0 ? 1.0 : part)) * GetTickInterval());
	AddVectors(DivePos[client], vec, DivePos[client]);
	if(wrong)
		TeleportEntity(client, DivePos[client], ang, {0.0, 0.0, 0.0});
	else
		TeleportEntity(client, DivePos[client], NULL_VECTOR, {0.0, 0.0, 0.0});
	
	// Arm it
	bool held = view_as<bool>(buttons & (1 << cfg.GetInt("button", 11)));
	float arm = cfg.GetFloat("arm", 1.0);
	if(!DiveArmed[client] && ((held && !DiveHeld[client]) || time >= DiveHitAt[client] - arm))
	{
		DiveArmed[client] = true;
		DiveHitAt[client] = time + arm;
		FF2R_EmitBossSoundToAll("sound_dive_arm", client, _, client, _, SNDLEVEL_TRAFFIC);
	}
	DiveHeld[client] = held;
	
	if(time >= DiveTextAt[client])
	{
		DiveTextAt[client] = time + 0.2;
		PushFromDecoy(client, cfg);
		ShowDiveText(client, cfg);
	}
}

void ShowDiveText(int client, ConfigData cfg)
{
	char text[256];
	if(!GetText(client, cfg, text, sizeof(text)))
		return;
	
	SetHudTextParams(-1.0, 0.68, 0.35, DiveArmed[client] ? 255 : 64, DiveArmed[client] ? 64 : 255, 64, 255, _, _, 0.01, 0.1);
	ShowSyncHudText(client, SyncText, "%s", text);
}

void PushFromDecoy(int client, ConfigData cfg)
{
	float force = cfg.GetFloat("decoy push", 100.0);
	float radius = cfg.GetFloat("decoy radius", 100.0);
	if(force <= 0.0 || EntRefToEntIndex(DiveDecoy[client]) == INVALID_ENT_REFERENCE)
		return;
	
	float pos[3], vec[3];
	int team = GetClientTeam(client);
	for(int target = 1; target <= MaxClients; target++)
	{
		if(!IsClientInGame(target) || !IsPlayerAlive(target) || GetClientTeam(target) == team)
			continue;
		
		GetClientAbsOrigin(target, pos);
		if(GetVectorDistance(pos, DiveBack[client]) >= radius)
			continue;
		
		SubtractVectors(pos, DiveBack[client], vec);
		vec[2] = 0.0;
		NormalizeVector(vec, vec);
		ScaleVector(vec, force);
		vec[2] = 300.0;
		TeleportEntity(target, NULL_VECTOR, NULL_VECTOR, vec);
	}
}

void EndDive(int client, bool hit)
{
	AbilityData cfg = GetSettings(client, DiveAbility[client]);
	if(hit && cfg)
		DoSlots(client, cfg, "low", "high");
	
	DiveSince[client] = 0.0;
	
	int entity = EntRefToEntIndex(DiveDecoy[client]);
	if(entity != INVALID_ENT_REFERENCE)
		RemoveEntity(entity);
	
	DiveDecoy[client] = INVALID_ENT_REFERENCE;
	
	if(!cfg || cfg.GetBool("outline", true))
		OutlineEnemies(client, false);
	
	ShowViewModel(client, true);
	if(!IsPlayerAlive(client))
		return;
	
	float ang[3];
	GetClientEyeAngles(client, ang);
	ang[0] = 0.0;
	SetEntityMoveType(client, MOVETYPE_WALK);
	SetEntProp(client, Prop_Send, "m_CollisionGroup", 5);
	SetEntProp(client, Prop_Send, "m_bDucked", true);	// Crouched, someone can stand in the way
	SetEntityFlags(client, GetEntityFlags(client)|FL_DUCKING);
	TeleportEntity(client, DiveBack[client], ang, {0.0, 0.0, 0.0});
	
	if(!cfg)
		return;
	
	float safe = cfg.GetFloat("safe", 1.0);
	if(safe > 0.0)
		TF2Tools_AddCondition(client, TFCond_UberchargedHidden, safe, client);
	
	if(hit)
		DoSlots(client, cfg, "end_low", "end_high");
}

void OnAirblast(Event event, const char[] name, bool dontBroadcast)
{
	// 0 is a player, others are projectiles
	if(event.GetInt("weaponid"))
		return;
	
	int client = GetClientOfUserId(event.GetInt("ownerid"));
	int boss = GetClientOfUserId(event.GetInt("userid"));
	if(client && boss && HasAirblast[boss] && IsPlayerAlive(boss) && IsPlayerAlive(client) && GetClientTeam(boss) != GetClientTeam(client))
	{
		AbilityData blast = GetSettings(boss, "special_airblast");
		if(blast)
		{
			SetTarget(boss, client);
			DoSlots(boss, blast, "low", "high");
		}
	}
	
	if(!client || !DiveSince[client])
		return;
	
	AbilityData cfg = GetSettings(client, DiveAbility[client]);
	if(cfg && cfg.GetBool("airblast", true))
		DiveHitAt[client] = 0.0;
}

void ShowViewModel(int client, bool show)
{
	int entity = GetEntPropEnt(client, Prop_Send, "m_hViewModel");
	if(entity == -1)
		return;
	
	int effects = GetEntProp(entity, Prop_Send, "m_fEffects");
	SetEntProp(entity, Prop_Send, "m_fEffects", show ? (effects & ~32) : (effects|32));
}

void OutlineEnemies(int client, bool show)
{
	int count, last, team = GetClientTeam(client);
	for(int target = 1; target <= MaxClients; target++)
	{
		if(!IsClientInGame(target) || !IsPlayerAlive(target) || GetClientTeam(target) == team)
			continue;
		
		count++;
		last = target;
		SetEntProp(target, Prop_Send, "m_bGlowEnabled", show && !TF2_IsPlayerInCondition(target, TFCond_Cloaked));
	}
	
	// The last enemy keeps the outline of the end of the round
	if(!show && count == 1)
		SetEntProp(last, Prop_Send, "m_bGlowEnabled", true);
}

/*
	Classes, choices and the end of the round
*/

void Rage_TargetClass(int client, ConfigData cfg)
{
	int target;
	if(cfg.GetBool("closest", true))
	{
		float pos[3], other[3], best;
		GetClientAbsOrigin(client, pos);
		int team = GetClientTeam(client);
		for(int i = 1; i <= MaxClients; i++)
		{
			if(!IsClientInGame(i) || !IsPlayerAlive(i) || GetClientTeam(i) == team)
				continue;
			
			GetClientAbsOrigin(i, other);
			float distance = GetVectorDistance(pos, other, true);
			if(!target || distance < best)
			{
				target = i;
				best = distance;
			}
		}
		
		if(target)
			SetTarget(client, target);
	}
	else
	{
		target = GetTarget(client);
	}
	
	if(!target)
		return;
	
	int slot = cfg.GetInt(ClassNames[TF2_GetPlayerClass(target)], NO_SLOT);
	if(slot != NO_SLOT)
		FF2R_DoBossSlot(client, slot, slot);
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

void RunChoices(int client, int buttons)
{
	int pressed = buttons & ~ChoiceButtons[client];
	ChoiceButtons[client] = buttons;
	
	float time = GetGameTime();
	bool show = time >= ChoiceTextAt[client];
	if((!show && !pressed) || !IsPlayerAlive(client))
		return;
	
	for(int i; i < ChoiceCount[client]; i++)
	{
		AbilityData cfg = GetSettings(client, ChoiceAbility[client][i]);
		if(!cfg)
			continue;
		
		char buffer[512], buffers[16][32];
		cfg.GetString("names", buffer, sizeof(buffer));
		int count = ExplodeString(buffer, ";", buffers, sizeof(buffers), sizeof(buffers[]));
		if(pressed & (1 << cfg.GetInt("button", 13)))
		{
			ChoiceAt[client][i]++;
			show = true;
		}
		
		if(ChoiceAt[client][i] >= count)
			ChoiceAt[client][i] = 0;
		
		if(!show)
			continue;
		
		if(!GetText(client, cfg, buffer, sizeof(buffer)))
			strcopy(buffer, sizeof(buffer), "%s");
		
		TrimString(buffers[ChoiceAt[client][i]]);
		ReplaceStringEx(buffer, sizeof(buffer), "%s", buffers[ChoiceAt[client][i]]);
		SetHudTextParams(-1.0, cfg.GetFloat("y", 0.68), 0.6, 255, 255, 255, 255, _, _, 0.01, 0.1);
		ShowSyncHudText(client, SyncChoice[i], "%s", buffer);
	}
	
	if(show)
		ChoiceTextAt[client] = time + 0.4;
}

// The text in the language of a player
bool GetText(int client, ConfigData cfg, char[] text, int length)
{
	char lang[8], key[16];
	GetLanguageInfo(GetClientLanguage(client), lang, sizeof(lang));
	FormatEx(key, sizeof(key), "text_%s", lang);
	return cfg.GetString(key, text, length) || cfg.GetString("text", text, length) || cfg.GetString("text_en", text, length);
}

void RunCountdown(float time)
{
	CountdownAt = time + 1.0;
	
	int client = GetClientOfUserId(CountdownBoss);
	AbilityData cfg = (client && CountdownLife == BossLife[client]) ? GetSettings(client, "special_countdown") : null;
	if(!cfg)
	{
		CountdownBoss = 0;
		return;
	}
	
	RoundState state = GameRules_GetRoundState();
	if(state != RoundState_RoundRunning && state != RoundState_Stalemate)
		return;
	
	char clock[12], text[256];
	FormatEx(clock, sizeof(clock), "%02d:%02d", CountdownLeft / 60, CountdownLeft % 60);
	SetHudTextParams(-1.0, cfg.GetFloat("y", 0.25), 1.1, CountdownLeft > 30 ? 0 : 255, CountdownLeft > 10 ? 255 : 0, 0, 255);
	for(int target = 1; target <= MaxClients; target++)
	{
		if(!IsClientInGame(target) || IsFakeClient(target))
			continue;
		
		if(!GetText(target, cfg, text, sizeof(text)))
			strcopy(text, sizeof(text), "%s");
		
		ReplaceStringEx(text, sizeof(text), "%s", clock);
		ShowSyncHudText(target, SyncCountdown, "%s", text);
	}
	
	if(CountdownLeft-- > 0)
		return;
	
	CountdownBoss = 0;
	if(IsPlayerAlive(client))
		DoSlots(client, cfg, "low", "high");
}

void OnRoundEnd(Event event, const char[] name, bool dontBroadcast)
{
	int team = event.GetInt("team");
	CountdownBoss = 0;
	for(int client = 1; client <= MaxClients; client++)
	{
		if(!IsClientInGame(client))
			continue;
		
		AbilityData cfg = GetSettings(client, "special_round_end");
		if(!cfg || !cfg.IsMyPlugin())
			continue;
		
		if(GetClientTeam(client) == team)
			DoSlots(client, cfg, "win_low", "win_high");
		else
			DoSlots(client, cfg, "lose_low", "lose_high");
	}
}

/*
	Pickups and Dispensers
*/

void Rage_BadPickups(int client, ConfigData cfg)
{
	static const char Packs[][] = { "item_ammopack_small", "item_healthkit_small", "item_healthkit_medium", "item_healthkit_full" };
	ArrayList list = new ArrayList();
	for(int i; i < sizeof(Packs); i++)
	{
		int entity = -1;
		while((entity = FindEntityByClassname(entity, Packs[i])) != -1)
		{
			if(PickupList.FindValue(EntIndexToEntRef(entity), Pickup::ref) == -1)
				list.Push(entity);
		}
	}
	
	int color[4] = { 0, 0, 0, 255 };
	GetColor(cfg, color);
	
	Pickup pickup;
	float duration = cfg.GetFloat("duration", 8.0);
	pickup.client = GetClientUserId(client);
	pickup.until = duration > 0.0 ? GetGameTime() + duration : 0.0;
	pickup.health = cfg.GetFloat("health", 1.0);
	pickup.ammo = cfg.GetFloat("ammo", 1.0);
	for(int count = cfg.GetInt("count", 8); count > 0 && list.Length; count--)
	{
		int index = GetRandomInt(0, list.Length - 1);
		int entity = list.Get(index);
		list.Erase(index);
		
		SetEntityRenderMode(entity, RENDER_TRANSCOLOR);
		SetEntityRenderColor(entity, color[0], color[1], color[2], color[3]);
		pickup.ref = EntIndexToEntRef(entity);
		PickupList.PushArray(pickup);
	}
	delete list;
}

void EndPickup(int index)
{
	int entity = EntRefToEntIndex(PickupList.Get(index, Pickup::ref));
	PickupList.Erase(index);
	if(entity != INVALID_ENT_REFERENCE)
		SetEntityRenderColor(entity, 255, 255, 255, 255);
}

void OnPickup(const char[] output, int caller, int activator, float delay)
{
	if(!PickupList.Length || activator < 1 || activator > MaxClients || !IsPlayerAlive(activator))
		return;
	
	int index = PickupList.FindValue(EntIndexToEntRef(caller), Pickup::ref);
	if(index == -1)
		return;
	
	Pickup pickup;
	PickupList.GetArray(index, pickup);
	int client = GetClientOfUserId(pickup.client);
	if(client && GetClientTeam(client) == GetClientTeam(activator))
		return;
	
	EndPickup(index);
	if(!client)
		return;
	
	char classname[32];
	GetEntityClassname(caller, classname, sizeof(classname));
	if(StrEqual(classname, "item_ammopack_small"))
	{
		for(int type = 1; type <= 3; type++)
		{
			int ammo = GetEntProp(activator, Prop_Data, "m_iAmmo", _, type);
			SetEntProp(activator, Prop_Data, "m_iAmmo", RoundToNearest(float(ammo) * (1.0 - pickup.ammo)), _, type);
		}
		
		for(int slot; slot < 2; slot++)
		{
			int weapon = GetPlayerWeaponSlot(activator, slot);
			int clip = weapon == -1 ? -1 : GetEntProp(weapon, Prop_Data, "m_iClip1");
			if(clip > 1)
				SetEntProp(weapon, Prop_Data, "m_iClip1", RoundToNearest(float(clip) * (1.0 - pickup.ammo)));
		}
		return;
	}
	
	float part = StrEqual(classname, "item_healthkit_small") ? 0.2 : StrEqual(classname, "item_healthkit_medium") ? 0.5 : 1.0;
	float damage = float(GetEntProp(activator, Prop_Data, "m_iMaxHealth")) * part * pickup.health;
	SDKHooks_TakeDamage(activator, client, client, ConfigDamage(client, damage), DMG_GENERIC|DMG_PREVENT_PHYSICS_FORCE);
}

void Rage_BadDispensers(int client, ConfigData cfg)
{
	float time = GetGameTime();
	DispensersBoss = GetClientUserId(client);
	DispensersUntil = time + cfg.GetFloat("duration", 8.0);
	DispensersAt = time;
	DispensersDamage = cfg.GetFloat("damage", 6.0);
	DispensersInterval = cfg.GetFloat("interval", 0.1);
	
	int color[4] = { 0, 0, 0, 255 };
	GetColor(cfg, color);
	ColorDispensers(color);
}

void ColorDispensers(const int color[4])
{
	int entity = -1;
	while((entity = FindEntityByClassname(entity, "obj_dispenser")) != -1)
	{
		SetEntityRenderMode(entity, RENDER_TRANSCOLOR);
		SetEntityRenderColor(entity, color[0], color[1], color[2], color[3]);
	}
}

void EndDispensers()
{
	DispensersUntil = 0.0;
	ColorDispensers({255, 255, 255, 255});
}

void RunDispensers(float time)
{
	int client = GetClientOfUserId(DispensersBoss);
	if(!client || !IsPlayerAlive(client) || time >= DispensersUntil)
	{
		EndDispensers();
		return;
	}
	
	DispensersAt = time + DispensersInterval;
	int team = GetClientTeam(client);
	int healers[MAXTF2PLAYERS];	// Every healer who isn't a Medic is a Dispenser
	for(int target = 1; target <= MaxClients; target++)
	{
		if(!IsClientInGame(target) || !IsPlayerAlive(target))
			continue;
		
		healers[target] += GetEntProp(target, Prop_Send, "m_nNumHealers");
		int weapon = TF2_GetPlayerClass(target) == TFClass_Medic ? GetPlayerWeaponSlot(target, TFWeaponSlot_Secondary) : -1;
		if(weapon != -1 && HasEntProp(weapon, Prop_Send, "m_hHealingTarget"))
		{
			int patient = GetEntPropEnt(weapon, Prop_Send, "m_hHealingTarget");
			if(patient > 0 && patient <= MaxClients)
				healers[patient]--;
		}
	}
	
	for(int target = 1; target <= MaxClients; target++)
	{
		if(healers[target] > 0 && IsClientInGame(target) && IsPlayerAlive(target) && GetClientTeam(target) != team)
			SDKHooks_TakeDamage(target, client, client, ConfigDamage(client, DispensersDamage * float(healers[target])), DMG_GENERIC|DMG_PREVENT_PHYSICS_FORCE);
	}
}

/*
	Traps
*/

void Rage_Trap(int client, const char[] ability, ConfigData cfg)
{
	Trap trap;
	GetClientEyePosition(client, trap.pos);
	GetClientEyeAngles(client, trap.ang);
	trap.pos[2] -= 20.0;
	
	trap.ref = CreateTrapModel(cfg, "model", trap.pos, trap.ang);
	if(trap.ref == INVALID_ENT_REFERENCE)
		return;
	
	trap.client = GetClientUserId(client);
	trap.life = BossLife[client];
	trap.until = GetGameTime() + cfg.GetFloat("duration", 20.0);
	strcopy(trap.ability, sizeof(trap.ability), ability);
	TrapList.PushArray(trap);
}

int CreateTrapModel(ConfigData cfg, const char[] key, const float pos[3], const float ang[3])
{
	char model[PLATFORM_MAX_PATH];
	if(!cfg.GetString(key, model, sizeof(model)) && !cfg.GetString("model", model, sizeof(model)))
		strcopy(model, sizeof(model), "models/props_halloween/halloween_gift.mdl");
	
	int entity = PrecacheModel(model) ? CreateEntityByName("prop_dynamic_override") : -1;
	if(entity == -1)
		return INVALID_ENT_REFERENCE;
	
	DispatchKeyValue(entity, "model", model);
	DispatchKeyValue(entity, "solid", "0");
	TeleportEntity(entity, pos, ang);
	DispatchSpawn(entity);
	return EntIndexToEntRef(entity);
}

void RunTrap(int index, float time)
{
	Trap trap;
	TrapList.GetArray(index, trap);
	int client = GetClientOfUserId(trap.client);
	int entity = EntRefToEntIndex(trap.ref);
	AbilityData cfg = (client && trap.life == BossLife[client] && IsPlayerAlive(client)) ? GetSettings(client, trap.ability) : null;
	if(!cfg || entity == INVALID_ENT_REFERENCE || time >= trap.until)
	{
		EndTrap(index);
		return;
	}
	
	int target = GetClientOfUserId(trap.target);
	if(trap.holds)
	{
		if(!target || !IsPlayerAlive(target) || (cfg.GetBool("uber", true) && TF2_IsPlayerInCondition(target, TFCond_Ubercharged)))
		{
			EndTrap(index);
			return;
		}
		
		int health = GetClientHealth(target);
		if(!cfg.GetBool("heal", false) && health > trap.health)
			SetEntityHealth(target, trap.health);
		else
			trap.health = health;
		
		if(time >= trap.soundAt)
		{
			trap.soundAt = time + cfg.GetFloat("sound interval", 1.0);
			FF2R_EmitBossSoundToAll("sound_trap_loop", client, _, target, _, SNDLEVEL_NORMAL);
		}
		
		bool hurt = time >= trap.hurtAt;
		if(hurt)
			trap.hurtAt = time + cfg.GetFloat("interval", 0.5);
		
		TrapList.SetArray(index, trap);
		if(hurt)
		{
			// This can end the round, and with it all traps
			TrapHurts = true;
			SDKHooks_TakeDamage(target, client, client, ConfigDamage(client, cfg.GetFloat("damage", 3.0)), DMG_GENERIC|DMG_PREVENT_PHYSICS_FORCE);
			TrapHurts = false;
		}
		return;
	}
	
	float vec[3], want[3], end[3];
	if(!target || !CanTrap(target, client, trap.pos))
	{
		target = FindTrapTarget(client, trap);
		trap.target = target ? GetClientUserId(target) : 0;
	}
	
	if(target)
	{
		GetClientAbsOrigin(target, end);
		end[2] += 41.0;
		SubtractVectors(end, trap.pos, vec);
		if(GetVectorLength(vec) <= cfg.GetFloat("reach", 40.0))
		{
			Catch(client, target, cfg, trap);
			TrapList.SetArray(index, trap);
			return;
		}
		
		GetVectorAngles(vec, want);
		float most = cfg.GetFloat("turn", 150.0) * GetTickInterval();
		for(int i; i < 2; i++)
		{
			float turn = AngleBetween(trap.ang[i], want[i]);
			trap.ang[i] += turn > most ? most : turn < -most ? -most : turn;
		}
		
		GetAngleVectors(trap.ang, vec, NULL_VECTOR, NULL_VECTOR);
		ScaleVector(vec, cfg.GetFloat("speed", 600.0) * GetTickInterval());
		AddVectors(trap.pos, vec, end);
		
		TR_TraceRayFilter(trap.pos, end, MASK_SOLID, RayType_EndPoint, TraceRay_NoPlayers);
		if(TR_DidHit())
		{
			// Turn around at walls
			trap.ang[0] = -trap.ang[0];
			trap.ang[1] += 180.0;
		}
		else
		{
			trap.pos = end;
		}
		TeleportEntity(entity, trap.pos, trap.ang);
	}
	TrapList.SetArray(index, trap);
}

float AngleBetween(float from, float to)
{
	float angle = to - from;
	while(angle > 180.0)
	{
		angle -= 360.0;
	}
	while(angle < -180.0)
	{
		angle += 360.0;
	}
	return angle;
}

bool CanTrap(int target, int client, const float pos[3])
{
	if(!IsClientInGame(target) || !IsPlayerAlive(target) || TrappedCount[target] || SwallowedBy[target] || GetClientTeam(target) == GetClientTeam(client) || TF2_IsPlayerInCondition(target, TFCond_Ubercharged))
		return false;
	
	float other[3];
	GetClientAbsOrigin(target, other);
	other[2] += 41.0;
	TR_TraceRayFilter(pos, other, MASK_SOLID, RayType_EndPoint, TraceRay_NoPlayers);
	return !TR_DidHit();
}

// The one it has to turn the least for
int FindTrapTarget(int client, Trap trap)
{
	int found;
	float best, vec[3], want[3], other[3];
	for(int target = 1; target <= MaxClients; target++)
	{
		if(!CanTrap(target, client, trap.pos))
			continue;
		
		GetClientAbsOrigin(target, other);
		other[2] += 41.0;
		SubtractVectors(other, trap.pos, vec);
		GetVectorAngles(vec, want);
		float angle = FloatAbs(AngleBetween(trap.ang[0], want[0])) + FloatAbs(AngleBetween(trap.ang[1], want[1]));
		if(!found || angle < best)
		{
			found = target;
			best = angle;
		}
	}
	return found;
}

void Catch(int client, int target, ConfigData cfg, Trap trap)
{
	int entity = EntRefToEntIndex(trap.ref);
	if(entity != INVALID_ENT_REFERENCE)
		RemoveEntity(entity);
	
	float time = GetGameTime();
	float ang[3];
	ang[1] = trap.ang[1];
	GetClientAbsOrigin(target, trap.pos);
	trap.ref = CreateTrapModel(cfg, "trap model", trap.pos, ang);
	trap.holds = true;
	trap.health = GetClientHealth(target);
	trap.hurtAt = time;
	trap.soundAt = time + cfg.GetFloat("sound interval", 1.0);
	TrappedCount[target]++;
	
	TF2_StunPlayer(target, trap.until - time, 0.0, TF_STUNFLAG_BONKSTUCK|TF_STUNFLAG_NOSOUNDOREFFECT, client);
	SetEntityMoveType(target, MOVETYPE_NONE);
	if(cfg.GetBool("hide", true))
		HidePlayer(target, true);
	
	FF2R_EmitBossSoundToAll("sound_trap", client, _, target, _, SNDLEVEL_TRAFFIC);
}

void EndTrap(int index)
{
	Trap trap;
	TrapList.GetArray(index, trap);
	TrapList.Erase(index);
	
	int entity = EntRefToEntIndex(trap.ref);
	if(entity != INVALID_ENT_REFERENCE)
		RemoveEntity(entity);
	
	int target = GetClientOfUserId(trap.target);
	if(!trap.holds || !target || !TrappedCount[target])
		return;
	
	TrappedCount[target]--;
	HidePlayer(target, false);
	if(IsPlayerAlive(target))
	{
		TF2Tools_RemoveCondition(target, TFCond_Dazed);
		SetEntityMoveType(target, MOVETYPE_WALK);
	}
}

bool IsTrapSafe(int victim)
{
	int userid = GetClientUserId(victim);
	for(int i = TrapList.Length - 1; i >= 0; i--)
	{
		if(!TrapList.Get(i, Trap::holds) || TrapList.Get(i, Trap::target) != userid)
			continue;
		
		Trap trap;
		TrapList.GetArray(i, trap);
		int client = GetClientOfUserId(trap.client);
		AbilityData cfg = client ? GetSettings(client, trap.ability) : null;
		return cfg && !cfg.GetBool("hurt", false);
	}
	return false;
}

void HidePlayer(int client, bool hide)
{
	SetEntityRenderMode(client, hide ? RENDER_TRANSCOLOR : RENDER_NORMAL);
	SetEntityRenderColor(client, 255, 255, 255, hide ? 0 : 255);
	
	int entity = -1;
	while((entity = FindEntityByClassname(entity, "tf_wea*")) != -1)
	{
		if(GetEntPropEnt(entity, Prop_Send, "m_hOwnerEntity") != client)
			continue;
		
		SetEntityRenderMode(entity, hide ? RENDER_TRANSCOLOR : RENDER_NORMAL);
		SetEntityRenderColor(entity, 255, 255, 255, hide ? 0 : 255);
	}
}

/*
	Looks
*/

void Rage_LightCross(int client, ConfigData cfg)
{
	int color[4] = { 255, 186, 1, 255 };
	GetColor(cfg, color);
	
	float duration = cfg.GetFloat("duration", 3.0);
	float width = cfg.GetFloat("width", 100.0);
	float pos[3], ang[3], end[3], vec[3];
	GetClientAbsOrigin(client, pos);
	GetClientEyeAngles(client, ang);
	pos[2] += 50.0;
	ang[0] = 0.0;
	for(int i; i < 3; i++)
	{
		if(i == 2)
		{
			end = pos;
			end[2] += cfg.GetFloat("up", 1250.0);
		}
		else
		{
			GetAngleVectors(ang, NULL_VECTOR, vec, NULL_VECTOR);
			ScaleVector(vec, cfg.GetFloat("side", 700.0) * (i ? 1.0 : -1.0));
			AddVectors(pos, vec, end);
			TR_TraceRayFilter(pos, end, MASK_SOLID, RayType_EndPoint, TraceRay_NoPlayers);
			TR_GetEndPosition(end);
		}
		
		// A bright one in a wide one
		TE_SetupBeamPoints(pos, end, BeamSprite, 0, 0, 0, duration, width, width, 0, 0.0, color, 0);
		TE_SendToAll();
		TE_SetupBeamPoints(pos, end, BeamSprite, 0, 0, 0, duration, width * 0.4, width * 0.4, 0, 0.0, {255, 255, 255, 255}, 0);
		TE_SendToAll();
	}
}

void RunRope(int client, int buttons)
{
	int pressed = buttons & ~RopeButtons[client];
	RopeButtons[client] = buttons;
	if(!IsPlayerAlive(client))
	{
		EndRope(client);
		return;
	}
	
	AbilityData cfg = GetSettings(client, "special_rope");
	if(!cfg)
		return;
	
	float time = GetGameTime();
	int button = 1 << cfg.GetInt("button", 11);
	bool able = !TF2_IsPlayerInCondition(client, TFCond_Dazed);
	bool midair = !(GetEntityFlags(client) & (FL_ONGROUND|FL_SWIM|FL_INWATER));
	
	if(OnRope[client])
	{
		if(!midair || time >= RopeUntil[client] || (able && (pressed & IN_JUMP)) || IsRopeCut(client))
		{
			EndRope(client);
			RopeReadyAt[client] = time + cfg.GetFloat("cooldown", 1.5);
		}
		else
		{
			Swing(client, cfg, able ? buttons : 0, button);
		}
	}
	else if(able && midair && (pressed & button) && time >= RopeReadyAt[client] && GetEntityMoveType(client) != MOVETYPE_NONE && GetEntityGravity(client) <= 1.0)
	{
		ThrowRope(client, cfg);
	}
	
	if(time >= RopeTextAt[client] && !(buttons & IN_SCORE))
	{
		RopeTextAt[client] = time + 0.2;
		
		char text[256];
		if(OnRope[client] ? cfg.GetString("rope text", text, sizeof(text)) > 0 : GetText(client, cfg, text, sizeof(text)))
		{
			bool ready = time >= RopeReadyAt[client];
			if(!ready)
				Format(text, sizeof(text), "%s (%.0f)", text, float(RoundToCeil(RopeReadyAt[client] - time)));
			
			SetHudTextParams(-1.0, 0.82, 0.35, 255, ready ? 255 : 64, ready ? 255 : 64, 255, _, _, 0.01, 0.1);
			ShowSyncHudText(client, SyncText, "%s", text);
		}
	}
}

void ThrowRope(int client, ConfigData cfg)
{
	float pos[3], ang[3];
	GetClientEyeAngles(client, ang);
	
	BossData boss = FF2R_GetBossData(client);
	float cost = cfg.GetFloat("cost");
	float rage = boss.GetFloat("charge0") - cost;
	if(ang[0] > cfg.GetFloat("steepest", -45.0) || (cost > 0.0 && rage < 0.0))
	{
		ClientCommand(client, "playgamesound items/medshotno1.wav");
		return;
	}
	
	GetClientEyePosition(client, pos);
	TR_TraceRayFilter(pos, ang, MASK_PLAYERSOLID, RayType_Infinite, TraceRay_NoPlayers);
	TR_GetEndPosition(RopePos[client]);
	
	if(cost > 0.0)
		boss.SetFloat("charge0", rage);
	
	GetClientAbsOrigin(client, pos);
	float time = GetGameTime();
	OnRope[client] = true;
	RopeBeams[client] = { INVALID_ENT_REFERENCE, INVALID_ENT_REFERENCE };
	RopeUntil[client] = time + cfg.GetFloat("duration", 10.0);
	RopeLength[client] = GetVectorDistance(pos, RopePos[client]);
	RopeMovedAt[client] = time;
	RopeTextAt[client] = 0.0;
	SetEntProp(client, Prop_Send, "m_iAirDash", 30);	// No more double jumps
	FF2R_EmitBossSoundToAll("sound_rope", client, _, client, _, SNDLEVEL_TRAFFIC);
	
	char model[PLATFORM_MAX_PATH];
	if(!cfg.GetString("model", model, sizeof(model)) || !PrecacheModel(model))
		return;
	
	int hook = CreateEntityByName("prop_dynamic_override");
	if(hook == -1)
		return;
	
	DispatchKeyValue(hook, "model", model);
	DispatchKeyValue(hook, "solid", "0");
	TeleportEntity(hook, RopePos[client], ang);
	DispatchSpawn(hook);
	RopeHook[client] = EntIndexToEntRef(hook);
	
	char material[PLATFORM_MAX_PATH];
	if(!cfg.GetString("material", material, sizeof(material)))
		return;
	
	PrecacheModel(material);
	pos[2] += 75.0;
	
	// A beam goes between two of them, and one follows the boss
	char names[2][32];
	FormatEx(names[0], sizeof(names[]), "ff2_rope_%d_0", client);
	FormatEx(names[1], sizeof(names[]), "ff2_rope_%d_1", client);
	for(int i; i < 2; i++)
	{
		int beam = CreateEntityByName("env_beam");
		if(beam == -1)
			return;
		
		DispatchKeyValue(beam, "targetname", names[i]);
		DispatchKeyValue(beam, "texture", material);
		DispatchKeyValueFloat(beam, "BoltWidth", cfg.GetFloat("width", 1.0));
		DispatchKeyValue(beam, "life", "0");
		DispatchKeyValue(beam, "rendercolor", "255 255 255");
		DispatchKeyValue(beam, "renderamt", "255");
		DispatchKeyValue(beam, "TextureScroll", "0");
		DispatchKeyValue(beam, "LightningStart", names[i]);
		DispatchKeyValue(beam, "LightningEnd", names[1 - i]);
		TeleportEntity(beam, i ? RopePos[client] : pos);
		DispatchSpawn(beam);
		SetVariantString("!activator");
		AcceptEntityInput(beam, "SetParent", i ? hook : client, beam);
		RopeBeams[client][i] = EntIndexToEntRef(beam);
	}
	
	for(int i; i < 2; i++)
	{
		ActivateEntity(RopeBeams[client][i]);
		AcceptEntityInput(RopeBeams[client][i], "TurnOn");
	}
}

void Swing(int client, ConfigData cfg, int buttons, int button)
{
	float time = GetGameTime();
	float delta = time - RopeMovedAt[client];
	if(delta < ROPE_INTERVAL)
		return;
	
	RopeMovedAt[client] = time;
	
	// Falling fast works against the rope
	if(GetEntityGravity(client) > 1.0)
		SetEntityGravity(client, 1.0);
	
	if(buttons & button)
	{
		RopeLength[client] -= delta * cfg.GetFloat("up", 400.0);
		if(RopeLength[client] < 20.0)
			RopeLength[client] = 20.0;
	}
	
	if(buttons & IN_DUCK)
		RopeLength[client] += delta * cfg.GetFloat("down", 400.0);
	
	float pos[3], vel[3], to[3];
	GetClientAbsOrigin(client, pos);
	float excess = GetVectorDistance(pos, RopePos[client]) - RopeLength[client];
	if(excess <= -ROPE_SLACK)
		return;
	
	GetEntPropVector(client, Prop_Data, "m_vecVelocity", vel);
	MakeVectorFromPoints(pos, RopePos[client], to);
	NormalizeVector(to, to);
	
	if(excess > 0.0 && vel[2] < 0.0)
		vel[2] *= cfg.GetFloat("fall", 0.65);
	
	float sway = cfg.GetFloat("sway", 0.7) * RopeLength[client] * delta;
	vel[0] += to[0] * sway;
	vel[1] += to[1] * sway;
	
	if(!(buttons & IN_FORWARD) != !(buttons & IN_BACK))
	{
		float ang[3], forwards[3];
		GetClientEyeAngles(client, ang);
		ang[0] = 0.0;
		GetAngleVectors(ang, forwards, NULL_VECTOR, NULL_VECTOR);
		
		float limit = cfg.GetFloat("swing", 600.0);
		if(buttons & IN_BACK)
			limit = -limit;
		
		for(int i; i < 2; i++)
		{
			float most = forwards[i] * limit;
			if(most > 0.0 ? vel[i] < most : vel[i] > most)
			{
				vel[i] += most * delta;
				if(most > 0.0 ? vel[i] > most : vel[i] < most)
					vel[i] = most;
			}
		}
	}
	
	if(excess > 0.0)
	{
		ScaleVector(to, cfg.GetFloat("pull", 1.0) * excess * 9.0 * delta);
		AddVectors(vel, to, vel);
	}
	
	TeleportEntity(client, NULL_VECTOR, NULL_VECTOR, vel);
}

// If something is between the boss and the hook
bool IsRopeCut(int client)
{
	float eyes[3], pos[3];
	GetClientEyePosition(client, eyes);
	TR_TraceRayFilter(eyes, RopePos[client], MASK_PLAYERSOLID, RayType_EndPoint, TraceRay_NoPlayers);
	if(!TR_DidHit())
		return false;
	
	TR_GetEndPosition(pos);
	return GetVectorDistance(pos, RopePos[client]) > 50.0;
}

void EndRope(int client)
{
	if(!OnRope[client])
		return;
	
	OnRope[client] = false;
	RopeTextAt[client] = 0.0;
	for(int i; i < 2; i++)
	{
		if(IsValidEntity(RopeBeams[client][i]))
			RemoveEntity(RopeBeams[client][i]);
		
		RopeBeams[client][i] = INVALID_ENT_REFERENCE;
	}
	
	if(IsValidEntity(RopeHook[client]))
		RemoveEntity(RopeHook[client]);
	
	RopeHook[client] = INVALID_ENT_REFERENCE;
}

void ThrowDebris(int client, float time)
{
	if(time < DebrisAt[client])
		return;
	
	AbilityData cfg = IsPlayerAlive(client) ? GetSettings(client, DebrisAbility[client]) : null;
	if(!cfg || time >= DebrisUntil[client])
	{
		DebrisUntil[client] = 0.0;
		return;
	}
	
	DebrisAt[client] = time + cfg.GetFloat("interval", 0.1);
	
	char model[PLATFORM_MAX_PATH];
	if(!cfg.GetString("model", model, sizeof(model)))
		strcopy(model, sizeof(model), "models/gibs/hgibs.mdl");
	
	int entity = (DebrisList.Length < 100 && PrecacheModel(model)) ? CreateEntityByName("prop_physics_override") : -1;
	if(entity == -1)
		return;
	
	float pos[3], ang[3], vel[3];
	GetClientAbsOrigin(client, pos);
	GetClientEyeAngles(client, ang);
	pos[2] += cfg.GetFloat("height", 30.0);
	float spread = cfg.GetFloat("spread", 65.0);
	ang[0] = GetRandomFloat(cfg.GetFloat("minimum pitch", -75.0), cfg.GetFloat("maximum pitch", -15.0));
	ang[1] += GetRandomFloat(-spread, spread);
	GetAngleVectors(ang, vel, NULL_VECTOR, NULL_VECTOR);
	ScaleVector(vel, GetRandomFloat(cfg.GetFloat("minimum speed", 400.0), cfg.GetFloat("maximum speed", 1500.0)));
	
	DispatchKeyValue(entity, "model", model);
	DispatchSpawn(entity);
	if(!IsValidEntity(entity))	// The model has no physics
		return;
	
	SetEntProp(entity, Prop_Data, "m_takedamage", 0);
	SetEntProp(entity, Prop_Send, "m_CollisionGroup", 1);	// Debris
	TeleportEntity(entity, pos, ang, vel);
	if(cfg.GetBool("colors", false))
	{
		SetEntityRenderMode(entity, RENDER_TRANSCOLOR);
		SetEntityRenderColor(entity, GetRandomInt(0, 255), GetRandomInt(0, 255), GetRandomInt(0, 255), 255);
	}
	
	Debris debris;
	debris.client = GetClientUserId(client);
	debris.life = BossLife[client];
	debris.ref = EntIndexToEntRef(entity);
	debris.until = time + cfg.GetFloat("lifetime", 3.5);
	debris.damage = cfg.GetFloat("damage", 40.0);
	debris.reach = cfg.GetFloat("reach", 30.0);
	DebrisList.PushArray(debris);
}

void RunDebris(int index, float time)
{
	Debris debris;
	DebrisList.GetArray(index, debris);
	int entity = EntRefToEntIndex(debris.ref);
	int client = GetClientOfUserId(debris.client);
	if(entity == INVALID_ENT_REFERENCE || time >= debris.until || !client || debris.life != BossLife[client] || !IsPlayerAlive(client))
	{
		EndDebris(index);
		return;
	}
	
	float pos[3];
	GetEntPropVector(entity, Prop_Data, "m_vecAbsOrigin", pos);
	int team = GetClientTeam(client);
	for(int target = 1; target <= MaxClients; target++)
	{
		if(IsClientInGame(target) && IsPlayerAlive(target) && GetClientTeam(target) != team && TouchesPlayer(target, pos, debris.reach))
		{
			EndDebris(index);
			SDKHooks_TakeDamage(target, client, client, ConfigDamage(client, debris.damage), DMG_CLUB|DMG_PREVENT_PHYSICS_FORCE);
			return;
		}
	}
}

void EndDebris(int index)
{
	Debris debris;
	DebrisList.GetArray(index, debris);
	DebrisList.Erase(index);
	if(IsValidEntity(debris.ref))
		RemoveEntity(debris.ref);
}

// If a ball with this radius touches a player who stands up
bool TouchesPlayer(int target, const float pos[3], float radius)
{
	float feet[3];
	GetClientAbsOrigin(target, feet);
	if(pos[2] < feet[2] - radius || pos[2] > feet[2] + 83.0 + radius)
		return false;
	
	feet[2] = pos[2];
	return GetVectorDistance(feet, pos) <= radius;
}

void ThrowBall(int client, const char[] ability, ConfigData cfg)
{
	float ang[3];
	GetClientEyePosition(client, BallPos[client]);
	GetClientEyeAngles(client, ang);
	
	int ref = CreateTrapModel(cfg, "model", BallPos[client], ang);
	if(ref == INVALID_ENT_REFERENCE)
		return;
	
	BallRef[client] = ref;
	GetClientAbsOrigin(client, BallSafe[client]);
	GetAngleVectors(ang, BallSpeed[client], NULL_VECTOR, NULL_VECTOR);
	ScaleVector(BallSpeed[client], cfg.GetFloat("speed", 850.0));
	BallTextAt[client] = 0.0;
	BallButtons[client] = GetClientButtons(client);
	strcopy(BallAbility[client], sizeof(BallAbility[]), ability);
	for(int i; i <= MaxClients; i++)
	{
		BallHit[client][i] = false;
	}
	
	int color[4];
	if(GetColor(cfg, color))
	{
		SetEntityRenderMode(ref, RENDER_TRANSCOLOR);
		SetEntityRenderColor(ref, color[0], color[1], color[2], color[3]);
	}
	FF2R_EmitBossSoundToAll("sound_blink_ball", client, _, client, _, SNDLEVEL_TRAFFIC);
}

void RunBall(int client, float time)
{
	AbilityData cfg = (IsClientInGame(client) && IsPlayerAlive(client)) ? GetSettings(client, BallAbility[client]) : null;
	if(!cfg)
	{
		RemoveBall(client);
		return;
	}
	
	float end[3], pos[3];
	end = BallSpeed[client];
	ScaleVector(end, GetTickInterval());
	AddVectors(BallPos[client], end, end);
	TR_TraceRayFilter(BallPos[client], end, MASK_PLAYERSOLID, RayType_EndPoint, TraceRay_NoPlayers);
	if(TR_DidHit() || TR_PointOutsideWorld(end) || !IsValidEntity(BallRef[client]))
	{
		Blink(client);
		return;
	}
	
	BallPos[client] = end;
	TeleportEntity(BallRef[client], end);
	
	// Room for the boss around the ball
	static const float Sides[] = { 0.0, -12.0, 12.0 };
	static const float Heights[] = { 0.0, -41.0, 41.0 };
	bool found;
	for(int i; i < 27 && !found; i++)
	{
		pos[0] = end[0] + Sides[(i / 3) % 3];
		pos[1] = end[1] + Sides[i / 9];
		pos[2] = end[2] + Heights[i % 3];
		TR_TraceRayFilter(end, pos, MASK_PLAYERSOLID, RayType_EndPoint, TraceRay_NoPlayers);
		if(!TR_DidHit())
		{
			TR_TraceHullFilter(pos, pos, {-24.5, -24.5, 0.0}, {24.5, 24.5, 63.0}, MASK_PLAYERSOLID, TraceRay_NoPlayers);
			if(!TR_DidHit())
			{
				BallSafe[client] = pos;
				found = true;
			}
		}
	}
	
	float radius = cfg.GetFloat("radius", 30.0);
	float damage = cfg.GetFloat("damage", 130.0);
	int team = GetClientTeam(client);
	for(int target = 1; target <= MaxClients; target++)
	{
		if(!BallHit[client][target] && IsClientInGame(target) && IsPlayerAlive(target) && GetClientTeam(target) != team && TouchesPlayer(target, end, radius))
		{
			BallHit[client][target] = true;
			SDKHooks_TakeDamage(target, client, client, ConfigDamage(client, damage), DMG_CLUB|DMG_PREVENT_PHYSICS_FORCE);
			if(BallRef[client] == INVALID_ENT_REFERENCE)	// The round ended
				return;
		}
	}
	
	if(time >= BallTextAt[client])
	{
		BallTextAt[client] = time + 0.2;
		
		char text[256];
		if(GetText(client, cfg, text, sizeof(text)))
		{
			SetHudTextParams(-1.0, 0.68, 0.35, 255, 255, 255, 255, _, _, 0.01, 0.1);
			ShowSyncHudText(client, SyncText, "%s", text);
		}
	}
}

// Brings the boss to the ball
void Blink(int client)
{
	RemoveBall(client);
	AbilityData cfg = GetSettings(client, BallAbility[client]);
	if(!cfg || !IsPlayerAlive(client))
		return;
	
	// The place may be too low to stand
	SetEntPropVector(client, Prop_Send, "m_vecMaxs", {24.0, 24.0, 62.0});
	SetEntProp(client, Prop_Send, "m_bDucked", true);
	SetEntityFlags(client, GetEntityFlags(client) | FL_DUCKING);
	TeleportEntity(client, BallSafe[client], NULL_VECTOR, {0.0, 0.0, 0.0});
	
	char particle[64];
	if(cfg.GetString("particle", particle, sizeof(particle)))
		AttachParticle(client, particle, 1.0, 0.0);
	
	FF2R_EmitBossSoundToAll("sound_blink", client, _, client, _, SNDLEVEL_TRAFFIC);
	DoSlots(client, cfg, "low", "high");
}

void RemoveBall(int client)
{
	if(BallRef[client] != INVALID_ENT_REFERENCE && IsValidEntity(BallRef[client]))
		RemoveEntity(BallRef[client]);
	
	BallRef[client] = INVALID_ENT_REFERENCE;
}

// Takes the rage for a line of "rage_choice". False when there isn't enough
bool PayChoice(int client, ConfigData cfg, int choice)
{
	char buffer[128], buffers[16][12];
	if(!cfg.GetString("costs", buffer, sizeof(buffer)))
		return true;
	
	int count = ExplodeString(buffer, ";", buffers, sizeof(buffers), sizeof(buffers[]));
	float cost = choice < count ? StringToFloat(buffers[choice]) : 0.0;
	if(cost <= 0.0)
		return true;
	
	BossData boss = FF2R_GetBossData(client);
	float rage = boss.GetFloat("charge0") - cost;
	if(rage < 0.0)
	{
		if(!FF2R_EmitBossSoundToClient(client, "sound_choice_empty", client))
			ClientCommand(client, "playgamesound items/medshotno1.wav");
		
		return false;
	}
	
	boss.SetFloat("charge0", rage);
	return true;
}

void RunHold(int client, int buttons)
{
	AbilityData cfg = IsPlayerAlive(client) ? GetSettings(client, HoldAbility[client]) : null;
	if(!cfg)
	{
		HoldSince[client] = 0.0;
		return;
	}
	
	float time = GetGameTime();
	float held = time - HoldSince[client];
	float maximum = cfg.GetFloat("maximum");
	if((buttons & (1 << cfg.GetInt("button"))) && (maximum <= 0.0 || held < maximum))
	{
		if(time >= HoldSoundAt[client])
		{
			FF2R_EmitBossSoundToAll(HoldLoops[client] ? "sound_hold_button_loop" : "sound_hold_button", client, _, client, _, SNDLEVEL_NORMAL);
			HoldSoundAt[client] = HoldLoops[client] ? time + cfg.GetFloat("loop interval", 1.35) : HoldSince[client] + cfg.GetFloat("loop delay", 3.9);
			HoldLoops[client] = true;
		}
		return;
	}
	
	HoldSince[client] = 0.0;
	int slot = cfg.GetInt("low", 10);
	if(held >= cfg.GetFloat("half", 0.75))
		slot = cfg.GetInt("half low", slot);
	
	if(held >= cfg.GetFloat("full", 2.0))
		slot = cfg.GetInt("full low", slot);
	
	FF2R_DoBossSlot(client, slot, slot);
}

// Part of the enemies who are dead, without what was used up
float GetPowerShare(int client)
{
	int total = CountEnemies(client) + PowerDead[client];
	return total ? float(PowerDead[client]) / float(total) - PowerUsed[client] : 0.0;
}

float GetPower(int client)
{
	AbilityData cfg = GetSettings(client, "special_power");
	if(!cfg)
		return 0.0;
	
	float share = GetPowerShare(client);
	float half = cfg.GetFloat("half", 0.5);
	float full = cfg.GetFloat("full", 0.85);
	float power = share <= half ? (half > 0.0 ? 0.5 * share / half : 0.5) : (full > half ? 0.5 + 0.5 * (share - half) / (full - half) : 1.0);
	return power < 0.0 ? 0.0 : power > 1.0 ? 1.0 : power;
}

// The highest one of "levels" for this much power, -1 for none
int GetLevel(ConfigData cfg, float power)
{
	char buffer[256], buffers[MAX_LEVELS][12];
	if(!cfg.GetString("levels", buffer, sizeof(buffer)))
		strcopy(buffer, sizeof(buffer), "0.0 ; 0.5 ; 1.0");
	
	int level = -1;
	int count = ExplodeString(buffer, ";", buffers, sizeof(buffers), sizeof(buffers[]));
	for(int i; i < count; i++)
	{
		if(power + 0.0001 >= StringToFloat(buffers[i]))
			level = i;
	}
	return level;
}

void RunPower(int client)
{
	float time = GetGameTime();
	if(time < PowerAt[client] || !IsPlayerAlive(client))
		return;
	
	AbilityData cfg = GetSettings(client, "special_power");
	if(!cfg)
		return;
	
	PowerAt[client] = time + 0.25;
	
	float power = GetPower(client);
	int level = GetLevel(cfg, power);
	if(level != PowerLevel[client])
	{
		// Going up activates every level on the way, going down only the one it ends at
		int last = PowerLevel[client];
		PowerLevel[client] = level;
		if(level >= 0)
		{
			int slot = cfg.GetInt("low", 10);
			FF2R_DoBossSlot(client, slot + (level > last ? last + 1 : level), slot + level);
		}
	}
	
	char text[256];
	if(!(GetClientButtons(client) & IN_SCORE) && GetText(client, cfg, text, sizeof(text)))
	{
		char number[8];
		IntToString(RoundToFloor(power * 100.0), number, sizeof(number));
		ReplaceStringEx(text, sizeof(text), "%d", number);
		SetHudTextParams(-1.0, cfg.GetFloat("y", 0.02), 0.4, 255, 255, 255, 255, _, _, 0.01, 0.1);
		ShowSyncHudText(client, SyncPower, "%s", text);
	}
}
