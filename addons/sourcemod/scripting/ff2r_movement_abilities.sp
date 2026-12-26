/*
	Parts that move the boss or other players, or change how they move.
	The other parts are in the other ff2r_..._abilities plugins. Together they build an ability, whichever plugin they are from.
	
	The "rage_target_..." abilities pick the boss's target, and other parts work on it.
	Abilities in the same slot activate in no particular order. Use different slots when the order matters.
	
	Parts that affect players have a setting for each group: "boss", "target", "enemies" and "allies".
	Groups that are left out are not affected. The boss is not one of the allies.
	"distance" is how close to the boss enemies and allies have to be. If left blank, there is no limit.
	
	"rage_lunge"	// The boss dashes where it looks. Use "rage_touch" in the same slot to hurt players on the way
	{
		"slot"			"0"			// Ability slot
		"speed"			"1100.0"	// Speed of the dash
		"duration"		"1.0"		// Longest time it goes on
		"up"			"45.0"		// Steepest angle upward (0-90)
		"down"			"45.0"		// Steepest angle downward (0-90)
		"upward"		""			// If filled, the dash is level and has this upward speed, wherever the boss looks
		"steer"			"false"		// If the boss can change direction during the dash
		"land"			"true"		// If it ends when the boss lands on the ground or in water
		"conditions"	"28 ; 83"	// Conditions during the dash
		"low"			""			// Lowest slot to activate when it ends. If left blank, "high" is used
		"high"			""			// Highest slot to activate when it ends. If left blank, "low" is used
		
		"plugin_name"	"ff2r_movement_abilities"
	}

	"sound_lunge"
	{
		"misc/halloween/strongman_fast_swing_01.wav"	""
	}
	
	"rage_slam"	// The boss rises, hangs in the air, and drops. Use "rage_strike" in the slot for landing to hurt players
	{
		"slot"			"0"			// Ability slot
		"freeze"		"0.1"		// Time the boss hangs still before rising
		"upward"		"800.0"		// Speed of rising
		"delay"			"1.1"		// Time from the start until the boss drops
		"gravity"		"10.0"		// Gravity while dropping. Players normally have 1.0
		"conditions"	"28"		// Conditions until the boss lands
		"thirdperson"	"true"		// If the boss sees itself from behind until it lands
		"low"			"11"		// Lowest slot to activate on landing. If left blank, "high" is used
		"high"			"11"		// Highest slot to activate on landing. If left blank, "low" is used
		
		"plugin_name"	"ff2r_movement_abilities"
	}

	"sound_slam"
	{
		"vo/halloween_boss/knight_alert.mp3"	""
	}
	
	"special_flap"	// Hold jump in midair to fly up, for rage
	{
		"upward"		"750.0"		// Upward speed of a flap
		"forward"		"50.0"		// Speed added in the direction the boss looks
		"interval"		"0.5"		// Time between flaps
		"cost"			"5.0"		// Rage used up by a flap
		
		"plugin_name"	"ff2r_movement_abilities"
	}

	"sound_flap"
	{
		"items/para_open.wav"	""
	}
	
	"rage_speed"	// Sets the movement speed. A Scout has 400, most classes 300. "* 0.5" halves the speed they have, "+ 100" adds to it
	{
		"slot"			"0"			// Ability slot
		"boss"			"520.0"		// Speed of the boss
		"target"		""			// Speed of the target
		"enemies"		"150.0"		// Speed of enemies
		"allies"		""			// Speed of allies
		"distance"		"500.0"		// Max distance of enemies and allies
		"duration"		"10.0"		// Duration
		
		"plugin_name"	"ff2r_movement_abilities"
	}
	
	"special_speed"	// Movement speed of the boss by health, in place of "maxspeed". "rage_speed" goes before it
	{
		"full health"	"340.0"		// Speed with full health
		"no health"		"410.0"		// Speed when almost dead, everything between is gradual
		"watched"		""			// Speed while enemies look at the boss. If left blank, it makes no difference
		"watchers"		"1"			// How many enemies have to look for that speed, fewer give a speed in between. Never more than are alive
		"watch angle"	"90.0"		// How far to the side of their crosshair the boss can be, in degrees. Half of that up and down
		"while"			""			// If filled, only while the boss has this condition, such as 4 for being cloaked
		
		"plugin_name"	"ff2r_movement_abilities"
	}
	
	"rage_gravity"	// Changes the gravity for a while
	{
		"slot"			"0"			// Ability slot
		"boss"			"0.5"		// Gravity of the boss (1.0=Normal)
		"target"		""			// Gravity of the target
		"enemies"		""			// Gravity of enemies
		"allies"		""			// Gravity of allies
		"distance"		"500.0"		// Max distance of enemies and allies
		"duration"		"10.0"		// Duration
		
		"plugin_name"	"ff2r_movement_abilities"
	}
	
	"special_gravity"	// The boss always has another gravity
	{
		"gravity"		"0.5"		// Gravity (1.0=Normal)
		
		"plugin_name"	"ff2r_movement_abilities"
	}
	
	"special_charge"	// The boss charges like a Demoman with a shield while a button is held. It needs no shield, and works for any class
	{
		"button"		"13"		// Button to hold (11=M2, 13=Reload, 25=M3)
		"interval"		"0.2"		// Time between the moments it is renewed and takes rage
		"duration"		"0.25"		// How long it goes on after each of them, so also after the button is let go
		"cost"			"0.4"		// Rage used up every time
		"minimum"		"10.0"		// It only takes rage above this. With less the boss can still charge
		"maximum"		"90.0"		// It only takes rage below this. With more the boss can still charge
		
		"plugin_name"	"ff2r_movement_abilities"
	}
	
	"special_climb"	// Hold a button in midair to cling to a wall. Look up or down and walk to climb, jump to leap away
	{
		"button"		"11"		// Button to hold (11=M2, 13=Reload, 25=M3)
		"distance"		"45.0"		// How close the wall has to be, from the middle of the boss
		"speed"			"400.0"		// Climbing speed
		"look"			"25.0"		// How far to look up or down before walking climbs, in degrees
		"turn"			"45.0"		// How far the boss can look away from the wall, in degrees. 180 for no limit
		"jump"			"550.0"		// Speed of a leap from the wall
		"jump angle"	"25.0"		// How far upwards a leap goes, in degrees
		"airblast"		"0.75"		// Time without climbing after an airblast. 0 to stay on the wall
		"attack"		"true"		// If the boss can attack while clinging
		
		"plugin_name"	"ff2r_movement_abilities"
	}

	"sound_climb"
	{
		"player/taunt_yeti_standee_engineer_kick.wav"	""
	}
	
	"special_glide"	// Jump in midair to fall slowly
	{
		"speed"			"50.0"		// Falling speed, 0.0 to turn it off
		"decay"			"0.0"		// Falling speed added every second
		"duration"		"5.0"		// Max duration, 0 for no limit
		"cooldown"		"2.0"		// Time after gliding before it can be used again
		"hold"			"false"		// If jump has to be held. If false, jumping again stops the glide
		
		"plugin_name"	"ff2r_movement_abilities"
	}

	"sound_glide"
	{
		"items/para_open.wav"	""
	}
	
	"special_bhop"	// Hold jump to keep jumping without losing speed
	{
		"keep"			"1.0"		// Part of the speed that is kept with every jump
		"add"			"0.0"		// Speed added with every jump
		"maximum"		"0.0"		// Highest speed it can reach, 0 for no limit
		
		"plugin_name"	"ff2r_movement_abilities"
	}
	
	"rage_noclip"	// The boss can fly through walls. It ends in the last free place when the boss is stuck
	{
		"slot"			"0"			// Ability slot
		"duration"		"10.0"		// Duration
		"speed"			"2.0"		// Flying speed, sv_noclipspeed. The game's own is 5
		"acceleration"	"10.0"		// How fast it gets there, sv_noclipaccelerate. The game's own is 5
		
		"plugin_name"	"ff2r_movement_abilities"
	}
	
	"special_wall_hit"	// Hitting a wall with a melee weapon throws the boss up
	{
		"upward"		"600.0"		// Speed upward
		"distance"		"100.0"		// How close the wall has to be
		"limit"			"0"			// How many times before the boss has to touch the ground, 0 for no limit
		"cooldown"		"0.0"		// Time before the next swing after a climb, 0 for that of the weapon
		
		"plugin_name"	"ff2r_movement_abilities"
	}

	"sound_wall_hit"
	{
		"player/taunt_wallclimb_impact.wav"	""
	}
	
	"special_steady"	// Hits hurt the boss but don't push
	{
		"sentries"		"true"		// Hits by sentries
		"players"		"false"		// Hits by players
		
		"plugin_name"	"ff2r_movement_abilities"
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
		"y"				"0.7"		// Vertical position of both texts. The rage text is at 0.78, and button texts at 0.62
		
		"plugin_name"	"ff2r_movement_abilities"
	}

	"sound_rope"
	{
		"weapons/grappling_hook_shoot.wav"	""
	}
	
	"special_flight"	// The boss flies up while a button is held, as long as there is fuel
	{
		"button"		"1"			// Button (1=Jump, 11=M2, 13=Reload, 25=M3)
		"lift"			"1000.0"	// Upward speed added every second. Normal gravity takes away 800
		"duration"		"3.0"		// How long a full tank lasts
		"refill"		"10.0"		// How long it takes to fill an empty tank
		"delay"			"3.0"		// Time after flying before it fills up again
		"start"			"1.0"		// How full the tank is at the start (0.0 to 1.0)
		"text"			"Fuel: %d%% (JUMP)"	// Shown to the boss. Can use "text_en", etc.
		"y"				"0.7"		// Vertical position of the text. The rage text is at 0.78, the jump text at 0.88 and button texts at 0.62. Lower than 0.9 is the game's own health, ammo and icons
		"sound"			"weapons/flame_thrower_dg_loop.wav"	// Sound while flying
		"end sound"		"weapons/flame_thrower_end.wav"		// Sound after flying
		
		"plugin_name"	"ff2r_movement_abilities"
	}
	
	"rage_place"	// Remembers places, and brings the boss back to them. All of them start where the boss spawned
	{
		"slot"			"0"			// Ability slot
		"action"		"go"		// What to do: "mark" the place where the boss stands, "go" to it, or pick the "next" one
		"places"		"1"			// Number of places the boss can pick from, up to 10
		"keep speed"	"false"		// If the boss keeps moving after "go"
		
		"plugin_name"	"ff2r_movement_abilities"
	}
	
	"rage_target_swap"	// The boss and the target trade places
	{
		"slot"			"0"		// Ability slot
		
		"plugin_name"	"ff2r_movement_abilities"
	}
	
	"rage_shuffle"	// Players trade places with each other
	{
		"slot"			"0"			// Ability slot
		"keep speed"	"true"		// If they go on with the speed of the one whose place they get
		"particle"		""			// Particle effect on each of them
		"boss"			"false"		// If the boss takes part
		"enemies"		"true"		// If enemies take part
		"allies"		"false"		// If allies take part
		"distance"		""			// Max distance of enemies and allies
		
		"plugin_name"	"ff2r_movement_abilities"
	}
	
	"rage_teleport_aim"	// Teleports the boss to where it looks
	{
		"slot"			"0"			// Ability slot
		"distance"		"9999.9"	// Farthest it can go
		"preserve"		"false"		// If the boss keeps its speed
		"oldparticle"	""			// Particle effect where it was
		"newparticle"	""			// Particle effect where it goes
		"emptyclip"		"false"		// If its weapon has to be reloaded after
		"delay"			"0.0"		// Time before it can attack again
		
		"plugin_name"	"ff2r_movement_abilities"
	}
	
	"sound_teleport_aim"
	{
		"misc/halloween/spell_teleport.wav"	""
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

Handle SDKSetSpeed;

int BossLife[MAXTF2PLAYERS];	// Changes whenever a boss is removed, so old timers can tell

// Temporary changes to any player. "By" is the boss that made them, 0 if there is no change
int SpeedBy[MAXTF2PLAYERS];
float SpeedValue[MAXTF2PLAYERS];
float SpeedUntil[MAXTF2PLAYERS];
float SpeedBase[MAXTF2PLAYERS];	// What it was before
bool HasSpecialSpeed[MAXTF2PLAYERS];
bool SpeedHooked[MAXTF2PLAYERS];
float WatchedAt[MAXTF2PLAYERS];	// When "special_speed" last counted who looks at the boss
float WatchedPart[MAXTF2PLAYERS];
int GravityBy[MAXTF2PLAYERS];
Handle GravityTimer[MAXTF2PLAYERS];

bool HasFlap[MAXTF2PLAYERS];
float FlapAt[MAXTF2PLAYERS];

bool HasCharge[MAXTF2PLAYERS];
float ChargeAt[MAXTF2PLAYERS];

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
bool MoveThirdPerson[MAXTF2PLAYERS];

bool HasClimb[MAXTF2PLAYERS];
bool Climbing[MAXTF2PLAYERS];
bool ClimbJumpHeld[MAXTF2PLAYERS];
bool ClimbLeaping[MAXTF2PLAYERS];	// Jump is still held after a leap
float ClimbYaw[MAXTF2PLAYERS];	// Direction of the wall
float ClimbReadyAt[MAXTF2PLAYERS];

bool HasGlide[MAXTF2PLAYERS];
bool GlideJumpHeld[MAXTF2PLAYERS];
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

public Plugin myinfo =
{
	name		=	"Freak Fortress 2: Rewrite - Movement Abilities",
	author		=	"Autismobox",
	description	=	"Parts that move the boss or other players, or change how they move",
	version		=	PLUGIN_VERSION,
	url			=	"https://github.com/Autismobox-TF2/Freak-Fortress-2-Rewrite"
};

public void OnPluginStart()
{
	SDKSetSpeed = PrepSetSpeed();

	SyncText = CreateHudSynchronizer();

	SyncFlight = CreateHudSynchronizer();

	HookEvent("player_death", OnPlayerDeath);
	HookEvent("object_deflected", OnAirblast);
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
	for(int client = 1; client <= MaxClients; client++)
	{
		if(IsClientInGame(client))
		{
			UndoChanges(client);
			EndClimb(client);
			EndNoclip(client);
			
			if(GetSpecialGravity(client) != 1.0)
				SetEntityGravity(client, 1.0);
		}
	}
}

public void OnMapEnd()
{
	RestoreNoclipSpeed();
	
	for(int client = 1; client <= MaxClients; client++)
	{
		ForgetChanges(client);
		MoveState[client] = Move_None;
		NoclipUntil[client] = 0.0;
	}
}

public void OnClientPutInServer(int client)
{
	SDKHook(client, SDKHook_OnTakeDamage, PlayerTakeDamage);
}

public void OnClientDisconnect(int client)
{
	ForgetChanges(client);
	MoveState[client] = Move_None;
	NoclipUntil[client] = 0.0;
}

void OnRoundStart(Event event, const char[] name, bool dontBroadcast)
{
	ClearAll();
}

public void FF2R_OnBossCreated(int client, BossData cfg, bool setup)
{
	HasSpecialSpeed[client] = cfg.GetAbility("special_speed").IsMyPlugin();
	if(HasSpecialSpeed[client])
		HookSpeed(client);

	HasFlap[client] = cfg.GetAbility("special_flap").IsMyPlugin();
	FlapAt[client] = 0.0;
	
	HasCharge[client] = cfg.GetAbility("special_charge").IsMyPlugin();
	ChargeAt[client] = 0.0;
	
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
	EndMove(client);
	
	BossLife[client]++;
	EndClimb(client);
	HasClimb[client] = false;
	HasWallHit[client] = false;
	HasBhop[client] = false;
	EndNoclip(client);
	HasSteady[client] = false;
	if(GetSpecialGravity(client) != 1.0)
		SetEntityGravity(client, 1.0);
	HasGlide[client] = false;
	HasFlap[client] = false;
	HasCharge[client] = false;
	HasSpecialSpeed[client] = false;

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
	}

	EndRope(client);
	HasRope[client] = false;

	StopFlying(client);

	ForgetBoss(client);
}

public void FF2R_OnAbility(int client, const char[] ability, AbilityData cfg)
{
	if(!StrContains(ability, "rage_teleport_aim", false))
	{
		Rage_TeleportAim(client, cfg);
		return;
	}
	
	if(!StrContains(ability, "rage_shuffle", false))
		Rage_Shuffle(client, cfg);
	else if(!StrContains(ability, "rage_target_swap", false))
	{
		int target = GetTarget(client);
		if(target)
			SwapPlaces(client, target);
	}
	else if(!StrContains(ability, "rage_speed", false))
		Rage_Speed(client, cfg);
	else if(!StrContains(ability, "rage_lunge", false))
		Rage_Lunge(client, ability, cfg);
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
	bool changed;
	
	if(HasBhop[client] && Bhop(client, buttons))
		changed = true;
	
	if(HasClimb[client] && Climb(client, buttons))
		changed = true;

	return changed ? Plugin_Changed : Plugin_Continue;
}

public void OnPlayerRunCmdPost(int client, int buttons)
{
	if(MoveState[client])
		CheckMove(client);

	if(NoclipUntil[client])
		CheckNoclip(client);

	if(HasFlap[client] && (buttons & IN_JUMP))
		Flap(client);

	if(HasCharge[client])
		Charge(client, buttons);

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
	for(int group; group < Group_MAX; group++)
	{
		if(group == Group_Target || !IsChosen(cfg, group, Group_Enemies))
			continue;
		
		int count = GetGroup(client, group, cfg, players);
		for(int i; i < count; i++)
		{
			all[total++] = players[i];
		}
	}
	
	if(total < 2)
		return;
	
	SortIntegers(all, total, Sort_Random);
	bool keep = cfg.GetBool("keep speed", true);
	
	char effect[64];
	cfg.GetString("particle", effect, sizeof(effect));
	
	// Everyone goes to the place of the next one
	float first[3], firstAng[3], firstVel[3];
	GetPlace(all[0], first, firstAng, firstVel);
	for(int i; i < total; i++)
	{
		float pos[3], ang[3], vel[3];
		if(i == total - 1)
		{
			pos = first;
			ang = firstAng;
			vel = firstVel;
		}
		else
		{
			GetPlace(all[i + 1], pos, ang, vel);
		}
		
		MoveDucked(all[i], pos);
		TeleportEntity(all[i], NULL_VECTOR, ang, keep ? vel : {0.0, 0.0, 0.0});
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
	
	MoveDucked(client, pos2);
	MoveDucked(target, pos1);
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
	
	int players[MAXTF2PLAYERS];
	for(int group; group < Group_MAX; group++)
	{
		char value[32];
		cfg.GetString(GroupNames[group], value, sizeof(value));
		TrimString(value);
		
		bool relative = value[0] == '*' || value[0] == '+';
		float amount = StringToFloat(value[relative ? 1 : 0]);
		if(amount <= 0.0)
			continue;
		
		int count = GetGroup(client, group, cfg, players);
		for(int i; i < count; i++)
		{
			int target = players[i];
			float speed = amount;
			if(relative)
			{
				// Another change that still runs doesn't add up
				if(SpeedUntil[target] < GetGameTime() || SpeedBase[target] <= 0.0)
					SpeedBase[target] = GetEntPropFloat(target, Prop_Send, "m_flMaxspeed");
				
				speed = value[0] == '*' ? SpeedBase[target] * amount : SpeedBase[target] + amount;
			}
			else if(SpeedUntil[target] < GetGameTime())
			{
				SpeedBase[target] = GetEntPropFloat(target, Prop_Send, "m_flMaxspeed");
			}
			
			HookSpeed(target);
			SpeedBy[target] = client;
			SpeedValue[target] = speed;
			SpeedUntil[target] = until;
		}
	}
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
	
	if(TF2_IsPlayerInCondition(client, TFCond_Dazed) || GetEntPropFloat(client, Prop_Send, "m_flMaxspeed") <= 5.0)
		return;
	
	float speed = SpeedValue[client];
	if(!SpeedBy[client])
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
		
		float health = float(GetClientHealth(client)) / float(boss.MaxHealth);
		if(health > 1.0)
			health = 1.0;
		
		float slowest = cfg.GetFloat("full health", 340.0);
		speed = slowest + (cfg.GetFloat("no health", 410.0) - slowest) * (1.0 - health);
		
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
		if(SDKSetSpeed)
			SDKCall(SDKSetSpeed, client);
	}
}

Action PlayerTakeDamage(int victim, int &attacker, int &inflictor, float &damage, int &damagetype, int &weapon, float damageForce[3], float damagePosition[3], int damagecustom)
{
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
		SetEntityGravity(client, 1.0);
	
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
	GetClientEyeAngles(client, ang);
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
	StartMove(client, ability, cfg, Move_Lunge);
	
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

void Rage_Gravity(int client, ConfigData cfg)
{
	float duration = cfg.GetFloat("duration", 10.0);
	
	int players[MAXTF2PLAYERS];
	for(int group; group < Group_MAX; group++)
	{
		char buffer[16];
		if(!cfg.GetString(GroupNames[group], buffer, sizeof(buffer)))
			continue;
		
		float gravity = StringToFloat(buffer);
		if(gravity <= 0.0)
			gravity = 0.001;	// The game takes zero for normal
		
		int count = GetGroup(client, group, cfg, players);
		for(int i; i < count; i++)
		{
			int target = players[i];
			GravityBy[target] = client;
			delete GravityTimer[target];
			GravityTimer[target] = CreateTimer(duration, Timer_UndoGravity, target);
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
		SetEntityGravity(client, removed ? 1.0 : GetSpecialGravity(client));
	}
}

// The gravity a player has when nothing is changing it
float GetSpecialGravity(int client)
{
	BossData boss = FF2R_GetBossData(client);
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
	UndoGravity(client);
}

// For players who are leaving
void ForgetChanges(int client)
{
	SpeedBy[client] = 0;
	SpeedHooked[client] = false;
	HasSpecialSpeed[client] = false;
	GravityBy[client] = 0;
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

void Charge(int client, int buttons)
{
	float time = GetGameTime();
	if(ChargeAt[client] > time || !IsPlayerAlive(client))
		return;
	
	BossData boss = FF2R_GetBossData(client);
	AbilityData cfg;
	if(boss)
		cfg = boss.GetAbility("special_charge");
	
	if(!cfg || !(buttons & (1 << cfg.GetInt("button", 13))))
		return;
	
	ChargeAt[client] = time + cfg.GetFloat("interval", 0.2);
	
	// The game ends a charge when the meter is empty, and without a shield it never fills
	SetEntPropFloat(client, Prop_Send, "m_flChargeMeter", 100.0);
	TF2Tools_AddCondition(client, TFCond_Charging, cfg.GetFloat("duration", 0.25), client);
	
	float rage = boss.GetFloat("charge0");
	if(rage > cfg.GetFloat("minimum", 10.0) && rage < cfg.GetFloat("maximum", 90.0))
	{
		rage -= cfg.GetFloat("cost", 0.4);
		boss.SetFloat("charge0", rage > 0.0 ? rage : 0.0);
	}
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
	SetEntityGravity(client, 1.0);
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
	if(!GlideSince[client] && (!midair || !pressed))
		return;
	
	BossData boss = FF2R_GetBossData(client);
	AbilityData cfg;
	if(boss)
		cfg = boss.GetAbility("special_glide");
	
	if(!cfg)
		return;
	
	float time = GetGameTime();
	if(!GlideSince[client])
	{
		if(GlideReadyAt[client] > time || cfg.GetFloat("speed", 50.0) <= 0.0)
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
	
	float velocity[3];
	GetEntPropVector(client, Prop_Data, "m_vecVelocity", velocity);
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
		
		speed.FloatValue = cfg.GetFloat("speed", 2.0);
		accelerate.FloatValue = cfg.GetFloat("acceleration", 10.0);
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
		EndNoclip(client);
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
	
	FindConVar("sv_noclipspeed").FloatValue = NoclipOldSpeed;
	FindConVar("sv_noclipaccelerate").FloatValue = NoclipOldAccelerate;
	NoclipOldSpeed = 0.0;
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
	BossLife[client]++;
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
	cfg.GetString(key, sound, sizeof(sound), usual);
	if(sound[0])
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
			cfg.GetString("sound", sound, sizeof(sound), sound);
	}
	StopSound(client, SNDCHAN_STATIC, sound);
}

// Based on the point teleport by sarysa
void Rage_TeleportAim(int client, ConfigData ability)
{
	float size = GetEntPropFloat(client, Prop_Send, "m_flModelScale");
	float startPos[3], endPos[3], testPos[3], tmpPos[3];
	int team = GetClientTeam(client);
	GetClientEyePosition(client, startPos);
	GetClientEyeAngles(client, tmpPos);
	TR_TraceRayFilter(startPos, tmpPos, MASK_PLAYERSOLID, RayType_Infinite, TraceRay_TeamPlayers, team);
	TR_GetEndPosition(endPos);

	// don't even try if the distance is less than 82
	float distance = GetVectorDistance(startPos, endPos);
	if(distance < 82.0)
		return;
	
	float maxDist = ability.GetFloat("distance", 9999.9);
	
	if(maxDist > (distance - 1.0))
		maxDist = distance - 1.0;	// shave just a tiny bit off the end position so our point isn't directly on top of a wall
	
	ConstrainDistance(startPos, endPos, distance, maxDist);

	// The tests below leave out an axis on which both positions are the same
	testPos = endPos;

	float mins[3] = {-24.0, -24.0, 0.0};
	float maxs[3] = {24.0, 24.0, 82.0};
	ScaleVector(mins, size);
	ScaleVector(maxs, size);
	
	// now for the tests. I go 1 extra on the standard mins/maxs on purpose.
	bool found = false;
	for(int x; x < 3; x++)
	{
		if(found)
			break;

		float xOffset;
		if(x == 1)
		{
			xOffset = 12.5 * size;
		}
		else if(x != 0)
		{
			xOffset = 25.0 * size;
		}
		
		if(endPos[0] < startPos[0])
		{
			testPos[0] = endPos[0] + xOffset;
		}
		else if(endPos[0] > startPos[0])
		{
			testPos[0] = endPos[0] - xOffset;
		}
		else if(xOffset != 0.0)
		{
			break; // super rare but not impossible, no sense wasting on unnecessary tests
		}
	
		for(int y; y < 3; y++)
		{
			if(found)
				break;

			float yOffset;
			if(y == 1)
			{
				yOffset = 12.5 * size;
			}
			else if(y != 0)
			{
				yOffset = 25.0 * size;
			}

			if(endPos[1] < startPos[1])
			{
				testPos[1] = endPos[1] + yOffset;
			}
			else if(endPos[1] > startPos[1])
			{
				testPos[1] = endPos[1] - yOffset;
			}
			else if(yOffset != 0.0)
			{
				break; // super rare but not impossible, no sense wasting on unnecessary tests
			}
		
			for(int z; z < 3; z++)
			{
				if(found)
					break;

				float zOffset;
				if(z == 1)
				{
					zOffset = 41.5 * size;
				}
				else if(z != 0)
				{
					zOffset = 83.0 * size;
				}

				if(endPos[2] < startPos[2])
				{
					testPos[2] = endPos[2] + zOffset;
				}
				else if(endPos[2] > startPos[2])
				{
					testPos[2] = endPos[2] - zOffset;
				}
				else if(zOffset != 0.0)
				{
					break; // super rare but not impossible, no sense wasting on unnecessary tests
				}

				// before we test this position, ensure it has line of sight from the point our player looked from
				// this ensures the player can't teleport through walls
				Handle trace = TR_TraceRayFilterEx(endPos, testPos, MASK_PLAYERSOLID, RayType_EndPoint, TraceRay_WallsOnly);
				TR_GetEndPosition(tmpPos, trace);
				delete trace;

				if(testPos[0] != tmpPos[0] || testPos[1] != tmpPos[1] || testPos[2] != tmpPos[2])
					continue;
				
				// isspotstuck
				trace = TR_TraceHullFilterEx(testPos, testPos, mins, maxs, MASK_PLAYERSOLID, TraceRay_TeamPlayers, team);
				found = !TR_DidHit(trace);
				delete trace;
			}
		}
	}
	
	if(!found)
		return;
	
	TeleportEntity(client, testPos, _, ability.GetBool("preserve") ? NULL_VECTOR : {0.0, 0.0, 0.0});
	FF2R_EmitBossSoundToAll("sound_teleport_aim", client);

	char buffer[64];
	if(ability.GetString("oldparticle", buffer, sizeof(buffer)))
		ParticleEffectAt(startPos, buffer);
	
	if(ability.GetString("newparticle", buffer, sizeof(buffer)))
		ParticleEffectAt(testPos, buffer);
	
	// empty clip?
	if(ability.GetBool("emptyclip"))
	{
		int weapon = GetEntPropEnt(client, Prop_Send, "m_hActiveWeapon");
		if(weapon != -1)
		{
			int clip = GetEntProp(weapon, Prop_Send, "m_iClip1");
			if(clip > 0)
			{
				int type = GetEntProp(weapon, Prop_Send, "m_iPrimaryAmmoType");
				if(type >= 0)
					SetEntProp(client, Prop_Data, "m_iAmmo", GetEntProp(client, Prop_Data, "m_iAmmo", _, type) + clip, _, type);
				
				SetEntProp(weapon, Prop_Send, "m_iClip1", 0);
			}
		}
	}
	
	// attack delay?
	float delay = ability.GetFloat("delay");
	if(delay > 0.0)
	{
		delay += GetGameTime();
		
		float current = GetEntPropFloat(client, Prop_Send, "m_flNextAttack");
		if(delay > current)
			SetEntPropFloat(client, Prop_Send, "m_flNextAttack", delay);
	}
}

void ConstrainDistance(const float startPoint[3], float endPoint[3], float distance, float maxDistance)
{
	float constrainFactor = maxDistance / distance;

	for(int i; i < 3; i++)
	{
		endPoint[i] = ((endPoint[i] - startPoint[i]) * constrainFactor) + startPoint[i];
	}
}

int ParticleEffectAt(const float position[3], const char[] effectName, float duration = 0.1)
{
	int particle = CreateEntityByName("info_particle_system");
	if(particle != -1)
	{
		TeleportEntity(particle, position);
		DispatchKeyValue(particle, "effect_name", effectName);
		DispatchSpawn(particle);
		ActivateEntity(particle);
		AcceptEntityInput(particle, "start");

		if(duration > 0.0)
		{
			char buffer[64];
			FormatEx(buffer, sizeof(buffer), "OnUser1 !self:Kill::%.1f:1", duration);
			SetVariantString(buffer);
			AcceptEntityInput(particle, "AddOutput");
			AcceptEntityInput(particle, "FireUser1");
		}
	}

	return particle;
}

bool TraceRay_TeamPlayers(int entity, int mask, any data)
{
	if(entity > 0 && entity <= MaxClients)
		return GetClientTeam(entity) != data;
	
	return IsValidEntity(entity);
}

bool TraceRay_WallsOnly(int entity, int mask)
{
	return false;
}
