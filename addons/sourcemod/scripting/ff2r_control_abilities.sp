/*
	Parts that take control away from players.
	The other parts are in the other ff2r_..._abilities plugins. Together they build an ability, whichever plugin they are from.
	
	The "rage_target_..." abilities pick the boss's target, and other parts work on it.
	Abilities in the same slot activate in no particular order. Use different slots when the order matters.
	
	Parts that affect players have a setting for each group: "boss", "target", "enemies" and "allies".
	Groups that are left out are not affected. The boss is not one of the allies.
	"distance" is how close to the boss enemies and allies have to be. If left blank, there is no limit.
	
	"rage_hold"	// Stops players from moving, aiming and attacking
	{
		"slot"			"0"		// Ability slot
		"duration"		"2.0"	// Hold duration
		"boss"			"true"	// If to hold the boss
		"target"		"true"	// If to hold the target
		"enemies"		"false"	// If to hold enemies
		"allies"		"false"	// If to hold allies
		"distance"		""		// Max distance of enemies and allies
		"attack"		"false"	// If they can still aim and attack
		"color"			""		// Color of rings around them, such as "80 ; 255 ; 90 ; 255". No rings if left blank
		
		"plugin_name"	"ff2r_control_abilities"
	}

	"sound_hold"	// Plays from every player who is held
	{
		"physics/glass/glass_impact_bullet4.wav"	""
	}
	
	"rage_dizzy"	// Makes the view of players sway
	{
		"slot"			"0"			// Ability slot
		"duration"		"10.0"		// Duration
		"sway"			"42.0"		// How far the view tilts from side to side
		"tilt"			"0.0"		// How far the view stays tilted, 180 for upside down
		"aim"			"true"		// If the sway also moves their aim, so they can't choose where to look
		"fov"			"160"		// Field of view (0=Don't change)
		"flash"			"true"		// If the screen flashes in random colors
		"boss"			"false"		// If to affect the boss
		"target"		"false"		// If to affect the target
		"enemies"		"true"		// If to affect enemies
		"allies"		"false"		// If to affect allies
		"distance"		""			// Max distance of enemies and allies
		
		"plugin_name"	"ff2r_control_abilities"
	}
	
	"rage_pull"	// Pulls players to the boss. Use "rage_target_aim" before it to pull who the boss looks at
	{
		"slot"			"0"			// Ability slot
		"multiply"		"1.5"		// Speed for every unit of distance. Below 0 to push away
		"speed"			"0.0"		// Speed that is added at any distance
		"upward"		"300.0"		// Speed upwards
		"weightless"	"0.25"		// How long they have no gravity
		"beam"			""			// Material of a beam between them and the boss, such as "materials/swamp/cable/rope_swamp.vmt"
		"target"		"true"		// If to pull the target
		"enemies"		"false"		// If to pull enemies
		"allies"		"false"		// If to pull allies
		"distance"		""			// Max distance of enemies and allies
		"angle"			"0.0"		// If above 0, only those the boss sees and who are this many degrees from where the boss looks
		
		"plugin_name"	"ff2r_control_abilities"
	}
	
	"rage_abduct"	// Beams around the boss that stun players and lift them up
	{
		"slot"			"0"			// Ability slot
		"count"			"15"		// How many beams
		"interval"		"0.25"		// Time between new beams
		"distance"		"600.0"		// How far from the boss they can be
		"duration"		"8.0"		// How long a beam stays
		"width"			"100.0"		// Width of a beam
		"height"		"1000.0"	// Height of a beam
		"speed"			"30.0"		// Speed at which it lifts players
		"stun"			"2.0"		// How long players are stunned, again every second. 0 for no stun
		"damage"		"12.0"		// Damage every second at the top, less when lower
		"kill"			"0.95"		// Height at which players die, as a part of the beam. 0 to never kill
		"particle"		"teleported_mvm_bot"	// Particle effect at the bottom
		
		"plugin_name"	"ff2r_control_abilities"
	}

	"sound_abduct"
	{
		"npc/scanner/combat_scan5.wav"	""
	}
	
	"rage_scramble"	// The controls of players stop working now and then
	{
		"slot"			"0"			// Ability slot
		"duration"		"8.0"		// Duration
		"chance"		"0.5"		// How often a moment is lost, from 0.0 to 1.0
		"target"		"false"		// If to affect the target
		"enemies"		"true"		// If to affect enemies
		"allies"		"false"		// If to affect allies
		"distance"		"800.0"		// Max distance of enemies and allies
		
		"plugin_name"	"ff2r_control_abilities"
	}
	
	"rage_charm"	// Players walk to the boss and can't look away or attack
	{
		"slot"			"0"			// Ability slot
		"duration"		"5.0"		// Duration
		"walk"			"true"		// If they walk to the boss, or only look
		"free"			"false"		// With "walk" off, if they can still move and attack while they look
		"target"		"false"		// If to affect the target
		"enemies"		"true"		// If to affect enemies
		"distance"		"800.0"		// Max distance of enemies
		
		"plugin_name"	"ff2r_control_abilities"
	}
	
	"rage_grab"	// The boss can hold players in front of it and throw them
	{
		"slot"			"0"			// Ability slot
		"holds"			"4"			// How often the boss can hold a player
		"throws"		"4"			// How often the boss can throw one
		"hold button"	"25"		// Button to keep down to hold a player (11=M2, 13=Reload, 25=M3)
		"throw button"	"13"		// Button to throw the held player, or the one in front of the boss
		"distance"		"300.0"		// How far in front of the boss they are held
		"range"			"2000.0"	// How far away players can be
		"width"			"40.0"		// How far off the crosshair can be
		"speed"			"3000.0"	// Speed of a throw
		"damage"		"125.0"		// Damage of a throw
		"text"			"Hold: SPECIAL ATTACK (%d)\nThrow: RELOAD (%d)"	// Shown to the boss
		
		"plugin_name"	"ff2r_control_abilities"
	}

	"sound_grab_hold"
	{
		"weapons/physcannon/physcannon_pickup.wav"	""
	}

	"sound_grab_throw"
	{
		"weapons/physcannon/superphys_launch1.wav"	""
	}
	
	"rage_taunt"	// Makes players taunt
	{
		"slot"			"0"			// Ability slot
		"through uber"	"false"		// If invulnerable players have to taunt too
		"thriller"		"false"		// If they dance Thriller, whatever taunts they have
		"repeat"		"0"			// How many more times to do it, to everyone who is in range by then
		"interval"		"3.0"		// Time between those
		"boss"			"false"		// If the boss taunts
		"target"		"false"		// If the target taunts
		"enemies"		"true"		// If enemies taunt
		"allies"		"false"		// If allies taunt
		"distance"		""			// Max distance of enemies and allies. If left blank, there is no limit
		
		"plugin_name"	"ff2r_control_abilities"
	}
	
	"rage_freeze"	// Locks players in a block of ice. In midair, once they land
	{
		"slot"			"0"			// Ability slot
		"duration"		"7.5"		// How long they are frozen
		"medic duration"	""		// How long Medics are frozen. If left blank, as long as the others
		"model"			""			// Model of the ice. If left blank, no model
		"alpha"			"90"		// How visible the ice is, from 0 to 255
		"health"		"350"		// Health of the ice, players can shoot it to free someone. 0 if it can't break
		"presses"		"0"			// How many times they have to press keys to break free. 0 if they can't
		"breaks"		"0"			// What else frees them, add the numbers up
		// 1: A melee hit by the boss
		// 2: Fire
		// 4: Water
		// 8: A blast by their own team
		// 16: Being invulnerable
		"boss"			"false"		// If to freeze the boss
		"target"		"true"		// If to freeze the target
		"enemies"		"false"		// If to freeze enemies
		"allies"		"false"		// If to freeze allies
		"distance"		""			// Max distance of enemies and allies
		
		"plugin_name"	"ff2r_control_abilities"
	}

	"sound_freeze"	// Plays from every player who is frozen
	{
		"physics/glass/glass_impact_bullet4.wav"	""
	}
	
	"rage_reverse"	// Players walk the wrong way: forward and backward trade places, and so do left and right
	{
		"slot"			"0"			// Ability slot
		"duration"		"5.0"		// How long it lasts
		"boss"			"false"		// If to reverse the boss
		"target"		"false"		// If to reverse the target
		"enemies"		"true"		// If to reverse enemies
		"allies"		"false"		// If to reverse allies
		"distance"		""			// Max distance of enemies and allies
		
		"plugin_name"	"ff2r_control_abilities"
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
		
		"plugin_name"	"ff2r_control_abilities"
	}

	"sound_swallow"
	{
		"ambient/wind/wind_hit2.wav"	""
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
		
		"plugin_name"	"ff2r_control_abilities"
	}

	"sound_trap"
	{
		"weapons/bear_claw_strike.wav"	""
	}

	"sound_trap_loop"
	{
		"player/pl_fleshbreak.wav"	""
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
		
		"plugin_name"	"ff2r_control_abilities"
	}

	"sound_late_kill"	// The value is the class number of who dies (1=Scout, 2=Sniper, 3=Soldier, 4=Demoman, 5=Medic, 6=Heavy, 7=Pyro, 8=Spy, 9=Engineer)
	{
		"vo/scout_apexofjump01.mp3"	"1"
	}
	
	"rage_bad_pickups"	// Random health and ammo packs hurt the next enemy who takes them, once
	{
		"slot"			"0"			// Ability slot
		"count"			"8"			// How many packs
		"duration"		"8.0"		// How long they stay bad. 0 until someone takes them
		"health"		"1.0"		// Damage of a health pack, as a part of what it would heal
		"ammo"			"1.0"		// Part of the ammo that a small ammo pack takes
		"color"			"0 ; 0 ; 0 ; 255"	// Color of these packs
		
		"plugin_name"	"ff2r_control_abilities"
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
		
		"plugin_name"	"ff2r_control_abilities"
	}

	"sound_dive_arm"
	{
		"weapons/sentry_spot.wav"	""
	}
	
	"rage_time_stop"	// Time stands still for enemies, projectiles and buildings. Use "rage_overlay" for a look
	{
		"slot"			"0"			// Ability slot
		"duration"		"4.0"		// Duration
		"distance"		"0.0"		// How near they have to be (0=Everywhere)
		"enemies"		"true"		// If to stop enemies
		"allies"		"false"		// If to stop allies
		"projectiles"	"true"		// If to stop projectiles, also those that are fired in the meantime
		"buildings"		"true"		// If to stop buildings
		"conditions"	""			// Players with any of these conditions aren't stopped
		"damage"		"later"		// What happens to damage on stopped players: "later" (all of it at the end), "none" or "normal"
		"max damage"	"0.0"		// Most damage a player can get at the end (0=No limit)
		"turn"			"false"		// If projectiles fly to where the boss looks at the end, and are on the boss's side
		"low"			"10"		// Lowest slot to activate at the end. If left blank, "high" is used
		"high"			"10"		// Highest slot to activate at the end. If left blank, "low" is used
		
		"plugin_name"	"ff2r_control_abilities"
	}

	"sound_time_stop"
	{
		"misc/halloween/strongman_bell_01.wav"	""
	}

	"sound_time_start"
	{
		"misc/halloween/clock_tick.wav"	""
	}
	
	"rage_drown"	// Enemies can't breathe, as if they are under water
	{
		"slot"			"0"			// Ability slot
		"duration"		"15.0"		// Duration
		"boss"			"false"		// If to affect the boss
		"target"		"false"		// If to affect the target
		"enemies"		"true"		// If to affect enemies
		"allies"		"false"		// If to affect allies
		"distance"		"1000.0"	// Max distance of enemies and allies
		
		"plugin_name"	"ff2r_control_abilities"
	}
	
	"rage_friendly_fire"	// Everyone can hurt their own teammates for a while
	{
		"slot"			"0"			// Ability slot
		"duration"		"10.0"		// Duration
		
		"plugin_name"	"ff2r_control_abilities"
	}
	
	"rage_prop"	// Puts a prop where players are. With "rage_hold" and "hide", it looks as if they turned into it
	{
		"slot"			"0"											// Ability slot
		"model"			"models/props_gameplay/resupply_locker.mdl"	// Model. With "player", it is an image of the player, in the same pose
		"duration"		"5.0"										// Duration
		"scale"			"1.0"										// Size
		"skin"			"0"											// Number of the skin
		"animation"		""											// Animation it plays
		"animation air"	""											// Animation when the player is in midair. If left blank, "animation" is used
		"height"		"0.0"										// How far above their feet
		"color"			"255 ; 255 ; 255 ; 255"						// Red ; Green ; Blue ; Alpha
		"particle"		""											// Particle effect at the prop
		"follow"		"false"										// If the prop moves along
		"hide"			"false"										// If the players can't be seen meanwhile
		"boss"			"false"										// If to affect the boss
		"target"		"false"										// If to affect the target
		"enemies"		"true"										// If to affect enemies
		"allies"		"false"										// If to affect allies
		"distance"		"800.0"										// Max distance of enemies and allies
		
		"plugin_name"	"ff2r_control_abilities"
	}

	"sound_prop"
	{
		"ui/item_mtp_drop.wav"	""
	}
	
	"special_water_arena"	// The whole map is under water, and everyone swims
	{
		"overlay"		"effects/water_warp"	// Picture over everyone's screen
		"sound"			""			// Sound loop for the boss's team, who don't hear the game's own
		"sound interval"	"4.75"	// Time between the loops
		"pyro secondary"	"1.75"	// Damage of Pyros with their secondary weapon, multiplies it. Fire doesn't work in water
		"pyro melee"	"1.5"		// Damage of Pyros with their melee weapon, multiplies it
		"minicrits"		"true"		// If the rocket launchers of Soldiers do mini-crits
		"no minicrits"	"237 ; 441"	// Item definition indexes of launchers that don't
		"replace"		"true"		// If flare guns, jet packs and bows, which don't work in water, become shotguns and sniper rifles
		"sandvich"		"300"		// Health from a Sandvich
		"chocolate"		"100"		// Health from a Dalokohs Bar, up to 50 more than the full health
		
		"plugin_name"	"ff2r_control_abilities"
	}
	
	"rage_daze"	// Stuns players for exactly this long
	{
		"slot"			"0"			// Ability slot
		"duration"		"3.0"		// Duration
		"slowdown"		"0.34"		// How much slower they walk, 1.0 for not at all
		"flags"			"98"		// Stun flags
		// 1: Slows movement
		// 2: Bonk stun, with stars
		// 4: Limits movement
		// 8: Cheer sound
		// 32: No sound or effect
		// 64: Third person view and no weapon
		// 128: Ghost effect
		// 256: Stun sound
		"uber"			"false"		// If it works on players with ÜberCharge
		"particle"		"yikes_fx"	// Particle effect over their heads
		"target"		"true"		// If to stun the target
		"enemies"		"false"		// If to stun enemies
		"allies"		"false"		// If to stun allies
		"distance"		""			// Max distance of enemies and allies
		
		"plugin_name"	"ff2r_control_abilities"
	}
*/

