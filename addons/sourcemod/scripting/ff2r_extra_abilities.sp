/*
	More small parts that do one thing each: rockets, ice, parasites and machines. Combine them to build an ability.
	
	The groups "boss", "target", "enemies" and "allies" work as in "ff2r_basic_abilities".
	The target is shared: "rage_target_aim" picks it, and "special_hit", "rage_meteors" and "rage_rockets" pick who they hit.
	
	
	"rage_rockets"	// The boss fires rockets one after another, without a weapon
	{
		"slot"			"0"			// Ability slot
		"type"			"0"			// Kind of rocket (0=Rocket, 1=Sentry rocket, 2=Charged Cow Mangler shot)
		"count"			"8"			// How many
		"interval"		"0.5"		// Time between them
		"damage"		"80.0"		// Damage of each
		"speed"			"1100.0"	// Speed of each
		"attachments"	""			// Attachment points of the boss's model to fire from in turns, such as "left_gun ; right_gun". If left blank, above the head
		"model"			""			// Model of the rockets. If left blank, the usual one
		"particle"		""			// Particle effect on the rockets
		"low"			""			// Lowest slot to activate after the last one. If left blank, "high" is used
		"high"			""			// Highest slot to activate after the last one. If left blank, "low" is used
		"hit_low"		""			// Lowest slot to activate when one hurts an enemy, who becomes the target. If left blank, "hit_high" is used
		"hit_high"		""			// Highest slot to activate when one hurts an enemy. If left blank, "hit_low" is used
		
		"plugin_name"	"ff2r_extra_abilities"
	}
	
	"sound_rockets"	// Plays for every rocket. The value is the ability slot
	{
		"weapons/sentry_rocket.wav"	"0"
	}
	
	
	"rage_rocket_ring"	// A ring of rockets around the boss that spin away from the boss
	{
		"slot"			"0"			// Ability slot
		"count"			"20"		// How many rockets
		"spin"			"70.0"		// Degrees they turn every second
		"damage"		"120.0"		// Damage of each
		"duration"		"20.0"		// How long they fly at most
		"speed"			"200.0"		// Speed at the start
		"end speed"		"3800.0"	// Speed at the end of the duration
		"growth"		"1.0"		// How fast the speed gets there, 2.0 takes half of the duration
		"tilt"			"false"		// If the ring tilts with how far up or down the boss looks
		"model"			""			// Model of the rockets. If left blank, the usual one
		"particle"		""			// Particle effect on the rockets
		"hit_low"		""			// Lowest slot to activate when one hurts an enemy, who becomes the target. If left blank, "hit_high" is used
		"hit_high"		""			// Highest slot to activate when one hurts an enemy. If left blank, "hit_low" is used
		
		"plugin_name"	"ff2r_extra_abilities"
	}
	
	
	"rage_meteors"	// Rockets rain down around the boss
	{
		"slot"			"0"			// Ability slot
		"duration"		"10.0"		// How long it lasts
		"rate"			"13.0"		// How many every second
		"distance"		"800.0"		// How far from the boss they can fall
		"height"		"1500.0"	// How high above the boss they can start
		"damage"		"50.0"		// Damage of each
		"speed"			"550.0"		// Speed of each
		"angle"			"45.0"		// How steep they fall at least, 90.0 is straight down
		"model"			""			// Models of the meteors, one is picked every time, such as "a.mdl ; b.mdl". If left blank, the usual rocket
		"particle"		""			// Particle effect on the meteors
		"hit_low"		""			// Lowest slot to activate when one hurts an enemy, who becomes the target. If left blank, "hit_high" is used
		"hit_high"		""			// Highest slot to activate when one hurts an enemy. If left blank, "hit_low" is used
		
		"plugin_name"	"ff2r_extra_abilities"
	}
	
	
	"special_rockets"	// Changes the rockets of a weapon the boss carries. Use more than one with other names, such as "special_rockets_split"
	{
		"index"			"-1"		// Item definition index of the weapon, -1 for every weapon
		"turn"			"0.0"		// Degrees they can turn every second to follow an enemy, 0 for no homing
		"aim angle"		"60.0"		// How far from its path a rocket finds an enemy, in degrees
		"lose angle"	"75.0"		// How far from its path a rocket loses an enemy, in degrees
		"retarget"		"true"		// If they can find another enemy after they lost one
		"drift"			"0.0"		// Degrees they sway off their path every second
		"extra"			"0"			// How many more rockets come out, up, down and to the sides
		"spread"		"22.5"		// Angle of the extra rockets
		"split"			"false"		// If the first rocket goes to a side too, for two rockets that split up
		"explosions"	"0"			// How many more times it explodes, each time further away in four directions
		"explosion interval"	"0.2"	// Time between the explosions
		"explosion distance"	"100.0"	// Distance between the explosions
		"explosion radius"		"150.0"	// Radius of the explosions
		"explosion damage"		"1.0"	// Damage of the explosions, multiplies the damage of the rocket
		"model"			""			// Model of the rockets. If left blank, the usual one
		"particle"		""			// Particle effect on the rockets
		
		"plugin_name"	"ff2r_extra_abilities"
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
		
		"plugin_name"	"ff2r_extra_abilities"
	}
	
	"sound_freeze"	// Plays from every player who is frozen
	{
		"physics/glass/glass_impact_bullet4.wav"	""
	}
	
	
	"rage_parasite"	// Something that sticks to an enemy, hurts them, and jumps to the next one they touch
	{
		"slot"			"0"			// Ability slot
		"place"			"1"			// Where it starts (0=Where the boss looks, 1=The boss, 2=A random enemy, 3=The closest enemy)
		"delay"			"1.0"		// Time before it can stick to someone
		"duration"		"60.0"		// How long it exists
		"stay"			"10.0"		// How long it stays on one enemy
		"immunity"		"3.0"		// Time before it can stick to the same enemy again
		"jump"			"true"		// If it looks for another enemy after the first one
		"reach"			"49.0"		// How close an enemy has to be to catch it
		"damage"		"10.0"		// Damage each time to who carries it
		"interval"		"0.5"		// Time between damage
		"radius"		"0.0"		// Enemies this close to who carries it get the damage too
		"through uber"	"true"		// If it hurts invulnerable players
		"blast off"		"true"		// If players get rid of it by hurting themselves, such as with a rocket jump
		"model"			""			// Model. If left blank, only the particle effect shows
		"particle"		""			// Particle effect on it
		"height"		"70.0"		// How far above the feet of who carries it
		
		"plugin_name"	"ff2r_extra_abilities"
	}
	
	"sound_parasite"	// Plays from every player it sticks to
	{
		"weapons/bottle_impact_hit_flesh1.wav"	""
	}
	
	
	"rage_quake_machine"	// Drops a machine that shakes the ground and hurts enemies who stand near it
	{
		"slot"			"0"			// Ability slot
		"model"			""			// Model of the machine
		"duration"		"10.0"		// How long it works
		"radius"		"1000.0"	// How far it reaches
		"height"		"80.0"		// Enemies who are higher above the ground than this are safe
		"damage"		"60.0"		// Most damage each time, less further away
		"curve"			"1.0"		// How the damage falls off, higher drops faster close to it
		"interval"		"0.5"		// Time between damage
		"buildings"		"1.0"		// Damage to buildings, multiplies the damage
		"water"			"true"		// If enemies in water get hurt
		"knock"			"450.0"		// Speed that throws enemies around, in random directions
		"knock up"		"300.0"		// Speed upwards when they are thrown around
		"knock chance"	"3.0"		// Chance to be thrown around next to the machine, 1.0 is always. Less further away
		"knock interval"	"1.5"	// Time between throws
		"gravity"		"3.0"		// Gravity while it falls, multiplies the usual gravity
		"hit damage"	"100.0"		// Damage to the first enemy it falls on
		"hit push"		"1000.0"	// Speed that pushes the first enemy it falls on
		"width"			"80.0"		// Width of the machine for who it falls on
		"one"			"true"		// If the boss can only have one. Using it again gives the rage back
		"shake"			"false"		// If screens shake
		"color"			""			// Color of rings that spread from it, such as "49 ; 101 ; 203 ; 255". No rings if left blank
		"particle"		""			// Particle effect on the machine
		"land particle"	""			// Particle effect when it lands
		
		"plugin_name"	"ff2r_extra_abilities"
	}
	
	"sound_quake"	// Plays from the machine when it starts to work
	{
		"ambient/machines/thumper_hit.wav"	""
	}
	
	"sound_quake_land"	// Plays when the machine fell and lands
	{
		"physics/metal/metal_box_break1.wav"	""
	}
	
	
	"rage_sentry_level"	// Brings Sentry Guns down to a lower level
	{
		"slot"			"0"			// Ability slot
		"level"			"1"			// Level they get. Lower ones stay as they are
		"distance"		""			// Max distance from the boss. If left blank, there is no limit
		"particle"		""			// Particle effect on each
		
		"plugin_name"	"ff2r_extra_abilities"
	}
	
	
	"rage_sentry"	// Places or throws a Sentry Gun of the boss, which works at once
	{
		"slot"			"0"			// Ability slot
		"level"			"1"			// Level of the Sentry Gun
		"max"			"0"			// Most Sentry Guns the boss can have. The one furthest away moves here when there are more. 0 for no limit
		"speed"			"0.0"		// Speed at which it is thrown where the boss looks. 0 to place it in front of the boss
		"distance"		"80.0"		// How far in front of the boss it appears
		"health"		"0"			// Health it costs the boss. It never kills the boss
		"sound"			""			// Sound of the Sentry Gun when it appears
		"particle"		""			// Particle effect on the Sentry Gun
		"beam"			""			// Particle effect from the boss to the Sentry Gun, such as "dxhr_sniper_rail_blue"
		
		"plugin_name"	"ff2r_extra_abilities"
	}
	
	
	"rage_sentry_boost"	// Gives the boss's own Sentry Guns ammo and levels
	{
		"slot"			"0"			// Ability slot
		"ammo"			"true"		// If to fill up their ammo
		"level"			"0"			// Level they get. Higher ones stay as they are. 0 to not change it
		"particle"		""			// Particle effect on each
		"duration"		"10.0"		// How long the particle effect lasts
		
		"plugin_name"	"ff2r_extra_abilities"
	}
	
	
	"special_sentry"	// Activates slots when the boss builds or shoots, for use with "rage_sentry"
	{
		"build low"		"-1"		// Lowest ability slot to activate when the boss takes out the construction PDA, which is put away again. -1 to not use it
		"build high"	"-1"		// Highest ability slot to activate then. If left blank, the same as the lowest
		"projectile"	""			// Kind of projectile that disappears and activates slots instead, such as "tf_projectile_pipe"
		"shoot low"		"-1"		// Lowest ability slot to activate for a projectile
		"shoot high"	"-1"		// Highest ability slot to activate then. If left blank, the same as the lowest
		
		"plugin_name"	"ff2r_extra_abilities"
	}
	
	
	"rage_lightning_orb"	// A ball of lightning in front of or on the boss
	{
		"slot"			"0"			// Ability slot
		"duration"		"3.0"		// How long it stays
		"speed"			"0.0"		// Speed at which it flies where the boss looks. 0 to stay on the place of the boss
		"harmless"		"false"		// If it only looks dangerous
		"follow"		"false"		// If it stays on the boss, or flies after the boss with "speed"
		"damage"		""			// Damage of every hit instead of its own
		"pull"			"0.0"		// Speed at which it pulls in enemies next to it, less when further away
		"radius"		"600.0"		// How far away it pulls enemies
		
		"plugin_name"	"ff2r_extra_abilities"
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
		
		"plugin_name"	"ff2r_extra_abilities"
	}
	
	
	"special_action_sounds"	// The boss makes the sounds below when jumping, attacking and killing
	{
		"start"			"true"		// If it works from the start. If false, only with "rage_action_sounds"
		
		"plugin_name"	"ff2r_extra_abilities"
	}
	
	
	"rage_action_sounds"	// The sounds of "special_action_sounds" for a while
	{
		"slot"			"0"			// Ability slot
		"duration"		"8.0"		// How long
		
		"plugin_name"	"ff2r_extra_abilities"
	}
	
	"sound_action_jump"
	{
		"vo/null.mp3"	""
	}
	
	"sound_action_attack"
	{
		"vo/null.mp3"	""
	}
	
	"sound_action_kill"	// Plays from who was killed
	{
		"vo/null.mp3"	""
	}
	
	
	"rage_haywire"	// Sentry Guns lose control: they turn around and fire rockets
	{
		"slot"			"0"			// Ability slot
		"duration"		"3.0"		// How long it lasts
		"distance"		""			// Max distance from the boss. If left blank, there is no limit
		"aim"			"0"			// Where they aim (0=Random directions, 1=A random enemy of the boss, 2=Anyone)
		"turn interval"	"1.0"		// Time between turns
		"rocket interval"	"0.5"	// Time between rockets
		"rocket damage"	"100.0"		// Damage of the rockets
		"traitor"		"false"		// If the rockets count as the boss's and hurt the Engineer's team. If false, they hurt the boss and the Engineer
		"sentry particle"	""		// Particle effect on the Sentry Guns
		
		"plugin_name"	"ff2r_extra_abilities"
	}
	
	
	"rage_sentry_hijack"	// Takes over Sentry Guns, which fight for the boss for a while
	{
		"slot"			"0"			// Ability slot
		"distance"		"740.0"		// Max distance from the boss. If left blank, there is no limit
		"delay"			"4.0"		// Time before they change sides. They are off and can't be hurt meanwhile
		"duration"		"15.0"		// How long the boss has them. 0 for the rest of the round
		
		"plugin_name"	"ff2r_extra_abilities"
	}
	
	
	"special_water_weakness"	// Water hurts the boss
	{
		"damage"		"50.0"		// Damage each time
		"interval"		"0.5"		// Time between damage
		"overlay"		""			// Picture on the boss's screen while in water, such as "effects/tvscreen_noise002a"
		"sound interval"	"15.0"	// Time between sounds
		
		"plugin_name"	"ff2r_extra_abilities"
	}
	
	"sound_water_weakness"
	{
		"items/powerup_pickup_reduced_damage.wav"	""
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
		
		"plugin_name"	"ff2r_extra_abilities"
	}
	
	
	"special_jar"	// Activates slots when a jar that the boss throws hits players, who become the target one by one. Give the boss a "tf_weapon_jar"
	{
		"low"			"10"		// Lowest slot to activate for every enemy it hits. If left blank, "high" is used
		"high"			"10"		// Highest slot to activate for every enemy it hits. If left blank, "low" is used
		"ally_low"		""			// Lowest slot to activate for every ally it hits, and the boss. If left blank, "ally_high" is used
		"ally_high"		""			// Highest slot to activate for every ally it hits, and the boss. If left blank, "ally_low" is used
		"radius"		"200.0"		// How far it splashes
		"usual"			"false"		// If enemies also get the usual effect of the jar
		"model"			""			// Model of the jar in the air. If left blank, the usual one
		
		"plugin_name"	"ff2r_extra_abilities"
	}
	
	
	"special_rolling"	// Rolls forward all the time, such as a minion that is a rock. A and D or the mouse turn it, and it hurts who it rolls over
	{
		"minimum speed"	"440.0"		// Slowest speed on the ground, half of it in midair. Everyone gets a random one
		"maximum speed"	"600.0"		// Fastest speed on the ground
		"turn"			"120.0"		// Degrees it can turn every second
		"damage"		"40.0"		// Damage to enemies
		"push"			"3.0"		// How hard it throws enemies away, multiplies its speed
		"interval"		"12.0"		// Time before it can hurt the same enemy again
		"reach"			"70.0"		// How close to the middle it hurts enemies
		"height"		"103.0"		// How high it reaches
		"buildings"		"true"		// If it destroys buildings
		"max damage"	"50.0"		// The most damage it takes from one hit. 0 for no limit
		"particle"		""			// Particle effect on enemies it hits
		
		"plugin_name"	"ff2r_extra_abilities"
	}
	
	"sound_rolling_hit"
	{
		"weapons/fist_hit_world1.wav"	""
	}
	
	"sound_rolling_land"
	{
		"player/taunt_launcher_hit.wav"	""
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

#define PLUGIN_VERSION	"Custom"

#define MAXTF2PLAYERS	MAXPLAYERS+1

#include "freak_fortress_2/parts.sp"
#include "freak_fortress_2/subplugin.sp"
#include "freak_fortress_2/tf2tools.sp"

#define MASK_WALLS		(CONTENTS_SOLID|CONTENTS_WINDOW|CONTENTS_GRATE)
#define ROCKET_LIFE		8.0	// Rockets that fly out of the map would never end
#define FREEZE_KEYS		(IN_ATTACK|IN_ATTACK2|IN_JUMP|IN_FORWARD|IN_BACK|IN_MOVELEFT|IN_MOVERIGHT)

#define ORB_TIME		4.8		// Time after which a ball of lightning is replaced
#define HARMLESS		"ff2r_harmless"	// Name of entities that only look dangerous

#define BREAK_MELEE		(1 << 0)
#define BREAK_FIRE		(1 << 1)
#define BREAK_WATER		(1 << 2)
#define BREAK_BLAST		(1 << 3)
#define BREAK_UBER		(1 << 4)

enum
{
	Rocket_Normal = 0,
	Rocket_Sentry,
	Rocket_Mangler
}

enum
{
	Flight_Straight = 0,
	Flight_Ring,
	Flight_Special
}

// A rocket that this plugin made or changes
enum struct Rocket
{
	int ref;
	int client;	// Userid of the boss
	int life;
	int flight;
	float since;
	float lastAt;	// When the path was last changed
	float speed;
	char ability[64];
	
	// Flight_Ring
	float spinYaw;
	float baseYaw;
	float tilt;
	
	// Flight_Special
	int target;	// Reference of the enemy it follows
	bool hadTarget;
	float damage;
	float pos[3];
	float ang[3];
	int explosions;	// How many it did
	float endedAt;	// When it hit something, 0.0 while flying
}

// Boss abilities that go on for a while
enum struct Barrage
{
	int client;
	int life;
	int left;
	int count;	// How many it fired
	float nextAt;
	char ability[64];
}

enum struct Meteors
{
	int client;
	int life;
	int count;
	float since;
	char ability[64];
}

enum struct Parasite
{
	int client;
	int life;
	int ref;
	int host;	// Userid of who carries it, 0 for nobody
	int lastHost;
	bool hadHost;
	float activeAt;
	float endAt;
	float leaveAt;
	float immuneUntil;
	float damageAt;
	char ability[64];
}

enum struct Machine
{
	int client;
	int life;
	int ref;
	bool landed;
	bool hit;
	float fall;	// Falling speed
	float endAt;
	float damageAt;
	float knockAt;
	float ringAt;
	char ability[64];
}

ArrayList RocketList;
// A Sentry Gun out of control
enum struct Haywire
{
	int ref;
	int client;	// Userid of the boss
	int life;
	float until;
	float turnAt;
	float rocketAt;
	float ang[3];
	char ability[64];
}

// A Sentry Gun that changes sides
enum struct Hijack
{
	int ref;
	int client;	// Userid of the boss
	int life;
	float nextAt;
	float duration;
	bool taken;
	int builder;	// Userid of the Engineer
	int team;
	int skin;
}

enum struct Jar
{
	int ref;
	int client;	// Userid of the boss
	int life;
	bool seen;
	float pos[3];
}

enum
{
	Food_Sandvich = 0,
	Food_Chocolate,
	Food_Bonk,
	Food_Cola
}

ArrayList BarrageList;
ArrayList MeteorList;
ArrayList ParasiteList;
ArrayList MachineList;
ArrayList HaywireList;
ArrayList HijackList;
ArrayList JarList;

int BossLife[MAXTF2PLAYERS];	// Changes whenever a boss is removed, so old effects can tell
int BeamSprite;
int HaloSprite;
int ExplosionSprite;
bool MakingRocket;

#define MAX_ROCKET_STYLES	6
int StyleCount[MAXTF2PLAYERS];
char StyleAbility[MAXTF2PLAYERS][MAX_ROCKET_STYLES][64];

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

bool HasActionSounds[MAXTF2PLAYERS];
float ActionSoundsUntil[MAXTF2PLAYERS];
int LastButtons[MAXTF2PLAYERS];
int LastAirDash[MAXTF2PLAYERS];
float LastAttack[MAXTF2PLAYERS];

bool HasWaterWeakness[MAXTF2PLAYERS];
bool InWater[MAXTF2PLAYERS];
float WaterHurtAt[MAXTF2PLAYERS];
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

bool HasJar[MAXTF2PLAYERS];
char SentryProjectile[MAXPLAYERS + 1][64];

bool Rolls[MAXTF2PLAYERS];
bool RollGround[MAXTF2PLAYERS];
float OrbDamage[MAXTF2PLAYERS];	// Damage of the lightning ball of this boss, 0.0 for its own

float RollSpeed[MAXTF2PLAYERS];
float RollYaw[MAXTF2PLAYERS];
float RollLook[MAXTF2PLAYERS];
float RollHitAt[MAXTF2PLAYERS][MAXTF2PLAYERS];

public Plugin myinfo =
{
	name		=	"Freak Fortress 2: Rewrite - Extra Abilities",
	author		=	"Autismobox",
	description	=	"More small parts to build abilities with",
	version		=	PLUGIN_VERSION,
	url			=	"https://github.com/Autismobox-TF2/Freak-Fortress-2-Rewrite"
}

public void OnPluginStart()
{
	RocketList = new ArrayList(sizeof(Rocket));
	BarrageList = new ArrayList(sizeof(Barrage));
	MeteorList = new ArrayList(sizeof(Meteors));
	ParasiteList = new ArrayList(sizeof(Parasite));
	MachineList = new ArrayList(sizeof(Machine));
	HaywireList = new ArrayList(sizeof(Haywire));
	HijackList = new ArrayList(sizeof(Hijack));
	JarList = new ArrayList(sizeof(Jar));
	
	HookEvent("player_death", OnPlayerDeath);
	HookEvent("player_spawn", OnPlayerSpawn);
	HookEvent("teamplay_round_start", OnRoundStart, EventHookMode_PostNoCopy);
	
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
	HaloSprite = PrecacheModel("materials/sprites/halo01.vmt");
	ExplosionSprite = PrecacheModel("materials/sprites/zerogxplode.vmt");
	PrecacheSound("weapons/explode1.wav");
	PrecacheSound("weapons/sentry_rocket.wav");
	PrecacheSound("player/pl_scout_dodge_can_drink.wav");
	PrecacheSound("vo/sandwicheat09.mp3");
}

public void OnMapEnd()
{
	RocketList.Clear();
	BarrageList.Clear();
	MeteorList.Clear();
	ParasiteList.Clear();
	MachineList.Clear();
	HaywireList.Clear();
	HijackList.Clear();
	JarList.Clear();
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
}

public void OnClientPutInServer(int client)
{
	SDKHook(client, SDKHook_OnTakeDamage, PlayerTakeDamage);
	SDKHook(client, SDKHook_OnTakeDamagePost, PlayerTakeDamagePost);
	SDKHook(client, SDKHook_PreThink, PlayerPreThink);
	
	WaterReady[client] = false;
	WaterMovesUntil[client] = 0.0;
	DryUntil[client] = 0.0;
	FoodSince[client] = 0.0;
	FoodReadyAt[client] = 0.0;
}

public void OnClientDisconnect(int client)
{
	Unfreeze(client);
	ReversedUntil[client] = 0.0;
}

void OnRoundStart(Event event, const char[] name, bool dontBroadcast)
{
	ClearAll();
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

void OnPlayerDeath(Event event, const char[] name, bool dontBroadcast)
{
	int client = GetClientOfUserId(event.GetInt("userid"));
	if(!client || (event.GetInt("death_flags") & TF_DEATHFLAG_DEADRINGER))
		return;
	
	Unfreeze(client);
	ReversedUntil[client] = 0.0;
	
	int attacker = GetClientOfUserId(event.GetInt("attacker"));
	if(attacker && attacker != client && MakesActionSounds(attacker))
		FF2R_EmitBossSoundToAll("sound_action_kill", attacker, _, client, _, SNDLEVEL_TRAFFIC);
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
	
	RocketList.Clear();
	BarrageList.Clear();
	MeteorList.Clear();
	
	Parasite parasite;
	for(int i = ParasiteList.Length - 1; i >= 0; i--)
	{
		ParasiteList.GetArray(i, parasite);
		RemoveRef(parasite.ref);
	}
	ParasiteList.Clear();
	
	Machine machine;
	for(int i = MachineList.Length - 1; i >= 0; i--)
	{
		MachineList.GetArray(i, machine);
		RemoveRef(machine.ref);
	}
	MachineList.Clear();
	
	HaywireList.Clear();
	HijackList.Clear();
	JarList.Clear();
	if(WaterBoss)
		EndWater();
}

void RemoveRef(int ref)
{
	int entity = EntRefToEntIndex(ref);
	if(entity != INVALID_ENT_REFERENCE)
		RemoveEntity(entity);
}

public void FF2R_OnBossCreated(int client, BossData cfg, bool setup)
{
	AbilityData ability = cfg.GetAbility("special_action_sounds");
	HasActionSounds[client] = ability.IsMyPlugin() && ability.GetBool("start", true);
	ActionSoundsUntil[client] = 0.0;
	
	HasWaterWeakness[client] = cfg.GetAbility("special_water_weakness").IsMyPlugin();
	WaterHurtAt[client] = 0.0;
	WaterSoundAt[client] = 0.0;
	
	HasJar[client] = cfg.GetAbility("special_jar").IsMyPlugin();
	
	SDKUnhook(client, SDKHook_WeaponSwitchPost, OnSentryWeaponSwitch);
	SentryProjectile[client][0] = 0;
	ability = cfg.GetAbility("special_sentry");
	if(ability.IsMyPlugin())
	{
		ability.GetString("projectile", SentryProjectile[client], sizeof(SentryProjectile[]));
		if(ability.GetInt("build low", -1) != -1)
			SDKHook(client, SDKHook_WeaponSwitchPost, OnSentryWeaponSwitch);
	}
	
	if(cfg.GetAbility("special_water_arena").IsMyPlugin())
	{
		WaterBoss = GetClientUserId(client);
		WaterLife = BossLife[client];
	}
	
	ability = cfg.GetAbility("special_rolling");
	Rolls[client] = false;
	if(ability.IsMyPlugin())
		StartRolling(client, ability);
	
	StyleCount[client] = 0;
	StringMapSnapshot snap = cfg.Snapshot();
	int entries = snap.Length;
	for(int i; i < entries && StyleCount[client] < MAX_ROCKET_STYLES; i++)
	{
		char key[64];
		snap.GetKey(i, key, sizeof(key));
		if(!StrContains(key, "special_rockets", false) && cfg.GetAbility(key).IsMyPlugin())
			strcopy(StyleAbility[client][StyleCount[client]++], sizeof(StyleAbility[][]), key);
	}
	delete snap;
}

public void FF2R_OnBossRemoved(int client)
{
	BossLife[client]++;
	StyleCount[client] = 0;
	HasActionSounds[client] = false;
	ActionSoundsUntil[client] = 0.0;
	HasJar[client] = false;
	SentryProjectile[client][0] = 0;
	SDKUnhook(client, SDKHook_WeaponSwitchPost, OnSentryWeaponSwitch);
	Rolls[client] = false;
	if(InWater[client])
	{
		InWater[client] = false;
		SetOverlay(client, "");
	}
	HasWaterWeakness[client] = false;
	
	for(int target = 1; target <= MaxClients; target++)
	{
		if(FrozenBy[target] == client || target == client)
			Unfreeze(target);
	}
}

public void FF2R_OnAbility(int client, const char[] ability, AbilityData cfg)
{
	if(!StrContains(ability, "rage_rocket_ring", false))
	{
		Rage_RocketRing(client, ability, cfg);
	}
	else if(!StrContains(ability, "rage_rockets", false))
	{
		Barrage barrage;
		barrage.client = GetClientUserId(client);
		barrage.life = BossLife[client];
		barrage.left = cfg.GetInt("count", 8);
		barrage.nextAt = GetGameTime();
		strcopy(barrage.ability, sizeof(barrage.ability), ability);
		BarrageList.PushArray(barrage);
	}
	else if(!StrContains(ability, "rage_meteors", false))
	{
		Meteors meteors;
		meteors.client = GetClientUserId(client);
		meteors.life = BossLife[client];
		meteors.since = GetGameTime();
		strcopy(meteors.ability, sizeof(meteors.ability), ability);
		MeteorList.PushArray(meteors);
	}
	else if(!StrContains(ability, "rage_freeze", false))
	{
		Rage_Freeze(client, cfg);
	}
	else if(!StrContains(ability, "rage_parasite", false))
	{
		Rage_Parasite(client, ability, cfg);
	}
	else if(!StrContains(ability, "rage_quake_machine", false))
	{
		Rage_QuakeMachine(client, ability, cfg);
	}
	else if(!StrContains(ability, "rage_sentry_level", false))
	{
		Rage_SentryLevel(client, cfg);
	}
	else if(!StrContains(ability, "rage_lightning_orb", false))
	{
		Rage_LightningOrb(client, ability, cfg);
	}
	else if(!StrContains(ability, "rage_reverse", false))
	{
		Rage_Reverse(client, cfg);
	}
	else if(!StrContains(ability, "rage_haywire", false))
	{
		Rage_Haywire(client, ability, cfg);
	}
	else if(!StrContains(ability, "rage_sentry_hijack", false))
	{
		Rage_SentryHijack(client, cfg);
	}
	else if(!StrContains(ability, "rage_sentry_boost", false))
	{
		Rage_SentryBoost(client, cfg);
	}
	else if(!StrContains(ability, "rage_sentry", false))
	{
		Rage_Sentry(client, cfg);
	}
	else if(!StrContains(ability, "rage_action_sounds", false))
	{
		ActionSoundsUntil[client] = GetGameTime() + cfg.GetFloat("duration", 8.0);
		LastButtons[client] = GetClientButtons(client);
		LastAttack[client] = 0.0;
	}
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
	if(BarrageList.Length)
		RunBarrages();
	
	if(MeteorList.Length)
		RunMeteors();
	
	if(RocketList.Length)
		RunRockets();
	
	if(ParasiteList.Length)
		RunParasites();
	
	if(MachineList.Length)
		RunMachines();
	
	if(HaywireList.Length)
		RunHaywire();
	
	if(HijackList.Length)
		RunHijacks();
	
	if(JarList.Length)
		RunJars();
	
	if(WaterBoss)
		RunWater();
}

public Action OnPlayerRunCmd(int client, int &buttons, int &impulse, float vel[3])
{
	if(Rolls[client] && IsPlayerAlive(client) && Roll(client, buttons, vel))
		return Plugin_Changed;
	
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
		
		return Plugin_Changed;
	}
	return Plugin_Continue;
}

public void OnPlayerRunCmdPost(int client, int buttons)
{
	if(FrozenBy[client])
		CheckFreeze(client, buttons);
	
	if(MakesActionSounds(client))
		CheckActionSounds(client, buttons);
	
	if(HasWaterWeakness[client])
		CheckWaterWeakness(client);
	
	if(WaterBoss)
		CheckWaterButtons(client, buttons);
}

/*
	Rockets
*/

