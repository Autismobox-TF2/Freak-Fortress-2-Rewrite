/*
	Parts that move the boss or other players, or change how they move.
	The other parts are in the other ff2r_..._abilities plugins. Together they build an ability, whichever plugin they are from.
	
	The "rage_target_..." abilities pick the boss's target, and other parts work on it.
	Abilities in the same slot activate in no particular order. Use different slots when the order matters.
	
	Parts that affect players have a setting for each group: "boss", "target", "enemies" and "allies".
	Most of these also have "aimed enemy", "nearest enemy" and "random enemy": groups of one enemy, within "distance".
	Groups that are left out are not affected. The boss is not one of the allies.
	"distance" is how close to the boss enemies and allies have to be. If left blank, there is no limit.
	"angle" is how far from the boss's crosshair enemies and allies can be, in degrees. Needs line of sight. No max angle if left blank.
	"targets" chooses players and places in more detail, such as the 2 enemies closest to where the boss looks. See docs/targets.md.
	
	"rage_lunge"	// Dashes where the boss looks or to a player. Use "rage_touch" in the same slot to hurt players
	{
		"slot"			"0"			// Ability slot
		"where"			"look"		// Where to dash. "look" is where the boss looks. Also "target", "allies", "enemies", "aimed enemy", "nearest enemy" and "random enemy"
		"where distance"	""		// Max distance of the player from "where". No dash if nobody is that close. No max range if left blank
		"targets"		""			// Section that chooses the place instead of "where", see docs/targets.md
		"speed"			"1100.0"	// Dash speed
		"duration"		"1.0"		// Max duration
		"up"			"45.0"		// Max upward angle (0-90)
		"down"			"45.0"		// Max downward angle (0-90)
		"upward"		""			// Fixed upward speed. The dash ignores the vertical aim when set
		"steer"			"false"		// If the boss can steer during the dash. A dash to a player follows them
		"land"			"true"		// If it ends when the boss lands on the ground or in water. A dash to a player also ends when it reaches them
		"conditions"	"28 ; 83"	// Conditions during the dash
		"low"			""			// Lowest slot to activate when it ends. Uses "high" if left blank
		"high"			""			// Highest slot to activate when it ends. Uses "low" if left blank
		
		"plugin_name"	"ff2r_movement_abilities"
	}

	"sound_lunge"
	{
		"misc/halloween/strongman_fast_swing_01.wav"	""
	}
	
	"rage_slam"	// The boss rises and slams down. Use "rage_strike" in the landing slot to hurt players
	{
		"slot"			"0"			// Ability slot
		"freeze"		"0.1"		// Freeze duration before rising
		"upward"		"800.0"		// Rising speed
		"delay"			"1.1"		// Total time before the boss drops
		"gravity"		"10.0"		// Gravity while dropping. 1.0 is normal
		"conditions"	"28"		// Conditions until the boss lands
		"thirdperson"	"true"		// If the boss is in third person until landing
		"low"			"11"		// Lowest slot to activate on landing. Uses "high" if left blank
		"high"			"11"		// Highest slot to activate on landing. Uses "low" if left blank
		
		"plugin_name"	"ff2r_movement_abilities"
	}

	"sound_slam"
	{
		"vo/halloween_boss/knight_alert.mp3"	""
	}
	
	"rage_launch"	// Launches players into the air. "boss" with "forward" is a Super Jump
	{
		"slot"			"0"			// Ability slot
		"boss"			"1000.0"	// Upward speed of the boss
		"target"		""			// Upward speed of the target
		"enemies"		""			// Upward speed of enemies
		"allies"		""			// Upward speed of allies
		"aimed enemy"	""			// Upward speed of the enemy under the crosshair
		"nearest enemy"	""			// Upward speed of the nearest enemy
		"random enemy"	""			// Upward speed of a random enemy
		"distance"		""			// Max distance of enemies and allies
		"targets"		""			// Section that chooses the players instead of these settings, with an "amount" in each part, see docs/targets.md
		"forward"		"1.0"		// Multiplier of the speed they already have in other directions. 0 launches them straight up
		"push"			"0.0"		// Speed added where they look
		
		"plugin_name"	"ff2r_movement_abilities"
	}

	"sound_launch"
	{
		"weapons/barret_arm_shot.wav"	""
	}
	
	"rage_drop"	// Players in midair fall fast until they land
	{
		"slot"			"0"			// Ability slot
		"boss"			"true"		// If the boss drops
		"target"		"false"		// If the target drops
		"enemies"		"false"		// If enemies drop
		"allies"		"false"		// If allies drop
		"aimed enemy"	"false"		// If the enemy under the crosshair drops
		"nearest enemy"	"false"		// If the nearest enemy drops
		"random enemy"	"false"		// If a random enemy drops
		"distance"		""			// Max distance of enemies and allies
		"targets"		""			// Section that chooses the players instead of these settings, see docs/targets.md
		"speed"			"1000.0"	// Downward speed at the start
		"gravity"		"6.0"		// Gravity until they land. 1.0 is normal
		"fall damage"	"false"		// If the landing hurts players other than the boss
		"low"			""			// Lowest slot to activate when they land. Another player who lands becomes the target. A boss who is already on the ground lands at once. Uses "high" if left blank
		"high"			""			// Highest slot to activate when they land. Uses "low" if left blank
		
		"plugin_name"	"ff2r_movement_abilities"
	}

	"sound_drop"
	{
		"misc/halloween/strongman_fast_whoosh_01.wav"	""
	}
	
	"special_flap"	// Hold jump in midair to fly up. Costs rage
	{
		"upward"		"750.0"		// Upward speed per flap
		"forward"		"50.0"		// Speed added in the direction the boss looks
		"interval"		"0.5"		// Time between flaps
		"cost"			"5.0"		// Rage cost per flap
		
		"plugin_name"	"ff2r_movement_abilities"
	}

	"sound_flap"
	{
		"items/para_open.wav"	""
	}
	
	"rage_speed"	// Sets the movement speed. Scouts have 400, most classes 300. "* 0.5" halves the current speed, "+ 100" adds to it
	{
		"slot"			"0"			// Ability slot
		"boss"			"520.0"		// Speed of the boss
		"target"		""			// Speed of the target
		"enemies"		"150.0"		// Speed of enemies
		"allies"		""			// Speed of allies
		"aimed enemy"	""			// Speed of the enemy under the crosshair
		"nearest enemy"	""			// Speed of the nearest enemy
		"random enemy"	""			// Speed of a random enemy
		"no health"		""			// Speed near death. The speeds above are for full health then, and health decides what is in between. No change if left blank
		"distance"		"500.0"		// Max distance of enemies and allies
		"targets"		""			// Section that chooses the players instead of these settings, with an "amount" in each part, see docs/targets.md
		"duration"		"10.0"		// Duration
		
		"plugin_name"	"ff2r_movement_abilities"
	}
	
	"special_speed"	// Changes the boss's speed based on health. Replaces "maxspeed". Overridden by "rage_speed"
	{
		"full health"	"340.0"		// Speed at full health
		"no health"		"410.0"		// Speed near death. Scales with health
		"watched"		""			// Speed while enemies look at the boss. No change if left blank
		"watchers"		"1"			// Amount of watching enemies needed for the full speed change. Scales with fewer
		"watch angle"	"90.0"		// Max horizontal angle from their crosshair in degrees. Vertical is half of this
		"while"			""			// Condition the boss needs for this to work, such as 4 for cloaked. Always works if left blank
		
		"plugin_name"	"ff2r_movement_abilities"
	}
	
	"rage_gravity"	// Changes the gravity for a while
	{
		"slot"			"0"			// Ability slot
		"boss"			"0.5"		// Gravity of the boss (1.0=Normal)
		"target"		""			// Gravity of the target
		"enemies"		""			// Gravity of enemies
		"allies"		""			// Gravity of allies
		"aimed enemy"	""			// Gravity of the enemy under the crosshair
		"nearest enemy"	""			// Gravity of the nearest enemy
		"random enemy"	""			// Gravity of a random enemy
		"distance"		"500.0"		// Max distance of enemies and allies
		"targets"		""			// Section that chooses the players instead of these settings, with an "amount" in each part, see docs/targets.md
		"duration"		"10.0"		// Duration
		
		"plugin_name"	"ff2r_movement_abilities"
	}
	
	"special_gravity"	// Sets the boss's gravity permanently
	{
		"gravity"		"0.5"		// Gravity (1.0=Normal)
		
		"plugin_name"	"ff2r_movement_abilities"
	}
	
	"special_climb"	// Hold a button in midair to cling to walls. Look up or down and walk to climb. Jump to leap off
	{
		"button"		"11"		// Cling button (11=M2, 13=Reload, 25=M3)
		"distance"		"45.0"		// Max distance to the wall from the boss's center
		"speed"			"400.0"		// Climbing speed
		"look"			"25.0"		// Minimum up or down angle to climb, in degrees
		"turn"			"45.0"		// Max angle the boss can look away from the wall, in degrees. 180 means no limit
		"jump"			"550.0"		// Leap speed
		"jump angle"	"25.0"		// Upward leap angle in degrees
		"airblast"		"0.75"		// Time without climbing after an airblast. 0 ignores airblasts
		"attack"		"true"		// If the boss can attack while clinging
		
		"plugin_name"	"ff2r_movement_abilities"
	}

	"sound_climb"
	{
		"player/taunt_yeti_standee_engineer_kick.wav"	""
	}
	
	"special_glide"	// Jump in midair to glide
	{
		"speed"			"50.0"		// Falling speed. 0.0 to disable, unless "decay" is below 0
		"decay"			"0.0"		// Falling speed added per second. Below 0.0 makes the boss rise
		"duration"		"5.0"		// Max duration. 0 means no limit
		"cooldown"		"2.0"		// Cooldown after gliding
		"hold"			"false"		// If jump has to be held. Jumping again stops the glide if false
		"rising"		"false"		// If the glide can start while going up faster than a normal jump, such as right after a super jump. Uses "true" if left blank
		
		"plugin_name"	"ff2r_movement_abilities"
	}

	"sound_glide"
	{
		"items/para_open.wav"	""
	}
	
	"special_bhop"	// Hold jump to bunny hop without losing speed
	{
		"keep"			"1.0"		// Fraction of the speed kept per jump
		"add"			"0.0"		// Speed added per jump
		"maximum"		"0.0"		// Max speed. 0 means no limit
		
		"plugin_name"	"ff2r_movement_abilities"
	}
	
	"rage_noclip"	// Lets the boss fly through walls. Returns to the last free spot if stuck
	{
		"slot"			"0"			// Ability slot
		"duration"		"10.0"		// Duration
		"speed"			"2.0"		// Flying speed (sv_noclipspeed). TF2 uses 5
		"acceleration"	"10.0"		// Acceleration (sv_noclipaccelerate). TF2 uses 5
		
		"plugin_name"	"ff2r_movement_abilities"
	}
	
	"special_wall_hit"	// Climb walls by hitting them with a melee weapon
	{
		"upward"		"600.0"		// Upward speed
		"distance"		"100.0"		// Max distance to the wall
		"limit"			"0"			// Max climbs before touching the ground. 0 means no limit
		"cooldown"		"0.0"		// Attack cooldown after a climb. 0 uses the weapon's own
		
		"plugin_name"	"ff2r_movement_abilities"
	}

	"sound_wall_hit"
	{
		"player/taunt_wallclimb_impact.wav"	""
	}
	
	"special_steady"	// Removes knockback on the boss
	{
		"sentries"		"true"		// If it works against sentry guns
		"players"		"false"		// If it works against players
		
		"plugin_name"	"ff2r_movement_abilities"
	}
	
	"special_rope"	// A grappling rope thrown in midair. Forward and back to swing, crouch to go down, jump to let go
	{
		"button"		"11"		// Button to throw the rope. Hold it to climb (11=Alt-fire, 13=Reload, 25=Special attack)
		"cost"			"0.0"		// Rage cost per throw
		"cooldown"		"1.5"		// Cooldown after the rope ends
		"duration"		"10.0"		// Max duration per rope
		"steepest"		"-45.0"		// Minimum upward aim to throw it, in degrees. -90.0 is straight up, 90.0 allows any direction
		"up"			"400.0"		// Climbing speed
		"down"			"400.0"		// Descending speed
		"swing"			"600.0"		// Max swing speed
		"sway"			"0.7"		// Swing force towards the hook, based on rope length
		"pull"			"1.0"		// Pull force when the rope is too long
		"fall"			"0.65"		// Fraction of the falling speed kept when the rope gets tight, 20 times per second
		"model"			"models/weapons/c_models/c_grapple_proj/c_grapple_proj.mdl"	// Hook model
		"material"		"materials/cable/rope.vmt"	// Rope material
		"width"			"1.0"		// Rope width
		"text"			"Rope: ALT-FIRE in midair"	// Text when the rope is ready. Can use "text_en", etc.
		"rope text"		"ALT-FIRE: up   CROUCH: down   JUMP: let go"	// Text while on the rope
		"y"				"0.7"		// Vertical position of both texts. Rage text is at 0.78, button texts at 0.62
		
		"plugin_name"	"ff2r_movement_abilities"
	}

	"sound_rope"
	{
		"weapons/grappling_hook_shoot.wav"	""
	}
	
	"special_flight"	// Hold a button to fly up. Uses fuel
	{
		"button"		"1"			// Button (1=Jump, 11=M2, 13=Reload, 25=M3)
		"lift"			"1000.0"	// Upward speed added per second. Normal gravity is 800
		"duration"		"3.0"		// Flight time of a full tank
		"refill"		"10.0"		// Time to refill an empty tank
		"delay"			"3.0"		// Delay after flying before refilling
		"start"			"1.0"		// Starting fuel (0.0 to 1.0)
		"text"			"Fuel: %d%% (JUMP)"	// Text shown to the boss. Can use "text_en", etc.
		"y"				"0.7"		// Vertical position of the text. Rage text is at 0.78, jump text at 0.88, button texts at 0.62. Overlaps the TF2 HUD above 0.9
		"sound"			"weapons/flame_thrower_dg_loop.wav"	// Sound while flying. No sound if left blank
		"end sound"		"weapons/flame_thrower_end.wav"		// Sound after flying. No sound if left blank
		
		"plugin_name"	"ff2r_movement_abilities"
	}
	
	"rage_place"	// Saves positions and teleports the boss back to them. All positions start at the boss's spawn
	{
		"slot"			"0"			// Ability slot
		"action"		"go"		// Action. "mark" saves the boss's position, "go" teleports there, "next" selects the next one
		"places"		"1"			// Amount of positions (Max 10)
		"keep speed"	"false"		// If the boss keeps moving after "go"
		
		"plugin_name"	"ff2r_movement_abilities"
	}
	
	"rage_target_swap"	// Swaps the positions of the boss and the target
	{
		"slot"			"0"		// Ability slot
		"target"		"true"	// If to swap with the target
		"enemies"		"false"	// If to swap with a random one of the enemies in range
		"allies"		"false"	// If to swap with a random ally in range
		"aimed enemy"	"false"	// If to swap with the enemy under the crosshair
		"nearest enemy"	"false"	// If to swap with the nearest enemy
		"random enemy"	"false"	// If to swap with a random enemy
		"distance"		""		// Max distance of enemies and allies
		"targets"		""		// Section that chooses the players instead of these settings, see docs/targets.md
		
		"plugin_name"	"ff2r_movement_abilities"
	}
	
	"rage_shuffle"	// Shuffles the positions of players
	{
		"slot"			"0"			// Ability slot
		"keep speed"	"true"		// If players take over the speed of the player they swap with
		"particle"		""			// Particle effect on shuffled players
		"boss"			"false"		// If to shuffle the boss
		"enemies"		"true"		// If to shuffle enemies
		"allies"		"false"		// If to shuffle allies
		"aimed enemy"	"false"		// If to shuffle the enemy under the crosshair
		"nearest enemy"	"false"		// If to shuffle the nearest enemy
		"random enemy"	"false"		// If to shuffle a random enemy
		"distance"		""			// Max distance of enemies and allies
		"targets"		""			// Section that chooses the players instead of these settings, see docs/targets.md
		
		"plugin_name"	"ff2r_movement_abilities"
	}
	
	"rage_teleport_aim"	// Teleports the boss to where it looks
	{
		"slot"			"0"			// Ability slot
		"where"			"look"		// Where to teleport. "look" is where the boss looks. Also "boss", "target", "enemies", "allies", "aimed enemy", "nearest enemy" and "random enemy"
		"where distance"	""		// Max distance of the players from "where". No max range if left blank
		"targets"		""			// Section that chooses the place instead of "where", see docs/targets.md
		"distance"		"9999.9"	// Max distance
		"preserve"		"false"		// If the boss keeps its speed
		"oldparticle"	""			// Particle effect at the old position
		"newparticle"	""			// Particle effect at the new position
		"emptyclip"		"false"		// If the boss has to reload after
		"delay"			"0.0"		// Attack delay after teleporting
		
		"plugin_name"	"ff2r_movement_abilities"
	}
	
	"sound_teleport_aim"
	{
		"misc/halloween/spell_teleport.wav"	""
	}

	"special_wall_jump"	// Jump off walls
	{
		"walljumps"		"true"	// If to allow wall jumps
		"stale"			"false"	// Wall jump cooldown increases each jump until landed
		
		// Applies on a wall jump
		"wall_jump"		"2.0"	// Jump height multiplier
		"wall_speed"	"1.3"	// Jump speed multiplier (Capped at 520 HU/s by default TF2)
		"wall_air"		"10.0"	// Air control multiplier that decays over time
		"double"		"true"	// Restore double jumps after wall jump
		
		// Applies on a double jump
		"double_jump"	"1.0"	// Jump height multiplier
		"double_speed"	"1.3"	// Jump speed multiplier (Capped at 520 HU/s by default TF2)
		"double_air"	"5.0"	// Air control multiplier that decays over time
		
		"plugin_name"	"ff2r_movement_abilities"
	}

	"rage_danmaku_teleport"	// Gives the boss teleport charges
	{
		"slot"			"0"		// Ability slot
		"charges"		"2"		// Teleports charges on ability
		"add"			"true"	// Add charges instead of overriding
		
		"button"		"11"			// Button type (11=M2, 13=Reload, 25=M3)
		"distance"		"9999.9"		// Maximum distance
		"oldparticle"	"ghost_smoke"	// Particle at old position
		"newparticle"	"ghost_smoke"	// Particle at new position
		"preserve"		"true"			// Preserve momentum
		"emptyclip"		"false"			// Empty current weapon's clip
		"delay"			"1.0"			// Attack delay
		
		"plugin_name"	"ff2r_movement_abilities"
	}


	"sound_danmaku_teleport"
	{
		"buttons/blip1.wav"	""
	}
*/