#include <sourcemod>
#include <sdkhooks>
#include <sdktools>
#include <tf2_stocks>
#include <cfgmap>
#undef REQUIRE_EXTENSIONS
#tryinclude <tf2items>
#undef REQUIRE_PLUGIN
#include <ff2r>

#pragma semicolon 1
#pragma newdecls required

#define WEIGHTLESS	0.0011	// The game takes zero for normal, and "rage_gravity" uses 0.001
#define PLUGIN_VERSION	"Custom"

#define MAXTF2PLAYERS	MAXPLAYERS+1

#include "freak_fortress_2/aim.sp"
#include "freak_fortress_2/parts.sp"
#include "freak_fortress_2/subplugin.sp"
#include "freak_fortress_2/tf2tools.sp"

int BossLife[MAXTF2PLAYERS];	// Changes whenever a boss is removed, so old timers can tell
Handle HoldTimer[MAXTF2PLAYERS];

int ColorBy[MAXTF2PLAYERS];
Handle ColorTimer[MAXTF2PLAYERS];

int DizzyBy[MAXTF2PLAYERS];
int DizzyLife[MAXTF2PLAYERS];	// Counts up, so an old timer stops when a new one starts

int BeamSprite;

char GrabAbility[MAXTF2PLAYERS][64];
int GrabHolds[MAXTF2PLAYERS];
int GrabThrows[MAXTF2PLAYERS];
int GrabTarget[MAXTF2PLAYERS];	// User id
int GrabButtons[MAXTF2PLAYERS];
float GrabTextAt[MAXTF2PLAYERS];

Handle WeightlessTimer[MAXTF2PLAYERS];
float GravityBefore[MAXTF2PLAYERS];	// Before "rage_pull" or "rage_abduct" took it away

int PropRef[MAXTF2PLAYERS] = {INVALID_ENT_REFERENCE, ...};
Handle PropTimer[MAXTF2PLAYERS];

enum struct AbductBeam
{
	int Boss;
	int Life;
	float Until;
	float Pos[3];
	char Ability[64];
}
ArrayList AbductBeams;
Handle AbductTimer;
bool Abducted[MAXTF2PLAYERS];
float AbductHurtAt[MAXTF2PLAYERS];

float ScrambleUntil[MAXTF2PLAYERS];
float ScrambleChance[MAXTF2PLAYERS];

float CharmUntil[MAXTF2PLAYERS];
int CharmBy[MAXTF2PLAYERS];	// Userid of the boss
bool CharmWalk[MAXTF2PLAYERS];
bool CharmFree[MAXTF2PLAYERS];

#define FREEZE_KEYS		(IN_ATTACK|IN_ATTACK2|IN_JUMP|IN_FORWARD|IN_BACK|IN_MOVELEFT|IN_MOVERIGHT)

#define BREAK_MELEE		(1 << 0)
#define BREAK_FIRE		(1 << 1)
#define BREAK_WATER		(1 << 2)
#define BREAK_BLAST		(1 << 3)
#define BREAK_UBER		(1 << 4)

enum
{
	Food_Sandvich = 0,
	Food_Chocolate,
	Food_Bonk,
	Food_Cola
}

int FrozenBy[MAXTF2PLAYERS];	// The boss that froze this player, 0 if not frozen
float FrozenSince[MAXTF2PLAYERS];
float FrozenUntil[MAXTF2PLAYERS];
int FrozenRef[MAXTF2PLAYERS] = { INVALID_ENT_REFERENCE, ... };
bool FrozenHasModel[MAXTF2PLAYERS];
bool FrozenLanded[MAXTF2PLAYERS];
int FrozenBreaks[MAXTF2PLAYERS];
int FrozenPresses[MAXTF2PLAYERS];
int FrozenKeys[MAXTF2PLAYERS];

float ReversedUntil[MAXTF2PLAYERS];

float WaterSoundAt[MAXTF2PLAYERS];

int WaterBoss;	// Userid of the boss with a water arena
int WaterLife;
float WaterAt;
bool WaterReady[MAXTF2PLAYERS];
bool WaterOnlyMoves[MAXTF2PLAYERS];	// Swims without the condition that the others have
float WaterMovesUntil[MAXTF2PLAYERS];
bool WaterMinicrits[MAXTF2PLAYERS];
int WaterButtons[MAXTF2PLAYERS];
float DryUntil[MAXTF2PLAYERS];
int FoodKind[MAXTF2PLAYERS];
int FoodTicks[MAXTF2PLAYERS];
float FoodSince[MAXTF2PLAYERS];
float FoodReadyAt[MAXTF2PLAYERS];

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

int TrappedCount[MAXTF2PLAYERS];
bool TrapHurts;

int StopBy;	// Boss who stopped the time, 0 when it goes on
int StopLife;
float StopUntil;
char StopAbility[64];
bool Stopped[MAXTF2PLAYERS];
MoveType StoppedMove[MAXTF2PLAYERS];
float StoppedVel[MAXTF2PLAYERS][3];
float StoredDamage[MAXTF2PLAYERS];
int StoredBy[MAXTF2PLAYERS];
int StoredType[MAXTF2PLAYERS];
ArrayList StoppedThings;	// Reference, move type, velocity

float DrownUntil[MAXTF2PLAYERS];

ConVar CvarFriendlyFire;
Handle FriendlyTimer;

public Plugin myinfo =
{
	name		=	"Freak Fortress 2: Rewrite - Control Abilities",
	author		=	"Autismobox",
	description	=	"Parts that take control away from players",
	version		=	PLUGIN_VERSION,
	url			=	"https://github.com/Autismobox-TF2/Freak-Fortress-2-Rewrite"
};