// Makes a rocket of the boss. Returns -1 when there are too many entities
int CreateRocket(int client, int type, const float pos[3], const float ang[3], float speed, float damage, ConfigData cfg)
{
	static const char Classes[][] = { "tf_projectile_rocket", "tf_projectile_sentryrocket", "tf_projectile_energy_ball" };
	static const char NetClasses[][] = { "CTFProjectile_Rocket", "CTFProjectile_SentryRocket", "CTFProjectile_EnergyBall" };
	if(type < 0 || type >= sizeof(Classes))
		type = Rocket_Normal;
	
	MakingRocket = true;
	int entity = CreateEntityByName(Classes[type]);
	MakingRocket = false;
	if(entity == -1)
		return -1;
	
	float vel[3];
	GetAngleVectors(ang, vel, NULL_VECTOR, NULL_VECTOR);
	ScaleVector(vel, speed);
	
	int team = GetClientTeam(client);
	SetEntPropEnt(entity, Prop_Send, "m_hOwnerEntity", client);
	SetEntProp(entity, Prop_Send, "m_iTeamNum", team);
	SetEntProp(entity, Prop_Send, "m_nSkin", team - 2);
	if(type == Rocket_Mangler)
		SetEntProp(entity, Prop_Send, "m_bChargedShot", true);
	
	// The damage has no name, it is behind this one
	SetEntDataFloat(entity, FindSendPropInfo(NetClasses[type], "m_iDeflected") + 4, damage, true);
	
	TeleportEntity(entity, pos, ang, vel);
	DispatchSpawn(entity);
	TeleportEntity(entity, pos, ang, vel);
	
	// Some of the game's code expects a weapon
	int weapon = GetEntPropEnt(client, Prop_Send, "m_hActiveWeapon");
	if(weapon == -1)
		weapon = GetPlayerWeaponSlot(client, TFWeaponSlot_Melee);
	
	if(weapon != -1)
	{
		SetEntPropEnt(entity, Prop_Send, "m_hOriginalLauncher", weapon);
		SetEntPropEnt(entity, Prop_Send, "m_hLauncher", weapon);
	}
	
	DressRocket(entity, cfg);
	return entity;
}