#include <sourcemod>
#include <sdkhooks>
#include <sdktools>
#include <tf2_stocks>
#include <dhooks>
#include <cfgmap>
#undef REQUIRE_EXTENSIONS
#undef REQUIRE_PLUGIN
#include <ff2r>

#pragma semicolon 1
#pragma newdecls required

#define PLUGIN_VERSION	"Custom"

#define MAXTF2PLAYERS	MAXPLAYERS+1

#include "freak_fortress_2/boss_config.sp"
#include "freak_fortress_2/free_spot.sp"
#include "freak_fortress_2/parts.sp"
#include "freak_fortress_2/subplugin.sp"
#include "freak_fortress_2/tf2tools.sp"
#include "freak_fortress_2/item_tools.sp"
#include "freak_fortress_2/tf2attributes.sp"
#include "freak_fortress_2/tf2utils.sp"
#include "freak_fortress_2/vscript.sp"

Handle SDKSetSpeed;

#include "freak_fortress_2/abilities/danmaku_teleport.sp"
#include "freak_fortress_2/abilities/wall_jump.sp"

// Temporary changes to any player. "By" is the boss that made them, 0 if there is no change
int SpeedBy[MAXTF2PLAYERS];
float SpeedValue[MAXTF2PLAYERS];
float SpeedUntil[MAXTF2PLAYERS];
float SpeedBase[MAXTF2PLAYERS];	// What it was before
TFClassType SpeedClass[MAXTF2PLAYERS];	// The class with that speed
float SpeedNoHealth[MAXTF2PLAYERS];	// Speed near death, 0.0 if health changes nothing
bool HasSpecialSpeed[MAXTF2PLAYERS];
bool SpeedHooked[MAXTF2PLAYERS];
float WatchedAt[MAXTF2PLAYERS];	// When "special_speed" last counted who looks at the boss
float WatchedPart[MAXTF2PLAYERS];
int GravityBy[MAXTF2PLAYERS];
float GravityValue[MAXTF2PLAYERS];
Handle GravityTimer[MAXTF2PLAYERS];

int DropBy[MAXTF2PLAYERS];	// Boss that made this player drop, 0 if nobody did
char DropAbility[MAXTF2PLAYERS][64];

bool HasFlap[MAXTF2PLAYERS];
float FlapAt[MAXTF2PLAYERS];

enum
{
	Move_None = 0,
	Move_Lunge,
	Move_SlamFreeze,
	Move_SlamRise,
	Move_SlamDrop
}

int MoveState[MAXTF2PLAYERS];	// What "rage_lunge" and "rage_slam" are doing
char MoveAbility[MAXTF2PLAYERS][64];
float MoveSince[MAXTF2PLAYERS];
float MoveAngles[MAXTF2PLAYERS][3];
int MoveTarget[MAXTF2PLAYERS];	// User id of the player that "rage_lunge" goes to, 0 for where the boss looks and -1 for a place
float MovePlace[MAXTF2PLAYERS][3];	// That place
bool MoveThirdPerson[MAXTF2PLAYERS];

bool HasClimb[MAXTF2PLAYERS];
bool Climbing[MAXTF2PLAYERS];
bool ClimbJumpHeld[MAXTF2PLAYERS];
bool ClimbLeaping[MAXTF2PLAYERS];	// Jump is still held after a leap
float ClimbYaw[MAXTF2PLAYERS];	// Direction of the wall
float ClimbReadyAt[MAXTF2PLAYERS];

#define GLIDE_MAX_RISE	320.0	// Rising faster than this is more than a normal jump

bool HasGlide[MAXTF2PLAYERS];
bool GlideJumpHeld[MAXTF2PLAYERS];
bool GlideMidair[MAXTF2PLAYERS];	// Already in midair the last time
float GlideSince[MAXTF2PLAYERS];	// 0.0 when not gliding
float GlideReadyAt[MAXTF2PLAYERS];

bool HasWallHit[MAXTF2PLAYERS];
int WallHits[MAXTF2PLAYERS];

float NoclipUntil[MAXTF2PLAYERS];	// 0.0 when the boss can't fly through walls
float NoclipFree[MAXTF2PLAYERS][3];
float NoclipOldSpeed;	// 0.0 when the server has its own settings
float NoclipOldAccelerate;

bool HasBhop[MAXTF2PLAYERS];
float BhopSpeed[MAXTF2PLAYERS];	// Speed in the air, 0.0 when it was used up
bool BhopJumped[MAXTF2PLAYERS];

bool HasSteady[MAXTF2PLAYERS];

Handle SyncText;

#define COLLISION_PLAYER	5	// COLLISION_GROUP_PLAYER
#define COLLISION_GHOST		17	// COLLISION_GROUP_PUSHAWAY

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

