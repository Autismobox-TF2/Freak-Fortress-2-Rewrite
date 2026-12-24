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
	
	
	"rage_lightning_orb"	// A ball of lightning in front of or on the boss
	{
		"slot"			"0"			// Ability slot
		"duration"		"3.0"		// How long it stays
		"speed"			"0.0"		// Speed at which it flies where the boss looks. 0 to stay on the place of the boss
		"harmless"		"false"		// If it only looks dangerous
		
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
	
	
	"rage_disguise"	// The boss disguises as a random enemy
	{
		"slot"			"0"			// Ability slot
		"delay"			"2.0"		// Time it takes
		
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
*/

#include <sourcemod>
#include <sdkhooks>
#include <sdktools>
#include <tf2_stocks>
#include <cfgmap>
#undef REQUIRE_EXTENSIONS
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
ArrayList BarrageList;
ArrayList MeteorList;
ArrayList ParasiteList;
ArrayList MachineList;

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
	
	HookEvent("player_death", OnPlayerDeath);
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
}

public void OnMapEnd()
{
	RocketList.Clear();
	BarrageList.Clear();
	MeteorList.Clear();
	ParasiteList.Clear();
	MachineList.Clear();
	
	for(int client = 1; client <= MaxClients; client++)
	{
		FrozenBy[client] = 0;
		FrozenRef[client] = INVALID_ENT_REFERENCE;
		ReversedUntil[client] = 0.0;
	}
}

public void OnClientPutInServer(int client)
{
	SDKHook(client, SDKHook_OnTakeDamage, PlayerTakeDamage);
	SDKHook(client, SDKHook_OnTakeDamagePost, PlayerTakeDamagePost);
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
		Rage_LightningOrb(client, cfg);
	}
	else if(!StrContains(ability, "rage_reverse", false))
	{
		Rage_Reverse(client, cfg);
	}
	else if(!StrContains(ability, "rage_disguise", false))
	{
		Rage_Disguise(client, cfg);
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
}

public Action OnPlayerRunCmd(int client, int &buttons, int &impulse, float vel[3])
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

// FF2 triples hits up to 160 damage of most bosses. This is what a rocket needs for the damage in the config
float RocketDamage(int client, float damage)
{
	BossData boss = FF2R_GetBossData(client);
	return (boss && damage <= 160.0 && boss.GetBool("triple", false)) ? damage / 3.0 : damage;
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
	int entity = CreateRocket(client, cfg.GetInt("type"), pos, ang, speed, RocketDamage(client, cfg.GetFloat("damage", 80.0)), cfg);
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
	float damage = RocketDamage(client, cfg.GetFloat("damage", 120.0));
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
	int entity = CreateRocket(client, Rocket_Normal, top, ang, speed, RocketDamage(client, cfg.GetFloat("damage", 50.0)), cfg);
	if(entity == -1)
		return;
	
	Rocket rocket;
	AddRocket(client, entity, ability, Flight_Straight, speed, rocket);
}

Action PlayerTakeDamage(int victim, int &attacker, int &inflictor, float &damage, int &damagetype)
{
	if(inflictor > MaxClients)
	{
		char name[32];
		if(GetEntPropString(inflictor, Prop_Data, "m_iName", name, sizeof(name)) && StrEqual(name, HARMLESS))
			return Plugin_Handled;
	}
	return Plugin_Continue;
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

void Rage_LightningOrb(int client, ConfigData cfg)
{
	int entity = CreateEntityByName("tf_projectile_lightningorb");
	if(entity == -1)
		return;
	
	float pos[3], ang[3], vel[3];
	GetClientAbsOrigin(client, pos);
	pos[2] += 40.0;
	
	float speed = cfg.GetFloat("speed");
	if(speed > 0.0)
	{
		GetClientEyeAngles(client, ang);
		GetAngleVectors(ang, vel, NULL_VECTOR, NULL_VECTOR);
		ScaleVector(vel, speed);
	}
	
	int team = GetClientTeam(client);
	SetEntPropEnt(entity, Prop_Send, "m_hOwnerEntity", client);
	SetEntProp(entity, Prop_Send, "m_iTeamNum", team);
	SetEntProp(entity, Prop_Send, "m_nSkin", team - 2);
	
	if(cfg.GetBool("harmless", false))
		DispatchKeyValue(entity, "targetname", HARMLESS);
	
	TeleportEntity(entity, pos, ang, vel);
	DispatchSpawn(entity);
	TeleportEntity(entity, pos, ang, vel);
	
	char buffer[64];
	FormatEx(buffer, sizeof(buffer), "OnUser1 !self:Kill::%.1f:1", cfg.GetFloat("duration", 3.0));
	SetVariantString(buffer);
	AcceptEntityInput(entity, "AddOutput");
	AcceptEntityInput(entity, "FireUser1");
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

void Rage_Disguise(int client, ConfigData cfg)
{
	float delay = cfg.GetFloat("delay", 2.0);
	if(delay > 0.0)
	{
		TF2Tools_AddCondition(client, TFCond_Disguising, delay, client);
		DataPack pack;
		CreateDataTimer(delay, Timer_Disguise, pack, TIMER_FLAG_NO_MAPCHANGE);
		pack.WriteCell(GetClientUserId(client));
		pack.WriteCell(BossLife[client]);
	}
	else
	{
		Disguise(client);
	}
}

Action Timer_Disguise(Handle timer, DataPack pack)
{
	pack.Reset();
	int client = GetClientOfUserId(pack.ReadCell());
	if(client && pack.ReadCell() == BossLife[client] && IsPlayerAlive(client))
		Disguise(client);
	
	return Plugin_Continue;
}

void Disguise(int client)
{
	int players[MAXTF2PLAYERS];
	int count = GetGroup(client, Group_Enemies, null, players);
	if(count)
	{
		int target = players[GetRandomInt(0, count - 1)];
		TF2_DisguisePlayer(client, view_as<TFTeam>(GetClientTeam(target)), TF2_GetPlayerClass(target), target);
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