// Model and particle effect from the config
void DressRocket(int entity, ConfigData cfg)
{
	char buffer[512];
	if(cfg.GetString("model", buffer, sizeof(buffer)))
	{
		char models[4][PLATFORM_MAX_PATH];
		int count = ExplodeString(buffer, ";", models, sizeof(models), sizeof(models[]));
		int index = count > 1 ? GetRandomInt(0, count - 1) : 0;
		TrimString(models[index]);
		int model = PrecacheModel(models[index]);
		if(model)
		{
			for(int i; i < 4; i++)
			{
				SetEntProp(entity, Prop_Send, "m_nModelIndexOverrides", model, _, i);
			}
		}
	}
	
	if(cfg.GetString("particle", buffer, sizeof(buffer)))
		AttachParticle(entity, buffer, ROCKET_LIFE, 0.0);
}

void AddRocket(int client, int entity, const char[] ability, int flight, float speed, Rocket rocket)
{
	rocket.ref = EntIndexToEntRef(entity);
	rocket.client = GetClientUserId(client);
	rocket.life = BossLife[client];
	rocket.flight = flight;
	rocket.since = GetGameTime();
	rocket.lastAt = rocket.since;
	rocket.speed = speed;
	rocket.target = INVALID_ENT_REFERENCE;
	strcopy(rocket.ability, sizeof(rocket.ability), ability);
	RocketList.PushArray(rocket);
}

void RunRockets()
{
	Rocket rocket;
	float time = GetGameTime();
	for(int i = RocketList.Length - 1; i >= 0; i--)
	{
		RocketList.GetArray(i, rocket);
		
		int client;
		AbilityData cfg = GetRunning(rocket.client, rocket.life, rocket.ability, client);
		int entity = EntRefToEntIndex(rocket.ref);
		if(!cfg)
		{
			if(entity != INVALID_ENT_REFERENCE && rocket.flight != Flight_Special)
				RemoveEntity(entity);
			
			RocketList.Erase(i);
			continue;
		}
		
		if(entity == INVALID_ENT_REFERENCE)
		{
			if(rocket.flight != Flight_Special || !RunExplosions(client, cfg, rocket))
			{
				RocketList.Erase(i);
			}
			else
			{
				RocketList.SetArray(i, rocket);
			}
			continue;
		}
		
		// Reflected by an airblast, it is not the boss's anymore
		if(GetEntPropEnt(entity, Prop_Send, "m_hOwnerEntity") != client)
		{
			RocketList.Erase(i);
			continue;
		}
		
		float duration = rocket.flight == Flight_Ring ? cfg.GetFloat("duration", 20.0) : ROCKET_LIFE;
		if(rocket.flight != Flight_Special && time - rocket.since > duration)
		{
			RemoveEntity(entity);
			RocketList.Erase(i);
			continue;
		}
		
		if(rocket.flight == Flight_Straight)
			continue;
		
		if(rocket.flight == Flight_Special)
		{
			GetEntPropVector(entity, Prop_Data, "m_vecAbsOrigin", rocket.pos);
			GetEntPropVector(entity, Prop_Data, "m_angAbsRotation", rocket.ang);
		}
		
		float passed = time - rocket.lastAt;
		if(passed < 0.05)
		{
			RocketList.SetArray(i, rocket);
			continue;
		}
		
		rocket.lastAt = time;
		
		bool turned = true;
		float ang[3], vel[3];
		if(rocket.flight == Flight_Ring)
		{
			// They turn clockwise
			rocket.spinYaw = NormalAngle(rocket.spinYaw - cfg.GetFloat("spin", 70.0) * passed);
			ang[0] = rocket.tilt * Cosine(DegToRad(rocket.spinYaw));
			ang[1] = NormalAngle(rocket.spinYaw + rocket.baseYaw);
			
			float start = cfg.GetFloat("speed", 200.0);
			float end = cfg.GetFloat("end speed", 3800.0);
			float part = duration > 0.0 ? (time - rocket.since) / duration * cfg.GetFloat("growth", 1.0) : 1.0;
			rocket.speed = start + (end - start) * (part > 1.0 ? 1.0 : part);
		}
		else
		{
			ang = rocket.ang;
			turned = SteerRocket(client, cfg, rocket, passed, ang);
			rocket.ang = ang;
		}
		
		if(turned)
		{
			GetAngleVectors(ang, vel, NULL_VECTOR, NULL_VECTOR);
			ScaleVector(vel, rocket.speed);
			TeleportEntity(entity, NULL_VECTOR, ang, vel);
		}
		RocketList.SetArray(i, rocket);
	}
}

// Follows an enemy and sways. Returns false when it keeps going straight
bool SteerRocket(int client, ConfigData cfg, Rocket rocket, float passed, float ang[3])
{
	bool turned;
	float turn = cfg.GetFloat("turn") * passed;
	if(turn > 0.0)
	{
		float to[3];
		int target = EntRefToEntIndex(rocket.target);
		if(target == INVALID_ENT_REFERENCE || !CanFollow(client, target, rocket.pos, ang, cfg.GetFloat("lose angle", 75.0), to))
		{
			target = -1;
			rocket.target = INVALID_ENT_REFERENCE;
			if(!rocket.hadTarget || cfg.GetBool("retarget", true))
			{
				float closest = NO_LIMIT * NO_LIMIT;
				float angle = cfg.GetFloat("aim angle", 60.0);
				for(int other = 1; other <= MaxClients; other++)
				{
					float vec[3];
					if(!IsClientInGame(other) || !CanFollow(client, other, rocket.pos, ang, angle, vec))
						continue;
					
					float pos[3];
					GetClientAbsOrigin(other, pos);
					float distance = GetVectorDistance(pos, rocket.pos, true);
					if(distance < closest)
					{
						closest = distance;
						target = other;
						to = vec;
					}
				}
			}
			
			if(target != -1)
			{
				rocket.target = EntIndexToEntRef(target);
				rocket.hadTarget = true;
			}
		}
		
		if(target != -1)
		{
			for(int i; i < 2; i++)
			{
				float difference = NormalAngle(to[i] - ang[i]);
				ang[i] = NormalAngle(ang[i] + (difference > turn ? turn : difference < -turn ? -turn : difference));
			}
			turned = true;
		}
	}
	
	float drift = cfg.GetFloat("drift") * passed;
	if(drift > 0.0)
	{
		ang[0] = NormalAngle(ang[0] + GetRandomFloat(-drift, drift));
		ang[1] = NormalAngle(ang[1] + GetRandomFloat(-drift, drift));
		turned = true;
	}
	return turned;
}

// If a rocket can see this enemy. Gives the angles to them
bool CanFollow(int client, int target, const float pos[3], const float ang[3], float angle, float to[3])
{
	if(target < 1 || target > MaxClients || !IsClientInGame(target) || !IsPlayerAlive(target) || GetClientTeam(target) == GetClientTeam(client))
		return false;
	
	if(TF2_IsPlayerInCondition(target, TFCond_Cloaked) || TF2_IsPlayerInCondition(target, TFCond_Stealthed))
		return false;
	
	float end[3], vec[3];
	GetClientAbsOrigin(target, end);
	end[2] += 40.0;
	SubtractVectors(end, pos, vec);
	GetVectorAngles(vec, to);
	to[0] = NormalAngle(to[0]);
	to[1] = NormalAngle(to[1]);
	if(FloatAbs(NormalAngle(to[0] - ang[0])) > angle || FloatAbs(NormalAngle(to[1] - ang[1])) > angle)
		return false;
	
	return CanSee(pos, end);
}

float NormalAngle(float angle)
{
	while(angle > 180.0)
		angle -= 360.0;
	
	while(angle < -180.0)
		angle += 360.0;
	
	return angle;
}

bool CanSee(const float pos[3], const float end[3])
{
	Handle trace = TR_TraceRayFilterEx(pos, end, MASK_WALLS, RayType_EndPoint, TraceRay_World);
	bool hit = TR_DidHit(trace);
	delete trace;
	return !hit;
}

bool TraceRay_World(int entity, int mask)
{
	return !entity;
}