bool HasFlight[MAXTF2PLAYERS];
bool Flying[MAXTF2PLAYERS];
float Fuel[MAXTF2PLAYERS];
float FuelAt[MAXTF2PLAYERS];	// When it can fill up again
float FlightAt[MAXTF2PLAYERS];	// When it was last checked
float FlightTextAt[MAXTF2PLAYERS];
Handle SyncFlight;

#define MAXPLACES	10
float Places[MAXTF2PLAYERS][MAXPLACES][3];
int Place[MAXTF2PLAYERS];
bool HasPlaces[MAXTF2PLAYERS];
Handle GhostTimer[MAXTF2PLAYERS];	// While a player doesn't touch other players after a teleport

public Plugin myinfo =
{
	name		=	"Freak Fortress 2: Overtime - Movement Abilities",
	author		=	"Batfoxkid, Autismobox",
	description	=	"Parts that move the boss or other players, or change how they move",
	version		=	PLUGIN_VERSION,
	url			=	"https://github.com/Autismobox-TF2/Freak-Fortress-2-Overtime"
};

public APLRes AskPluginLoad2(Handle myself, bool late, char[] error, int err_max)
{
	TF2U_PluginLoad();
	return APLRes_Success;
}

public void OnPluginStart()
{
	LoadTranslations("ff2_rewrite.phrases");
	
	SDKSetSpeed = PrepSetSpeed();

	SyncText = CreateHudSynchronizer();

	SyncFlight = CreateHudSynchronizer();

	HookEvent("player_death", OnPlayerDeath);
	HookEvent("object_deflected", OnAirblast);
	HookEvent("teamplay_round_start", OnRoundStart, EventHookMode_PostNoCopy);

	TF2Tools_PluginStart();
	ItemTools_PluginStart();
	Attrib_PluginStart();
	TF2U_PluginStart();
	VScript_PluginStart();
	WallJump_PluginStart();
	DanmakuTeleport_PluginStart();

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
		{
			UndoChanges(client);
			EndClimb(client);
			EndNoclip(client);
			if(GhostTimer[client])
				EndGhost(client);
			
			if(GetSpecialGravity(client) != 1.0)
				SetEntityGravity(client, 1.0);
		}
	}
}

public void OnMapStart()
{
	WallJump_MapStart();
}

public void OnMapEnd()
{
	RestoreNoclipSpeed();
	
	for(int client = 1; client <= MaxClients; client++)
	{
		ForgetChanges(client);
		MoveState[client] = Move_None;
		NoclipUntil[client] = 0.0;
		FlightTextAt[client] = 0.0;	// The clock starts over on the next map
	}
}

public void OnClientPutInServer(int client)
{
	SDKHook(client, SDKHook_OnTakeDamage, PlayerTakeDamage);
}

public void OnClientDisconnect(int client)
{
	WallJump_Disconnect(client);
	ForgetChanges(client);
	delete GhostTimer[client];
	MoveState[client] = Move_None;
	NoclipUntil[client] = 0.0;
}

void OnRoundStart(Event event, const char[] name, bool dontBroadcast)
{
	ClearAll();
}

public void FF2R_OnBossCreated(int client, BossData cfg, bool setup)
{
	WallJump_BossCreated(client, cfg, setup);
	
	HasSpecialSpeed[client] = cfg.GetAbility("special_speed").IsMyPlugin();
	if(HasSpecialSpeed[client])
		HookSpeed(client);

	HasFlap[client] = cfg.GetAbility("special_flap").IsMyPlugin();
	FlapAt[client] = 0.0;
	
	HasSteady[client] = cfg.GetAbility("special_steady").IsMyPlugin();
	
	EndClimb(client);
	HasClimb[client] = cfg.GetAbility("special_climb").IsMyPlugin();
	HasWallHit[client] = cfg.GetAbility("special_wall_hit").IsMyPlugin();
	HasBhop[client] = cfg.GetAbility("special_bhop").IsMyPlugin();
	ClimbReadyAt[client] = 0.0;
	ClimbLeaping[client] = false;
	
	HasGlide[client] = cfg.GetAbility("special_glide").IsMyPlugin();
	GlideSince[client] = 0.0;
	GlideReadyAt[client] = 0.0;

	if(!GravityBy[client] && GetSpecialGravity(client) != 1.0)
		SetEntityGravity(client, GetSpecialGravity(client));

	EndRope(client);
	HasRope[client] = cfg.GetAbility("special_rope").IsMyPlugin();
	RopeReadyAt[client] = 0.0;
	RopeTextAt[client] = 0.0;

	AbilityData ability = cfg.GetAbility("special_flight");
	HasFlight[client] = ability.IsMyPlugin();
	if(HasFlight[client])
	{
		Fuel[client] = ability.GetFloat("start", 1.0);
		FuelAt[client] = 0.0;
		FlightAt[client] = 0.0;
	}
	
	if(!setup || !HasPlaces[client])
	{
		// Every place starts where the boss is
		HasPlaces[client] = true;
		Place[client] = 0;
		for(int i; i < MAXPLACES; i++)
		{
			GetClientAbsOrigin(client, Places[client][i]);
		}
	}
}

public void FF2R_OnBossEquipped(int client, bool weapons)
{
	if(!GravityBy[client] && GetSpecialGravity(client) != 1.0)
		SetEntityGravity(client, GetSpecialGravity(client));
}

public void FF2R_OnBossRemoved(int client)
{
	DanmakuTeleport_BossRemoved(client);
	WallJump_BossRemoved(client);
	EndMove(client);
	if(GhostTimer[client])
		EndGhost(client);
	
	EndClimb(client);
	HasClimb[client] = false;
	HasWallHit[client] = false;
	HasBhop[client] = false;
	EndNoclip(client);
	HasSteady[client] = false;
	HasGlide[client] = false;
	HasFlap[client] = false;
	HasSpecialSpeed[client] = false;

	EndDrop(client);
	if(GetSpecialGravity(client) != 1.0)
		SetEntityGravity(client, 1.0);
	
	for(int target = 1; target <= MaxClients; target++)
	{
		if(!IsClientInGame(target))
			continue;
		
		if(SpeedBy[target] == client || target == client)
			UndoSpeed(target);

		if(GravityBy[target] == client || target == client)
			UndoGravity(target, target == client);
		
		if(DropBy[target] == client)
			EndDrop(target);
	}

	EndRope(client);
	HasRope[client] = false;

	StopFlying(client);

	ForgetBoss(client);
}

public void FF2R_OnBossModifier(int client, ConfigData cfg)
{
	WallJump_BossModifier(client, cfg);
}

public void FF2R_OnAbility(int client, const char[] ability, AbilityData cfg)
{
	if(!StrContains(ability, "rage_danmaku_teleport", false))
	{
		DanmakuTeleport_Rage(client, cfg);
		return;
	}
	
	if(!StrContains(ability, "rage_teleport_aim", false))
	{
		Rage_TeleportAim(client, cfg);
		return;
	}
	
	if(!StrContains(ability, "rage_shuffle", false))
		Rage_Shuffle(client, cfg);
	else if(!StrContains(ability, "rage_target_swap", false))
	{
		int target = GetOnePlayer(client, cfg);
		if(target)
			SwapPlaces(client, target);
	}
	else if(!StrContains(ability, "rage_speed", false))
		Rage_Speed(client, cfg);
	else if(!StrContains(ability, "rage_lunge", false))
		Rage_Lunge(client, ability, cfg);
	else if(!StrContains(ability, "rage_launch", false))
		Rage_Launch(client, cfg);
	else if(!StrContains(ability, "rage_drop", false))
		Rage_Drop(client, ability, cfg);
	else if(!StrContains(ability, "rage_slam", false))
		Rage_Slam(client, ability, cfg);
	else if(!StrContains(ability, "rage_gravity", false))
		Rage_Gravity(client, cfg);
	else if(!StrContains(ability, "rage_noclip", false))
		Rage_Noclip(client, cfg);

	if(!StrContains(ability, "rage_place", false))
		Rage_Place(client, ability, cfg);
}

Handle PrepSetSpeed()
{
	GameData gamedata = new GameData("ff2");
	StartPrepSDKCall(SDKCall_Player);
	PrepSDKCall_SetFromConf(gamedata, SDKConf_Signature, "CTFPlayer::TeamFortress_SetSpeed");
	Handle call = EndPrepSDKCall();
	if(!call)
		LogError("[Gamedata] Could not find CTFPlayer::TeamFortress_SetSpeed");
	
	delete gamedata;
	return call;
}

public void OnLibraryAdded(const char[] name)
{
	Attrib_LibraryAdded(name);
	TF2U_LibraryAdded(name);
	VScript_LibraryAdded(name);
	Subplugin_LibraryAdded(name);
	TF2Tools_LibraryAdded(name);
}

public void OnLibraryRemoved(const char[] name)
{
	Attrib_LibraryRemoved(name);
	TF2U_LibraryRemoved(name);
	VScript_LibraryRemoved(name);
	Subplugin_LibraryRemoved(name);
	TF2Tools_LibraryRemoved(name);
}

public Action OnPlayerRunCmd(int client, int &buttons, int &impulse, float vel[3], float angles[3])
{
	WallJump_RunCmd(client);
	
	bool changed;
	
	if(HasBhop[client] && Bhop(client, buttons))
		changed = true;
	
	if(HasClimb[client] && Climb(client, buttons))
		changed = true;

	return changed ? Plugin_Changed : Plugin_Continue;
}

public void OnPlayerRunCmdPost(int client, int buttons)
{
	DanmakuTeleport_RunCmdPost(client, buttons);
	WallJump_RunCmdPost(client);
	
	if(MoveState[client])
		CheckMove(client);
	
	if(DropBy[client])
		CheckDrop(client);

	if(NoclipUntil[client])
		CheckNoclip(client);

	if(HasFlap[client] && (buttons & IN_JUMP))
		Flap(client);

	if(HasGlide[client])
		Glide(client, buttons);

	if(HasRope[client])
		RunRope(client, buttons);

	if(HasFlight[client])
		Fly(client, buttons);
}

void OnPlayerDeath(Event event, const char[] name, bool dontBroadcast)
{
	int client = GetClientOfUserId(event.GetInt("userid"));
	if(client && !(event.GetInt("death_flags") & TF_DEATHFLAG_DEADRINGER))
	{
		UndoChanges(client);
		EndNoclip(client);
	}
}

void Rage_Shuffle(int client, ConfigData cfg)
{
	int players[MAXTF2PLAYERS], all[MAXTF2PLAYERS], total;
	bool chosen[MAXTF2PLAYERS];	// Two groups can have the same player
	for(int group; group < Group_MAX; group++)
	{
		if(group == Group_Target || !IsChosen(cfg, group, Group_Enemies))
			continue;
		
		int count = GetGroup(client, group, cfg, players);
		for(int i; i < count; i++)
		{
			if(chosen[players[i]])
				continue;
			
			chosen[players[i]] = true;
			all[total++] = players[i];
		}
	}
	
	if(total < 2)
		return;
	
	bool keep = cfg.GetBool("keep speed", true);
	
	char effect[64];
	cfg.GetString("particle", effect, sizeof(effect));
	
	// Everyone goes to the place of the next one. Someone big can need another order
	float spot[MAXTF2PLAYERS][3], ang[MAXTF2PLAYERS][3], vel[MAXTF2PLAYERS][3];
	bool fits;
	for(int tries; tries < MAX_ROOM_TRIES && !fits; tries++)
	{
		SortIntegers(all, total, Sort_Random);
		
		fits = true;
		for(int i; i < total && fits; i++)
		{
			float pos[3];
			GetPlace(all[(i + 1) % total], pos, ang[i], vel[i]);
			fits = FindFreeSpot(all[i], pos, spot[i]);
		}
	}
	
	if(!fits)
		return;
	
	for(int i; i < total; i++)
	{
		MoveDucked(all[i], spot[i]);
		TeleportEntity(all[i], NULL_VECTOR, ang[i], keep ? vel[i] : {0.0, 0.0, 0.0});
		if(effect[0])
			AttachParticle(all[i], effect, 1.0, 75.0);
	}
}