public void OnPluginStart()
{
	SyncText = CreateHudSynchronizer();
	
	PickupList = new ArrayList(sizeof(Pickup));
	TrapList = new ArrayList(sizeof(Trap));
	
	static const char Packs[][] = { "item_healthkit_small", "item_healthkit_medium", "item_healthkit_full", "item_ammopack_small" };

	StoppedThings = new ArrayList(5);
	CvarFriendlyFire = FindConVar("mp_friendlyfire");

	HookEvent("player_death", OnPlayerDeath);
	HookEvent("player_death", OnFrozenDeath);
	HookEvent("player_spawn", OnPlayerSpawn);
	HookEvent("teamplay_round_start", OnRoundStart, EventHookMode_PostNoCopy);
	HookEvent("player_death", OnSwallowedDeath);
	HookEvent("object_deflected", OnAirblast);
	HookEvent("teamplay_round_win", OnRoundEnd, EventHookMode_PostNoCopy);
	HookEvent("teamplay_round_start", OnRoundEnd, EventHookMode_PostNoCopy);

	TF2Tools_PluginStart();

	for(int client = 1; client <= MaxClients; client++)
	{
		if(IsClientInGame(client))
			OnClientPutInServer(client);
	}

	for(int i; i < sizeof(Packs); i++)
	{
		HookEntityOutput(Packs[i], "OnPlayerTouch", OnPickup);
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
	for(int client = 1; client <= MaxClients; client++)
	{
		if(IsClientInGame(client))
		{
			ReleaseHold(client);
			UndoChanges(client);
			NormalGravity(client);
			
			if(GetSpecialGravity(client) != 1.0)
				SetEntityGravity(client, 1.0);
			
			if(HasSpecialColor(client))
				SetColor(client, 255, 255, 255, 255);
		}
	}

	StartTime();
	EndFriendlyFire();
	for(int client = 1; client <= MaxClients; client++)
	{
		if(IsClientInGame(client) && FF2R_GetBossData(client))
			FF2R_OnBossRemoved(client);
	}
}

public void OnMapStart()
{
	BeamSprite = PrecacheModel("materials/sprites/laserbeam.vmt");

	StopBy = 0;
	StoppedThings.Clear();
	PrecacheSound("weapons/flame_thrower_dg_loop.wav");
	PrecacheSound("weapons/flame_thrower_end.wav");
	PrecacheSound("player/spy_uncloak_feigndeath.wav");
	PrecacheSound("items/pumpkin_explode3.wav");
}

public void OnMapEnd()
{
	delete AbductBeams;
	delete AbductTimer;
	
	// The clock starts over on the next map
	WaterAt = 0.0;
	for(int client = 1; client <= MaxClients; client++)
	{
		AbductHurtAt[client] = 0.0;
		delete HoldTimer[client];
		ForgetChanges(client);
		ScrambleUntil[client] = 0.0;
		Abducted[client] = false;
		CharmUntil[client] = 0.0;
		delete WeightlessTimer[client];
	}

	WaterBoss = 0;
	
	for(int client = 1; client <= MaxClients; client++)
	{
		WaterReady[client] = false;
		WaterMovesUntil[client] = 0.0;
		DryUntil[client] = 0.0;
		FoodSince[client] = 0.0;
		FoodReadyAt[client] = 0.0;
		FrozenBy[client] = 0;
		FrozenRef[client] = INVALID_ENT_REFERENCE;
		ReversedUntil[client] = 0.0;
	}

	PickupList.Clear();
	TrapList.Clear();
	for(int client = 1; client <= MaxClients; client++)
	{
		ForgetClient(client);
	}
}

public void OnClientPutInServer(int client)
{
	SDKHook(client, SDKHook_OnTakeDamage, WaterTakeDamage);

	SDKHook(client, SDKHook_OnTakeDamagePost, PlayerTakeDamagePost);
	SDKHook(client, SDKHook_PreThink, PlayerPreThink);
	
	WaterReady[client] = false;
	WaterMovesUntil[client] = 0.0;
	DryUntil[client] = 0.0;
	FoodSince[client] = 0.0;
	FoodReadyAt[client] = 0.0;

	SDKHook(client, SDKHook_OnTakeDamage, PlayerTakeDamage);
	SDKHook(client, SDKHook_OnTakeDamageAlive, PlayerTakeDamageAlive);

	SDKHook(client, SDKHook_OnTakeDamageAlive, StoppedTakeDamage);
}

public void OnClientDisconnect(int client)
{
	RemoveProp(client);
	delete HoldTimer[client];
	ForgetChanges(client);
	ScrambleUntil[client] = 0.0;
	Abducted[client] = false;
	CharmUntil[client] = 0.0;
	delete WeightlessTimer[client];

	Unfreeze(client);
	ReversedUntil[client] = 0.0;

	for(int target = 1; target <= MaxClients; target++)
	{
		if(SwallowedBy[target] == client && target != client)
			SpitOut(target);
	}
	
	ForgetClient(client);

	if(StopBy == client)
		StartTime();
	
	Stopped[client] = false;
	StoredDamage[client] = 0.0;
	DrownUntil[client] = 0.0;
}

void OnRoundStart(Event event, const char[] name, bool dontBroadcast)
{
	ClearAll();
}

public void FF2R_OnBossCreated(int client, BossData cfg, bool setup)
{
	if(GetSpecialGravity(client) != 1.0)
		SetEntityGravity(client, GetSpecialGravity(client));

	WaterSoundAt[client] = 0.0;

	if(cfg.GetAbility("special_water_arena").IsMyPlugin())
	{
		WaterBoss = GetClientUserId(client);
		WaterLife = BossLife[client];
	}

	HasLateKill[client] = cfg.GetAbility("special_late_kill").IsMyPlugin();
}

public void FF2R_OnBossRemoved(int client)
{
	if(HasSpecialColor(client))
		SetColor(client, 255, 255, 255, 255);
	
	BossLife[client]++;
	EndGrab(client);
	if(GetSpecialGravity(client) != 1.0)
		SetEntityGravity(client, 1.0);
	ReleaseHold(client);

	if(GetSpecialGravity(client) != 1.0)
		SetEntityGravity(client, 1.0);
	
	for(int target = 1; target <= MaxClients; target++)
	{
		if(!IsClientInGame(target))
			continue;

		if(ColorBy[target] == client || target == client)
			UndoColor(target, target == client);
		
		if(DizzyBy[target] == client || target == client)
			UndoDizzy(target);
	}

	for(int target = 1; target <= MaxClients; target++)
	{
		if(FrozenBy[target] == client || target == client)
			Unfreeze(target);
	}

	HasLateKill[client] = false;

	if(SwallowUntil[client])
		EndSwallow(client);
	
	if(DiveSince[client])
		EndDive(client, false);
	
	for(int target = 1; target <= MaxClients; target++)
	{
		if(DoomedBy[target] == client)
			FinishDoom(target);
	}

	if(StopBy == client)
		StartTime();
}

public void FF2R_OnAbility(int client, const char[] ability, AbilityData cfg)
{
	if(!StrContains(ability, "rage_daze", false))
	{
		Rage_Daze(client, cfg);
		return;
	}
	
	if(!StrContains(ability, "rage_hold", false))
		Rage_Hold(client, cfg);
	else if(!StrContains(ability, "rage_grab", false))
		Rage_Grab(client, ability, cfg);
	else if(!StrContains(ability, "rage_dizzy", false))
		Rage_Dizzy(client, cfg);
	else if(!StrContains(ability, "rage_taunt", false))
		Rage_Taunt(client, ability, cfg);
	else if(!StrContains(ability, "rage_pull", false))
		Rage_Pull(client, cfg);
	else if(!StrContains(ability, "rage_abduct", false))
		Rage_Abduct(client, ability, cfg);
	else if(!StrContains(ability, "rage_scramble", false))
		Rage_Scramble(client, cfg);
	else if(!StrContains(ability, "rage_charm", false))
		Rage_Charm(client, cfg);
	else if(!StrContains(ability, "rage_prop", false))
		Rage_Prop(client, ability, cfg);

	if(!StrContains(ability, "rage_freeze", false))
		Rage_Freeze(client, cfg);
	else if(!StrContains(ability, "rage_reverse", false))
		Rage_Reverse(client, cfg);

	if(!StrContains(ability, "rage_swallow", false))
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
		StartDive(client, ability, cfg);
	else if(!StrContains(ability, "rage_bad_pickups", false))
		Rage_BadPickups(client, cfg);
	else if(!StrContains(ability, "rage_lock_up", false))
		Rage_Trap(client, ability, cfg);

	if(!StrContains(ability, "rage_time_stop", false))
		StopTime(client, ability, cfg);
	else if(!StrContains(ability, "rage_drown", false))
	{
		float until = GetGameTime() + cfg.GetFloat("duration", 15.0);
		int players[MAXTF2PLAYERS];
		for(int group; group < Group_MAX; group++)
		{
			if(!IsChosen(cfg, group, Group_Enemies))
				continue;
			
			int count = GetGroup(client, group, cfg, players);
			for(int i; i < count; i++)
			{
				if(DrownUntil[players[i]] < until)
					DrownUntil[players[i]] = until;
			}
		}
	}
	else if(!StrContains(ability, "rage_friendly_fire", false))
	{
		if(FriendlyTimer || !CvarFriendlyFire.BoolValue)	// Leave it alone when it is always on
		{
			delete FriendlyTimer;
			SetFriendlyFire(true);
			FriendlyTimer = CreateTimer(cfg.GetFloat("duration", 10.0), Timer_FriendlyFire);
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

public Action OnPlayerRunCmd(int client, int &buttons, int &impulse, float vel[3], float angles[3])
{
	if(HoldSwallowed(client, buttons, vel))
		return Plugin_Changed;
	
	bool changed = ReverseKeys(client, buttons, vel);
	if(CharmUntil[client] && Charmed(client, buttons, vel, angles))
		return Plugin_Changed;
	
	if(ScrambleUntil[client])
	{
		if(GetGameTime() > ScrambleUntil[client] || !IsPlayerAlive(client))
			ScrambleUntil[client] = 0.0;
		else if(GetURandomFloat() < ScrambleChance[client])
			return Plugin_Handled;
	}

	return changed ? Plugin_Changed : Plugin_Continue;
}

public void OnPlayerRunCmdPost(int client, int buttons)
{
	if(GrabAbility[client][0])
		CheckGrab(client, buttons);

	if(FrozenBy[client])
		CheckFreeze(client, buttons);

	if(WaterBoss)
		CheckWaterButtons(client, buttons);

	if(DiveSince[client])
		RunDive(client, buttons);
}

void OnPlayerDeath(Event event, const char[] name, bool dontBroadcast)
{
	int client = GetClientOfUserId(event.GetInt("userid"));
	if(client && !(event.GetInt("death_flags") & TF_DEATHFLAG_DEADRINGER))
	{
		ReleaseHold(client);
		UndoChanges(client);
		NormalGravity(client);
		RemoveProp(client);
		CharmUntil[client] = 0.0;
	}
}

void Rage_Hold(int client, ConfigData cfg)
{
	float duration = cfg.GetFloat("duration", 2.0);
	bool attack = cfg.GetBool("attack", false);
	
	int color[4];
	bool rings = GetColor(cfg, color);
	
	int players[MAXTF2PLAYERS];
	for(int group; group < Group_MAX; group++)
	{
		if(!cfg.GetBool(GroupNames[group], group == Group_Boss || group == Group_Target))
			continue;
		
		int count = GetGroup(client, group, cfg, players);
		for(int i; i < count; i++)
		{
			HoldPlayer(players[i], duration, attack);
			FF2R_EmitBossSoundToAll("sound_hold", client, _, players[i], _, SNDLEVEL_TRAFFIC);
			
			if(rings)
				DrawRings(players[i], color, duration);
		}
	}
}

void DrawRings(int client, const int color[4], float duration)
{
	float pos[3];
	GetClientAbsOrigin(client, pos);
	for(int i; i < 3; i++)
	{
		pos[2] += 15.0;
		TE_SetupBeamRingPoint(pos, 45.0, 44.0, BeamSprite, 0, 0, 15, duration, 5.0, 0.0, color, 10, 0);
		TE_SendToAll();
	}
}

void HoldPlayer(int client, float duration, bool attack = false)
{
	delete HoldTimer[client];
	HoldTimer[client] = CreateTimer(duration, Timer_ReleaseHold, client);
	
	SetEntityMoveType(client, MOVETYPE_NONE);
	if(!attack)
		TF2Tools_AddCondition(client, TFCond_FreezeInput, duration);
	
	TeleportEntity(client, NULL_VECTOR, NULL_VECTOR, view_as<float>({0.0, 0.0, 0.0}));
}

Action Timer_ReleaseHold(Handle timer, int client)
{
	HoldTimer[client] = null;
	EndHold(client);
	return Plugin_Continue;
}

void ReleaseHold(int client)
{
	if(HoldTimer[client])
	{
		delete HoldTimer[client];
		EndHold(client);
	}
}

void EndHold(int client)
{
	if(IsClientInGame(client))
	{
		TF2Tools_RemoveCondition(client, TFCond_FreezeInput);
		if(IsPlayerAlive(client) && GetEntityMoveType(client) == MOVETYPE_NONE)
			SetEntityMoveType(client, MOVETYPE_WALK);
	}
}

void Rage_Dizzy(int client, ConfigData cfg)
{
	float duration = cfg.GetFloat("duration", 10.0);
	
	int players[MAXTF2PLAYERS];
	for(int group; group < Group_MAX; group++)
	{
		if(!IsChosen(cfg, group, Group_Enemies))
			continue;
		
		int count = GetGroup(client, group, cfg, players);
		for(int i; i < count; i++)
		{
			int target = players[i];
			DizzyBy[target] = client;
			
			DataPack pack;
			CreateDataTimer(0.1, Timer_Dizzy, pack, TIMER_FLAG_NO_MAPCHANGE|TIMER_REPEAT);
			pack.WriteCell(target);
			pack.WriteCell(++DizzyLife[target]);
			pack.WriteFloat(GetGameTime() + duration);
			pack.WriteFloat(cfg.GetFloat("sway", 42.0));
			pack.WriteFloat(cfg.GetFloat("tilt"));
			pack.WriteCell(cfg.GetBool("aim", true));
			pack.WriteCell(cfg.GetInt("fov", 160));
			pack.WriteCell(cfg.GetBool("flash", true));
			pack.WriteCell(0);
		}
	}
}

Action Timer_Dizzy(Handle timer, DataPack pack)
{
	pack.Reset();
	int client = pack.ReadCell();
	if(pack.ReadCell() != DizzyLife[client])
		return Plugin_Stop;
	
	if(pack.ReadFloat() < GetGameTime())
	{
		UndoDizzy(client);
		return Plugin_Stop;
	}
	
	float sway = pack.ReadFloat();
	float tilt = pack.ReadFloat();
	bool aim = pack.ReadCell();
	int fov = pack.ReadCell();
	bool flash = pack.ReadCell();
	
	DataPackPos at = pack.Position;
	int tick = pack.ReadCell();
	pack.Position = at;
	pack.WriteCell(tick + 1);
	
	// Once around in 5.6 seconds
	float ang[3];
	float time = DegToRad(tick * 360.0 / 56.0);
	GetClientEyeAngles(client, ang);
	ang[2] = tilt + Sine(time) * sway;
	if(aim)
	{
		ang[0] = Sine(time + 2.36) * sway;
		ang[1] = Cosine(time) * sway;
	}
	TeleportEntity(client, NULL_VECTOR, ang, NULL_VECTOR);
	
	if(fov > 0)
		SetEntProp(client, Prop_Send, "m_iFOV", fov);
	
	if(flash && !(tick % 5))
		FadeScreen(client, 0.3, GetURandomInt() % 256, GetURandomInt() % 256, GetURandomInt() % 256, 100);
	
	return Plugin_Continue;
}

void UndoDizzy(int client)
{
	if(DizzyBy[client])
	{
		DizzyBy[client] = 0;
		DizzyLife[client]++;
		
		float ang[3];
		GetClientEyeAngles(client, ang);
		ang[2] = 0.0;
		TeleportEntity(client, NULL_VECTOR, ang, NULL_VECTOR);
		SetEntProp(client, Prop_Send, "m_iFOV", 0);	// Back to what the player uses
	}
}

void FadeScreen(int client, float duration, int red, int green, int blue, int alpha)
{
	BfWrite message = view_as<BfWrite>(StartMessageOne("Fade", client));
	if(message)
	{
		message.WriteShort(RoundFloat(duration * 512.0));
		message.WriteShort(0);
		message.WriteShort(0x0001|0x0010);	// Fade away, and replace the last one
		message.WriteByte(red);
		message.WriteByte(green);
		message.WriteByte(blue);
		message.WriteByte(alpha);
		EndMessage();
	}
}

// The gravity a player has when nothing is changing it
float GetSpecialGravity(int client)
{
	BossData boss = FF2R_GetBossData(client);
	if(boss)
	{
		AbilityData cfg = boss.GetAbility("special_gravity");	// From ff2r_movement_abilities
		if(cfg)
			return cfg.GetFloat("gravity", 1.0);
	}
	return 1.0;
}

Action Timer_UndoColor(Handle timer, int client)
{
	ColorTimer[client] = null;
	UndoColor(client);
	return Plugin_Continue;
}

void UndoColor(int client, bool removed = false)
{
	if(ColorBy[client])
	{
		ColorBy[client] = 0;
		delete ColorTimer[client];
		
		int color[4] = { 255, 255, 255, 255 };
		if(!removed && HasSpecialColor(client))
			GetColor(FF2R_GetBossData(client).GetAbility("special_color"), color);
		
		SetColor(client, color[0], color[1], color[2], color[3]);
	}
}

bool HasSpecialColor(int client)
{
	BossData boss = FF2R_GetBossData(client);
	return boss && boss.GetAbility("special_color");	// From ff2r_effect_abilities
}

void SetColor(int client, int red, int green, int blue, int alpha)
{
	RenderMode mode = alpha == 255 ? RENDER_NORMAL : RENDER_TRANSCOLOR;
	SetEntityRenderMode(client, mode);
	SetEntityRenderColor(client, red, green, blue, alpha);
	
	// Weapons and cosmetics only fade along, they keep their own color
	int length = GetEntPropArraySize(client, Prop_Send, "m_hMyWeapons");
	for(int i; i < length; i++)
	{
		int weapon = GetEntPropEnt(client, Prop_Send, "m_hMyWeapons", i);
		if(weapon > MaxClients)
			SetAlpha(weapon, alpha);
	}
	
	int entity = MaxClients + 1;
	while((entity = FindEntityByClassname(entity, "tf_wearable*")) != -1)
	{
		if(GetEntPropEnt(entity, Prop_Send, "m_hOwnerEntity") == client)
			SetAlpha(entity, alpha);
	}
}

void SetAlpha(int entity, int alpha)
{
	int red, green, blue, old;
	GetEntityRenderColor(entity, red, green, blue, old);
	if(!old)
		return;	// Weapons hidden by their config stay hidden
	
	if(alpha < 1)
		alpha = 1;	// Looks the same as 0, but can be told apart when it ends
	
	if(old == alpha)
		return;
	
	SetEntityRenderMode(entity, alpha == 255 ? RENDER_NORMAL : RENDER_TRANSCOLOR);
	SetEntityRenderColor(entity, red, green, blue, alpha);
}

void Rage_Taunt(int client, const char[] ability, ConfigData cfg)
{
	int count = cfg.GetInt("repeat");
	if(count > 0)
	{
		DataPack pack;
		CreateDataTimer(cfg.GetFloat("interval", 3.0), Timer_RepeatTaunt, pack, TIMER_FLAG_NO_MAPCHANGE|TIMER_REPEAT);
		pack.WriteCell(GetClientUserId(client));
		pack.WriteCell(BossLife[client]);
		pack.WriteString(ability);
		pack.WriteCell(count);
	}
	
	DoTaunt(client, cfg);
}

Action Timer_RepeatTaunt(Handle timer, DataPack pack)
{
	pack.Reset();
	int client = GetClientOfUserId(pack.ReadCell());
	if(!client || pack.ReadCell() != BossLife[client] || !IsPlayerAlive(client))
		return Plugin_Stop;
	
	char ability[64];
	pack.ReadString(ability, sizeof(ability));
	
	BossData boss = FF2R_GetBossData(client);
	AbilityData cfg;
	if(boss)
		cfg = boss.GetAbility(ability);
	
	if(!cfg)
		return Plugin_Stop;
	
	DataPackPos position = pack.Position;
	int left = pack.ReadCell() - 1;
	DoTaunt(client, cfg);
	if(left < 1)
		return Plugin_Stop;
	
	pack.Position = position;
	pack.WriteCell(left);
	return Plugin_Continue;
}

void DoTaunt(int client, ConfigData cfg)
{
	bool uber = cfg.GetBool("through uber", false);
	bool thriller = cfg.GetBool("thriller", false);
	
	int players[MAXTF2PLAYERS];
	for(int group; group < Group_MAX; group++)
	{
		if(!IsChosen(cfg, group, Group_Enemies))
			continue;
		
		int count = GetGroup(client, group, cfg, players);
		for(int i; i < count; i++)
		{
			if(!uber && TF2_IsPlayerInCondition(players[i], TFCond_Ubercharged))
				continue;
			
			if(thriller)
			{
				TF2Tools_RemoveCondition(players[i], TFCond_Taunting);
				TF2Tools_AddCondition(players[i], TFCond_HalloweenThriller, 3.0);
			}
			
			FakeClientCommand(players[i], "taunt");
		}
	}
}

void UndoChanges(int client)
{
	UndoColor(client);
	UndoDizzy(client);
}

// For players who are leaving
void ForgetChanges(int client)
{
	ColorBy[client] = 0;
	DizzyBy[client] = 0;
	DizzyLife[client]++;
	delete ColorTimer[client];
}

// From -180 to 180
float AngleBetween(float to, float from)
{
	float angle = to - from;
	while(angle > 180.0)
		angle -= 360.0;
	
	while(angle < -180.0)
		angle += 360.0;
	
	return angle;
}

void KillAfter(int entity, float time)
{
	char buffer[64];
	FormatEx(buffer, sizeof(buffer), "OnUser1 !self:Kill::%.1f:1", time);
	SetVariantString(buffer);
	AcceptEntityInput(entity, "AddOutput");
	AcceptEntityInput(entity, "FireUser1");
}

void Rage_Pull(int client, ConfigData cfg)
{
	float multiply = cfg.GetFloat("multiply", 1.5);
	float speed = cfg.GetFloat("speed");
	float upward = cfg.GetFloat("upward", 300.0);
	float weightless = cfg.GetFloat("weightless", 0.25);
	
	char beam[PLATFORM_MAX_PATH];
	int sprite = cfg.GetString("beam", beam, sizeof(beam)) ? PrecacheModel(beam) : 0;
	
	float pos1[3], pos2[3], vel[3];
	GetClientAbsOrigin(client, pos1);
	
	int players[MAXTF2PLAYERS];
	for(int group = Group_Target; group < Group_MAX; group++)
	{
		if(!IsChosen(cfg, group, Group_Target))
			continue;
		
		int count = GetGroup(client, group, cfg, players);
		for(int i; i < count; i++)
		{
			int target = players[i];
			GetClientAbsOrigin(target, pos2);
			SubtractVectors(pos1, pos2, vel);
			float distance = GetVectorLength(vel);
			ScaleVector(vel, multiply + (distance > 1.0 ? speed / distance : 0.0));
			vel[2] += upward;
			
			SetEntPropEnt(target, Prop_Send, "m_hGroundEntity", -1);
			TeleportEntity(target, _, _, vel);
			
			if(weightless > 0.0)
			{
				TakeGravity(target);
				delete WeightlessTimer[target];
				WeightlessTimer[target] = CreateTimer(weightless, Timer_NormalGravity, target);
			}
			
			if(sprite)
			{
				float start[3];
				start = pos1;
				start[2] += 50.0;
				pos2[2] += 40.0;
				TE_SetupBeamPoints(start, pos2, sprite, 0, 0, 3, 0.25, 7.5, 7.5, 1, 5.0, {255, 255, 255, 255}, 0);
				TE_SendToAll();
			}
		}
	}
}

Action Timer_NormalGravity(Handle timer, int client)
{
	WeightlessTimer[client] = null;
	if(!Abducted[client])
		ReturnGravity(client);
	
	return Plugin_Continue;
}

void NormalGravity(int client)
{
	if(WeightlessTimer[client] || Abducted[client])
	{
		delete WeightlessTimer[client];
		Abducted[client] = false;
		ReturnGravity(client);
	}
}

void TakeGravity(int client)
{
	float gravity = GetEntityGravity(client);
	if(gravity == WEIGHTLESS)
		return;
	
	GravityBefore[client] = gravity;
	SetEntityGravity(client, WEIGHTLESS);
}

// Leaves it alone when something else changed the gravity in the meantime, such as "rage_gravity"
void ReturnGravity(int client)
{
	if(GetEntityGravity(client) == WEIGHTLESS)
		SetEntityGravity(client, GravityBefore[client] > 0.0 ? GravityBefore[client] : GetSpecialGravity(client));
}

void Rage_Abduct(int client, const char[] ability, ConfigData cfg)
{
	DataPack pack;
	CreateDataTimer(cfg.GetFloat("interval", 0.25), Timer_AbductBeam, pack, TIMER_FLAG_NO_MAPCHANGE|TIMER_REPEAT);
	pack.WriteCell(GetClientUserId(client));
	pack.WriteCell(BossLife[client]);
	pack.WriteString(ability);
	pack.WriteCell(cfg.GetInt("count", 15));
}

Action Timer_AbductBeam(Handle timer, DataPack pack)
{
	pack.Reset();
	int client = GetClientOfUserId(pack.ReadCell());
	if(!client || pack.ReadCell() != BossLife[client] || !IsPlayerAlive(client))
		return Plugin_Stop;
	
	AbductBeam beam;
	pack.ReadString(beam.Ability, sizeof(beam.Ability));
	
	BossData boss = FF2R_GetBossData(client);
	AbilityData cfg;
	if(boss)
		cfg = boss.GetAbility(beam.Ability);
	
	if(!cfg)
		return Plugin_Stop;
	
	DataPackPos position = pack.Position;
	int left = pack.ReadCell() - 1;
	pack.Position = position;
	pack.WriteCell(left);
	
	float distance = cfg.GetFloat("distance", 600.0);
	GetClientAbsOrigin(client, beam.Pos);
	beam.Pos[0] += GetRandomFloat(-distance, distance);
	beam.Pos[1] += GetRandomFloat(-distance, distance);
	beam.Pos[2] += 40.0;
	
	TR_TraceRayFilter(beam.Pos, view_as<float>({90.0, 0.0, 0.0}), MASK_SOLID, RayType_Infinite, TraceRay_NoPlayers);
	if(TR_DidHit())
		TR_GetEndPosition(beam.Pos);
	
	beam.Boss = client;
	beam.Life = BossLife[client];
	beam.Until = GetGameTime() + cfg.GetFloat("duration", 8.0);
	
	if(!AbductBeams)
		AbductBeams = new ArrayList(sizeof(AbductBeam));
	
	AbductBeams.PushArray(beam);
	if(!AbductTimer)
		AbductTimer = CreateTimer(0.1, Timer_Abduct, _, TIMER_REPEAT);
	
	char particle[64];
	cfg.GetString("particle", particle, sizeof(particle), "teleported_mvm_bot");
	int entity = CreateEntityByName("info_particle_system");
	if(entity != -1)
	{
		TeleportEntity(entity, beam.Pos);
		DispatchKeyValue(entity, "effect_name", particle);
		DispatchSpawn(entity);
		ActivateEntity(entity);
		AcceptEntityInput(entity, "Start");
		KillAfter(entity, cfg.GetFloat("duration", 8.0));
		FF2R_EmitBossSoundToAll("sound_abduct", client, _, entity, _, SNDLEVEL_TRAFFIC);
	}
	
	return left > 0 ? Plugin_Continue : Plugin_Stop;
}

Action Timer_Abduct(Handle timer)
{
	float time = GetGameTime();
	bool lifted[MAXTF2PLAYERS];
	
	for(int i = AbductBeams.Length - 1; i >= 0; i--)
	{
		AbductBeam beam;
		AbductBeams.GetArray(i, beam);
		int boss = beam.Boss;
		
		AbilityData cfg;
		if(time < beam.Until && beam.Life == BossLife[boss] && IsClientInGame(boss) && IsPlayerAlive(boss) && FF2R_GetBossData(boss))
			cfg = FF2R_GetBossData(boss).GetAbility(beam.Ability);
		
		if(!cfg)
		{
			AbductBeams.Erase(i);
			continue;
		}
		
		float width = cfg.GetFloat("width", 100.0) / 2.0 + 24.0;	// Half a player too
		float height = cfg.GetFloat("height", 1000.0);
		float speed = cfg.GetFloat("speed", 30.0);
		int team = GetClientTeam(boss);
		
		for(int client = 1; client <= MaxClients; client++)
		{
			if(lifted[client] || !IsClientInGame(client) || !IsPlayerAlive(client) || GetClientTeam(client) == team)
				continue;
			
			float pos[3];
			GetClientAbsOrigin(client, pos);
			float up = pos[2] - beam.Pos[2];
			if(FloatAbs(pos[0] - beam.Pos[0]) > width || FloatAbs(pos[1] - beam.Pos[1]) > width || up < -72.0 || up > height)
				continue;
			
			lifted[client] = true;
			Abducted[client] = true;
			TakeGravity(client);
			
			// Players stick to the ground below 250
			float vel[3];
			vel[2] = (GetEntityFlags(client) & FL_ONGROUND) ? 300.0 : speed;
			TeleportEntity(client, _, _, vel);
			
			if(AbductHurtAt[client] > time)
				continue;
			
			AbductHurtAt[client] = time + 1.0;
			float stun = cfg.GetFloat("stun", 2.0);
			if(stun > 0.0)
				TF2_StunPlayer(client, stun, 0.0, TF_STUNFLAG_BONKSTUCK|TF_STUNFLAG_NOSOUNDOREFFECT, boss);
			
			float part = up > 0.0 ? up / height : 0.0;
			float kill = cfg.GetFloat("kill", 0.95);
			float damage = (kill > 0.0 && part >= kill) ? 9001.0 : cfg.GetFloat("damage", 12.0) * part;
			if(damage > 0.0)
				SDKHooks_TakeDamage(client, boss, boss, damage, DMG_SHOCK|DMG_PREVENT_PHYSICS_FORCE);
		}
	}
	
	for(int client = 1; client <= MaxClients; client++)
	{
		if(Abducted[client] && !lifted[client])
		{
			Abducted[client] = false;
			if(IsClientInGame(client) && !WeightlessTimer[client])
				ReturnGravity(client);
		}
	}
	
	if(AbductBeams.Length)
		return Plugin_Continue;
	
	AbductTimer = null;
	return Plugin_Stop;
}

void Rage_Scramble(int client, ConfigData cfg)
{
	float until = GetGameTime() + cfg.GetFloat("duration", 8.0);
	float chance = cfg.GetFloat("chance", 0.5);
	
	int players[MAXTF2PLAYERS];
	for(int group = Group_Target; group < Group_MAX; group++)
	{
		if(!IsChosen(cfg, group, Group_Enemies))
			continue;
		
		int count = GetGroup(client, group, cfg, players);
		for(int i; i < count; i++)
		{
			ScrambleUntil[players[i]] = until;
			ScrambleChance[players[i]] = chance;
		}
	}
}

void Rage_Charm(int client, ConfigData cfg)
{
	float until = GetGameTime() + cfg.GetFloat("duration", 5.0);
	bool walk = cfg.GetBool("walk", true);
	bool free = !walk && cfg.GetBool("free", false);
	
	int players[MAXTF2PLAYERS];
	for(int group = Group_Target; group <= Group_Enemies; group++)
	{
		if(!IsChosen(cfg, group, Group_Enemies))
			continue;
		
		int count = GetGroup(client, group, cfg, players);
		for(int i; i < count; i++)
		{
			CharmUntil[players[i]] = until;
			CharmBy[players[i]] = GetClientUserId(client);
			CharmWalk[players[i]] = walk;
			CharmFree[players[i]] = free;
		}
	}
}

bool Charmed(int client, int &buttons, float vel[3], float angles[3])
{
	int boss = GetClientOfUserId(CharmBy[client]);
	if(!boss || GetGameTime() > CharmUntil[client] || !IsPlayerAlive(client) || !IsPlayerAlive(boss))
	{
		CharmUntil[client] = 0.0;
		return false;
	}
	
	float pos1[3], pos2[3], look[3];
	GetClientEyePosition(client, pos1);
	GetClientEyePosition(boss, pos2);
	SubtractVectors(pos2, pos1, look);
	GetVectorAngles(look, look);
	if(look[0] > 180.0)
		look[0] -= 360.0;
	
	if(FloatAbs(AngleBetween(look[1], angles[1])) > 2.0 || FloatAbs(look[0] - angles[0]) > 2.0)
		TeleportEntity(client, NULL_VECTOR, look, NULL_VECTOR);
	
	angles = look;
	if(CharmFree[client])
		return true;
	
	buttons &= ~(IN_ATTACK|IN_ATTACK2|IN_ATTACK3|IN_JUMP|IN_DUCK|IN_BACK|IN_MOVELEFT|IN_MOVERIGHT);
	vel[1] = 0.0;
	if(CharmWalk[client])
	{
		buttons |= IN_FORWARD;
		vel[0] = 450.0;
	}
	else
	{
		buttons &= ~IN_FORWARD;
		vel[0] = 0.0;
	}
	return true;
}

void Rage_Prop(int client, const char[] ability, ConfigData cfg)
{
	char model[PLATFORM_MAX_PATH], particle[64];
	cfg.GetString("model", model, sizeof(model));
	cfg.GetString("particle", particle, sizeof(particle));
	bool image = StrEqual(model, "player", false);
	if(!image && (!model[0] || !PrecacheModel(model)))
	{
		LogError("[Boss] '%s' is missing 'model', or the file can't be used: '%s'", ability, model);
		return;
	}
	
	float duration = cfg.GetFloat("duration", 5.0);
	bool hide = cfg.GetBool("hide", false);
	
	int color[4];
	bool colored = GetColor(cfg, color);
	
	int players[MAXTF2PLAYERS];
	for(int group; group < Group_MAX; group++)
	{
		if(!IsChosen(cfg, group, Group_Enemies))
			continue;
		
		int count = GetGroup(client, group, cfg, players);
		for(int i; i < count; i++)
		{
			int target = players[i];
			RemoveProp(target);
			
			int prop = CreateEntityByName("prop_dynamic_override");
			if(prop == -1)
				return;
			
			float pos[3], ang[3];
			GetClientAbsOrigin(target, pos);
			GetClientEyeAngles(target, ang);
			ang[0] = 0.0;
			ang[2] = 0.0;
			pos[2] += cfg.GetFloat("height");
			
			int skin = cfg.GetInt("skin");
			float scale = cfg.GetFloat("scale", 1.0);
			if(image)
			{
				GetEntPropString(target, Prop_Send, "m_iszCustomModel", model, sizeof(model));
				if(!model[0])
					GetClientModel(target, model, sizeof(model));
				
				skin = GetClientTeam(target) - 2;
				scale *= GetEntPropFloat(target, Prop_Send, "m_flModelScale");
			}
			
			DispatchKeyValue(prop, "model", model);
			DispatchKeyValue(prop, "solid", "0");
			DispatchKeyValueFloat(prop, "modelscale", scale);
			DispatchSpawn(prop);
			TeleportEntity(prop, pos, ang, NULL_VECTOR);
			SetEntProp(prop, Prop_Send, "m_nSkin", skin);
			if(image)
				SetEntProp(prop, Prop_Send, "m_nSequence", GetEntProp(target, Prop_Send, "m_nSequence"));
			
			if(particle[0])
				FollowParticle(prop, particle);
			
			char animation[64];
			if((!(GetEntityFlags(target) & FL_ONGROUND) && cfg.GetString("animation air", animation, sizeof(animation))) || cfg.GetString("animation", animation, sizeof(animation)))
			{
				SetVariantString(animation);
				AcceptEntityInput(prop, "SetAnimation");
			}
			
			if(colored)
			{
				SetEntityRenderMode(prop, color[3] == 255 ? RENDER_NORMAL : RENDER_TRANSCOLOR);
				SetEntityRenderColor(prop, color[0], color[1], color[2], color[3]);
			}
			
			if(cfg.GetBool("follow", false))
			{
				SetVariantString("!activator");
				AcceptEntityInput(prop, "SetParent", target);
			}
			
			if(hide)
			{
				ColorBy[target] = client;
				delete ColorTimer[target];
				ColorTimer[target] = CreateTimer(duration, Timer_UndoColor, target);
				SetColor(target, 255, 255, 255, 0);
			}
			
			PropRef[target] = EntIndexToEntRef(prop);
			PropTimer[target] = CreateTimer(duration, Timer_RemoveProp, target);
			FF2R_EmitBossSoundToAll("sound_prop", client, _, target, _, SNDLEVEL_TRAFFIC);
		}
	}
}

Action Timer_RemoveProp(Handle timer, int client)
{
	PropTimer[client] = null;
	RemoveProp(client);
	return Plugin_Continue;
}

void RemoveProp(int client)
{
	delete PropTimer[client];
	if(PropRef[client] != INVALID_ENT_REFERENCE)
	{
		int prop = EntRefToEntIndex(PropRef[client]);
		if(prop != INVALID_ENT_REFERENCE)
			RemoveEntity(prop);
		
		PropRef[client] = INVALID_ENT_REFERENCE;
	}
}

void Rage_Grab(int client, const char[] ability, ConfigData cfg)
{
	strcopy(GrabAbility[client], sizeof(GrabAbility[]), ability);
	GrabHolds[client] = cfg.GetInt("holds", 4);
	GrabThrows[client] = cfg.GetInt("throws", 4);
	GrabTarget[client] = 0;
	GrabButtons[client] = GetClientButtons(client);
	GrabTextAt[client] = 0.0;
}

void EndGrab(int client)
{
	GrabAbility[client][0] = 0;
	GrabTarget[client] = 0;
}

void CheckGrab(int client, int buttons)
{
	BossData boss = FF2R_GetBossData(client);
	AbilityData cfg;
	if(boss)
		cfg = boss.GetAbility(GrabAbility[client]);
	
	int target = GetClientOfUserId(GrabTarget[client]);
	if(target && !IsPlayerAlive(target))
		target = 0;
	
	if(!cfg || !IsPlayerAlive(client) || (!target && GrabHolds[client] < 1 && GrabThrows[client] < 1))
	{
		EndGrab(client);
		return;
	}
	
	int pressed = buttons & ~GrabButtons[client];
	GrabButtons[client] = buttons;
	
	int hold = 1 << cfg.GetInt("hold button", 25);
	int push = 1 << cfg.GetInt("throw button", 13);
	bool toss = (pressed & push) && GrabThrows[client] > 0;
	
	if(!target && (toss || ((pressed & hold) && GrabHolds[client] > 0)))
	{
		target = Aim_GetTarget(client, cfg.GetFloat("range", 2000.0), cfg.GetFloat("width", 40.0), GetClientTeam(client));
		if(target && !toss)
		{
			GrabHolds[client]--;
			GrabTextAt[client] = 0.0;
			FF2R_EmitBossSoundToAll("sound_grab_hold", client, _, client, _, SNDLEVEL_NORMAL);
		}
	}
	
	float pos[3], ang[3], dir[3], vel[3];
	GetClientEyePosition(client, pos);
	GetClientEyeAngles(client, ang);
	GetAngleVectors(ang, dir, NULL_VECTOR, NULL_VECTOR);
	
	if(target && toss)
	{
		GrabThrows[client]--;
		GrabTextAt[client] = 0.0;
		
		vel = dir;
		ScaleVector(vel, cfg.GetFloat("speed", 3000.0));
		if(vel[2] < 270.0)
			vel[2] = 270.0;	// Off the ground, or friction stops them
		
		TeleportEntity(target, NULL_VECTOR, NULL_VECTOR, vel);
		FF2R_EmitBossSoundToAll("sound_grab_throw", client, _, client, _, SNDLEVEL_NORMAL);
		
		float damage = cfg.GetFloat("damage", 125.0);
		if(damage > 0.0)
			SDKHooks_TakeDamage(target, client, client, damage, DMG_GENERIC|DMG_PREVENT_PHYSICS_FORCE);
		
		target = 0;
	}
	else if(target && !(buttons & hold))
	{
		target = 0;
	}
	else if(target)
	{
		float where[3];
		ScaleVector(dir, cfg.GetFloat("distance", 300.0));
		AddVectors(pos, dir, pos);
		GetClientAbsOrigin(target, where);
		SubtractVectors(pos, where, vel);
		ScaleVector(vel, 10.0);
		TeleportEntity(target, NULL_VECTOR, NULL_VECTOR, vel);
	}
	
	GrabTarget[client] = target ? GetClientUserId(target) : 0;
	
	float time = GetEngineTime();
	if(time >= GrabTextAt[client])
	{
		GrabTextAt[client] = time + 1.0;
		
		char text[128];
		if(!cfg.GetString("text", text, sizeof(text)))
			text = "Hold: SPECIAL ATTACK (%d)\nThrow: RELOAD (%d)";
		
		char number[12];
		IntToString(GrabHolds[client], number, sizeof(number));
		ReplaceStringEx(text, sizeof(text), "%d", number);
		IntToString(GrabThrows[client], number, sizeof(number));
		ReplaceStringEx(text, sizeof(text), "%d", number);
		ReplaceString(text, sizeof(text), "\\n", "\n");
		PrintHintText(client, "%s", text);
	}
}

void OnPlayerSpawn(Event event, const char[] name, bool dontBroadcast)
{
	int client = GetClientOfUserId(event.GetInt("userid"));
	WaterReady[client] = false;
	WaterMinicrits[client] = false;
	DryUntil[client] = 0.0;
	FoodSince[client] = 0.0;
	FoodReadyAt[client] = 0.0;
}

void OnFrozenDeath(Event event, const char[] name, bool dontBroadcast)
{
	int client = GetClientOfUserId(event.GetInt("userid"));
	if(!client || (event.GetInt("death_flags") & TF_DEATHFLAG_DEADRINGER))
		return;
	
	Unfreeze(client);
	ReversedUntil[client] = 0.0;
}

// Ends everything that is going on
void ClearAll()
{
	for(int client = 1; client <= MaxClients; client++)
	{
		if(IsClientInGame(client))
			Unfreeze(client);
		
		ReversedUntil[client] = 0.0;
	}

	if(WaterBoss)
		EndWater();

	for(int i = PickupList.Length - 1; i >= 0; i--)
	{
		EndPickup(i);
	}
	
	for(int i = TrapList.Length - 1; i >= 0; i--)
	{
		EndTrap(i);
	}

	for(int client = 1; client <= MaxClients; client++)
	{
		if(IsClientInGame(client))
		{
			if(SwallowUntil[client])
				EndSwallow(client);
			
			if(DiveSince[client])
				EndDive(client, false);
		}
		
		DoomedBy[client] = 0;
	}
}

void RemoveRef(int ref)
{
	int entity = EntRefToEntIndex(ref);
	if(entity != INVALID_ENT_REFERENCE)
		RemoveEntity(entity);
}

// The settings of an ability that goes on, or null when the boss is gone
AbilityData GetRunning(int userid, int life, const char[] ability, int &client)
{
	client = GetClientOfUserId(userid);
	if(!client || life != BossLife[client] || !IsPlayerAlive(client))
		return null;
	
	BossData boss = FF2R_GetBossData(client);
	return boss ? boss.GetAbility(ability) : null;
}

public void OnGameFrame()
{
	if(WaterBoss)
		RunWater();

	float time = GetGameTime();
	for(int client = 1; client <= MaxClients; client++)
	{
		if(DoomedBy[client] && time >= DoomedAt[client])
			FinishDoom(client);
		
		if(SwallowUntil[client])
			RunSwallow(client, time);
	}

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

	if(!StopBy)
		return;
	
	if(GetGameTime() >= StopUntil || StopLife != BossLife[StopBy] || !IsClientInGame(StopBy) || !IsPlayerAlive(StopBy))
	{
		StartTime();
		return;
	}
	
	AbilityData cfg = GetStopConfig();
	if(cfg && cfg.GetBool("projectiles", true))
		StopThings("tf_projectile_*", cfg);
}

bool ReverseKeys(int client, int &buttons, float vel[3])
{
	if(ReversedUntil[client] > GetGameTime() && IsPlayerAlive(client))
	{
		vel[0] = -vel[0];
		vel[1] = -vel[1];
		
		int keys = buttons & (IN_FORWARD|IN_BACK|IN_MOVELEFT|IN_MOVERIGHT);
		buttons &= ~keys;
		if(keys & IN_FORWARD)
			buttons |= IN_BACK;
		
		if(keys & IN_BACK)
			buttons |= IN_FORWARD;
		
		if(keys & IN_MOVELEFT)
			buttons |= IN_MOVERIGHT;
		
		if(keys & IN_MOVERIGHT)
			buttons |= IN_MOVELEFT;
		
		return true;
	}
	return false;
}

Action WaterTakeDamage(int victim, int &attacker, int &inflictor, float &damage, int &damagetype, int &weapon, float damageForce[3], float damagePosition[3], int damagecustom)
{
	Action action = Plugin_Continue;
	
	if(WaterBoss)
	{
		int client;
		AbilityData cfg = GetWater(client);
		if(cfg)
		{
			Action water = WaterDamage(victim, cfg, attacker, damage, damagetype, weapon);
			if(water != Plugin_Continue)
				action = water;
		}
	}
	
	return action;
}

void PlayerTakeDamagePost(int victim, int attacker, int inflictor, float damage, int damagetype)
{
	if(FrozenBy[victim])
		HurtFrozen(victim, attacker, damagetype);
}

void Rage_Freeze(int client, ConfigData cfg)
{
	int players[MAXTF2PLAYERS];
	for(int group; group < Group_MAX; group++)
	{
		if(!IsChosen(cfg, group, Group_Target))
			continue;
		
		int count = GetGroup(client, group, cfg, players);
		for(int i; i < count; i++)
		{
			Freeze(client, players[i], cfg);
		}
	}
}

void Freeze(int client, int target, ConfigData cfg)
{
	int breaks = cfg.GetInt("breaks");
	if((breaks & BREAK_UBER) && IsUbered(target))
		return;
	
	float duration = cfg.GetFloat("duration", 7.5);
	if(TF2_GetPlayerClass(target) == TFClass_Medic)
		duration = cfg.GetFloat("medic duration", duration);
	
	float time = GetGameTime();
	bool already = FrozenBy[target] != 0;
	FrozenBy[target] = client;
	FrozenUntil[target] = time + duration;
	FrozenBreaks[target] = breaks;
	FrozenPresses[target] = cfg.GetInt("presses");
	FrozenKeys[target] = GetClientButtons(target);
	if(already)
		return;
	
	FrozenSince[target] = time;
	FrozenLanded[target] = false;
	FrozenHasModel[target] = false;
	FrozenRef[target] = INVALID_ENT_REFERENCE;
	FF2R_EmitBossSoundToAll("sound_freeze", client, _, target, _, SNDLEVEL_TRAFFIC);
	
	char model[PLATFORM_MAX_PATH];
	if(!cfg.GetString("model", model, sizeof(model)) || !PrecacheModel(model))
		return;
	
	int entity = CreateEntityByName("prop_physics_override");
	if(entity == -1)
		return;
	
	float pos[3];
	GetClientAbsOrigin(target, pos);
	DispatchKeyValue(entity, "model", model);
	TeleportEntity(entity, pos);
	DispatchSpawn(entity);
	SetEntityMoveType(entity, MOVETYPE_NONE);
	
	int health = cfg.GetInt("health", 350);
	SetEntProp(entity, Prop_Data, "m_takedamage", health > 0 ? 2 : 0);
	if(health > 0)
	{
		SetEntProp(entity, Prop_Data, "m_iMaxHealth", health);
		SetEntProp(entity, Prop_Data, "m_iHealth", health);
	}
	
	// Bullets hit it, players walk through it
	SetEntProp(entity, Prop_Send, "m_CollisionGroup", 2);
	SetEntityRenderMode(entity, RENDER_TRANSCOLOR);
	SetEntityRenderColor(entity, 255, 255, 255, cfg.GetInt("alpha", 90));
	
	FrozenRef[target] = EntIndexToEntRef(entity);
	FrozenHasModel[target] = true;
}

bool IsUbered(int client)
{
	return TF2_IsPlayerInCondition(client, TFCond_Ubercharged) || TF2_IsPlayerInCondition(client, TFCond_MegaHeal);
}

void CheckFreeze(int client, int buttons)
{
	if(!IsPlayerAlive(client) || FrozenUntil[client] <= GetGameTime()
	 || ((FrozenBreaks[client] & BREAK_UBER) && IsUbered(client))
	 || ((FrozenBreaks[client] & BREAK_WATER) && (GetEntityFlags(client) & FL_INWATER)))
	{
		Unfreeze(client);
		return;
	}
	
	// Someone broke the ice
	int entity = EntRefToEntIndex(FrozenRef[client]);
	if(FrozenHasModel[client] && entity == INVALID_ENT_REFERENCE)
	{
		Unfreeze(client);
		return;
	}
	
	if(!FrozenLanded[client])
	{
		if(GetEntityFlags(client) & FL_ONGROUND)
		{
			FrozenLanded[client] = true;
			SetEntityMoveType(client, MOVETYPE_NONE);
			TeleportEntity(client, NULL_VECTOR, NULL_VECTOR, view_as<float>({0.0, 0.0, 0.0}));
		}
		
		if(entity != INVALID_ENT_REFERENCE)
		{
			float pos[3];
			GetClientAbsOrigin(client, pos);
			TeleportEntity(entity, pos);
		}
	}
	
	if(FrozenPresses[client] > 0)
	{
		int pressed = buttons & ~FrozenKeys[client] & FREEZE_KEYS;
		FrozenKeys[client] = buttons;
		if(pressed)
		{
			SetEntPropVector(client, Prop_Send, "m_vecPunchAngleVel", view_as<float>({25.0, 25.0, 25.0}));
			if(--FrozenPresses[client] <= 0)
				Unfreeze(client);
		}
	}
}

void HurtFrozen(int victim, int attacker, int damagetype)
{
	int breaks = FrozenBreaks[victim];
	bool enemy;
	bool friendly = attacker == victim;
	if(attacker > 0 && attacker <= MaxClients && attacker != victim)
	{
		enemy = GetClientTeam(attacker) != GetClientTeam(victim);
		friendly = !enemy;
	}
	
	// The hit that froze them is not one that frees them
	if(FrozenSince[victim] == GetGameTime())
		return;
	
	if(((breaks & BREAK_MELEE) && enemy && (damagetype & DMG_CLUB))
	 || ((breaks & BREAK_FIRE) && (damagetype & (DMG_BURN|DMG_IGNITE)))
	 || ((breaks & BREAK_BLAST) && friendly && (damagetype & DMG_BLAST)))
	{
		Unfreeze(victim);
	}
}

void Unfreeze(int client)
{
	if(!FrozenBy[client])
		return;
	
	FrozenBy[client] = 0;
	RemoveRef(FrozenRef[client]);
	FrozenRef[client] = INVALID_ENT_REFERENCE;
	
	if(FrozenLanded[client] && IsClientInGame(client) && IsPlayerAlive(client) && GetEntityMoveType(client) == MOVETYPE_NONE)
		SetEntityMoveType(client, MOVETYPE_WALK);
}

void Rage_Reverse(int client, ConfigData cfg)
{
	float until = GetGameTime() + cfg.GetFloat("duration", 5.0);
	int players[MAXTF2PLAYERS];
	for(int group; group < Group_MAX; group++)
	{
		if(!IsChosen(cfg, group, Group_Enemies))
			continue;
		
		int count = GetGroup(client, group, cfg, players);
		for(int i; i < count; i++)
		{
			ReversedUntil[players[i]] = until;
		}
	}
}

void SetOverlay(int client, const char[] overlay)
{
	SetVariantString(overlay);
	AcceptEntityInput(client, "SetScriptOverlayMaterial", client, client);
}

// The settings of the water arena, or null when there is none
AbilityData GetWater(int &client)
{
	return WaterBoss ? GetRunning(WaterBoss, WaterLife, "special_water_arena", client) : null;
}

void EndWater()
{
	WaterBoss = 0;
	for(int client = 1; client <= MaxClients; client++)
	{
		if(!IsClientInGame(client))
			continue;
		
		SetOverlay(client, "");
		TF2_RemoveCondition(client, TFCond_SwimmingCurse);
		StopFood(client);
		if(WaterMinicrits[client])
			TF2_RemoveCondition(client, TFCond_CritCola);
		
		WaterReady[client] = false;
		WaterMinicrits[client] = false;
	}
}

void RunWater()
{
	int client;
	AbilityData cfg = GetWater(client);
	if(!cfg)
	{
		EndWater();
		return;
	}
	
	float time = GetGameTime();
	if(time < WaterAt)
		return;
	
	WaterAt = time + 0.05;
	
	int team = GetClientTeam(client);
	bool engineers;
	for(int target = 1; target <= MaxClients; target++)
	{
		if(IsClientInGame(target) && IsPlayerAlive(target) && GetClientTeam(target) != team && TF2_GetPlayerClass(target) == TFClass_Engineer)
			engineers = true;
	}
	
	char overlay[PLATFORM_MAX_PATH], sound[PLATFORM_MAX_PATH], current[PLATFORM_MAX_PATH];
	cfg.GetString("overlay", overlay, sizeof(overlay));
	if(cfg.GetString("sound", sound, sizeof(sound)))
		PrecacheSound(sound);
	
	for(int target = 1; target <= MaxClients; target++)
	{
		if(!IsClientInGame(target))
			continue;
		
		// Another ability may have used the overlay
		GetEntPropString(target, Prop_Send, "m_szScriptOverlayMaterial", current, sizeof(current));
		if(overlay[0] && !current[0])
			SetOverlay(target, overlay);
		
		if(!IsPlayerAlive(target))
			continue;
		
		bool friendly = GetClientTeam(target) == team;
		if(!WaterReady[target])
		{
			WaterReady[target] = true;
			WaterSoundAt[target] = 0.0;
			if(!friendly && cfg.GetBool("replace", true))
				ReplaceDryWeapon(target);
		}
		
		// Sentry Guns don't shoot at players who swim like the others, so while there are Engineers the boss only gets the movement
		int weapon = GetEntPropEnt(target, Prop_Send, "m_hActiveWeapon");
		char classname[36];
		if(weapon != -1)
			GetEntityClassname(weapon, classname, sizeof(classname));
		
		WaterOnlyMoves[target] = (friendly && engineers) || StrEqual(classname, "tf_weapon_spellbook") || WaterMovesUntil[target] > time;
		if(WaterOnlyMoves[target])
		{
			TF2_RemoveCondition(target, TFCond_SwimmingCurse);
			if(sound[0] && time >= WaterSoundAt[target])
			{
				WaterSoundAt[target] = time + cfg.GetFloat("sound interval", 4.75);
				EmitSoundToClient(target, sound);
			}
		}
		else if(time >= DryUntil[target])
		{
			if(DryUntil[target])
			{
				DryUntil[target] = 0.0;
				SetEntityMoveType(target, MOVETYPE_WALK);
			}
			
			if(!TF2_IsPlayerInCondition(target, TFCond_SwimmingCurse))
			{
				TF2_AddCondition(target, TFCond_SwimmingCurse);
				if(!IsFakeClient(target) && !GetEntProp(target, Prop_Send, "m_nForceTauntCam"))
				{
					// The condition can leave them in thirdperson
					CreateTimer(0.5, Timer_FirstPerson, GetClientUserId(target), TIMER_FLAG_NO_MAPCHANGE);
					CreateTimer(1.0, Timer_FirstPerson, GetClientUserId(target), TIMER_FLAG_NO_MAPCHANGE);
				}
			}
		}
		
		TF2_RemoveCondition(target, TFCond_Jarated);
		if(friendly)
			TF2_RemoveCondition(target, TFCond_OnFire);
		
		if(!friendly && TF2_GetPlayerClass(target) == TFClass_Soldier)
		{
			bool minicrits = cfg.GetBool("minicrits", true) && weapon != -1 && !StrContains(classname, "tf_weapon_rocketlauncher") && !IsListed(cfg, "no minicrits", GetEntProp(weapon, Prop_Send, "m_iItemDefinitionIndex"));
			if(minicrits)
			{
				TF2_AddCondition(target, TFCond_CritCola, 0.3);
			}
			else if(WaterMinicrits[target])
			{
				TF2_RemoveCondition(target, TFCond_CritCola);
			}
			WaterMinicrits[target] = minicrits;
		}
		
		RunFood(target, cfg);
	}
}

Action Timer_FirstPerson(Handle timer, int userid)
{
	int client = GetClientOfUserId(userid);
	if(client && WaterBoss && IsPlayerAlive(client))
	{
		int flags = GetCommandFlags("firstperson");
		SetCommandFlags("firstperson", flags & ~FCVAR_CHEAT);
		ClientCommand(client, "firstperson");
		SetCommandFlags("firstperson", flags);
	}
	return Plugin_Continue;
}

// If "237 ; 441" has this number
bool IsListed(ConfigData cfg, const char[] key, int number)
{
	char buffer[256], buffers[32][8];
	if(!cfg.GetString(key, buffer, sizeof(buffer)))
		return false;
	
	int count = ExplodeString(buffer, ";", buffers, sizeof(buffers), sizeof(buffers[]));
	for(int i; i < count; i++)
	{
		if(StringToInt(buffers[i]) == number)
			return true;
	}
	return false;
}

void ReplaceDryWeapon(int client)
{
	TFClassType class = TF2_GetPlayerClass(client);
	int slot = class == TFClass_Pyro ? TFWeaponSlot_Secondary : TFWeaponSlot_Primary;
	int weapon = GetPlayerWeaponSlot(client, slot);
	if((class != TFClass_Pyro && class != TFClass_Sniper) || weapon == -1)
		return;
	
	char classname[36];
	GetEntityClassname(weapon, classname, sizeof(classname));
	
	bool pyro = class == TFClass_Pyro;
	if(pyro ? !StrContains(classname, "tf_weapon_shotgun") : StrContains(classname, "tf_weapon_compound_bow") != 0)
		return;
	
	#if defined _tf2items_included
	if(GetFeatureStatus(FeatureType_Native, "TF2Items_GiveNamedItem") != FeatureStatus_Available)
		return;
	
	Handle item = TF2Items_CreateItem(OVERRIDE_ALL|FORCE_GENERATION);
	TF2Items_SetClassname(item, pyro ? "tf_weapon_shotgun_pyro" : "tf_weapon_sniperrifle");
	TF2Items_SetItemIndex(item, pyro ? 12 : 14);
	TF2Items_SetLevel(item, 1);
	TF2Items_SetQuality(item, 0);
	TF2Items_SetNumAttributes(item, 0);
	int entity = TF2Items_GiveNamedItem(client, item);
	delete item;
	if(entity == -1)
		return;
	
	TF2Tools_RemoveWeaponSlot(client, slot);
	EquipPlayerWeapon(client, entity);
	SetEntProp(entity, Prop_Send, "m_bValidatedAttachedEntity", true);
	
	int type = GetEntProp(entity, Prop_Send, "m_iPrimaryAmmoType");
	if(type != -1)
		SetEntProp(client, Prop_Send, "m_iAmmo", pyro ? 32 : 25, _, type);
	
	SetEntPropEnt(client, Prop_Send, "m_hActiveWeapon", pyro ? GetPlayerWeaponSlot(client, TFWeaponSlot_Primary) : entity);
	PrintHintText(client, pyro ? "Your secondary weapon doesn't work in water. You have a Shotgun now." : "Your bow doesn't work in water. You have a Sniper Rifle now.");
	#endif
}

void PlayerPreThink(int client)
{
	if(WaterBoss && WaterOnlyMoves[client] && IsPlayerAlive(client))
		SetEntProp(client, Prop_Send, "m_nWaterLevel", 3);

	if(!DrownUntil[client])
		return;
	
	if(GetGameTime() >= DrownUntil[client] || !IsPlayerAlive(client))
	{
		DrownUntil[client] = 0.0;
		return;
	}
	
	SetEntProp(client, Prop_Send, "m_nWaterLevel", 3);
}

Action WaterDamage(int client, ConfigData cfg, int attacker, float &damage, int damagetype, int weapon)
{
	if(damagetype & (DMG_DROWN|DMG_BURN))
		return Plugin_Handled;
	
	if(attacker < 1 || attacker > MaxClients || weapon == -1 || GetClientTeam(attacker) == GetClientTeam(client) || TF2_GetPlayerClass(attacker) != TFClass_Pyro)
		return Plugin_Continue;
	
	if(weapon == GetPlayerWeaponSlot(attacker, TFWeaponSlot_Secondary))
	{
		damage *= cfg.GetFloat("pyro secondary", 1.75);
		return Plugin_Changed;
	}
	
	if(weapon == GetPlayerWeaponSlot(attacker, TFWeaponSlot_Melee))
	{
		damage *= cfg.GetFloat("pyro melee", 1.5);
		return Plugin_Changed;
	}
	return Plugin_Continue;
}

// Things that need solid ground, which the water would stop
void CheckWaterButtons(int client, int buttons)
{
	int pressed = buttons & ~WaterButtons[client];
	WaterButtons[client] = buttons;
	if(!pressed || !IsPlayerAlive(client) || WaterOnlyMoves[client])
		return;
	
	int weapon = GetEntPropEnt(client, Prop_Send, "m_hActiveWeapon");
	if(weapon == -1)
		return;
	
	char classname[36];
	GetEntityClassname(weapon, classname, sizeof(classname));
	TFClassType class = TF2_GetPlayerClass(client);
	float time = GetGameTime();
	
	if((pressed & IN_ATTACK2) && class == TFClass_Engineer && !StrEqual(classname, "tf_weapon_laser_pointer"))
	{
		// Out of the water for a moment, to pick up a building
		TF2_RemoveCondition(client, TFCond_SwimmingCurse);
		SetEntityMoveType(client, MOVETYPE_NONE);
		DryUntil[client] = time + 0.05;
	}
	else if((pressed & IN_ATTACK2) && class == TFClass_Scout && (StrEqual(classname, "tf_weapon_bat_wood") || StrEqual(classname, "tf_weapon_bat_giftwrap")))
	{
		WaterMovesUntil[client] = time + 0.5;	// To launch a ball
	}
	else if((pressed & IN_ATTACK) && FoodSince[client] == 0.0 && ((class == TFClass_Heavy && StrEqual(classname, "tf_weapon_lunchbox")) || (class == TFClass_Scout && StrEqual(classname, "tf_weapon_lunchbox_drink"))))
	{
		EatFood(client, weapon, class == TFClass_Scout);
	}
}

void EatFood(int client, int weapon, bool drink)
{
	int index = GetEntProp(weapon, Prop_Send, "m_iItemDefinitionIndex");
	bool chocolate = !drink && (index == 159 || index == 433);
	float time = GetGameTime();
	if(!chocolate && time < FoodReadyAt[client])
	{
		PrintCenterText(client, "%.0f s", FoodReadyAt[client] - time);
		return;
	}
	
	if(!drink && GetClientHealth(client) >= FoodLimit(client, chocolate))
		return;
	
	FoodSince[client] = time;
	FoodTicks[client] = 0;
	FoodKind[client] = drink ? (index == 163 ? Food_Cola : Food_Bonk) : (chocolate ? Food_Chocolate : Food_Sandvich);
	if(!chocolate)
		FoodReadyAt[client] = time + 30.0;
	
	EmitSoundToAll(drink ? "player/pl_scout_dodge_can_drink.wav" : "vo/sandwicheat09.mp3", client, SNDCHAN_VOICE);
	SetEntityMoveType(client, MOVETYPE_NONE);
	SetEntPropFloat(client, Prop_Send, "m_flNextAttack", time + (drink ? 1.2 : 4.3));
}

int FoodLimit(int client, bool chocolate)
{
	return GetEntProp(client, Prop_Data, "m_iMaxHealth") + (chocolate ? 50 : 0);
}

void RunFood(int client, ConfigData cfg)
{
	if(FoodSince[client] == 0.0)
		return;
	
	float passed = GetGameTime() - FoodSince[client];
	if(FoodKind[client] == Food_Bonk || FoodKind[client] == Food_Cola)
	{
		if(passed < 1.2)
			return;
		
		TF2_AddCondition(client, FoodKind[client] == Food_Bonk ? TFCond_Bonked : TFCond_CritCola, 8.0);
		StopFood(client);
		return;
	}
	
	bool chocolate = FoodKind[client] == Food_Chocolate;
	int ticks = RoundToFloor(4.0 * passed / 4.3);
	if(ticks > 4)
		ticks = 4;
	
	if(ticks > FoodTicks[client])
	{
		int health = GetClientHealth(client);
		int limit = FoodLimit(client, chocolate);
		int gain = (ticks - FoodTicks[client]) * (chocolate ? cfg.GetInt("chocolate", 100) : cfg.GetInt("sandvich", 300)) / 4;
		FoodTicks[client] = ticks;
		if(health < limit)
			SetEntityHealth(client, health + gain > limit ? limit : health + gain);
	}
	
	if(ticks == 4)
		StopFood(client);
}

void StopFood(int client)
{
	if(FoodSince[client] == 0.0)
		return;
	
	FoodSince[client] = 0.0;
	if(IsPlayerAlive(client))
		SetEntityMoveType(client, MOVETYPE_WALK);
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
	
	int entity = EntRefToEntIndex(DiveDecoy[client]);
	if(entity != INVALID_ENT_REFERENCE)
		RemoveEntity(entity);
	
	DiveDecoy[client] = INVALID_ENT_REFERENCE;
	TrappedCount[client] = 0;
}

void OnSwallowedDeath(Event event, const char[] name, bool dontBroadcast)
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
}

bool HoldSwallowed(int client, int &buttons, float vel[3])
{
	if(!SwallowedBy[client])
		return false;
	
	buttons = 0;
	vel[0] = 0.0;
	vel[1] = 0.0;
	return true;
}

// The settings of an ability that goes on, or null when it is not there anymore
AbilityData GetSettings(int client, const char[] ability)
{
	BossData boss = FF2R_GetBossData(client);
	return boss ? boss.GetAbility(ability) : null;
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
	
	return Plugin_Continue;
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
		// Players who touch each other are just over 48 apart on one side
		if(FloatAbs(vec[2]) < 83.0 && FloatAbs(vec[0]) <= reach + 1.0 && FloatAbs(vec[1]) <= reach + 1.0)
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
	
	// They would be stuck in a boss who stands still
	if(IsClientInGame(client) && IsPlayerAlive(client))
	{
		SetEntProp(client, Prop_Send, "m_CollisionGroup", 2);
		delete CollideTimer[client];
		CollideTimer[client] = CreateTimer(1.0, Timer_Collide, client);
	}
	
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

// The text in the language of a player
bool GetText(int client, ConfigData cfg, char[] text, int length)
{
	char lang[8], key[16];
	GetLanguageInfo(GetClientLanguage(client), lang, sizeof(lang));
	FormatEx(key, sizeof(key), "text_%s", lang);
	return cfg.GetString(key, text, length) || cfg.GetString("text", text, length) || cfg.GetString("text_en", text, length);
}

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
			float turn = AimOffset(trap.ang[i], want[i]);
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

float AimOffset(float from, float to)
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
		float angle = FloatAbs(AimOffset(trap.ang[0], want[0])) + FloatAbs(AimOffset(trap.ang[1], want[1]));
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

AbilityData GetStopConfig()
{
	BossData boss = FF2R_GetBossData(StopBy);
	AbilityData cfg;
	if(boss)
		cfg = boss.GetAbility(StopAbility);
	
	return cfg;
}

void StopTime(int client, const char[] ability, ConfigData cfg)
{
	if(StopBy)
		StartTime();
	
	StopBy = client;
	StopLife = BossLife[client];
	StopUntil = GetGameTime() + cfg.GetFloat("duration", 4.0);
	strcopy(StopAbility, sizeof(StopAbility), ability);
	
	char buffer[128], buffers[32][8];
	int conditions;
	if(cfg.GetString("conditions", buffer, sizeof(buffer)))
		conditions = ExplodeString(buffer, ";", buffers, sizeof(buffers), sizeof(buffers[]));
	
	float distance = cfg.GetFloat("distance");
	int players[MAXTF2PLAYERS];
	for(int group = Group_Enemies; group <= Group_Allies; group++)
	{
		if(!IsChosen(cfg, group, Group_Enemies))
			continue;
		
		int count = GetGroup(client, group, distance > 0.0 ? cfg : null, players);
		for(int i; i < count; i++)
		{
			int target = players[i];
			bool skip = target == client;
			for(int a; a < conditions && !skip; a++)
			{
				skip = TF2_IsPlayerInCondition(target, view_as<TFCond>(StringToInt(buffers[a])));
			}
			
			if(skip)
				continue;
			
			Stopped[target] = true;
			StoredDamage[target] = 0.0;
			StoppedMove[target] = GetEntityMoveType(target);
			GetEntPropVector(target, Prop_Data, "m_vecVelocity", StoppedVel[target]);
			TeleportEntity(target, NULL_VECTOR, NULL_VECTOR, {0.0, 0.0, 0.0});
			SetEntityMoveType(target, MOVETYPE_NONE);
			SetEntityFlags(target, GetEntityFlags(target) | FL_FROZEN);
		}
	}
	
	if(cfg.GetBool("buildings", true))
		StopThings("obj_*", cfg);
	
	FF2R_EmitBossSoundToAll("sound_time_stop", client);
}

// Stops everything of a kind that isn't stopped yet
void StopThings(const char[] classname, ConfigData cfg)
{
	float distance = cfg.GetFloat("distance");
	float pos1[3], pos2[3];
	GetClientAbsOrigin(StopBy, pos1);
	
	int entity = -1;
	while((entity = FindEntityByClassname(entity, classname)) != -1)
	{
		int ref = EntIndexToEntRef(entity);
		if(StoppedThings.FindValue(ref) != -1)
			continue;
		
		if(distance > 0.0)
		{
			GetEntPropVector(entity, Prop_Data, "m_vecAbsOrigin", pos2);
			if(GetVectorDistance(pos1, pos2) > distance)
				continue;
		}
		
		any data[5];
		data[0] = ref;
		if(classname[0] == 'o')
		{
			if(GetEntProp(entity, Prop_Send, "m_bDisabled"))
				continue;	// Something else turned it off
			
			data[1] = -1;
			SetEntProp(entity, Prop_Send, "m_bDisabled", true);
		}
		else
		{
			float vel[3];
			GetEntPropVector(entity, Prop_Data, "m_vecAbsVelocity", vel);
			data[1] = GetEntityMoveType(entity);
			data[2] = vel[0];
			data[3] = vel[1];
			data[4] = vel[2];
			if(data[1] == MOVETYPE_VPHYSICS)
				AcceptEntityInput(entity, "DisableMotion");
			else
				SetEntityMoveType(entity, MOVETYPE_NONE);
		}
		StoppedThings.PushArray(data);
	}
}

void StartTime()
{
	if(!StopBy)
		return;
	
	int client = StopBy;
	AbilityData cfg = GetStopConfig();
	StopBy = 0;
	
	bool turn = cfg && cfg.GetBool("turn", false) && IsClientInGame(client) && IsPlayerAlive(client);
	float limit = cfg ? cfg.GetFloat("max damage") : 0.0;
	
	float goal[3];
	if(turn)
	{
		float ang[3];
		GetClientEyePosition(client, goal);
		GetClientEyeAngles(client, ang);
		TR_TraceRayFilter(goal, ang, MASK_SHOT, RayType_Infinite, TraceRay_NotSelf, client);
		TR_GetEndPosition(goal);
	}
	
	any data[5];
	int length = StoppedThings.Length;
	for(int i; i < length; i++)
	{
		StoppedThings.GetArray(i, data);
		int entity = EntRefToEntIndex(data[0]);
		if(entity == INVALID_ENT_REFERENCE)
			continue;
		
		if(data[1] == -1)
		{
			SetEntProp(entity, Prop_Send, "m_bDisabled", false);
			continue;
		}
		
		float vel[3];
		vel[0] = data[2];
		vel[1] = data[3];
		vel[2] = data[4];
		if(data[1] == MOVETYPE_VPHYSICS)
			AcceptEntityInput(entity, "EnableMotion");
		else
			SetEntityMoveType(entity, data[1]);
		
		if(turn)
		{
			float pos[3], ang[3];
			float speed = GetVectorLength(vel);
			GetEntPropVector(entity, Prop_Data, "m_vecAbsOrigin", pos);
			SubtractVectors(goal, pos, vel);
			NormalizeVector(vel, vel);
			GetVectorAngles(vel, ang);
			ScaleVector(vel, speed);
			
			int team = GetClientTeam(client);
			SetEntProp(entity, Prop_Send, "m_iTeamNum", team);
			SetEntPropEnt(entity, Prop_Send, "m_hOwnerEntity", client);
			if(HasEntProp(entity, Prop_Send, "m_hThrower"))
				SetEntPropEnt(entity, Prop_Send, "m_hThrower", client);
			
			TeleportEntity(entity, NULL_VECTOR, ang, vel);
		}
		else
		{
			TeleportEntity(entity, NULL_VECTOR, NULL_VECTOR, vel);
		}
	}
	StoppedThings.Clear();
	
	for(int target = 1; target <= MaxClients; target++)
	{
		if(!Stopped[target])
			continue;
		
		Stopped[target] = false;
		if(!IsClientInGame(target))
			continue;
		
		SetEntityFlags(target, GetEntityFlags(target) & ~FL_FROZEN);
		if(!IsPlayerAlive(target))
			continue;
		
		if(GetEntityMoveType(target) == MOVETYPE_NONE)
			SetEntityMoveType(target, StoppedMove[target] == MOVETYPE_NONE ? MOVETYPE_WALK : StoppedMove[target]);
		
		TeleportEntity(target, NULL_VECTOR, NULL_VECTOR, StoppedVel[target]);
		
		float damage = StoredDamage[target];
		StoredDamage[target] = 0.0;
		if(damage > 0.0)
		{
			if(limit > 0.0 && damage > limit)
				damage = limit;
			
			int attacker = GetClientOfUserId(StoredBy[target]);
			SDKHooks_TakeDamage(target, attacker, attacker, damage, StoredType[target] | DMG_PREVENT_PHYSICS_FORCE);
		}
	}
	
	if(IsClientInGame(client))
	{
		FF2R_EmitBossSoundToAll("sound_time_start", client);
		if(cfg && IsPlayerAlive(client))
			DoSlots(client, cfg, "low", "high");
	}
}

bool TraceRay_NotSelf(int entity, int mask, int client)
{
	return entity != client;
}

Action StoppedTakeDamage(int victim, int &attacker, int &inflictor, float &damage, int &damagetype, int &weapon, float damageForce[3], float damagePosition[3], int damagecustom)
{
	if(Stopped[victim] && StopBy && damage > 0.0)
	{
		char type[8] = "later";
		AbilityData cfg = GetStopConfig();
		if(cfg)
			cfg.GetString("damage", type, sizeof(type), "later");
		
		if(!StrEqual(type, "normal", false))
		{
			if(StrEqual(type, "later", false))
			{
				StoredDamage[victim] += damage;
				StoredBy[victim] = attacker > 0 && attacker <= MaxClients ? GetClientUserId(attacker) : 0;
				StoredType[victim] = damagetype & ~DMG_CRIT;
			}
			return Plugin_Handled;
		}
	}
	
	return Plugin_Continue;
}

void SetFriendlyFire(bool enable)
{
	// Without a line in chat
	int flags = CvarFriendlyFire.Flags;
	CvarFriendlyFire.Flags = flags & ~FCVAR_NOTIFY;
	CvarFriendlyFire.BoolValue = enable;
	CvarFriendlyFire.Flags = flags;
}

Action Timer_FriendlyFire(Handle timer)
{
	FriendlyTimer = null;
	SetFriendlyFire(false);
	return Plugin_Continue;
}

void EndFriendlyFire()
{
	if(FriendlyTimer)
	{
		delete FriendlyTimer;
		SetFriendlyFire(false);
	}
}

void OnRoundEnd(Event event, const char[] name, bool dontBroadcast)
{
	EndFriendlyFire();
}

void Rage_Daze(int client, ConfigData cfg)
{
	float duration = cfg.GetFloat("duration", 3.0);
	float slowdown = cfg.GetFloat("slowdown", 0.34);
	int flags = cfg.GetInt("flags", TF_STUNFLAGS_LOSERSTATE);
	bool uber = cfg.GetBool("uber", false);
	
	char particle[64];
	cfg.GetString("particle", particle, sizeof(particle), "yikes_fx");
	
	int players[MAXTF2PLAYERS];
	for(int group = Group_Target; group < Group_MAX; group++)
	{
		if(!IsChosen(cfg, group, Group_Target))
			continue;
		
		int count = GetGroup(client, group, cfg, players);
		for(int i; i < count; i++)
		{
			if(!uber && (IsUbered(players[i]) || !GetEntProp(players[i], Prop_Data, "m_takedamage")))
				continue;
			
			TF2Tools_StunPlayer(players[i], duration, slowdown, flags, 0);
			if(particle[0])
				AttachParticle(players[i], particle, duration, 75.0);
		}
	}
}