// The rocket is gone. Returns false when all explosions are done
bool RunExplosions(int client, ConfigData cfg, Rocket rocket)
{
	int count = cfg.GetInt("explosions");
	if(rocket.explosions >= count)
		return false;
	
	float time = GetGameTime();
	if(!rocket.endedAt)
	{
		rocket.endedAt = time;
		
		// Out of the floor or the ceiling
		if(rocket.ang[0] > 0.0)
		{
			rocket.pos[2] += 20.0;
		}
		else if(rocket.ang[0] < 0.0)
		{
			rocket.pos[2] -= 20.0;
		}
	}
	
	if(time < rocket.endedAt + (rocket.explosions + 1) * cfg.GetFloat("explosion interval", 0.2))
		return true;
	
	rocket.explosions++;
	float distance = cfg.GetFloat("explosion distance", 100.0) * rocket.explosions;
	float radius = cfg.GetFloat("explosion radius", 150.0);
	float damage = cfg.GetFloat("explosion damage", 1.0) * rocket.damage;
	for(int i; i < 4; i++)
	{
		float ang[3], vec[3], pos[3];
		ang[1] = rocket.ang[1] + i * 90.0;
		GetAngleVectors(ang, vec, NULL_VECTOR, NULL_VECTOR);
		ScaleVector(vec, distance);
		AddVectors(rocket.pos, vec, pos);
		if(CanSee(rocket.pos, pos))
			Explode(client, pos, radius, damage);
	}
	return rocket.explosions < count;
}

// An explosion that hurts enemies and their buildings, half as much at the edge
void Explode(int client, const float pos[3], float radius, float damage)
{
	TE_SetupExplosion(pos, ExplosionSprite, 5.0, 1, 0, RoundFloat(radius), 100);
	TE_SendToAll();
	EmitAmbientSound("weapons/explode1.wav", pos, _, SNDLEVEL_TRAFFIC);
	
	int team = GetClientTeam(client);
	for(int target = 1; target <= MaxClients; target++)
	{
		if(!IsClientInGame(target) || !IsPlayerAlive(target) || GetClientTeam(target) == team)
			continue;
		
		float vec[3];
		GetClientAbsOrigin(target, vec);
		vec[2] += 40.0;
		float distance = GetVectorDistance(pos, vec);
		if(distance <= radius && CanSee(pos, vec))
			SDKHooks_TakeDamage(target, client, client, damage * (1.0 - 0.5 * distance / radius), DMG_BLAST, _, _, _, false);	// Tripled like the rocket
	}
	
	int building = -1;
	while((building = FindEntityByClassname(building, "obj_*")) != -1)
	{
		if(GetEntProp(building, Prop_Send, "m_iTeamNum") == team || GetEntProp(building, Prop_Send, "m_bCarried") || GetEntProp(building, Prop_Send, "m_bPlacing"))
			continue;
		
		float vec[3];
		GetEntPropVector(building, Prop_Data, "m_vecAbsOrigin", vec);
		vec[2] += 20.0;
		float distance = GetVectorDistance(pos, vec);
		if(distance <= radius)
			SDKHooks_TakeDamage(building, client, client, damage * (1.0 - 0.5 * distance / radius), DMG_BLAST);
	}
}

// A rocket of a weapon, for "special_rockets"
public void OnEntityCreated(int entity, const char[] classname)
{
	if(!MakingRocket && (StrEqual(classname, "tf_projectile_rocket") || StrEqual(classname, "tf_projectile_energy_ball")))
		RequestFrame(Frame_StyleRocket, EntIndexToEntRef(entity));
	
	if(!StrContains(classname, "tf_projectile_jar"))
		RequestFrame(Frame_Jar, EntIndexToEntRef(entity));
	
	if(!StrContains(classname, "tf_projectile_"))
		SDKHook(entity, SDKHook_SpawnPost, OnSentryProjectile);
}

void Frame_StyleRocket(int ref)
{
	int entity = EntRefToEntIndex(ref);
	if(entity == INVALID_ENT_REFERENCE)
		return;
	
	int client = GetEntPropEnt(entity, Prop_Send, "m_hOwnerEntity");
	if(client < 1 || client > MaxClients || !StyleCount[client] || !IsPlayerAlive(client))
		return;
	
	BossData boss = FF2R_GetBossData(client);
	if(!boss)
		return;
	
	int weapon = GetEntPropEnt(entity, Prop_Send, "m_hOriginalLauncher");
	int index = weapon == -1 ? -1 : GetEntProp(weapon, Prop_Send, "m_iItemDefinitionIndex");
	int found = -1;
	for(int i; i < StyleCount[client]; i++)
	{
		int wanted = boss.GetAbility(StyleAbility[client][i]).GetInt("index", -1);
		if(wanted == index || (wanted == -1 && found == -1))
			found = i;
		
		if(wanted == index)
			break;
	}
	
	if(found != -1)
		StyleRocket(client, entity, StyleAbility[client][found], boss.GetAbility(StyleAbility[client][found]));
}

void StyleRocket(int client, int entity, const char[] ability, ConfigData cfg)
{
	char classname[36];
	GetEntityClassname(entity, classname, sizeof(classname));
	bool mangler = StrEqual(classname, "tf_projectile_energy_ball");
	int offset = FindSendPropInfo(mangler ? "CTFProjectile_EnergyBall" : "CTFProjectile_Rocket", "m_iDeflected") + 4;
	
	float pos[3], ang[3], vel[3];
	GetEntPropVector(entity, Prop_Data, "m_vecAbsOrigin", pos);
	GetEntPropVector(entity, Prop_Data, "m_angAbsRotation", ang);
	GetEntPropVector(entity, Prop_Data, "m_vecAbsVelocity", vel);
	float speed = GetVectorLength(vel);
	float damage = GetEntDataFloat(entity, offset);
	
	DressRocket(entity, cfg);
	
	Rocket rocket;
	rocket.damage = damage;
	rocket.pos = pos;
	rocket.ang = ang;
	AddRocket(client, entity, ability, Flight_Special, speed, rocket);
	
	float spread = cfg.GetFloat("spread", 22.5);
	int extra = cfg.GetInt("extra");
	bool split = cfg.GetBool("split", false);
	for(int i; i < extra; i++)
	{
		// To the left, right, down and up
		float turned[3], start[3];
		turned = ang;
		start = pos;
		start[2] += 0.1 * (i + 1);	// Not inside each other
		int side = split ? 1 + (i % 3) : i % 4;
		turned[side < 2 ? 1 : 0] += side % 2 ? -spread : spread;
		
		int other = CreateRocket(client, mangler ? Rocket_Mangler : Rocket_Normal, start, turned, speed, damage, cfg);
		if(other == -1)
			break;
		
		if(!mangler)
			SetEntProp(other, Prop_Send, "m_bCritical", GetEntProp(entity, Prop_Send, "m_bCritical"));
		
		Rocket copy;
		copy.damage = damage;
		copy.pos = start;
		copy.ang = turned;
		AddRocket(client, other, ability, Flight_Special, speed, copy);
	}
	
	if(split)
	{
		ang[1] += spread;
		GetAngleVectors(ang, vel, NULL_VECTOR, NULL_VECTOR);
		ScaleVector(vel, speed);
		TeleportEntity(entity, NULL_VECTOR, ang, vel);
	}
}

void RunBarrages()
{
	Barrage barrage;
	float time = GetGameTime();
	for(int i = BarrageList.Length - 1; i >= 0; i--)
	{
		BarrageList.GetArray(i, barrage);
		
		int client;
		AbilityData cfg = GetRunning(barrage.client, barrage.life, barrage.ability, client);
		if(!cfg)
		{
			BarrageList.Erase(i);
			continue;
		}
		
		if(time < barrage.nextAt)
			continue;
		
		// The slots come one wait after the last rocket
		if(barrage.left <= 0)
		{
			BarrageList.Erase(i);
			DoSlots(client, cfg, "low", "high");
			continue;
		}
		
		FireRocket(client, barrage.ability, cfg, barrage.count);
		barrage.count++;
		barrage.left--;
		barrage.nextAt = time + cfg.GetFloat("interval", 0.5);
		BarrageList.SetArray(i, barrage);
	}
}

// A rocket from the boss to where the boss looks
void FireRocket(int client, const char[] ability, ConfigData cfg, int count)
{
	float eyes[3], ang[3], pos[3], end[3];
	GetClientEyePosition(client, eyes);
	GetClientEyeAngles(client, ang);
	
	pos = eyes;
	pos[2] += 10.0;
	
	char buffer[256];
	if(cfg.GetString("attachments", buffer, sizeof(buffer)))
	{
		char names[8][64];
		int amount = ExplodeString(buffer, ";", names, sizeof(names), sizeof(names[]));
		int index = count % amount;
		TrimString(names[index]);
		
		float unused[3];
		int attachment = LookupEntityAttachment(client, names[index]);
		if(!attachment || !GetEntityAttachment(client, attachment, pos, unused))
		{
			pos = eyes;
			pos[2] += 10.0;
		}
	}
	
	// Hits what the crosshair is on
	Handle trace = TR_TraceRayFilterEx(eyes, ang, MASK_SHOT, RayType_Infinite, TraceRay_NotClient, client);
	TR_GetEndPosition(end, trace);
	delete trace;
	SubtractVectors(end, pos, end);
	if(GetVectorLength(end) > 50.0)
		GetVectorAngles(end, ang);
	
	float speed = cfg.GetFloat("speed", 1100.0);
	int entity = CreateRocket(client, cfg.GetInt("type"), pos, ang, speed, ConfigDamage(client, cfg.GetFloat("damage", 80.0)), cfg);
	if(entity == -1)
		return;
	
	Rocket rocket;
	AddRocket(client, entity, ability, Flight_Straight, speed, rocket);
	
	char slot[12];
	IntToString(cfg.GetInt("slot"), slot, sizeof(slot));
	FF2R_EmitBossSoundToAll("sound_rockets", client, slot, client, _, SNDLEVEL_TRAFFIC);
}

bool TraceRay_NotClient(int entity, int mask, int client)
{
	return entity != client;
}

void Rage_RocketRing(int client, const char[] ability, ConfigData cfg)
{
	float eyes[3], pos[3];
	GetClientEyeAngles(client, eyes);
	GetClientAbsOrigin(client, pos);
	pos[2] += 40.0;
	
	int count = cfg.GetInt("count", 20);
	float speed = cfg.GetFloat("speed", 200.0);
	float damage = ConfigDamage(client, cfg.GetFloat("damage", 120.0));
	for(int i; i < count; i++)
	{
		Rocket rocket;
		rocket.spinYaw = NormalAngle(360.0 * i / count);
		rocket.baseYaw = eyes[1];
		rocket.tilt = cfg.GetBool("tilt", false) ? eyes[0] : 0.0;
		
		float ang[3];
		ang[0] = rocket.tilt * Cosine(DegToRad(rocket.spinYaw));
		ang[1] = NormalAngle(rocket.spinYaw + rocket.baseYaw);
		
		int entity = CreateRocket(client, Rocket_Normal, pos, ang, speed, damage, cfg);
		if(entity == -1)
			break;
		
		AddRocket(client, entity, ability, Flight_Ring, speed, rocket);
	}
}

void RunMeteors()
{
	Meteors meteors;
	float time = GetGameTime();
	for(int i = MeteorList.Length - 1; i >= 0; i--)
	{
		MeteorList.GetArray(i, meteors);
		
		int client;
		AbilityData cfg = GetRunning(meteors.client, meteors.life, meteors.ability, client);
		float passed = time - meteors.since;
		if(!cfg || passed > cfg.GetFloat("duration", 10.0))
		{
			MeteorList.Erase(i);
			continue;
		}
		
		int wanted = RoundToFloor(passed * cfg.GetFloat("rate", 13.0));
		if(meteors.count >= wanted)
			continue;
		
		while(meteors.count < wanted)
		{
			meteors.count++;
			DropMeteor(client, meteors.ability, cfg);
		}
		MeteorList.SetArray(i, meteors);
	}
}

void DropMeteor(int client, const char[] ability, ConfigData cfg)
{
	float origin[3], pos[3], ang[3], vec[3];
	GetClientAbsOrigin(client, origin);
	origin[2] += 40.0;
	
	// A place that is not behind a wall
	float radius = cfg.GetFloat("distance", 800.0);
	for(int i; i < 5; i++)
	{
		ang[1] = GetRandomFloat(-180.0, 180.0);
		GetAngleVectors(ang, vec, NULL_VECTOR, NULL_VECTOR);
		ScaleVector(vec, GetRandomFloat(0.0, radius));
		AddVectors(origin, vec, pos);
		if(CanSee(origin, pos))
			break;
		
		pos = origin;
	}
	
	// Up to the ceiling
	float top[3];
	top = pos;
	top[2] += cfg.GetFloat("height", 1500.0);
	Handle trace = TR_TraceRayFilterEx(pos, top, MASK_WALLS, RayType_EndPoint, TraceRay_World);
	TR_GetEndPosition(top, trace);
	delete trace;
	top[2] -= 20.0;
	
	ang[0] = GetRandomFloat(cfg.GetFloat("angle", 45.0), 89.9);
	ang[1] = GetRandomFloat(-180.0, 180.0);
	
	float speed = cfg.GetFloat("speed", 550.0);
	int entity = CreateRocket(client, Rocket_Normal, top, ang, speed, ConfigDamage(client, cfg.GetFloat("damage", 50.0)), cfg);
	if(entity == -1)
		return;
	
	Rocket rocket;
	AddRocket(client, entity, ability, Flight_Straight, speed, rocket);
}

Action PlayerTakeDamage(int victim, int &attacker, int &inflictor, float &damage, int &damagetype, int &weapon, float damageForce[3], float damagePosition[3], int damagecustom)
{
	if(inflictor > MaxClients)
	{
		char name[32];
		if(GetEntPropString(inflictor, Prop_Data, "m_iName", name, sizeof(name)) && StrEqual(name, HARMLESS))
			return Plugin_Handled;
	}
	
	Action action = Plugin_Continue;
	if(inflictor > MaxClients && attacker > 0 && attacker <= MaxClients && OrbDamage[attacker] > 0.0)
	{
		char classname[32];
		if(GetEntityClassname(inflictor, classname, sizeof(classname)) && StrEqual(classname, "tf_projectile_lightningorb"))
		{
			damage = ConfigDamage(attacker, OrbDamage[attacker]);
			action = Plugin_Changed;
		}
	}
	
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
	
	if(Rolls[victim] && action != Plugin_Handled)
	{
		BossData boss = FF2R_GetBossData(victim);
		AbilityData cfg;
		if(boss)
			cfg = boss.GetAbility("special_rolling");
		
		float most = cfg ? cfg.GetFloat("max damage", 50.0) : 0.0;
		if(most > 0.0 && damage > most)
		{
			damage = most;
			damagetype &= ~DMG_CRIT;
			action = Plugin_Changed;
		}
	}
	return action;
}