void GetPlace(int client, float pos[3], float ang[3], float vel[3])
{
	GetClientAbsOrigin(client, pos);
	GetClientEyeAngles(client, ang);
	GetEntPropVector(client, Prop_Data, "m_vecVelocity", vel);
}

void SwapPlaces(int client, int target)
{
	float pos1[3], pos2[3];
	GetEntPropVector(client, Prop_Data, "m_vecOrigin", pos1);
	GetEntPropVector(target, Prop_Data, "m_vecOrigin", pos2);
	
	// Nobody moves if one of them has no room at the other place
	float spot1[3], spot2[3];
	if(!FindFreeSpot(client, pos2, spot2) || !FindFreeSpot(target, pos1, spot1))
		return;
	
	MoveDucked(client, spot2);
	MoveDucked(target, spot1);
}

// Crouching first avoids getting stuck where the other player was crouching
void MoveDucked(int client, const float pos[3])
{
	SetEntProp(client, Prop_Send, "m_bDucked", true);
	SetEntityFlags(client, GetEntityFlags(client) | FL_DUCKING);
	TeleportEntity(client, pos, NULL_VECTOR, view_as<float>({0.0, 0.0, 0.0}));
}

void SetConditions(int client, ConfigData cfg, bool on, const char[] key = "always")
{
	char list[256], buffers[32][8];
	cfg.GetString(key, list, sizeof(list));
	int count = ExplodeString(list, ";", buffers, sizeof(buffers), sizeof(buffers[]));
	for(int i; i < count; i++)
	{
		TFCond condition = view_as<TFCond>(StringToInt(buffers[i]));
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

void Rage_Speed(int client, ConfigData cfg)
{
	float until = GetGameTime() + cfg.GetFloat("duration", 10.0);
	char noHealth[32];
	cfg.GetString("no health", noHealth, sizeof(noHealth));
	TrimString(noHealth);
	
	int players[MAXTF2PLAYERS];
	Targets found;
	for(int group; group < Group_MAX; group++)
	{
		if(!HasAmount(cfg, group))
			continue;
		
		int count = GetAmountGroup(client, group, cfg, players, found);
		for(int i; i < count; i++)
		{
			int target = players[i];
			
			char value[32];
			GetAmount(cfg, group, target, found, value, sizeof(value));
			TrimString(value);
			if(StringToFloat(value[IsRelative(value) ? 1 : 0]) <= 0.0)
				continue;
			
			// Another change that still runs doesn't add up
			TFClassType class = TF2_GetPlayerClass(target);
			bool changed = SpeedClass[target] != class;	// Such as by "rage_class"
			if(SpeedUntil[target] < GetGameTime() || changed || (IsRelative(value) && SpeedBase[target] <= 0.0))
			{
				// Their speed is still the changed one
				if(changed && SpeedBy[target] && SDKSetSpeed)
					SDKCall(SDKSetSpeed, target);
				
				SpeedClass[target] = class;
				SpeedBase[target] = GetEntPropFloat(target, Prop_Send, "m_flMaxspeed");
			}
			
			HookSpeed(target);
			SpeedBy[target] = client;
			SpeedValue[target] = ReadSpeed(value, SpeedBase[target]);
			SpeedNoHealth[target] = ReadSpeed(noHealth, SpeedBase[target]);
			SpeedUntil[target] = until;
		}
	}
}

bool IsRelative(const char[] value)
{
	return value[0] == '*' || value[0] == '+';
}

// "400" is a speed, "* 0.5" and "+ 100" change the usual one
float ReadSpeed(const char[] value, float base)
{
	if(value[0] == '*')
		return base * StringToFloat(value[1]);
	
	return value[0] == '+' ? base + StringToFloat(value[1]) : StringToFloat(value);
}

// From 0.0 near death to 1.0 at full health
float GetHealthPart(int client)
{
	BossData boss = FF2R_GetBossData(client);
	int most = boss ? boss.MaxHealth : GetEntProp(GetPlayerResourceEntity(), Prop_Send, "m_iMaxHealth", _, client);
	if(most < 1)
		return 1.0;
	
	float part = float(GetClientHealth(client)) / float(most);
	return part > 1.0 ? 1.0 : part;
}

void HookSpeed(int client)
{
	if(!SpeedHooked[client])
	{
		SpeedHooked[client] = true;
		SDKHook(client, SDKHook_PreThinkPost, SpeedThink);
	}
}

// The game sets the speed again on many occasions, so keep changing it
void SpeedThink(int client)
{
	if(SpeedBy[client] && SpeedUntil[client] < GetGameTime())
		UndoSpeed(client);
	
	if(!SpeedBy[client] && !HasSpecialSpeed[client])
	{
		SpeedHooked[client] = false;
		SDKUnhook(client, SDKHook_PreThinkPost, SpeedThink);
		return;
	}
	
	// A stun slows down or holds the player. The condition alone, such as from rage_condition, does neither and has no flags
	if((TF2_IsPlayerInCondition(client, TFCond_Dazed) && GetEntProp(client, Prop_Send, "m_iStunFlags")) || GetEntPropFloat(client, Prop_Send, "m_flMaxspeed") <= 5.0)
		return;
	
	float speed = SpeedValue[client];
	if(SpeedBy[client])
	{
		if(SpeedNoHealth[client] > 0.0)
			speed += (SpeedNoHealth[client] - speed) * (1.0 - GetHealthPart(client));
	}
	else
	{
		BossData boss = FF2R_GetBossData(client);
		AbilityData cfg;
		if(boss)
			cfg = boss.GetAbility("special_speed");
		
		if(!cfg)
			return;
		
		int condition = cfg.GetInt("while", -1);
		if(condition >= 0 && !TF2_IsPlayerInCondition(client, view_as<TFCond>(condition)))
			return;
		
		float slowest = cfg.GetFloat("full health", 340.0);
		speed = slowest + (cfg.GetFloat("no health", 410.0) - slowest) * (1.0 - GetHealthPart(client));
		
		float watched = cfg.GetFloat("watched");
		if(watched > 0.0)
			speed += (watched - speed) * GetWatched(client, cfg);
	}
	
	SetEntPropFloat(client, Prop_Send, "m_flMaxspeed", speed);
}

// How many of the wanted enemies look at the boss, from 0.0 to 1.0
float GetWatched(int client, ConfigData cfg)
{
	float time = GetGameTime();
	if(WatchedAt[client] <= time && time < WatchedAt[client] + 0.25)
		return WatchedPart[client];
	
	WatchedAt[client] = time;
	
	int players[MAXTF2PLAYERS];
	int count = GetGroup(client, Group_Enemies, null, players);
	int wanted = cfg.GetInt("watchers", 1);
	if(wanted > count)
		wanted = count;
	
	if(wanted < 1)
	{
		WatchedPart[client] = 0.0;
		return 0.0;
	}
	
	float eyes[3];
	GetClientEyePosition(client, eyes);
	float angle = cfg.GetFloat("watch angle", 90.0);
	int watching;
	for(int i; i < count && watching < wanted; i++)
	{
		float pos[3], ang[3], vec[3];
		GetClientEyePosition(players[i], pos);
		GetClientEyeAngles(players[i], ang);
		SubtractVectors(eyes, pos, vec);
		GetVectorAngles(vec, vec);
		if(FloatAbs(AngleBetween(vec[0], ang[0])) <= angle / 2.0 && FloatAbs(AngleBetween(vec[1], ang[1])) <= angle && CanSeeFrom(client, players[i]))
			watching++;
	}
	
	WatchedPart[client] = float(watching) / float(wanted);
	return WatchedPart[client];
}

void UndoSpeed(int client)
{
	if(SpeedBy[client])
	{
		SpeedBy[client] = 0;
		SpeedUntil[client] = 0.0;	// They can come back as another class, so the next one looks at the speed again
		if(SDKSetSpeed)
			SDKCall(SDKSetSpeed, client);
	}
}

Action PlayerTakeDamage(int victim, int &attacker, int &inflictor, float &damage, int &damagetype, int &weapon, float damageForce[3], float damagePosition[3], int damagecustom)
{
	if(DropBy[victim] && (damagetype & DMG_FALL) && DropBy[victim] != victim)
	{
		BossData boss = FF2R_GetBossData(DropBy[victim]);
		AbilityData cfg;
		if(boss)
			cfg = boss.GetAbility(DropAbility[victim]);
		
		if(!cfg || !cfg.GetBool("fall damage", false))
			return Plugin_Handled;
	}
	
	if(HasSteady[victim] && !(damagetype & DMG_PREVENT_PHYSICS_FORCE) && IsSteady(victim, attacker, inflictor))
	{
		// The rest still has to see this hit, so this only changes what it does
		damagetype |= DMG_PREVENT_PHYSICS_FORCE;
		return Plugin_Changed;
	}
	return Plugin_Continue;
}

bool IsSteady(int client, int attacker, int inflictor)
{
	BossData boss = FF2R_GetBossData(client);
	AbilityData cfg;
	if(boss)
		cfg = boss.GetAbility("special_steady");
	
	if(!cfg)
		return false;
	
	int entity = inflictor;
	if(entity > MaxClients && HasEntProp(entity, Prop_Send, "m_hOwnerEntity"))
	{
		char classname[36];
		GetEntityClassname(entity, classname, sizeof(classname));
		if(!StrContains(classname, "obj_sentrygun") || StrEqual(classname, "tf_projectile_sentryrocket"))
			return cfg.GetBool("sentries", true);
	}
	return attacker > 0 && attacker <= MaxClients && cfg.GetBool("players", false);
}

bool CanSeeFrom(int client, int target)
{
	float pos1[3], pos2[3];
	GetClientEyePosition(client, pos1);
	GetClientEyePosition(target, pos2);
	Handle trace = TR_TraceRayFilterEx(pos1, pos2, MASK_PLAYERSOLID_BRUSHONLY, RayType_EndPoint, TraceRay_NoPlayers);
	bool clear = !TR_DidHit(trace);
	delete trace;
	return clear;
}

void StartMove(int client, const char[] ability, ConfigData cfg, int state)
{
	EndMove(client);
	strcopy(MoveAbility[client], sizeof(MoveAbility[]), ability);
	MoveSince[client] = GetGameTime();
	MoveState[client] = state;
	FF2R_GetBossData(client).SetBool("moving", true);	// For "special_button"
	SetConditions(client, cfg, true, "conditions");
}

void EndMove(int client, bool land = false)
{
	int state = MoveState[client];
	if(!state)
		return;
	
	MoveState[client] = Move_None;
	BossData data = FF2R_GetBossData(client);
	if(data)
		data.SetBool("moving", false);
	
	if(state == Move_SlamFreeze)
		SetEntityMoveType(client, MOVETYPE_WALK);
	
	if(state == Move_SlamDrop)
		SetEntityGravity(client, GetUsualGravity(client));
	
	if(MoveThirdPerson[client])
	{
		MoveThirdPerson[client] = false;
		SetVariantInt(0);
		AcceptEntityInput(client, "SetForcedTauntCam");
	}
	
	BossData boss = FF2R_GetBossData(client);
	AbilityData cfg;
	if(boss)
		cfg = boss.GetAbility(MoveAbility[client]);
	
	if(cfg)
	{
		SetConditions(client, cfg, false, "conditions");
		if(land)
			DoSlots(client, cfg, "low", "high");
	}
}

void LungeAngles(int client, ConfigData cfg, float ang[3])
{
	bool spot = MoveTarget[client] == -1;
	int target = spot ? 0 : GetClientOfUserId(MoveTarget[client]);
	if(spot || (target && IsClientInGame(target) && IsPlayerAlive(target)))
	{
		float pos[3], vec[3];
		GetClientAbsOrigin(client, pos);
		if(spot)
			vec = MovePlace[client];
		else
			GetClientAbsOrigin(target, vec);
		
		SubtractVectors(vec, pos, vec);
		GetVectorAngles(vec, ang);
		if(ang[0] > 180.0)
			ang[0] -= 360.0;
	}
	else if(MoveTarget[client])
	{
		ang = MoveAngles[client];	// The player is gone, so go on in the same direction
		return;
	}
	else
	{
		GetClientEyeAngles(client, ang);
	}
	
	if(cfg.GetFloat("upward"))
	{
		ang[0] = 0.0;
		return;
	}
	
	float limit = cfg.GetFloat("up", 45.0);
	if(ang[0] < -limit)
		ang[0] = -limit;
	
	limit = cfg.GetFloat("down", 45.0);
	if(ang[0] > limit)
		ang[0] = limit;
}

void Rage_Lunge(int client, const char[] ability, ConfigData cfg)
{
	int target;
	int where = GetWhere(cfg);
	if(HasTargets(cfg))
	{
		Spot place;
		if(!GetOnePlace(client, cfg, place))
			return;
		
		target = place.User;
		if(!target)
		{
			target = -1;
			MovePlace[client] = place.Pos;
		}
	}
	else if(where != -1 && where != WHERE_LOOK)
	{
		int players[MAXTF2PLAYERS];
		int count = where == Group_Boss ? 0 : GetGroupWithin(client, where, GetWhereDistance(cfg), 0.0, players);
		if(!count)
			return;
		
		target = GetClientUserId(players[GetURandomInt() % count]);
	}
	
	StartMove(client, ability, cfg, Move_Lunge);
	MoveTarget[client] = target;
	
	float ang[3];
	LungeAngles(client, cfg, ang);
	MoveAngles[client] = ang;
	
	float vel[3];
	GetAngleVectors(ang, vel, NULL_VECTOR, NULL_VECTOR);
	ScaleVector(vel, cfg.GetFloat("speed", 1100.0));
	if(cfg.GetFloat("upward"))
		vel[2] = cfg.GetFloat("upward");
	else if(!(GetEntityFlags(client) & FL_ONGROUND) && !GetEntProp(client, Prop_Send, "m_nWaterLevel"))
	{
		vel[2] += 50.0;
	}
	else if(vel[2] < 310.0)
	{
		vel[2] = 310.0;	// Enough to get off the ground
	}
	
	TeleportEntity(client, NULL_VECTOR, NULL_VECTOR, vel);
	FF2R_EmitBossSoundToAll("sound_lunge", client, _, client, _, SNDLEVEL_TRAFFIC);
}

void Rage_Slam(int client, const char[] ability, ConfigData cfg)
{
	StartMove(client, ability, cfg, Move_SlamFreeze);
	
	TeleportEntity(client, NULL_VECTOR, NULL_VECTOR, {0.0, 0.0, 0.0});
	SetEntityMoveType(client, MOVETYPE_NONE);
	
	if(cfg.GetBool("thirdperson", true) && !GetEntProp(client, Prop_Send, "m_nForceTauntCam"))
	{
		MoveThirdPerson[client] = true;
		SetVariantInt(1);
		AcceptEntityInput(client, "SetForcedTauntCam");
	}
	
	FF2R_EmitBossSoundToAll("sound_slam", client, _, client, _, SNDLEVEL_TRAFFIC);
}

void CheckMove(int client)
{
	BossData boss = FF2R_GetBossData(client);
	AbilityData cfg;
	if(boss)
		cfg = boss.GetAbility(MoveAbility[client]);
	
	if(!cfg || !IsPlayerAlive(client))
	{
		EndMove(client);
		return;
	}
	
	float vel[3];
	GetEntPropVector(client, Prop_Data, "m_vecVelocity", vel);
	bool swimming = GetEntProp(client, Prop_Send, "m_nWaterLevel") > 1;
	bool landed = swimming || (GetEntityFlags(client) & FL_ONGROUND);
	float passed = GetGameTime() - MoveSince[client];
	
	switch(MoveState[client])
	{
		case Move_Lunge:
		{
			if(passed >= cfg.GetFloat("duration", 1.0) || (passed > 0.1 && landed && cfg.GetBool("land", true)))
			{
				EndMove(client, true);
				return;
			}
			
			int target = GetClientOfUserId(MoveTarget[client]);
			if(target && IsClientInGame(target) && IsPlayerAlive(target) && cfg.GetBool("land", true) && AreTouching(client, target))
			{
				EndMove(client, true);
				return;
			}
			
			if(cfg.GetBool("steer", false))
			{
				LungeAngles(client, cfg, MoveAngles[client]);
				
				float push[3];
				GetAngleVectors(MoveAngles[client], push, NULL_VECTOR, NULL_VECTOR);
				ScaleVector(push, cfg.GetFloat("speed", 1100.0));
				TeleportEntity(client, NULL_VECTOR, NULL_VECTOR, push);
				return;
			}
			
			// Hitting something would stop it
			if(vel[0] * vel[0] + vel[1] * vel[1] < 10000.0)
			{
				float push[3];
				GetAngleVectors(MoveAngles[client], push, NULL_VECTOR, NULL_VECTOR);
				ScaleVector(push, cfg.GetFloat("speed", 1100.0));
				push[2] = vel[2];
				TeleportEntity(client, NULL_VECTOR, NULL_VECTOR, push);
			}
		}
		case Move_SlamFreeze:
		{
			if(passed < cfg.GetFloat("freeze", 0.1))
				return;
			
			MoveState[client] = Move_SlamRise;
			SetEntityMoveType(client, MOVETYPE_WALK);
			vel[0] = 0.0;
			vel[1] = 0.0;
			vel[2] = cfg.GetFloat("upward", 800.0);
			TeleportEntity(client, NULL_VECTOR, NULL_VECTOR, vel);
		}
		case Move_SlamRise:
		{
			if(passed >= cfg.GetFloat("delay", 1.1))
			{
				MoveState[client] = Move_SlamDrop;
				vel[0] = 0.0;
				vel[1] = 0.0;
				vel[2] = -100.0;
				TeleportEntity(client, NULL_VECTOR, NULL_VECTOR, vel);
				SetEntityGravity(client, cfg.GetFloat("gravity", 10.0));
			}
			else if(vel[2] < 0.0)
			{
				vel[2] = 0.0;	// Hang in the air until it's time
				TeleportEntity(client, NULL_VECTOR, NULL_VECTOR, vel);
			}
		}
		case Move_SlamDrop:
		{
			if(landed)
				EndMove(client, !swimming);
		}
	}
}

// Close enough that one of them can't walk on
bool AreTouching(int client, int target)
{
	float pos1[3], pos2[3], mins1[3], mins2[3], maxs1[3], maxs2[3];
	GetClientAbsOrigin(client, pos1);
	GetClientAbsOrigin(target, pos2);
	GetClientMins(client, mins1);
	GetClientMins(target, mins2);
	GetClientMaxs(client, maxs1);
	GetClientMaxs(target, maxs2);
	for(int i; i < 3; i++)
	{
		if(pos1[i] + mins1[i] > pos2[i] + maxs2[i] + 8.0 || pos2[i] + mins2[i] > pos1[i] + maxs1[i] + 8.0)
			return false;
	}
	return true;
}

void Rage_Launch(int client, ConfigData cfg)
{
	float forwards = cfg.GetFloat("forward", 1.0);
	float push = cfg.GetFloat("push");
	bool sound;
	
	// Launches everyone once. Somebody in two groups gets the speed of the last one
	int players[MAXTF2PLAYERS];
	float speeds[MAXTF2PLAYERS];
	Targets found;
	for(int group; group < Group_MAX; group++)
	{
		if(!HasAmount(cfg, group))
			continue;
		
		int count = GetAmountGroup(client, group, cfg, players, found);
		for(int i; i < count; i++)
		{
			char buffer[16];
			GetAmount(cfg, group, players[i], found, buffer, sizeof(buffer));
			float upward = StringToFloat(buffer);
			if(upward)
				speeds[players[i]] = upward;
		}
	}
	
	for(int target = 1; target <= MaxClients; target++)
	{
		if(!speeds[target])
			continue;
		
		float vel[3], ang[3], dir[3];
		GetEntPropVector(target, Prop_Data, "m_vecVelocity", vel);
		GetClientEyeAngles(target, ang);
		ang[0] = 0.0;
		GetAngleVectors(ang, dir, NULL_VECTOR, NULL_VECTOR);
		vel[0] = vel[0] * forwards + dir[0] * push;
		vel[1] = vel[1] * forwards + dir[1] * push;
		vel[2] = speeds[target];
		LiftOff(target);
		TeleportEntity(target, NULL_VECTOR, NULL_VECTOR, vel);
		sound = true;
	}
	
	if(sound)
		FF2R_EmitBossSoundToAll("sound_launch", client, _, client, _, SNDLEVEL_TRAFFIC);
}

void Rage_Drop(int client, const char[] ability, ConfigData cfg)
{
	bool sound;
	int players[MAXTF2PLAYERS];
	for(int group; group < Group_MAX; group++)
	{
		if(!IsChosen(cfg, group, Group_Boss))
			continue;
		
		int count = GetGroup(client, group, cfg, players);
		for(int i; i < count; i++)
		{
			int target = players[i];
			bool ground = view_as<bool>(GetEntityFlags(target) & (FL_ONGROUND|FL_INWATER));
			if(ground)
			{
				if(target == client)
					DoSlots(client, cfg, "low", "high");
				
				continue;
			}
			
			EndDrop(target);
			DropBy[target] = client;
			strcopy(DropAbility[target], sizeof(DropAbility[]), ability);
			SetEntityGravity(target, cfg.GetFloat("gravity", 6.0));
			
			float vel[3];
			GetEntPropVector(target, Prop_Data, "m_vecVelocity", vel);
			vel[2] = -cfg.GetFloat("speed", 1000.0);
			TeleportEntity(target, NULL_VECTOR, NULL_VECTOR, vel);
			sound = true;
		}
	}
	
	if(sound)
		FF2R_EmitBossSoundToAll("sound_drop", client, _, client, _, SNDLEVEL_TRAFFIC);
}

void CheckDrop(int client)
{
	if(!IsPlayerAlive(client))
	{
		EndDrop(client);
		return;
	}
	
	if(!(GetEntityFlags(client) & (FL_ONGROUND|FL_INWATER)))
		return;
	
	int by = DropBy[client];
	EndDrop(client);
	
	BossData boss = FF2R_GetBossData(by);
	AbilityData cfg;
	if(boss)
		cfg = boss.GetAbility(DropAbility[client]);
	
	if(!cfg)
		return;
	
	if(client != by)
		SetTarget(by, client);
	
	DoSlots(by, cfg, "low", "high");
}

void EndDrop(int client)
{
	if(!DropBy[client])
		return;
	
	DropBy[client] = 0;
	SetEntityGravity(client, GetUsualGravity(client));
}

void Rage_Gravity(int client, ConfigData cfg)
{
	float duration = cfg.GetFloat("duration", 10.0);
	
	int players[MAXTF2PLAYERS];
	Targets found;
	for(int group; group < Group_MAX; group++)
	{
		if(!HasAmount(cfg, group))
			continue;
		
		int count = GetAmountGroup(client, group, cfg, players, found);
		for(int i; i < count; i++)
		{
			int target = players[i];
			
			char buffer[16];
			if(!GetAmount(cfg, group, target, found, buffer, sizeof(buffer)))
				continue;
			
			float gravity = StringToFloat(buffer);
			if(gravity <= 0.0)
				gravity = 0.001;	// The game takes zero for normal
			
			GravityBy[target] = client;
			GravityValue[target] = gravity;
			delete GravityTimer[target];
			GravityTimer[target] = CreateTimer(duration, Timer_UndoGravity, target);
			if(!HasMoveGravity(target))
				SetEntityGravity(target, gravity);
		}
	}
}

Action Timer_UndoGravity(Handle timer, int client)
{
	GravityTimer[client] = null;
	UndoGravity(client);
	return Plugin_Continue;
}

void UndoGravity(int client, bool removed = false)
{
	if(GravityBy[client])
	{
		GravityBy[client] = 0;
		delete GravityTimer[client];
		if(removed || !HasMoveGravity(client))
			SetEntityGravity(client, removed ? 1.0 : GetSpecialGravity(client));
	}
}

// If a slam, a drop or a climb has its own gravity now. It sets the usual one again when it ends
bool HasMoveGravity(int client)
{
	return DropBy[client] || MoveState[client] == Move_SlamDrop || Climbing[client];
}

// The gravity a player has outside such a move
float GetUsualGravity(int client)
{
	return GravityBy[client] ? GravityValue[client] : GetSpecialGravity(client);
}

// The gravity a player has when nothing is changing it
float GetSpecialGravity(int client)
{
	BossData boss = Subplugin_GetBossData(client);
	if(boss)
	{
		AbilityData cfg = boss.GetAbility("special_gravity");
		if(cfg.IsMyPlugin())
			return cfg.GetFloat("gravity", 1.0);
	}
	return 1.0;
}

void UndoChanges(int client)
{
	UndoSpeed(client);
	EndDrop(client);
	UndoGravity(client);
}

// For players who are leaving
void ForgetChanges(int client)
{
	SpeedBy[client] = 0;
	SpeedUntil[client] = 0.0;
	SpeedHooked[client] = false;
	HasSpecialSpeed[client] = false;
	GravityBy[client] = 0;
	DropBy[client] = 0;
	delete GravityTimer[client];
}

void Flap(int client)
{
	float time = GetGameTime();
	if(FlapAt[client] > time || !IsPlayerAlive(client) || (GetEntityFlags(client) & (FL_ONGROUND|FL_INWATER)))
		return;
	
	BossData boss = FF2R_GetBossData(client);
	AbilityData cfg;
	if(boss)
		cfg = boss.GetAbility("special_flap");
	
	if(!cfg)
		return;
	
	float rage = boss.GetFloat("charge0") - cfg.GetFloat("cost", 5.0);
	if(rage < 0.0)
		return;
	
	boss.SetFloat("charge0", rage);
	FlapAt[client] = time + cfg.GetFloat("interval", 0.5);
	
	float vel[3], ang[3], forwards[3];
	GetEntPropVector(client, Prop_Data, "m_vecVelocity", vel);
	GetClientEyeAngles(client, ang);
	GetAngleVectors(ang, forwards, NULL_VECTOR, NULL_VECTOR);
	
	float force = cfg.GetFloat("forward", 50.0);
	vel[0] += forwards[0] * force;
	vel[1] += forwards[1] * force;
	vel[2] = cfg.GetFloat("upward", 750.0);
	TeleportEntity(client, NULL_VECTOR, NULL_VECTOR, vel);
	
	FF2R_EmitBossSoundToAll("sound_flap", client, _, client, SNDCHAN_AUTO, SNDLEVEL_NORMAL);
}

// Returns true if it took away buttons
bool Climb(int client, int &buttons)
{
	bool jump = view_as<bool>(buttons & IN_JUMP);
	bool jumped = jump && !ClimbJumpHeld[client];
	ClimbJumpHeld[client] = jump;
	
	if(ClimbLeaping[client])
	{
		// The game would take the held key for a new press. For a Scout that is a double jump, which stops the leap
		ClimbLeaping[client] = jump;
		if(jump)
			buttons &= ~IN_JUMP;
	}
	
	bool leaping = ClimbLeaping[client];
	BossData boss = FF2R_GetBossData(client);
	AbilityData cfg;
	if(boss)
		cfg = boss.GetAbility("special_climb");
	
	float time = GetGameTime();
	if(!cfg || !(buttons & (1 << cfg.GetInt("button", 11))) || ClimbReadyAt[client] > time || !IsPlayerAlive(client)
		|| (GetEntityFlags(client) & (FL_ONGROUND|FL_INWATER)) || !FindWall(client, cfg.GetFloat("distance", 45.0)))
	{
		EndClimb(client);
		return leaping;
	}
	
	if(!Climbing[client])
	{
		Climbing[client] = true;
		SetEntityGravity(client, 0.00001);	// 0 means the default
		FF2R_EmitBossSoundToAll("sound_climb", client, _, client, _, SNDLEVEL_NORMAL);
	}
	
	int side;
	if(buttons & IN_MOVELEFT)
		side++;
	
	if(buttons & IN_MOVERIGHT)
		side--;
	
	float ang[3], vel[3];
	if(jumped)
	{
		// A bit away from the wall, also to the sides
		ang[0] = -cfg.GetFloat("jump angle", 25.0);
		ang[1] = ClimbYaw[client] + (side ? side * 105.0 : 180.0);
		GetAngleVectors(ang, vel, NULL_VECTOR, NULL_VECTOR);
		ScaleVector(vel, cfg.GetFloat("jump", 550.0));
		
		EndClimb(client);
		ClimbReadyAt[client] = time + 0.2;
		ClimbLeaping[client] = true;
		TeleportEntity(client, NULL_VECTOR, NULL_VECTOR, vel);
		
		buttons &= ~IN_JUMP;
		return true;
	}
	
	float eyes[3];
	GetClientEyeAngles(client, eyes);
	
	int up;
	if(FloatAbs(eyes[0]) >= cfg.GetFloat("look", 25.0))
	{
		if(buttons & IN_FORWARD)
			up++;
		
		if(buttons & IN_BACK)
			up--;
		
		if(eyes[0] > 0.0)
			up = -up;
	}
	
	if(side || up)
	{
		float direction[3];
		ang[1] = ClimbYaw[client] + 90.0;
		GetAngleVectors(ang, direction, NULL_VECTOR, NULL_VECTOR);
		vel[0] = direction[0] * side;
		vel[1] = direction[1] * side;
		vel[2] = float(up);
		NormalizeVector(vel, vel);
		ScaleVector(vel, cfg.GetFloat("speed", 400.0));
	}
	
	// Pushes against the wall, harder than the boss can walk away from it
	float wall[3];
	ang[1] = ClimbYaw[client];
	GetAngleVectors(ang, wall, NULL_VECTOR, NULL_VECTOR);
	ScaleVector(wall, 200.0);
	AddVectors(vel, wall, vel);
	
	float turn = cfg.GetFloat("turn", 45.0);
	float away = AngleBetween(eyes[1], ClimbYaw[client]);
	if(FloatAbs(away) > turn)
	{
		eyes[1] = ClimbYaw[client] + (away > 0.0 ? turn : -turn);
		TeleportEntity(client, NULL_VECTOR, eyes, vel);
	}
	else
	{
		TeleportEntity(client, NULL_VECTOR, NULL_VECTOR, vel);
	}
	
	int taken = IN_JUMP;
	if(!cfg.GetBool("attack", true))
		taken |= IN_ATTACK|IN_ATTACK2|IN_ATTACK3;
	
	if(!(buttons & taken))
		return leaping;
	
	buttons &= ~taken;
	return true;
}

void EndClimb(int client)
{
	if(!Climbing[client])
		return;
	
	Climbing[client] = false;
	SetEntityGravity(client, GetUsualGravity(client));
}

// Looks around for the closest wall. Keeps the one the boss is on when another is about as close
bool FindWall(int client, float distance)
{
	static const float mins[] = {-4.0, -4.0, -20.0};
	static const float maxs[] = {4.0, 4.0, 20.0};
	
	float start[3];
	GetClientAbsOrigin(client, start);
	start[2] += 42.0;
	
	float closest = 9999.0;
	float yaw;
	for(int i; i < 16; i++)
	{
		float ang[3], end[3];
		ang[1] = i * 22.5 + (Climbing[client] ? ClimbYaw[client] : 0.0);
		GetAngleVectors(ang, end, NULL_VECTOR, NULL_VECTOR);
		ScaleVector(end, distance);
		AddVectors(start, end, end);
		
		TR_TraceHullFilter(start, end, mins, maxs, MASK_PLAYERSOLID_BRUSHONLY, TraceNoEntities);
		if(!TR_DidHit() || TR_StartSolid())
			continue;
		
		float normal[3];
		TR_GetPlaneNormal(null, normal);
		if(FloatAbs(normal[2]) > 0.7)
			continue;	// A floor or a ceiling
		
		float away = TR_GetFraction() * distance;
		if(away >= closest - 4.0)
			continue;
		
		closest = away;
		yaw = RadToDeg(ArcTangent2(-normal[1], -normal[0]));
	}
	
	if(closest > distance)
		return false;
	
	ClimbYaw[client] = yaw;
	return true;
}

bool TraceNoEntities(int entity, int contentsMask)
{
	return !entity;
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

void OnAirblast(Event event, const char[] name, bool dontBroadcast)
{
	int client = GetClientOfUserId(event.GetInt("ownerid"));
	if(event.GetInt("weaponid") || !client || !Climbing[client])
		return;
	
	float duration;
	BossData boss = FF2R_GetBossData(client);
	if(boss)
	{
		AbilityData cfg = boss.GetAbility("special_climb");
		if(cfg)
			duration = cfg.GetFloat("airblast", 0.75);
	}
	
	if(duration <= 0.0)
		return;
	
	EndClimb(client);
	ClimbReadyAt[client] = GetGameTime() + duration;
}

void Glide(int client, int buttons)
{
	bool jump = view_as<bool>(buttons & IN_JUMP);
	bool pressed = jump && !GlideJumpHeld[client];
	GlideJumpHeld[client] = jump;
	
	bool midair = IsPlayerAlive(client) && !(GetEntityFlags(client) & (FL_ONGROUND|FL_INWATER));
	
	// The jump that leaves the ground is already in midair here
	bool started = midair && !GlideMidair[client];
	GlideMidair[client] = midair;
	if(!GlideSince[client] && (!midair || started || !pressed))
		return;
	
	BossData boss = FF2R_GetBossData(client);
	AbilityData cfg;
	if(boss)
		cfg = boss.GetAbility("special_glide");
	
	if(!cfg)
		return;
	
	float velocity[3];
	GetEntPropVector(client, Prop_Data, "m_vecVelocity", velocity);
	
	float time = GetGameTime();
	if(!GlideSince[client])
	{
		// Without a speed the glide is off, unless it rises
		if(GlideReadyAt[client] > time || (cfg.GetFloat("speed", 50.0) <= 0.0 && cfg.GetFloat("decay") >= 0.0))
			return;
		
		// Jump is often pressed right after a super jump, which would start the glide at the top
		if(velocity[2] > GLIDE_MAX_RISE && !cfg.GetBool("rising", true))
			return;
		
		GlideSince[client] = time;
		FF2R_EmitBossSoundToAll("sound_glide", client, _, client, _, SNDLEVEL_TRAFFIC);
	}
	else
	{
		float duration = cfg.GetFloat("duration", 5.0);
		bool stopped = cfg.GetBool("hold") ? !jump : pressed;
		if(stopped || !midair || (duration > 0.0 && GlideSince[client] + duration <= time))
		{
			GlideSince[client] = 0.0;
			GlideReadyAt[client] = time + cfg.GetFloat("cooldown", 2.0);
			return;
		}
	}
	
	float lowest = -(cfg.GetFloat("speed", 50.0) + (time - GlideSince[client]) * cfg.GetFloat("decay"));
	if(velocity[2] < lowest)
	{
		velocity[2] = lowest;
		TeleportEntity(client, NULL_VECTOR, NULL_VECTOR, velocity);
	}
}

void Rage_Noclip(int client, ConfigData cfg)
{
	ConVar speed = FindConVar("sv_noclipspeed");
	ConVar accelerate = FindConVar("sv_noclipaccelerate");
	if(speed && accelerate)
	{
		if(!NoclipOldSpeed)
		{
			NoclipOldSpeed = speed.FloatValue;
			NoclipOldAccelerate = accelerate.FloatValue;
		}
		
		SetQuietly(speed, cfg.GetFloat("speed", 2.0));
		SetQuietly(accelerate, cfg.GetFloat("acceleration", 10.0));
	}
	
	if(!NoclipUntil[client])
		GetClientAbsOrigin(client, NoclipFree[client]);
	
	NoclipUntil[client] = GetGameTime() + cfg.GetFloat("duration", 10.0);
	SetEntityMoveType(client, MOVETYPE_NOCLIP);
}

void CheckNoclip(int client)
{
	if(!IsStuck(client))
		GetClientAbsOrigin(client, NoclipFree[client]);
	
	if(GetGameTime() > NoclipUntil[client])
	{
		EndNoclip(client);
	}
	else if(GetEntityMoveType(client) == MOVETYPE_WALK)
	{
		// Something else ended, such as "rage_explosive_dance". Walking inside a wall would leave them stuck
		SetEntityMoveType(client, MOVETYPE_NOCLIP);
	}
}

void EndNoclip(int client)
{
	if(!NoclipUntil[client])
		return;
	
	NoclipUntil[client] = 0.0;
	if(GetEntityMoveType(client) == MOVETYPE_NOCLIP)
		SetEntityMoveType(client, MOVETYPE_WALK);
	
	if(IsPlayerAlive(client) && IsStuck(client))
		TeleportEntity(client, NoclipFree[client], _, view_as<float>({0.0, 0.0, 0.0}));
	
	for(int target = 1; target <= MaxClients; target++)
	{
		if(NoclipUntil[target])
			return;
	}
	
	RestoreNoclipSpeed();
}

void RestoreNoclipSpeed()
{
	if(!NoclipOldSpeed)
		return;
	
	SetQuietly(FindConVar("sv_noclipspeed"), NoclipOldSpeed);
	SetQuietly(FindConVar("sv_noclipaccelerate"), NoclipOldAccelerate);
	NoclipOldSpeed = 0.0;
}

// Without "Server cvar 'sv_noclipspeed' changed to 2" in the chat of everyone
void SetQuietly(ConVar cvar, float value)
{
	int flags = cvar.Flags;
	cvar.Flags = flags & ~FCVAR_NOTIFY;
	cvar.FloatValue = value;
	cvar.Flags = flags;
}

bool IsStuck(int client)
{
	float pos[3], mins[3], maxs[3];
	GetClientAbsOrigin(client, pos);
	GetClientMins(client, mins);
	GetClientMaxs(client, maxs);
	TR_TraceHullFilter(pos, pos, mins, maxs, MASK_PLAYERSOLID, TraceRay_NoPlayers);
	return TR_DidHit() || TR_PointOutsideWorld(pos);
}

// Lets go of jump in the air, so that landing counts as a new press, and gives back the speed the game takes away
bool Bhop(int client, int &buttons)
{
	if(!(buttons & IN_JUMP) || !IsPlayerAlive(client) || GetEntityMoveType(client) != MOVETYPE_WALK || GetEntProp(client, Prop_Data, "m_nWaterLevel") > 1)
	{
		BhopSpeed[client] = 0.0;
		BhopJumped[client] = false;
		return false;
	}
	
	if(GetEntityFlags(client) & FL_ONGROUND)
	{
		BhopJumped[client] = true;
		return false;
	}
	
	float vel[3];
	GetEntPropVector(client, Prop_Data, "m_vecVelocity", vel);
	float speed = SquareRoot(vel[0] * vel[0] + vel[1] * vel[1]);
	
	if(BhopJumped[client])
	{
		BhopJumped[client] = false;
		BossData boss = FF2R_GetBossData(client);
		AbilityData cfg;
		if(boss)
			cfg = boss.GetAbility("special_bhop");
		
		if(cfg && speed > 1.0)
		{
			float wanted = BhopSpeed[client] * cfg.GetFloat("keep", 1.0) + cfg.GetFloat("add");
			float maximum = cfg.GetFloat("maximum");
			if(maximum > 0.0 && wanted > maximum)
				wanted = maximum;
			
			if(wanted > speed)
			{
				vel[0] *= wanted / speed;
				vel[1] *= wanted / speed;
				TeleportEntity(client, _, _, vel);
				speed = wanted;
			}
		}
	}
	
	BhopSpeed[client] = speed;
	
	// A Scout still needs the button for the second jump
	buttons &= ~IN_JUMP;
	return true;
}

public Action TF2_CalcIsAttackCritical(int client, int weapon, char[] classname, bool &result)
{
	if(HasWallHit[client] && weapon == GetPlayerWeaponSlot(client, TFWeaponSlot_Melee))
		WallHit(client, weapon);

	return Plugin_Continue;
}

void WallHit(int client, int weapon)
{
	BossData boss = FF2R_GetBossData(client);
	AbilityData cfg;
	if(boss)
		cfg = boss.GetAbility("special_wall_hit");
	
	if(!cfg)
		return;
	
	if(GetEntityFlags(client) & FL_ONGROUND)
		WallHits[client] = 0;
	
	int limit = cfg.GetInt("limit");
	if(limit > 0 && WallHits[client] >= limit)
		return;
	
	float pos[3], ang[3], end[3], normal[3];
	GetClientEyePosition(client, pos);
	GetClientEyeAngles(client, ang);
	GetAngleVectors(ang, end, NULL_VECTOR, NULL_VECTOR);
	ScaleVector(end, cfg.GetFloat("distance", 100.0));
	AddVectors(pos, end, end);
	
	TR_TraceRayFilter(pos, end, MASK_PLAYERSOLID, RayType_EndPoint, TraceRay_NoPlayers);
	if(!TR_DidHit())
		return;
	
	// A wall, not a floor, ceiling or slope
	TR_GetPlaneNormal(null, normal);
	if(FloatAbs(normal[2]) > 0.5)
		return;
	
	WallHits[client]++;
	
	float vel[3];
	GetEntPropVector(client, Prop_Data, "m_vecVelocity", vel);
	vel[2] = cfg.GetFloat("upward", 600.0);
	TeleportEntity(client, NULL_VECTOR, NULL_VECTOR, vel);
	FF2R_EmitBossSoundToAll("sound_wall_hit", client, _, client, _, SNDLEVEL_NORMAL);
	
	if(cfg.GetFloat("cooldown") > 0.0)
	{
		DataPack pack = new DataPack();
		pack.WriteCell(EntIndexToEntRef(weapon));
		pack.WriteFloat(cfg.GetFloat("cooldown"));
		RequestFrame(Frame_WallHit, pack);
	}
}

void Frame_WallHit(DataPack pack)
{
	pack.Reset();
	int weapon = EntRefToEntIndex(pack.ReadCell());
	if(weapon != INVALID_ENT_REFERENCE)
		SetEntPropFloat(weapon, Prop_Send, "m_flNextPrimaryAttack", GetGameTime() + pack.ReadFloat());
	
	delete pack;
}

// Ends everything that is going on
void ClearAll()
{
	for(int client = 1; client <= MaxClients; client++)
	{
		if(IsClientInGame(client))
			EndRope(client);
	}
}

// The settings of an ability that goes on, or null when it is not there anymore
AbilityData GetSettings(int client, const char[] ability)
{
	BossData boss = FF2R_GetBossData(client);
	return boss ? boss.GetAbility(ability) : null;
}

// The text in the language of a player
bool GetText(int client, ConfigData cfg, char[] text, int length)
{
	char lang[8], key[16];
	GetLanguageInfo(GetClientLanguage(client), lang, sizeof(lang));
	FormatEx(key, sizeof(key), "text_%s", lang);
	return cfg.GetString(key, text, length) || cfg.GetString("text", text, length) || cfg.GetString("text_en", text, length);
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
			
			SetHudTextParams(-1.0, cfg.GetFloat("y", 0.7), 0.35, 255, ready ? 255 : 64, ready ? 255 : 64, 255, _, _, 0.01, 0.1);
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

void ForgetBoss(int client)
{
	HasFlight[client] = false;
	Flying[client] = false;
	HasPlaces[client] = false;
}

void Rage_Place(int client, const char[] ability, ConfigData cfg)
{
	char action[16];
	cfg.GetString("action", action, sizeof(action), "go");
	if(StrEqual(action, "mark", false))
	{
		GetClientAbsOrigin(client, Places[client][Place[client]]);
	}
	else if(StrEqual(action, "next", false))
	{
		int places = cfg.GetInt("places", 1);
		if(places > MAXPLACES)
			places = MAXPLACES;
		
		Place[client] = Place[client] + 1 < places ? Place[client] + 1 : 0;
	}
	else if(StrEqual(action, "go", false))
	{
		float vel[3];
		if(cfg.GetBool("keep speed", false))
			GetEntPropVector(client, Prop_Data, "m_vecVelocity", vel);
		
		TeleportEntity(client, Places[client][Place[client]], NULL_VECTOR, vel);
	}
	else
	{
		LogError("[Boss] '%s' has no action called '%s'", ability, action);
	}
}

void Fly(int client, int buttons)
{
	BossData boss = FF2R_GetBossData(client);
	AbilityData cfg;
	if(boss && IsPlayerAlive(client))
		cfg = boss.GetAbility("special_flight");
	
	if(!cfg)
	{
		StopFlying(client);
		return;
	}
	
	float time = GetGameTime();
	float passed = FlightAt[client] ? time - FlightAt[client] : 0.0;
	FlightAt[client] = time;
	if(passed > 0.1)
		passed = 0.1;
	
	if((buttons & (1 << cfg.GetInt("button", 1))) && Fuel[client] > 0.0 && GetEntityMoveType(client) == MOVETYPE_WALK && !TF2_IsPlayerInCondition(client, TFCond_Dazed))
	{
		float duration = cfg.GetFloat("duration", 3.0);
		Fuel[client] -= duration > 0.0 ? passed / duration : 1.0;
		if(Fuel[client] < 0.0)
			Fuel[client] = 0.0;
		
		FuelAt[client] = time + cfg.GetFloat("delay", 3.0);
		
		float vel[3];
		GetEntPropVector(client, Prop_Data, "m_vecVelocity", vel);
		vel[2] += cfg.GetFloat("lift", 1000.0) * passed;
		if((GetEntityFlags(client) & FL_ONGROUND) && vel[2] < 300.0)
			vel[2] = 300.0;	// Less doesn't get a player off the ground
		
		TeleportEntity(client, NULL_VECTOR, NULL_VECTOR, vel);
		
		if(!Flying[client])
		{
			Flying[client] = true;
			PlayFlightSound(client, cfg, "sound", "weapons/flame_thrower_dg_loop.wav");
		}
	}
	else
	{
		if(Flying[client])
		{
			StopFlying(client);
			PlayFlightSound(client, cfg, "end sound", "weapons/flame_thrower_end.wav");
		}
		
		if(Fuel[client] < 1.0 && time >= FuelAt[client])
		{
			float refill = cfg.GetFloat("refill", 10.0);
			Fuel[client] += refill > 0.0 ? passed / refill : 1.0;
			if(Fuel[client] > 1.0)
				Fuel[client] = 1.0;
		}
	}
	
	if(time < FlightTextAt[client] || (buttons & IN_SCORE) || !FF2R_GetClientHud(client))
		return;
	
	FlightTextAt[client] = time + 0.1;
	
	char lang[8], key[16], text[64], number[8];
	GetLanguageInfo(GetClientLanguage(client), lang, sizeof(lang));
	FormatEx(key, sizeof(key), "text_%s", lang);
	if(!cfg.GetString(key, text, sizeof(text)) && !cfg.GetString("text", text, sizeof(text)) && !cfg.GetString("text_en", text, sizeof(text)))
		return;
	
	IntToString(RoundToFloor(Fuel[client] * 100.0), number, sizeof(number));
	ReplaceStringEx(text, sizeof(text), "%d", number);
	ReplaceString(text, sizeof(text), "%%", "%");
	
	int low = RoundToFloor(Fuel[client] * 255.0);
	SetHudTextParams(-1.0, cfg.GetFloat("y", 0.7), 0.25, 255, low, low, 255, _, _, 0.01, 0.1);
	ShowSyncHudText(client, SyncFlight, "%s", text);
}

void PlayFlightSound(int client, ConfigData cfg, const char[] key, const char[] usual)
{
	char sound[PLATFORM_MAX_PATH];
	if(GetStringOrBlank(cfg, key, sound, sizeof(sound), usual))
	{
		PrecacheSound(sound);
		EmitSoundToAll(sound, client, SNDCHAN_STATIC, SNDLEVEL_TRAFFIC);
	}
}

void StopFlying(int client)
{
	if(!Flying[client])
		return;
	
	Flying[client] = false;
	
	char sound[PLATFORM_MAX_PATH] = "weapons/flame_thrower_dg_loop.wav";
	BossData boss = FF2R_GetBossData(client);
	if(boss)
	{
		AbilityData cfg = boss.GetAbility("special_flight");
		if(cfg)
			GetStringOrBlank(cfg, "sound", sound, sizeof(sound), "weapons/flame_thrower_dg_loop.wav");
	}
	
	if(sound[0])
		StopSound(client, SNDCHAN_STATIC, sound);
}

void Rage_TeleportAim(int client, ConfigData cfg)
{
	if(HasTargets(cfg))
	{
		// The next one if there is no room at the first. The boss is no place to go to
		ArrayList places = GetTargetPlaces(client, cfg);
		int tries;
		bool done;
		for(int i; i < places.Length && tries < MAX_ROOM_TRIES && !done; i++)
		{
			Spot place;
			places.GetArray(i, place);
			int target = GetClientOfUserId(place.User);
			if(target == client)
				continue;
			
			tries++;
			done = target ? TeleportToPlayer(client, target, cfg) : TeleportToPlace(client, place.Pos, cfg);
		}
		delete places;
		return;
	}
	
	int where = GetWhere(cfg);
	if(where != -1 && where != WHERE_LOOK)
	{
		int players[MAXTF2PLAYERS];
		
		// Another random enemy if there is no room at the first one
		int count = where == Group_Boss ? 0 : GetGroupWithin(client, where == Group_Random ? Group_Enemies : where, GetWhereDistance(cfg), 0.0, players);
		SortIntegers(players, count, Sort_Random);
		for(int i; i < count && i < MAX_ROOM_TRIES && !TeleportToPlayer(client, players[i], cfg); i++) { }
		
		return;
	}
	
	TeleportToLook(client, cfg, "sound_teleport_aim");
}

// Returns false if there is no room for the boss
bool TeleportToLook(int client, ConfigData cfg, const char[] sound)
{
	float eyes[3], ang[3], point[3], dir[3];
	GetClientEyePosition(client, eyes);
	GetClientEyeAngles(client, ang);
	
	TR_TraceRayFilter(eyes, ang, MASK_PLAYERSOLID, RayType_Infinite, TraceRay_NoAllies, client);
	TR_GetEndPosition(point);
	
	MakeVectorFromPoints(eyes, point, dir);
	float length = NormalizeVector(dir, dir);
	if(length < 82.0)	// Too close to be worth a teleport
		return false;
	
	length -= 1.0;	// Not inside of what the boss looks at
	float limit = cfg.GetFloat("distance", 9999.9);
	if(length > limit)
		length = limit;
	
	float mins[3] = {-24.0, -24.0, 0.0};
	float maxs[3] = {24.0, 24.0, 82.0};
	float size = GetEntPropFloat(client, Prop_Send, "m_flModelScale");
	ScaleVector(mins, size);
	ScaleVector(maxs, size);
	
	float spot[3];
	for(int i; i < 3; i++)
	{
		point[i] = eyes[i] + dir[i] * length;
	}
	
	if(!FindRoom(client, eyes, point, mins, maxs, spot))
		return false;
	
	TeleportEntity(client, spot, _, cfg.GetBool("preserve") ? NULL_VECTOR : {0.0, 0.0, 0.0});
	AfterTeleport(client, cfg, eyes, spot, sound);
	return true;
}

// Both would be stuck in each other, so for a moment the boss doesn't touch players. Returns false if there is no room for the boss
bool TeleportToPlayer(int client, int target, ConfigData cfg)
{
	float pos[3], from[3], to[3], vel[3];
	GetClientAbsOrigin(target, pos);
	if(!FindFreeSpot(client, pos, to))
		return false;
	
	GetClientEyePosition(client, from);
	GetEntPropVector(client, Prop_Data, "m_vecVelocity", vel);
	
	// The boss can't leave an enemy who still touches players, so that goes for both
	StartGhost(client, 2.0);
	StartGhost(target, 0.2);
	for(int other = 1; other <= MaxClients; other++)
	{
		if(other != client && other != target && IsClientInGame(other) && IsPlayerAlive(other) && TouchesPlayerAt(client, to, other))
			StartGhost(other, 0.2);
	}
	
	TF2Tools_AddCondition(target, TFCond_UberchargedHidden, 0.2, client);	// Landing on someone's head hurts them
	MoveDucked(client, to);
	if(cfg.GetBool("preserve"))
		TeleportEntity(client, NULL_VECTOR, NULL_VECTOR, vel);
	
	AfterTeleport(client, cfg, from, to, "sound_teleport_aim");
	return true;
}

// Returns false if there is no room for the boss
bool TeleportToPlace(int client, const float place[3], ConfigData cfg)
{
	float eyes[3], point[3], spot[3];
	GetClientEyePosition(client, eyes);
	point = place;
	point[2] += 1.0;	// Not inside of the ground
	
	float mins[3] = {-24.0, -24.0, 0.0};
	float maxs[3] = {24.0, 24.0, 82.0};
	float size = GetEntPropFloat(client, Prop_Send, "m_flModelScale");
	ScaleVector(mins, size);
	ScaleVector(maxs, size);
	if(!FindRoom(client, eyes, point, mins, maxs, spot))
		return false;
	
	TeleportEntity(client, spot, _, cfg.GetBool("preserve") ? NULL_VECTOR : {0.0, 0.0, 0.0});
	AfterTeleport(client, cfg, eyes, spot, "sound_teleport_aim");
	return true;
}

void StartGhost(int client, float time)
{
	SetGhost(client);
	delete GhostTimer[client];
	GhostTimer[client] = CreateTimer(time, Timer_EndGhost, client);
}

Action Timer_EndGhost(Handle timer, int client)
{
	GhostTimer[client] = null;
	
	// Not while they are still in each other
	if(IsClientInGame(client) && IsPlayerAlive(client) && IsInsideEnemy(client))
	{
		SetGhost(client);
		GhostTimer[client] = CreateTimer(0.2, Timer_EndGhost, client);
		return Plugin_Continue;
	}
	
	EndGhost(client);
	return Plugin_Continue;
}

// Players walk through, but shots still hit. Other abilities use other groups, so those stay as they are
void SetGhost(int client)
{
	if(GetEntProp(client, Prop_Send, "m_CollisionGroup") == COLLISION_PLAYER)
		SetEntityCollisionGroup(client, COLLISION_GHOST);
}

void EndGhost(int client)
{
	delete GhostTimer[client];
	if(IsClientInGame(client) && GetEntProp(client, Prop_Send, "m_CollisionGroup") == COLLISION_GHOST)
		SetEntityCollisionGroup(client, COLLISION_PLAYER);
}

void AfterTeleport(int client, ConfigData cfg, const float from[3], const float to[3], const char[] sound)
{
	FF2R_EmitBossSoundToAll(sound, client);
	
	char particle[64];
	if(cfg.GetString("oldparticle", particle, sizeof(particle)))
		ShortParticle(from, particle);
	
	if(cfg.GetString("newparticle", particle, sizeof(particle)))
		ShortParticle(to, particle);
	
	if(cfg.GetBool("emptyclip"))
		EmptyClip(client);
	
	float next = GetGameTime() + cfg.GetFloat("delay");
	if(next > GetGameTime() && next > GetEntPropFloat(client, Prop_Send, "m_flNextAttack"))
		SetEntPropFloat(client, Prop_Send, "m_flNextAttack", next);
}

// Finds a place for the boss's box at the point: right there, or up to the size of the box closer to where the boss came from. Height goes first
bool FindRoom(int client, const float from[3], const float point[3], const float mins[3], const float maxs[3], float spot[3])
{
	float half[3];	// Half the way from the middle of the box to its side, and a bit more
	for(int axis; axis < 3; axis++)
	{
		half[axis] = maxs[axis] * (axis == 2 ? 41.5 / 82.0 : 12.5 / 24.0);
		if(from[axis] < point[axis])
		{
			half[axis] = -half[axis];
		}
		else if(from[axis] == point[axis])
		{
			half[axis] = 0.0;
		}
	}
	
	for(int i; i < 27; i++)
	{
		spot[0] = point[0] + half[0] * (i / 9);
		spot[1] = point[1] + half[1] * (i / 3 % 3);
		spot[2] = point[2] + half[2] * (i % 3);
		
		// Not on the other side of a wall
		TR_TraceRayFilter(point, spot, MASK_PLAYERSOLID, RayType_EndPoint, TraceNoEntities);
		if(TR_DidHit())
			continue;
		
		TR_TraceHullFilter(spot, spot, mins, maxs, MASK_PLAYERSOLID, TraceRay_NoAllies, client);
		if(!TR_DidHit())
			return true;
	}
	
	return false;
}

// Puts the loaded ammo back, so the weapon has to be reloaded
void EmptyClip(int client)
{
	int weapon = GetEntPropEnt(client, Prop_Send, "m_hActiveWeapon");
	if(weapon == -1)
		return;
	
	int clip = GetEntProp(weapon, Prop_Send, "m_iClip1");
	if(clip < 1)
		return;
	
	SetEntProp(weapon, Prop_Send, "m_iClip1", 0);
	
	int type = GetEntProp(weapon, Prop_Send, "m_iPrimaryAmmoType");
	if(type != -1)
		SetEntProp(client, Prop_Data, "m_iAmmo", GetEntProp(client, Prop_Data, "m_iAmmo", _, type) + clip, _, type);
}

// A particle that starts once at a place. What it made stays until it fades out
void ShortParticle(const float pos[3], const char[] effect)
{
	int entity = CreateEntityByName("info_particle_system");
	if(entity == -1)
		return;
	
	DispatchKeyValueVector(entity, "origin", pos);
	DispatchKeyValue(entity, "effect_name", effect);
	DispatchSpawn(entity);
	ActivateEntity(entity);
	AcceptEntityInput(entity, "Start");
	if(!EndEndlessAfter(entity, effect, 1.0))
		CreateTimer(0.1, Timer_KillParticle, EntIndexToEntRef(entity), TIMER_FLAG_NO_MAPCHANGE);
}

// Hits the world, buildings and enemies
bool TraceRay_NoAllies(int entity, int mask, int client)
{
	return entity < 1 || entity > MaxClients || GetClientTeam(entity) != GetClientTeam(client);
}