void PlayerTakeDamagePost(int victim, int attacker, int inflictor, float damage, int damagetype)
{
	if(FrozenBy[victim])
		HurtFrozen(victim, attacker, damagetype);
	
	// Players who blast themselves get rid of parasites. Damage without a type comes from attributes
	if(attacker == victim && damagetype && !(damagetype & DMG_FALL) && ParasiteList.Length)
		BlastParasites(victim);
	
	if(damage <= 0.0 || attacker < 1 || attacker > MaxClients || attacker == victim || inflictor <= MaxClients || !RocketList.Length || !IsPlayerAlive(victim))
		return;
	
	int index = RocketList.FindValue(EntIndexToEntRef(inflictor), Rocket::ref);
	if(index == -1)
		return;
	
	Rocket rocket;
	RocketList.GetArray(index, rocket);
	int client;
	AbilityData cfg = GetRunning(rocket.client, rocket.life, rocket.ability, client);
	if(!cfg || client != attacker || GetClientTeam(victim) == GetClientTeam(client))
		return;
	
	if(cfg.GetInt("hit_high", cfg.GetInt("hit_low", NO_SLOT)) != NO_SLOT)
	{
		SetTarget(client, victim);
		DoSlots(client, cfg, "hit_low", "hit_high");
	}
}

/*
	Ice
*/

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

/*
	Parasite
*/

void Rage_Parasite(int client, const char[] ability, ConfigData cfg)
{
	float pos[3];
	GetClientAbsOrigin(client, pos);
	
	int start;
	switch(cfg.GetInt("place", 1))
	{
		case 0:
		{
			float eyes[3], ang[3], vec[3];
			GetClientEyePosition(client, eyes);
			GetClientEyeAngles(client, ang);
			Handle trace = TR_TraceRayFilterEx(eyes, ang, MASK_SHOT, RayType_Infinite, TraceRay_NotClient, client);
			TR_GetEndPosition(pos, trace);
			delete trace;
			
			// Out of the wall
			GetAngleVectors(ang, vec, NULL_VECTOR, NULL_VECTOR);
			ScaleVector(vec, -25.0);
			AddVectors(pos, vec, pos);
			pos[2] -= 40.0;
		}
		case 2:
		{
			int players[MAXTF2PLAYERS];
			int count = GetGroup(client, Group_Enemies, null, players);
			if(count)
				start = players[GetRandomInt(0, count - 1)];
		}
		case 3:
		{
			int players[MAXTF2PLAYERS];
			int count = GetGroup(client, Group_Enemies, null, players);
			float closest = NO_LIMIT * NO_LIMIT;
			for(int i; i < count; i++)
			{
				float vec[3];
				GetClientAbsOrigin(players[i], vec);
				float distance = GetVectorDistance(vec, pos, true);
				if(distance < closest)
				{
					closest = distance;
					start = players[i];
				}
			}
		}
	}
	
	if(start)
		GetClientAbsOrigin(start, pos);
	
	pos[2] += 40.0;
	
	char buffer[PLATFORM_MAX_PATH];
	int entity;
	if(cfg.GetString("model", buffer, sizeof(buffer)) && PrecacheModel(buffer))
	{
		entity = CreateEntityByName("prop_dynamic_override");
		if(entity == -1)
			return;
		
		DispatchKeyValue(entity, "model", buffer);
		DispatchKeyValue(entity, "solid", "0");
	}
	else
	{
		entity = CreateEntityByName("info_target");
		if(entity == -1)
			return;
	}
	
	float ang[3];
	ang[1] = GetRandomFloat(-180.0, 180.0);
	TeleportEntity(entity, pos, ang);
	DispatchSpawn(entity);
	SetEdictFlags(entity, FL_EDICT_ALWAYS);
	
	float time = GetGameTime();
	Parasite parasite;
	parasite.client = GetClientUserId(client);
	parasite.life = BossLife[client];
	parasite.ref = EntIndexToEntRef(entity);
	parasite.activeAt = time + cfg.GetFloat("delay", 1.0);
	parasite.endAt = time + cfg.GetFloat("duration", 60.0);
	parasite.damageAt = parasite.activeAt;
	strcopy(parasite.ability, sizeof(parasite.ability), ability);
	ParasiteList.PushArray(parasite);
	
	if(cfg.GetString("particle", buffer, sizeof(buffer)))
		AttachParticle(entity, buffer, cfg.GetFloat("duration", 60.0), 0.0);
}

void RunParasites()
{
	Parasite parasite;
	float time = GetGameTime();
	for(int i = ParasiteList.Length - 1; i >= 0; i--)
	{
		ParasiteList.GetArray(i, parasite);
		
		int client;
		AbilityData cfg = GetRunning(parasite.client, parasite.life, parasite.ability, client);
		int entity = EntRefToEntIndex(parasite.ref);
		if(!cfg || entity == INVALID_ENT_REFERENCE || time > parasite.endAt)
		{
			RemoveRef(parasite.ref);
			ParasiteList.Erase(i);
			continue;
		}
		
		if(time < parasite.activeAt)
			continue;
		
		int team = GetClientTeam(client);
		int host = GetClientOfUserId(parasite.host);
		if(parasite.host && (!host || !IsPlayerAlive(host) || GetClientTeam(host) == team || time > parasite.leaveAt))
		{
			DropParasite(parasite, cfg);
			host = 0;
		}
		
		if(!host && parasite.hadHost && !cfg.GetBool("jump", true))
		{
			RemoveEntity(entity);
			ParasiteList.Erase(i);
			continue;
		}
		
		if(!host)
		{
			float pos1[3], pos2[3];
			GetEntPropVector(entity, Prop_Data, "m_vecAbsOrigin", pos1);
			float reach = cfg.GetFloat("reach", 49.0);
			reach *= reach;
			for(int target = 1; target <= MaxClients; target++)
			{
				if(!IsClientInGame(target) || !IsPlayerAlive(target) || GetClientTeam(target) == team)
					continue;
				
				if(GetClientUserId(target) == parasite.lastHost && time < parasite.immuneUntil)
					continue;
				
				GetClientAbsOrigin(target, pos2);
				if(pos1[2] < pos2[2] - 10.0 || pos1[2] > pos2[2] + 93.0)
					continue;
				
				pos2[2] = pos1[2];
				if(GetVectorDistance(pos1, pos2, true) > reach)
					continue;
				
				host = target;
				break;
			}
			
			if(host)
			{
				parasite.host = GetClientUserId(host);
				parasite.lastHost = parasite.host;
				parasite.hadHost = true;
				parasite.leaveAt = time + cfg.GetFloat("stay", 10.0);
				
				GetClientAbsOrigin(host, pos2);
				pos2[2] += cfg.GetFloat("height", 70.0);
				TeleportEntity(entity, pos2);
				SetVariantString("!activator");
				AcceptEntityInput(entity, "SetParent", host);
				FF2R_EmitBossSoundToAll("sound_parasite", client, _, host, _, SNDLEVEL_TRAFFIC);
			}
		}
		
		bool hurt = time >= parasite.damageAt;
		if(hurt)
			parasite.damageAt = time + cfg.GetFloat("interval", 0.5);
		
		// Before the damage, which can end the list
		ParasiteList.SetArray(i, parasite);
		
		if(hurt && host)
		{
			float damage = cfg.GetFloat("damage", 10.0);
			bool through = cfg.GetBool("through uber", true);
			float radius = cfg.GetFloat("radius");
			
			float pos1[3], pos2[3];
			GetEntPropVector(entity, Prop_Data, "m_vecAbsOrigin", pos1);
			for(int target = 1; target <= MaxClients; target++)
			{
				if(target == host || radius <= 0.0 || !IsClientInGame(target) || !IsPlayerAlive(target) || GetClientTeam(target) == team)
					continue;
				
				GetClientAbsOrigin(target, pos2);
				if(GetVectorDistance(pos1, pos2) <= radius)
					HurtThrough(client, target, damage, through);
			}
			
			HurtThrough(client, host, damage, through);
			if(ParasiteList.Length <= i)
				break;
		}
	}
}

void HurtThrough(int client, int target, float damage, bool through)
{
	bool ubered = through && TF2_IsPlayerInCondition(target, TFCond_Ubercharged);
	if(ubered)
		TF2Tools_RemoveCondition(target, TFCond_Ubercharged);
	
	SDKHooks_TakeDamage(target, client, client, damage, DMG_PREVENT_PHYSICS_FORCE);
	
	if(ubered && IsPlayerAlive(target))
		TF2Tools_AddCondition(target, TFCond_Ubercharged);
}

// Leaves it where its host was
void DropParasite(Parasite parasite, ConfigData cfg)
{
	parasite.host = 0;
	parasite.immuneUntil = GetGameTime() + cfg.GetFloat("immunity", 3.0);
	
	int entity = EntRefToEntIndex(parasite.ref);
	if(entity == INVALID_ENT_REFERENCE)
		return;
	
	float pos[3];
	GetEntPropVector(entity, Prop_Data, "m_vecAbsOrigin", pos);
	AcceptEntityInput(entity, "ClearParent");
	pos[2] += 40.0 - cfg.GetFloat("height", 70.0);
	TeleportEntity(entity, pos);
}

void BlastParasites(int victim)
{
	Parasite parasite;
	int userid = GetClientUserId(victim);
	for(int i = ParasiteList.Length - 1; i >= 0; i--)
	{
		ParasiteList.GetArray(i, parasite);
		if(parasite.host != userid)
			continue;
		
		int client;
		AbilityData cfg = GetRunning(parasite.client, parasite.life, parasite.ability, client);
		if(cfg && cfg.GetBool("blast off", true))
		{
			DropParasite(parasite, cfg);
			ParasiteList.SetArray(i, parasite);
		}
	}
}

/*
	Machines
*/

void Rage_QuakeMachine(int client, const char[] ability, ConfigData cfg)
{
	Machine machine;
	if(cfg.GetBool("one", true))
	{
		int userid = GetClientUserId(client);
		for(int i = MachineList.Length - 1; i >= 0; i--)
		{
			MachineList.GetArray(i, machine);
			if(machine.client != userid || machine.life != BossLife[client] || !StrEqual(machine.ability, ability))
				continue;
			
			if(!cfg.GetInt("slot"))
				CreateTimer(0.1, Timer_GiveRage, userid, TIMER_FLAG_NO_MAPCHANGE);
			
			return;
		}
	}
	
	char model[PLATFORM_MAX_PATH];
	if(!cfg.GetString("model", model, sizeof(model)) || !PrecacheModel(model))
	{
		LogError("[Boss] '%s' is missing 'model', or the file can't be used: '%s'", ability, model);
		return;
	}
	
	int entity = CreateEntityByName("prop_dynamic_override");
	if(entity == -1)
		return;
	
	float pos[3], ang[3];
	GetClientAbsOrigin(client, pos);
	GetClientEyeAngles(client, ang);
	ang[0] = 0.0;
	DispatchKeyValue(entity, "model", model);
	DispatchKeyValue(entity, "solid", "0");
	TeleportEntity(entity, pos, ang);
	DispatchSpawn(entity);
	
	float time = GetGameTime();
	machine.client = GetClientUserId(client);
	machine.life = BossLife[client];
	machine.ref = EntIndexToEntRef(entity);
	machine.landed = false;
	machine.hit = false;
	machine.fall = 100.0;
	machine.endAt = time + 10.0;	// If it falls out of the map
	machine.damageAt = time;
	machine.knockAt = time;
	machine.ringAt = time;
	strcopy(machine.ability, sizeof(machine.ability), ability);
	
	if(GetEntityFlags(client) & FL_ONGROUND)
		StartMachine(client, entity, cfg, machine, false);
	
	MachineList.PushArray(machine);
}

Action Timer_GiveRage(Handle timer, int userid)
{
	int client = GetClientOfUserId(userid);
	BossData boss = client ? FF2R_GetBossData(client) : null;
	if(boss)
		boss.SetFloat("charge0", boss.RageMax < 100.0 ? boss.RageMax : 100.0);
	
	return Plugin_Continue;
}

void StartMachine(int client, int entity, ConfigData cfg, Machine machine, bool fell)
{
	float duration = cfg.GetFloat("duration", 10.0);
	machine.landed = true;
	machine.endAt = GetGameTime() + duration;
	
	float pos[3];
	GetEntPropVector(entity, Prop_Data, "m_vecAbsOrigin", pos);
	if(cfg.GetBool("shake", false))
		ShakeGround(pos, cfg.GetFloat("radius", 1000.0) * 2.0);
	
	char buffer[64];
	if(cfg.GetString("particle", buffer, sizeof(buffer)))
		AttachParticle(entity, buffer, duration, 0.0);
	
	FF2R_EmitBossSoundToAll("sound_quake", client, _, entity, _, SNDLEVEL_AIRCRAFT);
	if(fell)
	{
		if(cfg.GetString("land particle", buffer, sizeof(buffer)))
			AttachParticle(entity, buffer, 5.0, 0.0);
		
		FF2R_EmitBossSoundToAll("sound_quake_land", client, _, entity, _, SNDLEVEL_TRAFFIC);
	}
}

void RunMachines()
{
	Machine machine;
	float time = GetGameTime();
	for(int i = MachineList.Length - 1; i >= 0; i--)
	{
		if(i >= MachineList.Length)
			break;
		
		MachineList.GetArray(i, machine);
		
		int client;
		AbilityData cfg = GetRunning(machine.client, machine.life, machine.ability, client);
		int entity = EntRefToEntIndex(machine.ref);
		if(!cfg || entity == INVALID_ENT_REFERENCE || time > machine.endAt)
		{
			RemoveRef(machine.ref);
			MachineList.Erase(i);
			continue;
		}
		
		float pos[3];
		GetEntPropVector(entity, Prop_Data, "m_vecAbsOrigin", pos);
		if(!machine.landed)
		{
			FallMachine(client, entity, cfg, machine, pos);
			MachineList.SetArray(i, machine);
			continue;
		}
		
		bool hurt = time >= machine.damageAt;
		bool knock = time >= machine.knockAt;
		if(hurt)
			machine.damageAt = time + cfg.GetFloat("interval", 0.5);
		
		if(knock)
			machine.knockAt = time + cfg.GetFloat("knock interval", 1.5);
		
		int color[4];
		if(time >= machine.ringAt && GetColor(cfg, color))
		{
			machine.ringAt = time + 0.4;
			float ring[3];
			ring = pos;
			ring[2] += 25.0;
			TE_SetupBeamRingPoint(ring, 1.0, cfg.GetFloat("radius", 1000.0) * 2.0, BeamSprite, HaloSprite, 0, 15, 0.4, 30.0, 0.0, color, 1000, 0);
			TE_SendToAll();
		}
		
		MachineList.SetArray(i, machine);
		if(hurt || knock)
			RunQuake(client, cfg, pos, hurt, knock);
	}
}

void FallMachine(int client, int entity, ConfigData cfg, Machine machine, float pos[3])
{
	float passed = GetTickInterval();
	machine.fall += 800.0 * cfg.GetFloat("gravity", 3.0) * passed;
	
	float end[3];
	end = pos;
	end[2] -= machine.fall * passed;
	pos[2] += 5.0;
	Handle trace = TR_TraceRayFilterEx(pos, end, MASK_WALLS, RayType_EndPoint, TraceRay_World);
	bool hit = TR_DidHit(trace);
	TR_GetEndPosition(end, trace);
	delete trace;
	
	TeleportEntity(entity, end);
	
	float width = cfg.GetFloat("width", 80.0);
	int team = GetClientTeam(client);
	if(!machine.hit)
	{
		for(int target = 1; target <= MaxClients; target++)
		{
			if(!IsClientInGame(target) || !IsPlayerAlive(target) || GetClientTeam(target) == team)
				continue;
			
			float vec[3];
			GetClientAbsOrigin(target, vec);
			if(vec[2] < end[2] - 103.0 || vec[2] > pos[2] + 75.0)
				continue;
			
			float from[3];
			from = end;
			from[2] = vec[2];
			if(GetVectorDistance(from, vec) > width)
				continue;
			
			machine.hit = true;
			PushAway(target, from, cfg.GetFloat("hit push", 1000.0));
			SDKHooks_TakeDamage(target, client, client, cfg.GetFloat("hit damage", 100.0), DMG_CRUSH|DMG_PREVENT_PHYSICS_FORCE);
			break;
		}
	}
	
	if(hit)
		StartMachine(client, entity, cfg, machine, true);
}

void RunQuake(int client, ConfigData cfg, const float pos[3], bool hurt, bool knock)
{
	int team = GetClientTeam(client);
	float radius = cfg.GetFloat("radius", 1000.0);
	float height = cfg.GetFloat("height", 80.0);
	float damage = cfg.GetFloat("damage", 60.0);
	float curve = cfg.GetFloat("curve", 1.0);
	bool water = cfg.GetBool("water", true);
	for(int target = 1; target <= MaxClients; target++)
	{
		if(!IsClientInGame(target) || !IsPlayerAlive(target) || GetClientTeam(target) == team)
			continue;
		
		float vec[3];
		GetClientAbsOrigin(target, vec);
		float distance = GetVectorDistance(pos, vec);
		if(distance >= radius)
			continue;
		
		if(GetEntityFlags(target) & FL_INWATER)
		{
			if(!water)
				continue;
		}
		else if(AboveGround(target) >= height)
		{
			continue;
		}
		
		if(knock && GetURandomFloat() < cfg.GetFloat("knock chance", 3.0) * (1.0 - distance / radius))
		{
			float angle = GetRandomFloat(0.0, FLOAT_PI * 2.0);
			float speed = cfg.GetFloat("knock", 450.0);
			vec[0] = Cosine(angle) * speed;
			vec[1] = Sine(angle) * speed;
			vec[2] = cfg.GetFloat("knock up", 300.0);
			TeleportEntity(target, NULL_VECTOR, NULL_VECTOR, vec);
		}
		
		if(hurt)
		{
			float amount = damage * (1.0 - CurveDistance(distance / radius, curve));
			SDKHooks_TakeDamage(target, client, client, amount < 2.0 ? 2.0 : amount, DMG_PREVENT_PHYSICS_FORCE);
		}
	}
	
	damage *= cfg.GetFloat("buildings", 1.0);
	if(!hurt || damage <= 0.0)
		return;
	
	int building = -1;
	while((building = FindEntityByClassname(building, "obj_*")) != -1)
	{
		if(GetEntProp(building, Prop_Send, "m_iTeamNum") == team || GetEntProp(building, Prop_Send, "m_bCarried") || GetEntProp(building, Prop_Send, "m_bPlacing"))
			continue;
		
		float vec[3];
		GetEntPropVector(building, Prop_Data, "m_vecAbsOrigin", vec);
		float distance = GetVectorDistance(pos, vec);
		if(distance < radius)
			SDKHooks_TakeDamage(building, client, client, damage * (1.0 - CurveDistance(distance / radius, curve)), DMG_PREVENT_PHYSICS_FORCE);
	}
}

// Distance between a player and the ground below them
float AboveGround(int client)
{
	if(GetEntityFlags(client) & FL_ONGROUND)
		return 0.0;
	
	float pos[3], end[3];
	GetClientAbsOrigin(client, pos);
	Handle trace = TR_TraceRayFilterEx(pos, view_as<float>({90.0, 0.0, 0.0}), MASK_WALLS, RayType_Infinite, TraceRay_World);
	TR_GetEndPosition(end, trace);
	delete trace;
	return pos[2] - end[2];
}

void Rage_SentryLevel(int client, ConfigData cfg)
{
	static const char Models[][] = { "models/buildables/sentry1.mdl", "models/buildables/sentry2.mdl" };
	static const int Health[] = { 150, 180 };
	static const int Shells[] = { 150, 200 };
	
	int level = cfg.GetInt("level", 1);
	if(level < 1 || level > 2)
		level = 1;
	
	char particle[64];
	bool effect = cfg.GetString("particle", particle, sizeof(particle)) > 0;
	
	float pos1[3], pos2[3];
	GetClientAbsOrigin(client, pos1);
	float distance = cfg.GetFloat("distance", NO_LIMIT);
	int team = GetClientTeam(client);
	
	int entity = -1;
	while((entity = FindEntityByClassname(entity, "obj_sentrygun")) != -1)
	{
		if(GetEntProp(entity, Prop_Send, "m_iTeamNum") == team || GetEntProp(entity, Prop_Send, "m_bCarried") || GetEntProp(entity, Prop_Send, "m_bPlacing") || GetEntProp(entity, Prop_Send, "m_bMiniBuilding"))
			continue;
		
		if(GetEntProp(entity, Prop_Send, "m_iUpgradeLevel") <= level)
			continue;
		
		GetEntPropVector(entity, Prop_Data, "m_vecAbsOrigin", pos2);
		if(GetVectorDistance(pos1, pos2) > distance)
			continue;
		
		int index = level - 1;
		SetEntityModel(entity, Models[index]);
		SetEntProp(entity, Prop_Send, "m_iUpgradeLevel", level);
		SetEntProp(entity, Prop_Send, "m_iHighestUpgradeLevel", level);
		SetEntProp(entity, Prop_Send, "m_iUpgradeMetal", 0);
		SetEntProp(entity, Prop_Send, "m_iMaxHealth", Health[index]);
		if(GetEntProp(entity, Prop_Send, "m_iHealth") > Health[index])
			SetEntProp(entity, Prop_Send, "m_iHealth", Health[index]);
		
		SetEntProp(entity, Prop_Send, "m_iAmmoRockets", 0);
		if(GetEntProp(entity, Prop_Send, "m_iAmmoShells") > Shells[index])
			SetEntProp(entity, Prop_Send, "m_iAmmoShells", Shells[index]);
		
		if(effect)
			AttachParticle(entity, particle, 3.0, 40.0);
	}
}

bool IsSentryOf(int entity, int client)
{
	return GetEntPropEnt(entity, Prop_Send, "m_hBuilder") == client && !GetEntProp(entity, Prop_Send, "m_bCarried") && !GetEntProp(entity, Prop_Send, "m_bPlacing");
}

int CreateSentry(int client, int level)
{
	int entity = CreateEntityByName("obj_sentrygun");
	if(entity == -1)
		return -1;
	
	int team = GetClientTeam(client);
	SetEntProp(entity, Prop_Send, "m_iUpgradeLevel", level);
	SetEntProp(entity, Prop_Send, "m_iHighestUpgradeLevel", level);
	SetEntProp(entity, Prop_Data, "m_spawnflags", 4);
	SetEntProp(entity, Prop_Send, "m_bBuilding", 0);
	SetEntProp(entity, Prop_Send, "m_nSkin", team - 2);
	SetEntProp(entity, Prop_Send, "m_iTeamNum", team);
	DispatchSpawn(entity);
	ActivateEntity(entity);	// Without this it never starts to work
	SetVariantInt(team);
	AcceptEntityInput(entity, "SetTeam");
	SetEntPropEnt(entity, Prop_Send, "m_hBuilder", client);
	return entity;
}

void Rage_Sentry(int client, ConfigData cfg)
{
	static const float Mins[] = { -20.0, -20.0, 0.0 };
	static const float Maxs[] = { 20.0, 20.0, 66.0 };
	
	float eyes[3], pos[3], ang[3], vel[3];
	GetClientEyePosition(client, eyes);
	GetClientEyeAngles(client, ang);
	ang[0] = 0.0;
	ang[2] = 0.0;
	GetAngleVectors(ang, vel, NULL_VECTOR, NULL_VECTOR);
	
	float speed = cfg.GetFloat("speed");
	float distance = cfg.GetFloat("distance", 80.0);
	pos = vel;
	ScaleVector(pos, distance);
	
	// Up to the first wall, from a place where the boss surely fits
	float start[3];
	GetClientAbsOrigin(client, start);
	start[2] += 18.0;
	AddVectors(start, pos, pos);
	TR_TraceHullFilter(start, pos, Mins, Maxs, MASK_PLAYERSOLID, TraceRay_World);
	TR_GetEndPosition(pos);
	if(speed <= 0.0)
	{
		start = pos;
		pos[2] -= 200.0;
		TR_TraceHullFilter(start, pos, Mins, Maxs, MASK_PLAYERSOLID, TraceRay_World);
		TR_GetEndPosition(pos);
	}
	
	int level = cfg.GetInt("level", 1);
	if(level < 1 || level > 3)
		level = 1;
	
	int count, furthest = -1;
	float most;
	int entity = -1;
	while((entity = FindEntityByClassname(entity, "obj_sentrygun")) != -1)
	{
		if(!IsSentryOf(entity, client))
			continue;
		
		count++;
		float pos2[3];
		GetEntPropVector(entity, Prop_Data, "m_vecAbsOrigin", pos2);
		float away = GetVectorDistance(eyes, pos2);
		if(furthest == -1 || away > most)
		{
			most = away;
			furthest = entity;
		}
	}
	
	int max = cfg.GetInt("max");
	entity = (max > 0 && count >= max) ? furthest : CreateSentry(client, level);
	if(entity == -1)
		return;
	
	if(speed > 0.0)
	{
		ScaleVector(vel, speed);
		SetEntityMoveType(entity, MOVETYPE_FLYGRAVITY);
		TeleportEntity(entity, pos, ang, vel);
	}
	else
	{
		TeleportEntity(entity, pos, ang, {0.0, 0.0, 0.0});
	}
	
	int cost = cfg.GetInt("health");
	if(cost > 0)
	{
		int health = GetClientHealth(client) - cost;
		SetEntityHealth(client, health < 1 ? 1 : health);
	}
	
	char buffer[PLATFORM_MAX_PATH];
	if(cfg.GetString("sound", buffer, sizeof(buffer)))
	{
		PrecacheSound(buffer);
		EmitSoundToAll(buffer, entity);
	}
	
	if(cfg.GetString("particle", buffer, sizeof(buffer)))
		AttachParticle(entity, buffer, 3.0, 40.0);
	
	if(cfg.GetString("beam", buffer, sizeof(buffer)))
	{
		eyes[2] -= 20.0;
		pos[2] += 30.0;
		ShowBeam(buffer, eyes, pos);
	}
}

void ShowBeam(const char[] name, const float from[3], const float to[3])
{
	int target = CreateEntityByName("info_particle_system");
	if(target == -1)
		return;
	
	int source = CreateEntityByName("info_particle_system");
	if(source == -1)
	{
		RemoveEntity(target);
		return;
	}
	
	char buffer[32];
	FormatEx(buffer, sizeof(buffer), "ff2r_beam_%d", target);
	DispatchKeyValue(target, "targetname", buffer);
	TeleportEntity(target, to);
	DispatchSpawn(target);
	
	DispatchKeyValue(source, "effect_name", name);
	DispatchKeyValue(source, "cpoint1", buffer);
	TeleportEntity(source, from);
	DispatchSpawn(source);
	ActivateEntity(source);
	AcceptEntityInput(source, "Start");
	
	static const char Remove[] = "OnUser1 !self:Kill::1.0:1";
	SetVariantString(Remove);
	AcceptEntityInput(source, "AddOutput");
	AcceptEntityInput(source, "FireUser1");
	SetVariantString(Remove);
	AcceptEntityInput(target, "AddOutput");
	AcceptEntityInput(target, "FireUser1");
}

void Rage_SentryBoost(int client, ConfigData cfg)
{
	static const int Shells[] = { 150, 200, 200 };
	
	bool ammo = cfg.GetBool("ammo", true);
	int level = cfg.GetInt("level");
	if(level > 3)
		level = 3;
	
	float duration = cfg.GetFloat("duration", 10.0);
	char particle[64];
	bool effect = cfg.GetString("particle", particle, sizeof(particle)) > 0;
	
	int entity = -1;
	while((entity = FindEntityByClassname(entity, "obj_sentrygun")) != -1)
	{
		if(!IsSentryOf(entity, client))
			continue;
		
		bool upgraded;
		int current = GetEntProp(entity, Prop_Send, "m_iUpgradeLevel");
		if(level > current && !GetEntProp(entity, Prop_Send, "m_bMiniBuilding"))
		{
			static const char Models[][] = { "models/buildables/sentry2.mdl", "models/buildables/sentry3.mdl" };
			static const int Health[] = { 180, 216 };
			
			current = level;
			PrecacheModel(Models[level - 2]);
			SetEntityModel(entity, Models[level - 2]);
			SetEntProp(entity, Prop_Send, "m_iUpgradeLevel", level);
			SetEntProp(entity, Prop_Send, "m_iHighestUpgradeLevel", level);
			SetEntProp(entity, Prop_Send, "m_iUpgradeMetal", 0);
			SetEntProp(entity, Prop_Send, "m_iMaxHealth", Health[level - 2]);
			SetEntProp(entity, Prop_Send, "m_iHealth", Health[level - 2]);
			upgraded = true;
		}
		
		if(ammo)
		{
			SetEntProp(entity, Prop_Send, "m_iAmmoShells", Shells[current - 1]);
			if(current == 3)
				SetEntProp(entity, Prop_Send, "m_iAmmoRockets", 20);
		}
		
		if(effect)
			AttachParticle(entity, particle, duration, 0.0);
		
		if(upgraded)
		{
			// Other abilities can wait for a Sentry Gun to be upgraded
			Event event = CreateEvent("player_upgradedobject", true);
			if(event)
			{
				event.SetInt("userid", GetClientUserId(client));
				event.SetInt("object", 2);
				event.SetInt("index", entity);
				event.SetBool("isbuilder", true);
				event.Fire();
			}
		}
	}
}

void DoSentrySlots(int client, const char[] lowKey, const char[] highKey)
{
	BossData boss = FF2R_GetBossData(client);
	if(!boss)
		return;
	
	AbilityData cfg = boss.GetAbility("special_sentry");
	if(!cfg.IsMyPlugin())
		return;
	
	int low = cfg.GetInt(lowKey, -1);
	if(low != -1)
		FF2R_DoBossSlot(client, low, cfg.GetInt(highKey, low));
}

void OnSentryWeaponSwitch(int client, int weapon)
{
	char classname[64];
	if(weapon == -1 || !IsValidEntity(weapon) || !GetEntityClassname(weapon, classname, sizeof(classname)) || !StrEqual(classname, "tf_weapon_pda_engineer_build"))
		return;
	
	RequestFrame(Frame_SentryBuild, GetClientUserId(client));
}

void Frame_SentryBuild(int userid)
{
	int client = GetClientOfUserId(userid);
	if(!client || !IsPlayerAlive(client))
		return;
	
	int weapon = GetEntPropEnt(client, Prop_Send, "m_hLastWeapon");
	if(weapon == -1 || weapon == GetEntPropEnt(client, Prop_Send, "m_hActiveWeapon"))
		weapon = GetPlayerWeaponSlot(client, TFWeaponSlot_Melee);
	
	char classname[64];
	if(weapon != -1 && GetEntityClassname(weapon, classname, sizeof(classname)))
		FakeClientCommand(client, "use %s", classname);
	
	DoSentrySlots(client, "build low", "build high");
}

void OnSentryProjectile(int entity)
{
	int client = GetEntPropEnt(entity, Prop_Send, "m_hOwnerEntity");
	if(client < 1 || client > MaxClients || !SentryProjectile[client][0])
		return;
	
	char classname[64];
	if(GetEntityClassname(entity, classname, sizeof(classname)) && StrEqual(classname, SentryProjectile[client], false))
	{
		// Grenades no longer have an owner in the next frame
		DataPack pack = new DataPack();
		pack.WriteCell(EntIndexToEntRef(entity));
		pack.WriteCell(GetClientUserId(client));
		RequestFrame(Frame_SentryShoot, pack);
	}
}

void Frame_SentryShoot(DataPack pack)
{
	pack.Reset();
	int entity = EntRefToEntIndex(pack.ReadCell());
	int client = GetClientOfUserId(pack.ReadCell());
	delete pack;
	if(entity == INVALID_ENT_REFERENCE)
		return;
	
	RemoveEntity(entity);
	if(client && IsPlayerAlive(client))
		DoSentrySlots(client, "shoot low", "shoot high");
}

void Rage_LightningOrb(int client, const char[] ability, ConfigData cfg)
{
	float pos[3], ang[3], vel[3];
	GetClientAbsOrigin(client, pos);
	pos[2] += 40.0;
	
	bool follow = cfg.GetBool("follow", false);
	float speed = cfg.GetFloat("speed");
	if(speed > 0.0 && !follow)
	{
		GetClientEyeAngles(client, ang);
		GetAngleVectors(ang, vel, NULL_VECTOR, NULL_VECTOR);
		ScaleVector(vel, speed);
	}
	
	OrbDamage[client] = cfg.GetFloat("damage");
	float duration = cfg.GetFloat("duration", 3.0);
	int entity = CreateOrb(client, cfg, pos, ang, vel, duration);
	if(entity == -1 || (!follow && cfg.GetFloat("pull") <= 0.0 && duration <= ORB_TIME))
		return;
	
	float time = GetGameTime();
	DataPack pack = new DataPack();
	pack.WriteCell(GetClientUserId(client));
	pack.WriteCell(BossLife[client]);
	pack.WriteString(ability);
	pack.WriteFloat(time + duration);
	pack.WriteCell(EntIndexToEntRef(entity));
	pack.WriteFloat(time + ORB_TIME);
	RequestFrame(Frame_Orb, pack);
}

int CreateOrb(int client, ConfigData cfg, const float pos[3], const float ang[3], const float vel[3], float duration)
{
	int entity = CreateEntityByName("tf_projectile_lightningorb");
	if(entity == -1)
		return -1;
	
	int team = GetClientTeam(client);
	SetEntPropEnt(entity, Prop_Send, "m_hOwnerEntity", client);
	SetEntProp(entity, Prop_Send, "m_iTeamNum", team);
	SetEntProp(entity, Prop_Send, "m_nSkin", team - 2);
	
	if(cfg.GetBool("harmless", false))
		DispatchKeyValue(entity, "targetname", HARMLESS);
	
	TeleportEntity(entity, pos, ang, vel);
	DispatchSpawn(entity);
	if(cfg.GetBool("follow", false))
		SetEntityMoveType(entity, MOVETYPE_NOCLIP);
	
	TeleportEntity(entity, pos, ang, vel);
	
	char buffer[64];
	FormatEx(buffer, sizeof(buffer), "OnUser1 !self:Kill::%.1f:1", duration);
	SetVariantString(buffer);
	AcceptEntityInput(entity, "AddOutput");
	AcceptEntityInput(entity, "FireUser1");
	return entity;
}

void Frame_Orb(DataPack pack)
{
	pack.Reset();
	int client = GetClientOfUserId(pack.ReadCell());
	bool valid = client && pack.ReadCell() == BossLife[client] && IsPlayerAlive(client);
	
	char ability[64];
	float time = GetGameTime();
	AbilityData cfg;
	if(valid)
	{
		pack.ReadString(ability, sizeof(ability));
		BossData boss = FF2R_GetBossData(client);
		if(boss)
			cfg = boss.GetAbility(ability);
	}
	
	if(!cfg)
	{
		delete pack;	// The ball removes itself
		return;
	}
	
	float until = pack.ReadFloat();
	DataPackPos place = pack.Position;
	int entity = EntRefToEntIndex(pack.ReadCell());
	float renew = pack.ReadFloat();
	if(entity == INVALID_ENT_REFERENCE || time >= until)
	{
		delete pack;
		return;
	}
	
	float pos[3], ang[3], vel[3], other[3];
	GetEntPropVector(entity, Prop_Data, "m_vecAbsOrigin", pos);
	
	// The game removes a ball after five seconds
	if(time >= renew)
	{
		GetEntPropVector(entity, Prop_Data, "m_angAbsRotation", ang);
		GetEntPropVector(entity, Prop_Data, "m_vecAbsVelocity", vel);
		RemoveEntity(entity);
		entity = CreateOrb(client, cfg, pos, ang, vel, until - time);
		if(entity == -1)
		{
			delete pack;
			return;
		}
		
		pack.Position = place;
		pack.WriteCell(EntIndexToEntRef(entity));
		pack.WriteFloat(time + ORB_TIME);
	}
	
	if(cfg.GetBool("follow", false))
	{
		GetClientAbsOrigin(client, other);
		other[2] += 40.0;
		float speed = cfg.GetFloat("speed");
		if(speed > 0.0)
		{
			SubtractVectors(other, pos, vel);
			NormalizeVector(vel, vel);
			ScaleVector(vel, speed);
			TeleportEntity(entity, NULL_VECTOR, NULL_VECTOR, vel);
		}
		else
		{
			TeleportEntity(entity, other);
			pos = other;
		}
	}
	
	float pull = cfg.GetFloat("pull");
	float radius = cfg.GetFloat("radius", 600.0);
	if(pull > 0.0)
	{
		int team = GetClientTeam(client);
		for(int target = 1; target <= MaxClients; target++)
		{
			if(!IsClientInGame(target) || !IsPlayerAlive(target) || GetClientTeam(target) == team)
				continue;
			
			GetClientAbsOrigin(target, other);
			other[2] += 40.0;
			SubtractVectors(pos, other, vel);
			float distance = NormalizeVector(vel, vel);
			if(distance >= radius || distance <= radius / 3.0)	// Close to it they can move again
				continue;
			
			TR_TraceRayFilter(other, pos, MASK_SOLID, RayType_EndPoint, TraceRay_NoPlayers);
			if(TR_DidHit())
				continue;
			
			ScaleVector(vel, pull * (1.0 - distance / radius));
			SetEntPropEnt(target, Prop_Send, "m_hGroundEntity", -1);
			TeleportEntity(target, NULL_VECTOR, NULL_VECTOR, vel);
		}
	}
	
	RequestFrame(Frame_Orb, pack);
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

/*
	Sounds
*/

bool MakesActionSounds(int client)
{
	return HasActionSounds[client] || ActionSoundsUntil[client] > GetGameTime();
}

void CheckActionSounds(int client, int buttons)
{
	if(!IsPlayerAlive(client))
		return;
	
	int airDash = GetEntProp(client, Prop_Send, "m_iAirDash");
	int pressed = buttons & ~LastButtons[client];
	bool ground = (GetEntityFlags(client) & FL_ONGROUND) || GetEntPropEnt(client, Prop_Send, "m_hGroundEntity") != -1;
	if(((pressed & IN_JUMP) && !(buttons & IN_DUCK) && ground && !TF2_IsPlayerInCondition(client, TFCond_Dazed)) || airDash > LastAirDash[client])
		FF2R_EmitBossSoundToAll("sound_action_jump", client, _, client, _, SNDLEVEL_TRAFFIC);
	
	LastAirDash[client] = airDash;
	LastButtons[client] = buttons;
	
	int weapon = GetEntPropEnt(client, Prop_Send, "m_hActiveWeapon");
	if(weapon != -1 && HasEntProp(weapon, Prop_Send, "m_flNextPrimaryAttack"))
	{
		// Changes when an attack starts
		float next = GetEntPropFloat(weapon, Prop_Send, "m_flNextPrimaryAttack");
		if((buttons & IN_ATTACK) && LastAttack[client] && next > LastAttack[client] + 0.05 && next > GetGameTime())
			FF2R_EmitBossSoundToAll("sound_action_attack", client, _, client, _, SNDLEVEL_TRAFFIC);
		
		LastAttack[client] = next;
	}
}

/*
	Sentry Guns
*/

void Rage_Haywire(int client, const char[] ability, ConfigData cfg)
{
	float pos1[3], pos2[3];
	GetClientAbsOrigin(client, pos1);
	float distance = cfg.GetFloat("distance", NO_LIMIT);
	int team = GetClientTeam(client);
	
	char particle[64];
	bool effect = cfg.GetString("sentry particle", particle, sizeof(particle)) > 0;
	
	int entity = -1;
	while((entity = FindEntityByClassname(entity, "obj_sentrygun")) != -1)
	{
		GetEntPropVector(entity, Prop_Data, "m_vecAbsOrigin", pos2);
		if(GetEntProp(entity, Prop_Send, "m_iTeamNum") == team || GetVectorDistance(pos1, pos2) > distance)
			continue;
		
		Haywire haywire;
		haywire.ref = EntIndexToEntRef(entity);
		haywire.client = GetClientUserId(client);
		haywire.life = BossLife[client];
		haywire.until = GetGameTime() + cfg.GetFloat("duration", 3.0);
		strcopy(haywire.ability, sizeof(haywire.ability), ability);
		HaywireList.PushArray(haywire);
		
		if(effect)
			AttachParticle(entity, particle, cfg.GetFloat("duration", 3.0), 40.0);
	}
}

bool IsSentryBusy(int entity)
{
	return GetEntProp(entity, Prop_Send, "m_bDisabled")
		|| GetEntProp(entity, Prop_Send, "m_bBuilding")
		|| GetEntProp(entity, Prop_Send, "m_bPlacing")
		|| GetEntProp(entity, Prop_Send, "m_bCarried")
		|| GetEntProp(entity, Prop_Send, "m_bPlayerControlled");	// By a Wrangler
}

void RunHaywire()
{
	float time = GetGameTime();
	Haywire haywire;
	for(int i = HaywireList.Length - 1; i >= 0; i--)
	{
		HaywireList.GetArray(i, haywire);
		int entity = EntRefToEntIndex(haywire.ref);
		int client;
		AbilityData cfg = GetRunning(haywire.client, haywire.life, haywire.ability, client);
		if(entity == INVALID_ENT_REFERENCE || !cfg || time > haywire.until)
		{
			HaywireList.Erase(i);
			continue;
		}
		
		int builder = GetEntPropEnt(entity, Prop_Send, "m_hBuilder");
		if(builder < 1 || builder > MaxClients || !IsPlayerAlive(builder) || IsSentryBusy(entity))
			continue;
		
		float pos[3];
		GetEntPropVector(entity, Prop_Data, "m_vecAbsOrigin", pos);
		pos[2] += 50.0;
		
		if(time >= haywire.turnAt)
		{
			haywire.turnAt = time + cfg.GetFloat("turn interval", 1.0);
			
			int aim = cfg.GetInt("aim");
			int target = aim ? RandomPlayer(aim == 2 ? 0 : GetClientTeam(client)) : 0;
			if(target)
			{
				float vec[3];
				GetClientEyePosition(target, vec);
				SubtractVectors(vec, pos, vec);
				GetVectorAngles(vec, haywire.ang);
			}
			else
			{
				haywire.ang[0] = GetRandomFloat(-60.0, 60.0);
				haywire.ang[1] = GetRandomFloat(-180.0, 180.0);
				haywire.ang[2] = 0.0;
			}
		}
		
		// These two have no name: where it aims, and where it turns to
		int offset = FindSendPropInfo("CObjectSentrygun", "m_iAmmoShells");
		SetEntDataVector(entity, offset - 28, haywire.ang);
		SetEntDataVector(entity, offset - 16, haywire.ang);
		
		if(time >= haywire.rocketAt)
		{
			haywire.rocketAt = time + cfg.GetFloat("rocket interval", 0.5);
			
			float vec[3];
			GetAngleVectors(haywire.ang, vec, NULL_VECTOR, NULL_VECTOR);
			ScaleVector(vec, 35.0);
			AddVectors(pos, vec, pos);
			
			float damage = cfg.GetFloat("rocket damage", 100.0);
			bool traitor = cfg.GetBool("traitor", false);
			if(CreateRocket(traitor ? client : builder, Rocket_Sentry, pos, haywire.ang, 1100.0, traitor ? ConfigDamage(client, damage) : damage, cfg) != -1)
				EmitSoundToAll("weapons/sentry_rocket.wav", entity, SNDCHAN_WEAPON, SNDLEVEL_TRAFFIC);
		}
		
		HaywireList.SetArray(i, haywire);
	}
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

void Rage_SentryHijack(int client, ConfigData cfg)
{
	float pos1[3], pos2[3];
	GetClientAbsOrigin(client, pos1);
	float distance = cfg.GetFloat("distance", NO_LIMIT);
	int team = GetClientTeam(client);
	
	int entity = -1;
	while((entity = FindEntityByClassname(entity, "obj_sentrygun")) != -1)
	{
		if(GetEntProp(entity, Prop_Send, "m_iTeamNum") == team || GetEntProp(entity, Prop_Send, "m_bPlacing") || GetEntProp(entity, Prop_Send, "m_bCarried"))
			continue;
		
		GetEntPropVector(entity, Prop_Data, "m_vecAbsOrigin", pos2);
		if(GetVectorDistance(pos1, pos2) > distance || HijackList.FindValue(EntIndexToEntRef(entity), Hijack::ref) != -1)
			continue;
		
		SetEntProp(entity, Prop_Data, "m_takedamage", 0);
		SetEntProp(entity, Prop_Send, "m_bDisabled", true);
		
		Hijack hijack;
		hijack.ref = EntIndexToEntRef(entity);
		hijack.client = GetClientUserId(client);
		hijack.life = BossLife[client];
		hijack.nextAt = GetGameTime() + cfg.GetFloat("delay", 4.0);
		hijack.duration = cfg.GetFloat("duration", 15.0);
		HijackList.PushArray(hijack);
	}
}

void RunHijacks()
{
	float time = GetGameTime();
	Hijack hijack;
	for(int i = HijackList.Length - 1; i >= 0; i--)
	{
		HijackList.GetArray(i, hijack);
		int entity = EntRefToEntIndex(hijack.ref);
		if(entity == INVALID_ENT_REFERENCE)
		{
			HijackList.Erase(i);
			continue;
		}
		
		int client = GetClientOfUserId(hijack.client);
		bool gone = !client || hijack.life != BossLife[client] || !IsPlayerAlive(client);
		if(!gone && (!hijack.nextAt || time < hijack.nextAt))
			continue;
		
		if(!hijack.taken)
		{
			SetEntProp(entity, Prop_Data, "m_takedamage", 2);
			SetEntProp(entity, Prop_Send, "m_bDisabled", false);
			
			int builder = GetEntPropEnt(entity, Prop_Send, "m_hBuilder");
			if(gone || builder < 1 || builder > MaxClients)
			{
				HijackList.Erase(i);
				continue;
			}
			
			hijack.taken = true;
			hijack.builder = GetClientUserId(builder);
			hijack.team = GetEntProp(entity, Prop_Send, "m_iTeamNum");
			hijack.skin = GetEntProp(entity, Prop_Send, "m_nSkin");
			hijack.nextAt = hijack.duration > 0.0 ? time + hijack.duration : 0.0;
			
			int team = GetClientTeam(client);
			GiveSentry(entity, client, team, team - 2);
			HijackList.SetArray(i, hijack);
			continue;
		}
		
		// Back to the Engineer, or to nobody when they left
		HijackList.Erase(i);
		int builder = GetClientOfUserId(hijack.builder);
		if(builder)
		{
			GiveSentry(entity, builder, hijack.team, hijack.skin);
		}
		else
		{
			RemoveEntity(entity);
		}
	}
}

void GiveSentry(int entity, int client, int team, int skin)
{
	AcceptEntityInput(entity, "SetBuilder", client);
	SetEntPropEnt(entity, Prop_Send, "m_hBuilder", client);
	SetEntProp(entity, Prop_Send, "m_iTeamNum", team);
	SetEntProp(entity, Prop_Send, "m_nSkin", skin);
}

/*
	Water
*/

void CheckWaterWeakness(int client)
{
	BossData boss = FF2R_GetBossData(client);
	AbilityData cfg;
	if(boss)
		cfg = boss.GetAbility("special_water_weakness");
	
	if(!cfg)
		return;
	
	char overlay[PLATFORM_MAX_PATH];
	bool wet = IsPlayerAlive(client) && GetEntProp(client, Prop_Send, "m_nWaterLevel") > 0;
	if(wet != InWater[client])
	{
		InWater[client] = wet;
		if(cfg.GetString("overlay", overlay, sizeof(overlay)))
			SetOverlay(client, wet ? overlay : "");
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

/*
	Jars
*/

void Frame_Jar(int ref)
{
	int entity = EntRefToEntIndex(ref);
	if(entity == INVALID_ENT_REFERENCE)
		return;
	
	int client = GetEntPropEnt(entity, Prop_Send, "m_hThrower");
	if(client < 1 || client > MaxClients || !HasJar[client])
		return;
	
	Jar jar;
	jar.ref = ref;
	jar.client = GetClientUserId(client);
	jar.life = BossLife[client];
	JarList.PushArray(jar);
	
	AbilityData cfg = GetRunning(jar.client, jar.life, "special_jar", client);
	char model[PLATFORM_MAX_PATH];
	if(cfg && cfg.GetString("model", model, sizeof(model)))
	{
		PrecacheModel(model);
		SetEntityModel(entity, model);
	}
}

void RunJars()
{
	Jar jar;
	for(int i = JarList.Length - 1; i >= 0; i--)
	{
		JarList.GetArray(i, jar);
		int entity = EntRefToEntIndex(jar.ref);
		if(entity != INVALID_ENT_REFERENCE)
		{
			if(GetEntProp(entity, Prop_Send, "m_iDeflected"))
			{
				JarList.Erase(i);	// A Pyro has it now
				continue;
			}
			
			GetEntPropVector(entity, Prop_Data, "m_vecAbsOrigin", jar.pos);
			jar.seen = true;
			JarList.SetArray(i, jar);
			continue;
		}
		
		JarList.Erase(i);
		int client;
		AbilityData cfg = GetRunning(jar.client, jar.life, "special_jar", client);
		if(cfg && jar.seen)
			SplashJar(client, cfg, jar.pos);
	}
}

void SplashJar(int client, ConfigData cfg, const float pos[3])
{
	float radius = cfg.GetFloat("radius", 200.0);
	bool usual = cfg.GetBool("usual", false);
	int team = GetClientTeam(client);
	int life = BossLife[client];
	
	int count;
	int[] players = new int[MaxClients];
	for(int target = 1; target <= MaxClients; target++)
	{
		if(!IsClientInGame(target) || !IsPlayerAlive(target))
			continue;
		
		float center[3];
		GetClientAbsOrigin(target, center);
		center[2] += 40.0;
		if(GetVectorDistance(center, pos) <= radius + 40.0 && CanSee(pos, center))
			players[count++] = target;
	}
	
	for(int i; i < count && life == BossLife[client]; i++)
	{
		int target = players[i];
		if(!IsClientInGame(target) || !IsPlayerAlive(target))
			continue;
		
		SetTarget(client, target);
		if(GetClientTeam(target) == team)
		{
			DoSlots(client, cfg, "ally_low", "ally_high");
			continue;
		}
		
		if(TF2_IsPlayerInCondition(target, TFCond_Ubercharged))
			continue;
		
		if(!usual)
		{
			TF2_RemoveCondition(target, TFCond_Jarated);
			TF2_RemoveCondition(target, TFCond_Milked);
		}
		DoSlots(client, cfg, "low", "high");
	}
}

/*
	Rolling
*/

void StartRolling(int client, ConfigData cfg)
{
	Rolls[client] = true;
	RollSpeed[client] = GetRandomFloat(cfg.GetFloat("minimum speed", 440.0), cfg.GetFloat("maximum speed", 600.0));
	RollGround[client] = true;
	
	float ang[3];
	GetClientEyeAngles(client, ang);
	RollYaw[client] = ang[1];
	RollLook[client] = ang[1];
	
	for(int target = 1; target <= MaxClients; target++)
	{
		RollHitAt[client][target] = 0.0;
	}
}

// Turns the keys into a roll. Swimming works as usual
bool Roll(int client, int &buttons, float vel[3])
{
	BossData boss = FF2R_GetBossData(client);
	AbilityData cfg;
	if(boss)
		cfg = boss.GetAbility("special_rolling");
	
	if(!cfg || GetEntProp(client, Prop_Send, "m_nWaterLevel") > 1 || GetEntityMoveType(client) != MOVETYPE_WALK)
		return false;
	
	// The keys turn it, and so does the mouse
	float most = cfg.GetFloat("turn", 120.0) * GetTickInterval();
	float ang[3];
	GetClientEyeAngles(client, ang);
	float turn = NormalAngle(ang[1] - RollLook[client]);
	RollLook[client] = ang[1];
	if(buttons & IN_MOVELEFT)
		turn += most;
	
	if(buttons & IN_MOVERIGHT)
		turn -= most;
	
	if(turn > most)
		turn = most;
	
	if(turn < -most)
		turn = -most;
	
	RollYaw[client] = NormalAngle(RollYaw[client] + turn);
	
	bool ground = (GetEntityFlags(client) & FL_ONGROUND) != 0;
	if(ground && !RollGround[client])
		FF2R_EmitBossSoundToAll("sound_rolling_land", client, _, client, _, SNDLEVEL_TRAFFIC);
	
	RollGround[client] = ground;
	
	float speed = ground ? RollSpeed[client] : RollSpeed[client] * 0.5;
	float push[3], now[3];
	ang[0] = 0.0;
	ang[1] = RollYaw[client];
	ang[2] = 0.0;
	GetAngleVectors(ang, push, NULL_VECTOR, NULL_VECTOR);
	ScaleVector(push, speed);
	GetEntPropVector(client, Prop_Data, "m_vecVelocity", now);
	push[2] = now[2];
	TeleportEntity(client, NULL_VECTOR, NULL_VECTOR, push);
	
	RollOver(client, cfg, speed);
	
	buttons = 0;
	vel[0] = 0.0;
	vel[1] = 0.0;
	return true;
}

void RollOver(int client, ConfigData cfg, float speed)
{
	float pos[3], other[3];
	GetClientAbsOrigin(client, pos);
	float reach = cfg.GetFloat("reach", 70.0);
	float height = cfg.GetFloat("height", 103.0);
	float time = GetGameTime();
	int team = GetClientTeam(client);
	
	for(int target = 1; target <= MaxClients; target++)
	{
		if(!IsClientInGame(target) || !IsPlayerAlive(target) || GetClientTeam(target) == team || time < RollHitAt[client][target])
			continue;
		
		GetClientAbsOrigin(target, other);
		if(!RollReaches(pos, other, reach, height))
			continue;
		
		RollHitAt[client][target] = time + cfg.GetFloat("interval", 12.0);
		
		float vec[3];
		SubtractVectors(other, pos, vec);
		NormalizeVector(vec, vec);
		ScaleVector(vec, speed * cfg.GetFloat("push", 3.0));
		if(vec[2] < 300.0)
			vec[2] = 300.0;
		
		TeleportEntity(target, NULL_VECTOR, NULL_VECTOR, vec);
		
		char particle[64];
		if(cfg.GetString("particle", particle, sizeof(particle)))
			AttachParticle(target, particle, 1.0, 41.5);
		
		FF2R_EmitBossSoundToAll("sound_rolling_hit", client, _, target, _, SNDLEVEL_TRAFFIC);
		SDKHooks_TakeDamage(target, client, client, cfg.GetFloat("damage", 40.0), DMG_GENERIC|DMG_PREVENT_PHYSICS_FORCE);
	}
	
	if(!cfg.GetBool("buildings", true))
		return;
	
	int entity = -1;
	while((entity = FindEntityByClassname(entity, "obj_*")) != -1)
	{
		if(!HasEntProp(entity, Prop_Send, "m_bPlacing") || GetEntProp(entity, Prop_Send, "m_bPlacing") || GetEntProp(entity, Prop_Send, "m_iTeamNum") == team)
			continue;
		
		GetEntPropVector(entity, Prop_Data, "m_vecAbsOrigin", other);
		if(RollReaches(pos, other, reach, height))
			SDKHooks_TakeDamage(entity, client, client, 9999.0, DMG_GENERIC);
	}
}

// If the feet or the head of something are in the box around who rolls
bool RollReaches(const float pos[3], const float other[3], float reach, float height)
{
	return FloatAbs(pos[0] - other[0]) <= reach && FloatAbs(pos[1] - other[1]) <= reach && other[2] + 63.0 >= pos[2] - 20.0 && other[2] <= pos[2] + height;
}
