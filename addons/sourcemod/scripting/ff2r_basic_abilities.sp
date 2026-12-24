/*
	Small parts that do one thing each. Combine them to build an ability.
	
	The "rage_target_..." abilities work on the boss's current target.
	Pick a target with "rage_target_aim" and let it activate the slots that need one.
	Abilities in the same slot activate in no particular order. Use different slots when the order matters.
	
	Parts that affect players have a setting for each group: "boss", "target", "enemies" and "allies".
	Groups that are left out are not affected. The boss is not one of the allies.
	"distance" is how close to the boss enemies and allies have to be. If left blank, there is no limit.
	
	
	"rage_target_aim"	// Picks the enemy under the crosshair as the boss's target
	{
		"slot"			"0"			// Ability slot
		"distance"		"10000.0"	// Max distance
		"width"			"20.0"		// How far off the crosshair can be
		"friendly"		"false"		// If teammates can be picked
		
		"low"			"10"		// Lowest slot to activate when a target was found. If left blank, "high" is used
		"high"			"10"		// Highest slot to activate when a target was found. If left blank, "low" is used
		"miss_low"		""			// Lowest slot to activate when there was no target. If left blank, "miss_high" is used
		"miss_high"		""			// Highest slot to activate when there was no target. If left blank, "miss_low" is used
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	
	"rage_target_near"	// Picks the enemy who is nearest as the boss's target
	{
		"slot"			"0"			// Ability slot
		"distance"		"800.0"		// Max distance. If left blank, there is no limit
		"random"		"false"		// If to pick a random one in that distance instead
		"count"			"1"			// Number of enemies. The slots are activated for each, one after the other
		"low"			"10"		// Lowest slot to activate when a target was found. If left blank, "high" is used
		"high"			"10"		// Highest slot to activate when a target was found. If left blank, "low" is used
		"miss_low"		""			// Same for when no target was found
		"miss_high"		""
		
		"plugin_name"	"ff2r_basic_abilities"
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
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	"rage_meters"	// Sets the meters of players to a random amount, such as cloak and ÜberCharge
	{
		"slot"			"0"			// Ability slot
		"uber"			"0.0 ; 100.0"	// Least and most ÜberCharge of a Medic, in percent. If left blank, it stays as it is. Same for the others
		"cloak"			"0.0 ; 100.0"	// Cloak of a Spy
		"charge"		"0.0 ; 100.0"	// Shield charge of a Demoman
		"hype"			"0.0 ; 100.0"	// Boost and hype of a Scout
		"rage"			"0.0 ; 100.0"	// Banner of a Soldier and Mmmph of a Pyro
		"boss"			"false"		// If to affect the boss
		"target"		"false"		// If to affect the target
		"enemies"		"true"		// If to affect enemies
		"allies"		"false"		// If to affect allies
		"distance"		""			// Max distance of enemies and allies
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	"rage_steal_conditions"	// The boss takes conditions from the target, such as Mannpower powerups
	{
		"slot"			"0"			// Ability slot
		"conditions"	"90 ; 91 ; 92 ; 93 ; 94 ; 95 ; 96 ; 97 ; 103 ; 109 ; 110 ; 111"	// Conditions to take. The boss gets those that the target has
		"extra"			"65"		// Conditions that go along, but aren't worth anything on their own
		"duration"		"20.0"		// How long the boss has them
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	"rage_target_swap"	// The boss and the target trade places
	{
		"slot"			"0"		// Ability slot
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	
	"rage_target_copy_weapons"	// Replaces the boss's weapons with copies of the target's
	{
		"slot"			"0"		// Ability slot
		"melee"			"false"	// If to also copy the melee weapon
		"tools"			"false"	// If to also copy an Engineer's PDAs and toolbox
		"class"			"true"	// If the boss also changes to the target's class. The model stays the same
		"delay"			"1.0"	// Time before the boss can attack again
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	
	"rage_target_boss"	// Turns the target into a boss on the same team as this boss
	{
		"slot"			"0"		// Ability slot
		"minion"		"false"	// If the new boss doesn't have to die for the round to end
		"allow bosses"	"false"	// If this works on a target that is already a boss
		
		"character"
		{
			// Boss Config
		}
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	
	"rage_target_sound"	// Plays a sound from the target
	{
		"slot"			"0"		// Ability slot, also the value of the sound to play in "sound_target"
		"count"			"1"		// Times to play at once, for quiet sounds
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	"sound_target"
	{
		"vo/null.mp3"	"0"
	}
	
	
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
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	"sound_hold"	// Plays from every player who is held
	{
		"physics/glass/glass_impact_bullet4.wav"	""
	}
	
	
	"rage_condition"	// Gives conditions, see https://wiki.teamfortress.com/wiki/Cheats#addcond.
	// 22 sets players on fire and 25 makes them bleed, with the boss as attacker. A duration of 0 removes the condition
	{
		"slot"			"0"				// Ability slot
		"boss"			"33 ; 5.0"		// Conditions and durations for the boss
		"target"		"50 ; 2.0"		// Conditions and durations for the target
		"enemies"		"30 ; 8.0"		// Conditions and durations for enemies
		"allies"		"16 ; 8.0"		// Conditions and durations for allies
		"distance"		"800.0"			// Max distance of enemies and allies
		"chance"		"100.0"			// Chance of each condition for each player, in percent
		"remove"		"false"			// If the conditions are taken away instead. The durations make no difference then
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	
	"special_condition"	// Conditions the boss has all the time, or while a button keeps them on and uses up rage
	{
		"start"			"5 ; 3.0"	// Conditions and durations for when the boss spawns
		"always"		"57 ; 64"	// Conditions without durations. With "button", only while it is on
		"button"		"0"			// Button that turns it on (0=None, 11=M2, 13=Reload, 25=M3)
		"hold"			"true"		// If the button has to be held. If false, pressing again turns it off
		"minimum"		"20.0"		// Rage needed to turn it on
		"cost"			"0.0"		// Rage used up when turning it on
		"drain"			"2.5"		// Rage used up every second while on
		"cooldown"		"0.0"		// Time after turning it on before it can be turned on again
		"low"			""			// Lowest slot to activate when turned on. If left blank, "high" is used
		"high"			""			// Highest slot to activate when turned on. If left blank, "low" is used
		"end_low"		""			// Lowest slot to activate when turned off. If left blank, "end_high" is used
		"end_high"		""			// Highest slot to activate when turned off. If left blank, "end_low" is used
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	
	"special_start"	// Activates slots when the round starts, or when the boss joins later. Use more than one with other names, such as "special_start_late"
	{
		"delay"			"0.0"		// Time to wait after the start
		"low"			"10"		// Lowest slot to activate. If left blank, "high" is used
		"high"			"10"		// Highest slot to activate. If left blank, "low" is used
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	
	"special_button"	// A button activates slots. Use more than one with other names, such as "special_button_slam"
	{
		"button"		"13"		// Button (11=M2, 13=Reload, 25=M3)
		"cost"			"20.0"		// Rage used up
		"cooldown"		"10.0"		// Time before the button can be used again
		"charges"		"0"			// How many uses can be saved up, 0 if there is no such limit. "cooldown" is then the time between two uses
		"recharge"		"5.0"		// With "charges": how long it takes to get one back
		"hold"			"0.0"		// How long to hold the button. It activates when the boss lets go after that
		"repeat"		"false"		// If it keeps activating while the button is held down, as often as "cooldown" allows
		"look"			"0.0"		// With "hold": how far the boss has to look up when letting go, in degrees. 45 is like a Super Jump
		"ground"		"true"		// If it works while standing on the ground
		"air"			"true"		// If it works in midair
		"water"			"false"		// If it works in water
		"low"			"10"		// Lowest slot to activate. If left blank, "high" is used
		"high"			"10"		// Highest slot to activate. If left blank, "low" is used
		"text"			"Lunge: RELOAD"	// Text shown to the boss, red when it can't be used. Can use "text_en", etc.
		"y"				"0.62"		// Vertical position of all button texts, taken from the first button
		"limited"		"false"		// If it only works as often as "rage_button_uses" allows. The text hides when there are no uses left
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	
	"rage_button_uses"	// Lets the boss use a "special_button" with "limited" a few times
	{
		"slot"			"0"						// Ability slot
		"ability"		"special_button_chain"	// Name of the button's ability
		"uses"			"3"						// How many times
		"add"			"false"					// If to add to the uses that are left
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	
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
		
		"plugin_name"	"ff2r_basic_abilities"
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
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	"sound_slam"
	{
		"vo/halloween_boss/knight_alert.mp3"	""
	}
	
	
	"rage_attack"	// The boss attacks by itself
	{
		"slot"			"0"			// Ability slot
		"duration"		"8.0"		// Duration
		"alternate"		"true"		// If every second attack uses the other fist, with fists
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	
	"special_immune"	// Conditions that never stay on the boss
	{
		"conditions"	"22 ; 25"	// 15=Stun, 22=Fire, 24=Jarate, 25=Bleeding, 27=Mad Milk
		"while"			""			// If filled, only while the boss has this condition, such as 4 for being cloaked
		"outline"		"true"		// If players can see the boss's outline. If false, it's always off
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	
	"special_flap"	// Hold jump in midair to fly up, for rage
	{
		"upward"		"750.0"		// Upward speed of a flap
		"forward"		"50.0"		// Speed added in the direction the boss looks
		"interval"		"0.5"		// Time between flaps
		"cost"			"5.0"		// Rage used up by a flap
		
		"plugin_name"	"ff2r_basic_abilities"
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
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	
	"special_speed"	// Movement speed of the boss by health, in place of "maxspeed". "rage_speed" goes before it
	{
		"full health"	"340.0"		// Speed with full health
		"no health"		"410.0"		// Speed when almost dead, everything between is gradual
		"watched"		""			// Speed while enemies look at the boss. If left blank, it makes no difference
		"watchers"		"1"			// How many enemies have to look for that speed, fewer give a speed in between. Never more than are alive
		"watch angle"	"90.0"		// How far to the side of their crosshair the boss can be, in degrees. Half of that up and down
		"while"			""			// If filled, only while the boss has this condition, such as 4 for being cloaked
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	
	"rage_chain"	// Lightning that hits the closest enemy, then the closest one to them, and so on
	{
		"slot"			"0"						// Ability slot
		"damage"		"100.0"					// Damage to the first enemy
		"multiply"		"0.66"					// Damage of every jump, compared to the one before
		"distance"		"1000.0"				// Longest jump
		"players"		"0"						// Most enemies it can hit, 0 for no limit
		"sight"			"false"					// If walls stop it
		"target"		"false"					// If it starts with the boss's target. Without one, it does nothing
		"type"			"1024"					// Damage types added together, see "rage_damage"
		"color"			"255 ; 100 ; 255 ; 255"	// Color of the lightning
		"miss_low"		""						// Lowest slot to activate when it hit nobody. If left blank, "miss_high" is used
		"miss_high"		""						// Highest slot to activate when it hit nobody. If left blank, "miss_low" is used
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	"sound_chain"	// Plays from every player who is hit
	{
		"ambient/energy/zap1.wav"	""
	}
	
	
	"rage_damage"	// Hurts players, with the boss as attacker
	{
		"slot"			"0"			// Ability slot
		"target"		""			// Damage to the target
		"enemies"		"25.0"		// Damage to enemies
		"max health"	"0.0"		// Extra damage, as a part of the max health of whoever is hurt (1.0=All of it)
		"distance"		"500.0"		// Max distance of enemies
		"share"			"1.0"		// Part of those enemies that is hurt, picked at random. 0.5 for half of them, but always at least one
		"angle"			"0.0"		// If above 0, only enemies the boss sees and who are this many degrees from where the boss looks
		"combo"			"0.0"		// Added to the multiplier of the damage each time this hits anyone
		"combo time"	"2.0"		// How long that lasts. Every hit adds this much time
		"falloff"		"0.0"		// Part of the damage that is lost at the max distance, less when closer
		"minimum"		"0.0"		// Least damage after "falloff"
		"type"			"0"			// Damage types added together
		// 8: Fire
		// 64: Explosion
		// 256: Electric
		// 1048576: Critical hit
		"heal"			"0.0"		// Part of the damage that the boss gets as health
		"repeat"		"0"			// How many more times to do it, to everyone who is in range by then
		"interval"		"0.5"		// Time between those
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	
	"rage_model"	// Changes the model
	{
		"slot"			"0"			// Ability slot
		"model"			"models/player/saxton_hale/w_easteregg.mdl"	// Filepath
		"animations"	"true"		// If the model plays the class's animations
		"duration"		"10.0"		// Duration, the old model comes back after. 0 to keep it
		"boss"			"true"		// If to change the boss
		"target"		"false"		// If to change the target
		"enemies"		"false"		// If to change enemies
		"allies"		"false"		// If to change allies
		"distance"		""			// Max distance of enemies and allies
		
		"plugin_name"	"ff2r_basic_abilities"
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
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	"special_gravity"	// The boss always has another gravity
	{
		"gravity"		"0.5"		// Gravity (1.0=Normal)
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	"rage_next_hit"	// The next hits of the boss activate slots. Whoever is hit becomes the target
	{
		"slot"			"0"			// Ability slot
		"hits"			"1"			// How many hits
		"add"			"false"		// If they are added to the hits that are left from the last use
		"duration"		"10.0"		// Time to hit someone. 0 for no limit
		"melee"			"true"		// If only melee hits count
		"low"			"10"		// Lowest slot to activate. If left blank, "high" is used
		"high"			"10"		// Highest slot to activate. If left blank, "low" is used
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	"rage_target_class"	// Activates another slot for each class of the target
	{
		"slot"			"10"		// Ability slot
		"closest"		"false"		// If the closest enemy becomes the target first
		"scout"			"11"		// Slot to activate when the target is a Scout. Nothing happens if left blank
		"soldier"		"12"		// Same for a Soldier
		"pyro"			"13"		// Same for a Pyro
		"demoman"		"14"		// Same for a Demoman
		"heavy"			"15"		// Same for a Heavy
		"engineer"		"16"		// Same for an Engineer
		"medic"			"17"		// Same for a Medic
		"sniper"		"18"		// Same for a Sniper
		"spy"			"19"		// Same for a Spy
		"cooldown"		"0.0"		// Time before it works again
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	"rage_block_weapon"	// Players can't use one of their weapons for a while
	{
		"slot"			"0"			// Ability slot
		"weapon"		"0"			// Weapon slot they can't use (0=Primary, 1=Secondary, 2=Melee)
		"duration"		"10.0"		// Duration
		"boss"			"false"		// If to block it for the boss
		"target"		"true"		// If to block it for the target
		"enemies"		"false"		// If to block it for enemies
		"allies"		"false"		// If to block it for allies
		"distance"		""			// Max distance of enemies and allies
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	"rage_scale"	// Changes the size. Growing in a tight space can get a player stuck
	{
		"slot"			"0"			// Ability slot
		"boss"			"1.5"		// Size of the boss
		"target"		""			// Size of the target
		"enemies"		"0.5"		// Size of enemies
		"allies"		""			// Size of allies
		"distance"		"500.0"		// Max distance of enemies and allies
		"duration"		"10.0"		// Duration
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	
	"special_scale"	// Size of the boss when "rage_scale" is not changing it
	{
		"scale"			"0.7"		// Size
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	
	"rage_outline"	// Shows players through walls, to everyone
	{
		"slot"			"0"			// Ability slot
		"duration"		"8.0"		// Duration
		"boss"			"false"		// If to outline the boss
		"target"		"false"		// If to outline the target
		"enemies"		"true"		// If to outline enemies
		"allies"		"false"		// If to outline allies
		"distance"		""			// Max distance of enemies and allies
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	
	"rage_particle"	// Shows a particle effect on players
	{
		"slot"			"0"			// Ability slot
		"particle"		"ghost_appearation"	// Particle effect
		"duration"		"3.0"		// Duration
		"height"		"40.0"		// How far above the feet
		"attachment"	""			// Attachment point of the model, such as "head". If filled, "height" isn't used
		"boss"			"true"		// If to show it on the boss
		"target"		"false"		// If to show it on the target
		"enemies"		"false"		// If to show it on enemies
		"allies"		"false"		// If to show it on allies
		"distance"		""			// Max distance of enemies and allies
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	
	"rage_color"	// Colors players, or makes them see-through. Weapons and cosmetics too
	{
		"slot"			"0"			// Ability slot
		"color"			"255 ; 255 ; 255 ; 128"	// Red, green, blue and alpha. Alpha 0 is invisible
		"duration"		"10.0"		// Duration, 0 to keep it
		"boss"			"true"		// If to color the boss
		"target"		"false"		// If to color the target
		"enemies"		"false"		// If to color enemies
		"allies"		"false"		// If to color allies
		"distance"		""			// Max distance of enemies and allies
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	
	"special_color"	// Color of the boss when "rage_color" is not changing it
	{
		"color"			"255 ; 0 ; 0 ; 255"	// Red, green, blue and alpha
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	
	"rage_fog"	// Covers the map in fog
	{
		"slot"			"0"			// Ability slot
		"color"			"255 ; 255 ; 255"	// Red, green and blue
		"start"			"64.0"		// Distance where the fog begins
		"end"			"384.0"		// Distance where it is thickest
		"density"		"1.0"		// Thickness at the end, from 0.0 to 1.0
		"duration"		"8.0"		// Duration (0=Until the round ends)
		"boss"			"true"		// If the boss sees it
		"enemies"		"true"		// If enemies see it
		"allies"		"true"		// If allies see it
		
		"plugin_name"	"ff2r_basic_abilities"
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
		"distance"		"800.0"		// Max distance of enemies and allies
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	
	"rage_class"	// Changes the class of players. Health stays the same
	{
		"slot"			"0"			// Ability slot
		"class"			"heavy"		// Class name
		"duration"		"0.0"		// Time until they get their class back, and their weapons if they aren't bosses (0=Never)
		"boss"			"true"		// If to change the boss
		"target"		"false"		// If to change the target
		"enemies"		"false"		// If to change enemies
		"allies"		"false"		// If to change allies
		"distance"		""			// Max distance of enemies and allies
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	
	"special_hazard"	// Activates slots when the map hurts the boss, such as in a pit
	{
		"damage"		"50.0"		// Damage a hit has to do
		"cooldown"		"1.0"		// Time before it works again
		"block"			"false"		// If the boss takes no damage from that hit
		"low"			"10"		// Lowest slot to activate. If left blank, "high" is used
		"high"			"10"		// Highest slot to activate. If left blank, "low" is used
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	
	"special_damage_limit"	// Limits the damage of one hit by the boss, before crits. A Half-Zatoichi kills another one's owner at once otherwise
	{
		"damage"		"65.0"				// Highest damage
		"classname"		"tf_weapon_katana"	// Only for this weapon. All weapons if left blank
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	
	"rage_command"	// Runs a console command, for effects of other plugins. Better use a part where there is one
	{
		"slot"			"0"			// Ability slot
		"command"		"sm_freeze {player} 5"	// Command, {player} becomes each chosen player
		"end"			""			// Command to run after the duration
		"duration"		"0.0"		// Time before the end command
		"as player"		"false"		// If the player runs it. If false, the server does
		"boss"			"false"		// If to run it for the boss. With nobody chosen it runs once
		"target"		"false"		// If to run it for the target
		"enemies"		"true"		// If to run it for enemies
		"allies"		"false"		// If to run it for allies
		"distance"		"800.0"		// Max distance of enemies and allies
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	
	"special_kill_icon"	// Changes the icon in the kill feed
	{
		"icons"	// Item index or weapon name, "*" for any
		{
			"5"				"fists"			// Icon for item index 5
			"tribalkukri"	"sandman"		// Icon in place of the Tribalman's Shiv
			"*"				"saw_kill"		// Icon for everything else
		}
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	
	"rage_strike"	// A beam from the sky that hits everyone near one place after a while
	{
		"slot"			"0"			// Ability slot
		"aim"			"true"		// If it hits where the boss looks. If false, where the boss stands
		"target"		"false"		// If it hits where the target stands instead
		"enemies"		"false"		// If there is one for every enemy instead, where they stand
		"distance"		""			// Max distance of those enemies
		"share"			"1.0"		// Share of those enemies, picked at random (0.0 to 1.0). At least one
		"count"			"1"			// How often it is used. With "target" or "enemies" it follows them
		"interval"		"0.5"		// Time between those
		"delay"			"6.0"		// Time before it hits. Beams move in to warn players
		"damage"		"800.0"		// Damage in the middle
		"radius"		"500.0"		// How far from the middle it hurts
		"falloff"		"1.0"		// How much less damage at the edge (0.0=None, 1.0=No damage at the edge)
		"push"			"1000.0"	// How hard players are thrown away from the middle. Below 0 pulls them in
		"color"			"0 ; 255 ; 255 ; 255"	// Red, green, blue and alpha of the beams
		"beams"			"true"		// If the beams and the ring are shown
		"particle"		"asplode_hoodoo"		// Particle effect of the hit
		"particle2"		""			// Second particle effect of the hit
		"curve"			"1.0"		// Above 1.0, damage falls off faster close to the middle
		"buildings"		"0.0"		// Damage to enemy buildings, multiplied (0.0=None)
		"airborne"		"true"		// If players in midair are hit too
		"shake"			"false"		// If the ground shakes
		"hammer"		"false"		// If a giant hammer falls down on the place, like in Helltower. It looks best with a delay of 1.3
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	"sound_strike_warning"	// Every second until it hits
	{
		"ambient/energy/weld1.wav"	""
	}
	
	"sound_strike"	// The hit
	{
		"ambient/explosions/citadel_end_explosion1.wav"	""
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
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	
	"rage_touch"	// Players the boss walks into get hurt
	{
		"slot"			"0"			// Ability slot
		"duration"		"10.0"		// Duration
		"damage"		"500.0"		// Damage of a touch
		"type"			"1"			// Damage types added together (1=Crush, 8=Fire, 8192=Always gibs)
		"interval"		"0.5"		// Time before the same player can be hurt again
		"push"			"0.0"		// How hard the player is thrown away
		"reach"			"4.0"		// How far around the boss it hurts
		"buildings"		"0.0"		// Damage to enemy buildings the boss walks into
		"particle"		""			// Particle effect on whoever is hurt
		"front"			"true"		// If it only works on players in front of the boss
		"through"		"true"		// If the boss can walk through players meanwhile
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	"sound_touch"
	{
		"weapons/fist_hit_world1.wav"	""
	}
	
	
	"rage_music"	// Plays other music for everyone
	{
		"slot"			"0"			// Ability slot
		"path"			"ui/gamestartup1.mp3"	// Filepath, without "sound"
		"time"			"60.0"		// Length of the music. It starts again after
		"name"			""			// Name of the music, shown in chat
		"artist"		""			// Artist, shown in chat
		"duration"		"0.0"		// Time before the boss's own music comes back (0=Not until the round ends)
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	
	"rage_heal"	// Gives health
	{
		"slot"			"0"			// Ability slot
		"amount"		"0.1"		// Health to give, as a part of the maximum health (0.1=10%), or as points when above 1. Below 0 takes health away, but never the last point
		"overheal"		"1.0"		// Healing stops at this many times the maximum health
		"boss"			"true"		// If to heal the boss
		"target"		"false"		// If to heal the target
		"enemies"		"false"		// If to heal enemies
		"allies"		"false"		// If to heal allies
		"distance"		""			// Max distance of enemies and allies
		"repeat"		"0"			// How many more times to heal, to everyone who is in range by then. -1 only ends the healing and damage that still repeat
		"interval"		"1.0"		// Time between those
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	
	"rage_shield"	// The boss or allies take less damage, or none, until the time is up or the shield breaks
	{
		"slot"			"0"			// Ability slot
		"duration"		"10.0"		// Duration (0=Until it breaks or the round ends)
		"damage"		"0.0"		// How much of the damage still gets through (0.0=None, 0.25=A quarter)
		"types"			"bullet ; blast ; fire ; melee"	// Damage it works on. If left blank, everything
		"backstab"		"false"		// If it works on backstabs
		"angle"			"180.0"		// How far to each side it reaches (60=Only the front, 180=All around)
		"health"		"0.0"		// Damage it blocks before it breaks (0=Doesn't break)
		"heal"			"0.0"		// Part of the blocked damage that they get back as health
		"reflect"		"0.0"		// Part of the damage that attackers get themselves
		"chance"		"1.0"		// Chance for a hit to be blocked, from 0.0 to 1.0
		"boss"			"true"		// If the boss gets it
		"target"		"false"		// If the target gets it
		"allies"		"false"		// If allies get it
		"distance"		""			// Max distance of allies
		"low"			""			// Lowest slot to activate when it ends. If left blank, "high" is used
		"high"			""			// Highest slot to activate when it ends. If left blank, "low" is used
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	"sound_shield_block"
	{
		"weapons/fx/rics/arrow_impact_metal.wav"	""
	}
	
	"sound_shield_break"
	{
		"player/spy_shield_break.wav"	""
	}
	
	
	"rage_ammo"	// Sets how much ammo or metal players carry
	{
		"slot"			"0"			// Ability slot
		"primary"		""			// Ammo for the primary weapon. If left blank, it stays the same
		"secondary"		""			// Ammo for the secondary weapon. If left blank, it stays the same
		"metal"			"200"		// Metal for building. If left blank, it stays the same
		"add"			"false"		// If to add these amounts to what players have, instead of setting them
		"boss"			"true"		// If to change the boss
		"target"		"false"		// If to change the target
		"enemies"		"false"		// If to change enemies
		"allies"		"false"		// If to change allies
		"distance"		""			// Max distance of enemies and allies
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	
	"rage_attributes"	// Gives players attributes for a while, see https://wiki.teamfortress.com/wiki/List_of_item_attributes. Most weapon attributes work on all their weapons
	{
		"slot"			"0"			// Ability slot
		"attributes"	"2 ; 1.5"	// Attributes and values
		"duration"		"10.0"		// How long they last
		"boss"			"true"		// If to change the boss
		"target"		"false"		// If to change the target
		"enemies"		"false"		// If to change enemies
		"allies"		"false"		// If to change allies
		"distance"		""			// Max distance of enemies and allies
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	
	"rage_check"	// Activates other slots only when everything below is right
	{
		"slot"			"0"			// Ability slot
		"condition"		""			// If filled, only while the boss has this condition
		"without"		""			// If filled, only while the boss doesn't have this condition
		"target condition"	""		// If filled, only while the target has this condition
		"lives"			"0"			// If above 0, only with this many lives left
		"ground"		"false"		// If only while standing on the ground
		"low"			"11"		// Lowest slot to activate. If left blank, "high" is used
		"high"			"11"		// Highest slot to activate. If left blank, "low" is used
		"else low"		""			// Lowest slot to activate when something isn't right. If left blank, "else high" is used
		"else high"		""			// Highest slot to activate when something isn't right. If left blank, "else low" is used
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	
	"rage_charge"	// Gives the boss rage, or takes it away
	{
		"slot"			"4"			// Ability slot
		"amount"		"10.0"		// Rage to add. Below 0 to take away
		"block"			"0.0"		// How long the boss can't get more rage after it
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	
	"special_players_left"	// Activates slots once when only a few enemies are left
	{
		"players"		"3"			// How many enemies are left
		"repeat"		"false"		// If it happens again every time another one dies after that
		"low"			"10"		// Lowest slot to activate. If left blank, "high" is used
		"high"			"10"		// Highest slot to activate. If left blank, "low" is used
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	
	"special_respawn"	// Enemies come back after they die, a few times. The round still ends when all of them are dead
	{
		"lives"			"2"			// How often every enemy can come back
		"delay"			"10.0"		// Time before they do
		"place"			"2"			// Where (0=Where they died, 1=At a random teammate, 2=At their spawn)
		"uber"			"5.0"		// How long they are invulnerable after
		"model"			"models/props_mvm/mvm_revive_tombstone.mdl"	// Model that stands where they died until then
		"text"			"You will be back in %d seconds. Lives left: %d"	// Shown to the player who died
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	"sound_respawn"
	{
		"mvm/mvm_revive.wav"	""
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
		
		"plugin_name"	"ff2r_basic_abilities"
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
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	"sound_glide"
	{
		"items/para_open.wav"	""
	}
	
	
	"rage_sequence"	// Activates another slot every time it is used, in order
	{
		"slot"			"0"			// Ability slot
		"slots"			"10 ; 11 ; 12"	// Slots to activate
		"repeat"		"true"		// If it starts over after the last one. If false, the last one is used again and again
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	
	"rage_delay"	// Activates other slots later
	{
		"slot"			"0"		// Ability slot
		"delay"			"2.0"	// Time to wait
		"restart"		"true"	// If using this again while waiting starts the wait over. If false, both waits finish
		"add"			"0.0"	// Extra time for every use before this one
		"low"			"11"	// Lowest slot to activate. If left blank, "high" is used
		"high"			"11"	// Highest slot to activate. If left blank, "low" is used
		"text"			""		// Text while waiting. %d are the seconds left, %t is the time left such as 2:05
		"everyone"		"false"	// If everyone sees the text, not only the boss
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	
	"rage_restore_loadout"	// Gives the boss the class, model and weapons from its config again. Health and lives stay the same
	{
		"slot"			"0"		// Ability slot
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	
	"rage_text"	// Shows a text
	{
		"slot"			"0"			// Ability slot
		"text"			"HELLO"		// Text, can use "text_en", etc. {boss} is the name of the player who is the boss, {target} that of the target
		"type"			"hud"		// Where it is: "hud", "center", "hint" or "chat". Chat can have colors such as {olive}
		"duration"		"5.0"		// How long a "hud" text stays
		"x"				"-1.0"		// Horizontal position of a "hud" text (-1.0=Center)
		"y"				"0.3"		// Vertical position of it
		"color"			"255 ; 255 ; 255 ; 255"	// Red ; Green ; Blue ; Alpha of it
		"boss"			"true"		// If the boss sees it
		"target"		"false"		// If the target sees it
		"enemies"		"true"		// If enemies see it
		"allies"		"true"		// If allies see it
		"dead"			"true"		// If dead players and spectators see it
		"distance"		""			// Max distance of enemies and allies
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	
	"special_hud_text"	// Always shows a text to the boss
	{
		"text"			"HELLO"	// Text, can use "text_en", etc.
		"x"				"-1.0"	// Horizontal position, from 0.0 to 1.0. -1.0 for the center
		"y"				"0.78"	// Vertical position, from 0.0 to 1.0. -1.0 for the center
		"red"			"255"	// Text color
		"green"			"255"
		"blue"			"255"
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	
	"special_hit"	// Activates slots when the boss hurts an enemy, who becomes the target. Use up to four with other names, such as "special_hit_freeze"
	{
		"low"			"10"		// Lowest slot to activate. If left blank, "high" is used
		"high"			"10"		// Highest slot to activate. If left blank, "low" is used
		"melee"			"true"		// If only melee hits count
		"ranged"		"false"		// If only hits that are not melee count
		"cooldown"		"0.0"		// Time before another hit counts
		"chance"		"1.0"		// Chance for a hit to count, from 0.0 to 1.0
		"condition"		""			// If filled, hits only count while the boss has this condition
		"target condition"	""		// If filled, only enemies with this condition count
		"target without"	""		// If filled, only enemies without this condition count
		"weapons"		""		// If filled, only hits while holding one of these weapons count, by index. For example "5 ; 1105"
		"every"			"1"		// How many hits it takes, such as 3 for every third hit
		"within"		"0.0"	// With "every": the count starts over when the next hit takes longer than this, 0 for no limit
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	
	"special_revive_markers"	// Enemies leave a marker when they die, which a Medic can heal to bring them back
	{
		"duration"		"30.0"		// How long a marker stays, 0 to keep it
		"enemies"		"true"		// If enemies leave one
		"allies"		"false"		// If the boss's minions leave one
		"limit"			"0"			// How often the same player leaves one in a round (0=Always)
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	
	"rage_switch_team"	// Players fight for the boss for a while. Whoever dies goes back at once. The last enemy never switches
	{
		"slot"			"0"			// Ability slot
		"duration"		"8.0"		// How long they stay on the boss's team, 0 for the rest of the round
		"uber"			"1.0"		// How long they are invulnerable after switching
		"target"		"false"		// If the target switches
		"enemies"		"true"		// If enemies switch
		"distance"		"800.0"		// Max distance of enemies
		"back"			"false"		// If everyone who switched goes back instead
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	"sound_switch_team"
	{
		"ambient/halloween/mysterious_perc_01.wav"	""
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
		
		"plugin_name"	"ff2r_basic_abilities"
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
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	"sound_abduct"
	{
		"npc/scanner/combat_scan5.wav"	""
	}
	
	
	"rage_bombs"	// The boss throws bombs in all directions
	{
		"slot"			"0"			// Ability slot
		"duration"		"8.0"		// How long the boss keeps throwing
		"interval"		"0.32"		// Time between throws
		"minimum"		"3"			// Fewest bombs of one throw
		"maximum"		"5"			// Most bombs of one throw
		"damage"		"55.0"		// Damage of a bomb
		"fuse"			"3.0"		// Time before a bomb explodes by itself
		"speed"			"500.0"		// Highest speed forward and to the side
		"model"			""			// Model of the bombs, such as "models/props_lakeside_event/bomb_temp.mdl"
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	
	"rage_noclip"	// The boss can fly through walls. It ends in the last free place when the boss is stuck
	{
		"slot"			"0"			// Ability slot
		"duration"		"10.0"		// Duration
		"speed"			"2.0"		// Flying speed, sv_noclipspeed. The game's own is 5
		"acceleration"	"10.0"		// How fast it gets there, sv_noclipaccelerate. The game's own is 5
		
		"plugin_name"	"ff2r_basic_abilities"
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
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	
	"special_bhop"	// Hold jump to keep jumping without losing speed
	{
		"keep"			"1.0"		// Part of the speed that is kept with every jump
		"add"			"0.0"		// Speed added with every jump
		"maximum"		"0.0"		// Highest speed it can reach, 0 for no limit
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	
	"rage_projectiles"	// Shoots projectiles
	{
		"slot"			"0"							// Ability slot
		"classname"		"tf_projectile_rocket"		// Kind of projectile, such as "tf_projectile_energy_ball", "tf_projectile_pipe" or "tf_projectile_spellfireball"
		"count"			"1"							// Amount
		"interval"		"0.0"						// Time between them, 0 for all at once
		"turn"			"0.0"						// How many degrees every shot is turned to the side from the one before, 36 for ten in a circle
		"pitch"			"0.0"						// With "eyes", how many degrees they go up. Below 0 for down
		"auto aim"		"0.0"						// With "eyes", every shot goes to an enemy the boss can see within this many degrees. No shot when there is none. 0 to shoot straight ahead
		"from"			"eyes"						// "eyes" shoots where the boss looks, "sky" lets them fall down, "ground" throws them up
		"radius"		"450.0"						// With "sky" and "ground", how far around the boss
		"height"		"800.0"						// With "sky", how far above the boss
		"spread"		"0.0"						// With "eyes", how many degrees they can be off
		"speed"			"1100.0"					// Speed
		"damage"		"60.0"						// Damage, spells have their own
		"fuse"			"2.0"						// Time before pipes explode
		"crit"			"false"						// If they are critical hits, or the chance of it (0.0 to 1.0)
		"stun"			"0.0"						// How long players are stunned when they are hit
		"blast"			"0.0"						// Damage to every enemy near the place where they end
		"blast radius"	"150.0"						// How near they have to be
		"blast buildings"	"0.0"					// Damage to every enemy building that near
		"blast low"		""							// Lowest slot to activate for every enemy that near, who becomes the target. If left blank, "blast high" is used
		"blast high"	""							// Highest slot to activate for them. If left blank, "blast low" is used
		"sound"			""							// Sound of every shot
		"freeze"		"false"						// If the boss stands still meanwhile
		"model"			""							// Another model
		"particle"		""							// Particle effect that follows them
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	
	"special_projectile_effect"	// A particle effect follows the boss's projectiles
	{
		"particle"		"superrare_burning1"	// Particle effect
		"count"			"1"						// Amount, for thin effects
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	
	"special_projectile_blast"	// The boss's projectiles blow up when they come close to an enemy
	{
		"projectile"	"tf_projectile_stun_ball"	// Kind of projectile. If left blank, it counts for all of them
		"distance"		"80.0"						// How close they have to come
		"radius"		"80.0"						// Radius of the explosion
		"damage"		"40.0"						// Damage to every enemy in it
		"particle"		"ExplosionCore_MidAir"		// Particle effect of the explosion
		"sound"			"weapons/explode3.wav"		// Sound of the explosion
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	
	"special_black_hole"	// The boss's rockets leave a black hole that pulls enemies in
	{
		"classname"		"tf_projectile_rocket"	// Kind of projectile
		"duration"		"4.0"					// How long it stays
		"radius"		"300.0"					// How far it reaches
		"force"			"200.0"					// How hard it pulls. Below 0 to push away
		"damage"		"5.0"					// Damage every 0.1 seconds
		"limit"			"5"						// Most at a time
		"particle"		""						// Another particle effect
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	
	"rage_beam"	// A beam from the boss's eyes that goes through enemies
	{
		"slot"			"0"						// Ability slot
		"delay"			"1.0"					// Time before it starts
		"duration"		"0.0"					// How long it lasts, 0 for one hit, -1 stops the beam of another slot
		"interval"		"0.1"					// Time between hits
		"damage"		"20.0"					// Damage of a hit, close to the boss
		"far damage"	""						// Damage of a hit at the end of the beam. If left blank, the same
		"buildings"		"20.0"					// Damage of a hit to buildings, close to the boss
		"far buildings"	""						// Damage of a hit to buildings at the end of the beam. If left blank, the same
		"distance"		"2000.0"				// Max distance
		"width"			"20.0"					// Width
		"height"		"0.0"					// How far above the eyes it starts. Below 0 for lower
		"freeze"		"true"					// If the boss stands still
		"turn"			"true"					// If the beam follows where the boss looks. If not, it goes where they looked when they used it
		"uber"			"false"					// If the boss can't be hurt meanwhile
		"color"			"255 ; 125 ; 80 ; 255"	// Red ; Green ; Blue ; Alpha
		"particle"		""						// Particle effect before it starts
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	"sound_beam_charge"
	{
		"weapons/cow_mangler_over_charge.wav"	""
	}
	
	"sound_beam_start"
	{
		"weapons/cow_mangler_over_charge_shot.wav"	""
	}
	
	"sound_beam_end"
	{
		"weapons/cow_mangler_reload_final.wav"	""
	}
	
	
	"rage_disguise"	// Disguises the boss as an enemy
	{
		"slot"			"0"			// Ability slot
		"delay"			"0.0"		// Time it takes
		"duration"		"10.0"		// Duration, 0 until it is lost
		"class"			"random"	// Class name, "random" for that of a random enemy, "target" to look like the target
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	
	"rage_disarm"	// Takes weapons away
	{
		"slot"			"0"			// Ability slot
		"slots"			"0 ; 1"		// Weapon slots to empty. 0 is primary, 1 is secondary, 2 is melee
		"random"		"0"			// How many of those slots, picked at random. 0 for all
		"duration"		"0.0"		// Time before they get them back, 0 for never
		"target"		"false"		// If to affect the target
		"enemies"		"true"		// If to affect enemies
		"distance"		"500.0"		// Max distance of enemies
		
		"plugin_name"	"ff2r_basic_abilities"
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
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	
	"rage_skin"	// Changes the skin of the model
	{
		"slot"			"0"			// Ability slot
		"skin"			"1"			// Number of the skin, "random" for one of the first "count"
		"count"			"2"			// With "random", how many the model has
		"duration"		"0.0"		// Duration, 0 until it changes again
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	
	"special_ragdoll"	// Changes the bodies of players the boss kills
	{
		"type"			"ice"		// "ice", "gold", "ash", "fire", "electro", "gibs", "cloak" or "none"
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	
	"special_footsteps"	// The ground shakes when the boss walks. It can also sound different: list the sounds in "sound_footstep"
	{
		"distance"		"500.0"		// How far others feel it
		"strength"		"15.0"		// How much, next to the boss. 0 for no shaking
		"level"			"75"		// How far away the sounds can be heard (75=Normal, 90=Far, 150=Everywhere)
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	
	"special_steady"	// Hits hurt the boss but don't push
	{
		"sentries"		"true"		// Hits by sentries
		"players"		"false"		// Hits by players
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	
	"rage_revive_boss"	// Brings back dead bosses of the same team
	{
		"slot"			"0"			// Ability slot
		"amount"		"1"			// How many
		"health"		"0.2"		// Part of their full health
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	
	"rage_lives"	// Gives the boss more lives
	{
		"slot"			"0"			// Ability slot
		"amount"		"1"			// How many
		"limit"			"true"		// If the boss can't have more than at the start
		"maximum"		"0"			// Another limit, which can be more than at the start. 0 for "limit"
		"delay"			"0.0"		// Time before they come
		"increase"		"0.0"		// How much longer that takes after every use
		"text"			""			// Shown to the boss when they come
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	"sound_lives"
	{
		"items/medshot4.wav"	""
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
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	"sound_prop"
	{
		"ui/item_mtp_drop.wav"	""
	}

	
	"rage_trap"	// A thing in the world that hurts enemies who touch it, such as a saw blade. It stays where the boss looks, or gets thrown
	{
		"slot"			"0"			// Ability slot
		"model"			"models/props_forest/sawblade_moving.mdl"	// Model
		"scale"			"1.0"		// Size
		"animation"		"idle"		// Animation it plays once it works
		"height"		"90.0"		// How far from the wall or ground it stands
		"throw"			"0.0"		// Speed to throw it with. 0 to put it where the boss looks
		"minimum speed"	"200.0"		// When thrown, it does nothing below this speed, and less damage the slower it is
		"delay"			"2.0"		// Time before it works
		"duration"		"30.0"		// Time before it goes away
		"health"		"0"			// Enemies can destroy it when above 0
		"damage"		"100.0"		// Damage
		"interval"		"0.5"		// Time before the same enemy can be hurt again
		"bleed"			"0.0"		// How long enemies bleed after
		"reach"			"15.0"		// How close to it counts as touching
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	"sound_trap"	// When it starts to work, or is thrown
	{
		"ambient/sawblade.wav"	""
	}
	
	"sound_trap_hit"	// When it hurts someone
	{
		"ambient/sawblade_impact1.wav"	""
	}
	
	
	"special_wall_hit"	// Hitting a wall with a melee weapon throws the boss up
	{
		"upward"		"600.0"		// Speed upward
		"distance"		"100.0"		// How close the wall has to be
		"limit"			"0"			// How many times before the boss has to touch the ground, 0 for no limit
		"cooldown"		"0.0"		// Time before the next swing after a climb, 0 for that of the weapon
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	"sound_wall_hit"
	{
		"player/taunt_wallclimb_impact.wav"	""
	}
	
	
	"special_swing"	// Attacks of the boss activate slots, and can cost rage
	{
		"weapon slot"	"2"			// Which weapon (0=Primary, 1=Secondary, 2=Melee, -1=All)
		"cost"			"0.0"		// Rage used up by an attack. Without that much rage the weapon doesn't work
		"cooldown"		"0.0"		// Time before an attack activates the slots again. The rage is still used up
		
		"low"			"10"		// Lowest slot to activate. If left blank, "high" is used
		"high"			"10"		// Highest slot to activate. If left blank, "low" is used
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	
	"special_rage_regen"	// Rage comes back by itself when the boss hasn't used any for a while
	{
		"delay"			"3.0"		// Time after using rage before it starts
		"amount"		"20.0"		// Rage every second
		"ground"		"false"		// If it only works while the boss stands on the ground
		"health"		"0.0"		// Part of the health below which the boss gets it faster, such as 0.5 for half
		"faster"		"2.0"		// How much shorter the delay is by then
		
		"low"			""			// Lowest slot to activate when the boss gets below that health. If left blank, "high" is used
		"high"			""			// Highest slot to activate when the boss gets below that health. If left blank, "low" is used
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	"sound_rage_regen"	// When it starts
	{
		"items/suitchargeok1.wav"	""
	}
	
	
	"special_drain_beam"	// Holding attack makes a beam to the enemy in front of the boss, that hurts them. Meant for a medigun
	{
		"weapon"		"tf_weapon_medigun"	// Classname of the weapon the boss has to hold
		"interval"		"0.15"		// Time between hits
		"damage"		"6.0"		// Damage of a hit
		"heal"			"0.0"		// Health the boss gets for a hit
		"stun"			"0.0"		// How long a hit stuns
		"distance"		"450.0"		// Max distance
		"width"			"40.0"		// How far off the crosshair can be
		"color"			"255 ; 60 ; 60 ; 255"	// Red ; Green ; Blue ; Alpha
		
		"plugin_name"	"ff2r_basic_abilities"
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
		
		"plugin_name"	"ff2r_basic_abilities"
	}
	
	"sound_grab_hold"
	{
		"weapons/physcannon/physcannon_pickup.wav"	""
	}
	
	"sound_grab_throw"
	{
		"weapons/physcannon/superphys_launch1.wav"	""
	}
*/

#include <sourcemod>
#include <sdkhooks>
#include <sdktools>
#include <tf2_stocks>
#include <morecolors>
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

#define NO_VALUE	-987654.0	// No attribute has this

StringMap AttributeUses;
StringMap AttributeBefore;

#include "freak_fortress_2/aim.sp"
#include "freak_fortress_2/parts.sp"
#include "freak_fortress_2/subplugin.sp"
#include "freak_fortress_2/tf2tools.sp"

Handle SDKGiveNamedItem;
Handle SDKSetSpeed;
Handle SyncHud;
Handle SyncText;
Handle SyncDelay;
Handle SyncButtons;
Handle SyncButtonsRed;

int StartedLife[MAXTF2PLAYERS] = {-1, ...};	// The BossLife that "special_start" was used in
int BossLife[MAXTF2PLAYERS];	// Changes whenever a boss is removed, so old timers can tell
Handle HoldTimer[MAXTF2PLAYERS];
bool HasHudText[MAXTF2PLAYERS];
float HudTextAt[MAXTF2PLAYERS];

// Temporary changes to any player. "By" is the boss that made them, 0 if there is no change
int SpeedBy[MAXTF2PLAYERS];
float SpeedValue[MAXTF2PLAYERS];
float SpeedUntil[MAXTF2PLAYERS];
float SpeedBase[MAXTF2PLAYERS];	// What it was before
bool HasSpecialSpeed[MAXTF2PLAYERS];
bool SpeedHooked[MAXTF2PLAYERS];
float WatchedAt[MAXTF2PLAYERS];	// When "special_speed" last counted who looks at the boss
float WatchedPart[MAXTF2PLAYERS];
int ModelBy[MAXTF2PLAYERS];
Handle ModelTimer[MAXTF2PLAYERS];
char ModelOld[MAXTF2PLAYERS][PLATFORM_MAX_PATH];
bool ModelOldAnims[MAXTF2PLAYERS];
int ScaleBy[MAXTF2PLAYERS];
Handle ScaleTimer[MAXTF2PLAYERS];
int GravityBy[MAXTF2PLAYERS];
Handle GravityTimer[MAXTF2PLAYERS];
int OutlineBy[MAXTF2PLAYERS];
Handle OutlineTimer[MAXTF2PLAYERS];
int ColorBy[MAXTF2PLAYERS];
Handle ColorTimer[MAXTF2PLAYERS];

// There is one fog at a time
int FogRef = INVALID_ENT_REFERENCE;
int FogBy;
Handle FogTimer;
int FogBefore[MAXTF2PLAYERS] = { INVALID_ENT_REFERENCE, ... };	// The map's own fog
bool FogOn[MAXTF2PLAYERS];

bool HasConditions[MAXTF2PLAYERS];
bool ConditionsOn[MAXTF2PLAYERS];
float ConditionsAt[MAXTF2PLAYERS];	// When they were last checked
float ConditionsReadyAt[MAXTF2PLAYERS];
bool ConditionsHeld[MAXTF2PLAYERS];	// If the button was down at the last check

int ImmuneCount[MAXTF2PLAYERS];
int ImmuneWhile[MAXTF2PLAYERS];	// Condition the boss needs for it, -1 for always
TFCond Immune[MAXTF2PLAYERS][16];
bool HidesOutline[MAXTF2PLAYERS];
bool HasFlap[MAXTF2PLAYERS];
float FlapAt[MAXTF2PLAYERS];

int DizzyBy[MAXTF2PLAYERS];
int DizzyLife[MAXTF2PLAYERS];	// Counts up, so an old timer stops when a new one starts
int MarkersLeft[MAXTF2PLAYERS];	// Revive markers this round
int LivesUsed[MAXTF2PLAYERS];
int LivesDelays[MAXTF2PLAYERS];	// How often "rage_lives" was used

char TouchAbility[MAXTF2PLAYERS][64];
float RageBlockedUntil[MAXTF2PLAYERS];	// Until then, the boss can't have more rage than this
float RageBlockedAt[MAXTF2PLAYERS];

float Combo[MAXTF2PLAYERS];
float ComboUntil[MAXTF2PLAYERS];

TFClassType ClassOld[MAXTF2PLAYERS];	// Class to go back to, unknown when it didn't change
int ClassBy[MAXTF2PLAYERS];
Handle ClassTimer[MAXTF2PLAYERS];

int ShieldBy[MAXTF2PLAYERS];	// Boss who gave the shield
float ShieldUntil[MAXTF2PLAYERS];	// 0.0 when this boss has no shield
float ShieldHealth[MAXTF2PLAYERS];
float ShieldSoundAt[MAXTF2PLAYERS];
char ShieldAbility[MAXTF2PLAYERS][64];
int RepeatStop[MAXTF2PLAYERS];	// Goes up when the repeated parts of a boss have to end
bool Reflecting;	// While a shield gives damage back

float TouchUntil[MAXTF2PLAYERS];	// 0.0 when it doesn't hurt to touch this boss
float TouchedAt[MAXTF2PLAYERS];

bool PlayersLeftDone[MAXTF2PLAYERS];

// There is one changed music at a time
FF2RMusicInfo Music;
int MusicBy;
Handle MusicTimer;

int BeamSprite;

bool HasSwing[MAXTF2PLAYERS];
float SwingReadyAt[MAXTF2PLAYERS];

bool HasRageRegen[MAXTF2PLAYERS];
float RegenLast[MAXTF2PLAYERS];	// Rage one moment ago, to notice when it is used
float RegenAt[MAXTF2PLAYERS];
bool RegenBusy[MAXTF2PLAYERS];
bool RegenFast[MAXTF2PLAYERS];

bool HasDrainBeam[MAXTF2PLAYERS];
float DrainAt[MAXTF2PLAYERS];

char GrabAbility[MAXTF2PLAYERS][64];
int GrabHolds[MAXTF2PLAYERS];
int GrabThrows[MAXTF2PLAYERS];
int GrabTarget[MAXTF2PLAYERS];	// User id
int GrabButtons[MAXTF2PLAYERS];
float GrabTextAt[MAXTF2PLAYERS];
int LightningSprite;

float AttackUntil[MAXTF2PLAYERS];	// 0.0 when the boss attacks by hand
bool AttackAlternate[MAXTF2PLAYERS];
bool AttackSecond[MAXTF2PLAYERS];
float AttackLast[MAXTF2PLAYERS];

#define MAX_BUTTONS	4
int ButtonCount[MAXTF2PLAYERS];
char ButtonAbility[MAXTF2PLAYERS][MAX_BUTTONS][64];
float ButtonReadyAt[MAXTF2PLAYERS][MAX_BUTTONS];
int ButtonUses[MAXTF2PLAYERS][MAX_BUTTONS];
float ButtonFullAt[MAXTF2PLAYERS][MAX_BUTTONS];	// When all charges are back
float ButtonSince[MAXTF2PLAYERS][MAX_BUTTONS];	// When the boss began to hold it, 0.0 when not holding
int ButtonsHeld[MAXTF2PLAYERS];
float ButtonTextAt[MAXTF2PLAYERS];

float NextHitUntil[MAXTF2PLAYERS];	// 0.0 when the next hit does nothing special
char NextHitAbility[MAXTF2PLAYERS][64];
int NextHitsLeft[MAXTF2PLAYERS];
int BlockedSlot[MAXTF2PLAYERS];
float BlockedUntil[MAXTF2PLAYERS];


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

bool HasHazard[MAXTF2PLAYERS];
float HazardReadyAt[MAXTF2PLAYERS];
bool HasDamageLimit[MAXTF2PLAYERS];

bool HasClimb[MAXTF2PLAYERS];
bool Climbing[MAXTF2PLAYERS];
bool ClimbJumpHeld[MAXTF2PLAYERS];
float ClimbYaw[MAXTF2PLAYERS];	// Direction of the wall
float ClimbReadyAt[MAXTF2PLAYERS];

bool HasGlide[MAXTF2PLAYERS];
bool GlideJumpHeld[MAXTF2PLAYERS];
float GlideSince[MAXTF2PLAYERS];	// 0.0 when not gliding
float GlideReadyAt[MAXTF2PLAYERS];

#define MAX_HITS	4
int HitCount[MAXTF2PLAYERS];
char HitAbility[MAXTF2PLAYERS][MAX_HITS][64];
float HitReadyAt[MAXTF2PLAYERS][MAX_HITS];
int HitStreak[MAXTF2PLAYERS][MAX_HITS];	// Hits for "every"
float HitStreakAt[MAXTF2PLAYERS][MAX_HITS];

int SwitchedBy[MAXTF2PLAYERS];
int SwitchedFrom[MAXTF2PLAYERS];
Handle SwitchTimer[MAXTF2PLAYERS];

Handle WeightlessTimer[MAXTF2PLAYERS];


int PropRef[MAXTF2PLAYERS] = {INVALID_ENT_REFERENCE, ...};
Handle PropTimer[MAXTF2PLAYERS];

bool HasWallHit[MAXTF2PLAYERS];
int WallHits[MAXTF2PLAYERS];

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

float NoclipUntil[MAXTF2PLAYERS];	// 0.0 when the boss can't fly through walls
float NoclipFree[MAXTF2PLAYERS][3];
float NoclipOldSpeed;	// 0.0 when the server has its own settings
float NoclipOldAccelerate;

float ScrambleUntil[MAXTF2PLAYERS];
float ScrambleChance[MAXTF2PLAYERS];

bool HasBhop[MAXTF2PLAYERS];
float BhopSpeed[MAXTF2PLAYERS];	// Speed in the air, 0.0 when it was used up
bool BhopJumped[MAXTF2PLAYERS];

enum struct BlackHole
{
	int Boss;
	int Life;
	float Until;
	float Pos[3];
	float Radius;
	float Force;
	float Damage;
}
ArrayList BlackHoles;
Handle BlackHoleTimer;
bool AnyBlackHole;	// If any boss had them since the map started

// What to do when a projectile of "rage_projectiles" hits or ends
int ShotRef[2049];
float ShotStun[2049];
float ShotBlast[2049];
float ShotRadius[2049];
float ShotBuildings[2049];
int ShotLow[2049];
int ShotHigh[2049];

char BeamAbility[MAXTF2PLAYERS][64];
float BeamAt[MAXTF2PLAYERS];	// Next hit, 0.0 when there is no beam
float BeamUntil[MAXTF2PLAYERS];
bool BeamStarted[MAXTF2PLAYERS];
float BeamAngles[MAXTF2PLAYERS][3];

float CharmUntil[MAXTF2PLAYERS];
int CharmBy[MAXTF2PLAYERS];	// Userid of the boss
bool CharmWalk[MAXTF2PLAYERS];
bool CharmFree[MAXTF2PLAYERS];

bool Disguised[MAXTF2PLAYERS];
Handle DisarmTimer[MAXTF2PLAYERS];
bool HasSkin[MAXTF2PLAYERS];
Handle SkinTimer[MAXTF2PLAYERS];
bool Stomps[MAXTF2PLAYERS];
bool HasSteady[MAXTF2PLAYERS];

public Plugin myinfo =
{
	name		=	"Freak Fortress 2: Rewrite - Basic Abilities",
	author		=	"Autismobox",
	description	=	"Small parts to build abilities with",
	version		=	PLUGIN_VERSION,
	url			=	"https://github.com/Autismobox-TF2/Freak-Fortress-2-Rewrite"
}

public void OnPluginStart()
{
	GameData gamedata = new GameData("ff2");
	
	StartPrepSDKCall(SDKCall_Player);
	PrepSDKCall_SetFromConf(gamedata, SDKConf_Virtual, "CTFPlayer::GiveNamedItem");
	PrepSDKCall_AddParameter(SDKType_String, SDKPass_Pointer);
	PrepSDKCall_AddParameter(SDKType_PlainOldData, SDKPass_ByValue);
	#if SOURCEMOD_V_MINOR >= 13
	PrepSDKCall_AddParameter(SDKType_Address, SDKPass_Plain);
	#else
	PrepSDKCall_AddParameter(SDKType_PlainOldData, SDKPass_Plain);
	#endif
	PrepSDKCall_AddParameter(SDKType_PlainOldData, SDKPass_ByValue);
	PrepSDKCall_SetReturnInfo(SDKType_CBaseEntity, SDKPass_Pointer);
	SDKGiveNamedItem = EndPrepSDKCall();
	if(!SDKGiveNamedItem)
		LogError("[Gamedata] Could not find CTFPlayer::GiveNamedItem");
	
	StartPrepSDKCall(SDKCall_Player);
	PrepSDKCall_SetFromConf(gamedata, SDKConf_Signature, "CTFPlayer::TeamFortress_SetSpeed");
	SDKSetSpeed = EndPrepSDKCall();
	if(!SDKSetSpeed)
		LogError("[Gamedata] Could not find CTFPlayer::TeamFortress_SetSpeed");
	
	delete gamedata;
	
	SyncHud = CreateHudSynchronizer();
	SyncText = CreateHudSynchronizer();
	SyncDelay = CreateHudSynchronizer();
	SyncButtons = CreateHudSynchronizer();
	SyncButtonsRed = CreateHudSynchronizer();
	
	HookEvent("player_death", OnPlayerDeath);
	HookEvent("player_death", OnKillIcon, EventHookMode_Pre);
	HookEvent("object_destroyed", OnKillIcon, EventHookMode_Pre);
	HookEvent("object_deflected", OnAirblast);
	HookEvent("teamplay_round_start", OnRoundStart, EventHookMode_PostNoCopy);
	HookEvent("arena_round_start", OnArenaStart, EventHookMode_PostNoCopy);
	AddNormalSoundHook(OnFootstep);
	
	TF2Tools_PluginStart();
	AttributeUses = new StringMap();
	AttributeBefore = new StringMap();
	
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
			ReleaseHold(client);
			UndoChanges(client);
			StopConditions(client);
			EndClimb(client);
			EndTouch(client);
			EndNoclip(client);
			SwitchBack(client);
			NormalGravity(client);
			if(GetSpecialScale(client) != 1.0)
				SetEntPropFloat(client, Prop_Send, "m_flModelScale", 1.0);
			
			if(GetSpecialGravity(client) != 1.0)
				SetEntityGravity(client, 1.0);
			
			if(HasSpecialColor(client))
				SetColor(client, 255, 255, 255, 255);
		}
	}
	
	EndFog();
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
	LightningSprite = PrecacheModel("materials/sprites/lgtning.vmt");
}

public void OnMapEnd()
{
	MusicBy = 0;
	delete MusicTimer;
	delete FogTimer;
	delete AbductBeams;
	delete AbductTimer;
	delete BlackHoles;
	delete BlackHoleTimer;
	AnyBlackHole = false;
	RestoreNoclipSpeed();
	FogBy = 0;
	FogRef = INVALID_ENT_REFERENCE;
	
	for(int client = 1; client <= MaxClients; client++)
	{
		delete HoldTimer[client];
		ForgetChanges(client);
		ConditionsOn[client] = false;
		FogOn[client] = false;
		TouchUntil[client] = 0.0;
		ShieldUntil[client] = 0.0;
		MoveState[client] = Move_None;
		AttackUntil[client] = 0.0;
		ScrambleUntil[client] = 0.0;
		NoclipUntil[client] = 0.0;
		SwitchedBy[client] = 0;
		Abducted[client] = false;
		CharmUntil[client] = 0.0;
		Disguised[client] = false;
		HasSkin[client] = false;
		delete SkinTimer[client];
		delete DisarmTimer[client];
		delete SwitchTimer[client];
		delete WeightlessTimer[client];
	}
}

public void OnClientPutInServer(int client)
{
	SDKHook(client, SDKHook_OnTakeDamage, PlayerTakeDamage);
	SDKHook(client, SDKHook_OnTakeDamageAlivePost, PlayerTookDamage);
	SDKHook(client, SDKHook_WeaponCanSwitchTo, PlayerSwitchWeapon);
	BlockedUntil[client] = 0.0;
	SDKHook(client, SDKHook_OnTakeDamagePost, PlayerTakeDamagePost);
}

public void OnClientDisconnect(int client)
{
	RemoveProp(client);
	delete HoldTimer[client];
	ForgetChanges(client);
	ConditionsOn[client] = false;
	FogOn[client] = false;
	TouchUntil[client] = 0.0;
	ShieldUntil[client] = 0.0;
	MoveState[client] = Move_None;
	AttackUntil[client] = 0.0;
	LivesUsed[client] = 0;
	MarkersLeft[client] = 0;
	ScrambleUntil[client] = 0.0;
	NoclipUntil[client] = 0.0;
	SwitchedBy[client] = 0;
	Abducted[client] = false;
	CharmUntil[client] = 0.0;
	Disguised[client] = false;
	HasSkin[client] = false;
	delete SkinTimer[client];
	delete DisarmTimer[client];
	delete SwitchTimer[client];
	delete WeightlessTimer[client];
}

public void FF2R_OnBossCreated(int client, BossData cfg, bool setup)
{
	HasHudText[client] = cfg.GetAbility("special_hud_text").IsMyPlugin();
	HudTextAt[client] = 0.0;
	
	HasSpecialSpeed[client] = cfg.GetAbility("special_speed").IsMyPlugin();
	if(HasSpecialSpeed[client])
		HookSpeed(client);
	
	StopConditions(client);
	HasConditions[client] = cfg.GetAbility("special_condition").IsMyPlugin();
	ConditionsReadyAt[client] = 0.0;
	
	if(setup)
	{
		PlayersLeftDone[client] = false;
		LivesDelays[client] = 0;
	}
	
	RoundState state = GameRules_GetRoundState();
	if(!setup && StartedLife[client] != BossLife[client] && (state == RoundState_RoundRunning || state == RoundState_Stalemate))
		StartSlots(client, cfg);
	
	FindImmune(client, cfg.GetAbility("special_immune"));
	
	FindButtons(client, cfg);
	
	HasFlap[client] = cfg.GetAbility("special_flap").IsMyPlugin();
	FlapAt[client] = 0.0;
	
	HasHazard[client] = cfg.GetAbility("special_hazard").IsMyPlugin();
	HazardReadyAt[client] = 0.0;
	HasDamageLimit[client] = cfg.GetAbility("special_damage_limit").IsMyPlugin();
	HasSteady[client] = cfg.GetAbility("special_steady").IsMyPlugin();
	Stomps[client] = cfg.GetAbility("special_footsteps").IsMyPlugin();
	if(cfg.GetAbility("special_black_hole").IsMyPlugin())
		AnyBlackHole = true;
	
	EndClimb(client);
	HasClimb[client] = cfg.GetAbility("special_climb").IsMyPlugin();
	HasWallHit[client] = cfg.GetAbility("special_wall_hit").IsMyPlugin();
	HasSwing[client] = cfg.GetAbility("special_swing").IsMyPlugin();
	SwingReadyAt[client] = 0.0;
	HasRageRegen[client] = cfg.GetAbility("special_rage_regen").IsMyPlugin();
	HasDrainBeam[client] = cfg.GetAbility("special_drain_beam").IsMyPlugin();
	DrainAt[client] = 0.0;
	if(setup)
		RegenFast[client] = false;
	FindHits(client, cfg);
	HasBhop[client] = cfg.GetAbility("special_bhop").IsMyPlugin();
	ClimbReadyAt[client] = 0.0;
	
	HasGlide[client] = cfg.GetAbility("special_glide").IsMyPlugin();
	GlideSince[client] = 0.0;
	GlideReadyAt[client] = 0.0;
	
	if(!ScaleBy[client] && GetSpecialScale(client) != 1.0)
		SetEntPropFloat(client, Prop_Send, "m_flModelScale", GetSpecialScale(client));
	
	if(!GravityBy[client] && GetSpecialGravity(client) != 1.0)
		SetEntityGravity(client, GetSpecialGravity(client));
}

public void FF2R_OnBossEquipped(int client, bool weapons)
{
	if(!ScaleBy[client] && GetSpecialScale(client) != 1.0)
		SetEntPropFloat(client, Prop_Send, "m_flModelScale", GetSpecialScale(client));
	
	if(!GravityBy[client] && GetSpecialGravity(client) != 1.0)
		SetEntityGravity(client, GetSpecialGravity(client));
	
	if(weapons && !ColorBy[client])
		RequestFrame(Frame_SpecialColor, GetClientUserId(client));
	
	if(weapons && HasConditions[client])
	{
		char buffer[256];
		if(FF2R_GetBossData(client).GetAbility("special_condition").GetString("start", buffer, sizeof(buffer)))
			AddConditions(client, buffer, client);
	}
}

public void FF2R_OnBossRemoved(int client)
{
	StopConditions(client);
	EndMove(client);
	EndTouch(client);
	EndShield(client);
	EndMusic(client);
	ButtonCount[client] = 0;
	AttackUntil[client] = 0.0;
	HasConditions[client] = false;
	
	if(HasSpecialColor(client))
		SetColor(client, 255, 255, 255, 255);
	
	if(FogBy == client)
		EndFog();
	BossLife[client]++;
	HasHudText[client] = false;
	EndClimb(client);
	HasClimb[client] = false;
	HasWallHit[client] = false;
	HasSwing[client] = false;
	HasRageRegen[client] = false;
	HasDrainBeam[client] = false;
	EndGrab(client);
	HitCount[client] = 0;
	HasBhop[client] = false;
	EndNoclip(client);
	HasHazard[client] = false;
	HasDamageLimit[client] = false;
	HasSteady[client] = false;
	Stomps[client] = false;
	UndoSkin(client);
	if(GetSpecialGravity(client) != 1.0)
		SetEntityGravity(client, 1.0);
	HasGlide[client] = false;
	HasFlap[client] = false;
	ImmuneCount[client] = 0;
	HidesOutline[client] = false;
	HasSpecialSpeed[client] = false;
	ReleaseHold(client);
	
	NextHitUntil[client] = 0.0;
	BeamAt[client] = 0.0;
	
	if(GetSpecialScale(client) != 1.0)
		SetEntPropFloat(client, Prop_Send, "m_flModelScale", 1.0);
	
	if(GetSpecialGravity(client) != 1.0)
		SetEntityGravity(client, 1.0);
	
	for(int target = 1; target <= MaxClients; target++)
	{
		if(!IsClientInGame(target))
			continue;
		
		if(SpeedBy[target] == client || target == client)
			UndoSpeed(target);
		
		if(ModelBy[target] == client || target == client)
			UndoModel(target);
		
		if(target != client && ClassBy[target] == client)
			UndoClass(target);
		
		if(OutlineBy[target] == client || target == client)
			UndoOutline(target);
		
		if(ScaleBy[target] == client || target == client)
			UndoScale(target, target == client);
		
		if(GravityBy[target] == client || target == client)
			UndoGravity(target, target == client);
		
		if(ColorBy[target] == client || target == client)
			UndoColor(target, target == client);
		
		if(DizzyBy[target] == client || target == client)
			UndoDizzy(target);
		
		if(SwitchedBy[target] == client)
			SwitchBack(target);
	}
}

public void FF2R_OnAbility(int client, const char[] ability, AbilityData cfg)
{
	if(!StrContains(ability, "rage_target_class", false))
	{
		if(cfg.GetBool("closest", false))
		{
			int closest = GetClosestEnemy(client);
			if(!closest)
				return;
			
			SetTarget(client, closest);
		}
		
		int target = GetClientOfUserId(FF2R_GetBossData(client).GetInt("target userid"));	// Also one that just died
		if(target && IsClientInGame(target) && cfg.GetFloat("readyat") <= GetGameTime())
		{
			cfg.SetFloat("readyat", GetGameTime() + cfg.GetFloat("cooldown"));

			char name[16];
			TF2Tools_GetClassName(TF2_GetPlayerClass(target), name, sizeof(name));
			DoSlots(client, cfg, name, name);
		}
	}
	else if(!StrContains(ability, "rage_target_aim", false))
	{
		Rage_TargetAim(client, cfg);
	}
	else if(!StrContains(ability, "rage_shuffle", false))
	{
		Rage_Shuffle(client, cfg);
	}
	else if(!StrContains(ability, "rage_meters", false))
	{
		Rage_Meters(client, cfg);
	}
	else if(!StrContains(ability, "rage_steal_conditions", false))
	{
		Rage_StealConditions(client, cfg);
	}
	else if(!StrContains(ability, "rage_target_near", false))
	{
		Rage_TargetNear(client, cfg);
	}
	else if(!StrContains(ability, "rage_target_swap", false))
	{
		int target = GetTarget(client);
		if(target)
			SwapPlaces(client, target);
	}
	else if(!StrContains(ability, "rage_target_copy_weapons", false))
	{
		int target = GetTarget(client);
		if(target)
			CopyWeapons(client, target, cfg);
	}
	else if(!StrContains(ability, "rage_target_boss", false))
	{
		int target = GetTarget(client);
		if(target)
			Rage_TargetBoss(client, target, ability, cfg);
	}
	else if(!StrContains(ability, "rage_target_sound", false))
	{
		int target = GetTarget(client);
		if(target)
		{
			char slot[12];
			IntToString(cfg.GetInt("slot"), slot, sizeof(slot));
			
			int count = cfg.GetInt("count", 1);
			for(int i; i < count; i++)
			{
				FF2R_EmitBossSoundToAll("sound_target", client, slot, target, _, SNDLEVEL_TRAFFIC);
			}
		}
	}
	else if(!StrContains(ability, "rage_hold", false))
	{
		Rage_Hold(client, cfg);
	}
	else if(!StrContains(ability, "rage_condition", false))
	{
		Rage_Condition(client, cfg);
	}
	else if(!StrContains(ability, "rage_speed", false))
	{
		Rage_Speed(client, cfg);
	}
	else if(!StrContains(ability, "rage_button_uses", false))
	{
		Rage_ButtonUses(client, cfg);
	}
	else if(!StrContains(ability, "rage_chain", false))
	{
		Rage_Chain(client, cfg);
	}
	else if(!StrContains(ability, "rage_grab", false))
	{
		Rage_Grab(client, ability, cfg);
	}
	else if(!StrContains(ability, "rage_damage", false))
	{
		Rage_Damage(client, ability, cfg);
	}
	else if(!StrContains(ability, "rage_text", false))
	{
		Rage_Text(client, cfg);
	}
	else if(!StrContains(ability, "rage_music", false))
	{
		Rage_Music(client, ability, cfg);
	}
	else if(!StrContains(ability, "rage_heal", false))
	{
		if(StartRepeat(client, ability, cfg))
			DoHeal(client, cfg);
	}
	else if(!StrContains(ability, "rage_shield", false))
	{
		Rage_Shield(client, ability, cfg);
	}
	else if(!StrContains(ability, "rage_ammo", false))
	{
		Rage_Ammo(client, cfg);
	}
	else if(!StrContains(ability, "rage_attributes", false))
	{
		Rage_Attributes(client, cfg);
	}
	else if(!StrContains(ability, "rage_check", false))
	{
		Rage_Check(client, cfg);
	}
	else if(!StrContains(ability, "rage_charge", false))
	{
		BossData boss = FF2R_GetBossData(client);
		float rage = boss.GetFloat("charge0") + cfg.GetFloat("amount", 10.0);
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
	else if(!StrContains(ability, "rage_strike", false))
	{
		Rage_Strike(client, ability, cfg);
	}
	else if(!StrContains(ability, "rage_dizzy", false))
	{
		Rage_Dizzy(client, cfg);
	}
	else if(!StrContains(ability, "rage_touch", false))
	{
		Rage_Touch(client, ability, cfg);
	}
	else if(!StrContains(ability, "rage_lunge", false))
	{
		Rage_Lunge(client, ability, cfg);
	}
	else if(!StrContains(ability, "rage_attack", false))
	{
		AttackUntil[client] = GetGameTime() + cfg.GetFloat("duration", 8.0);
		AttackAlternate[client] = cfg.GetBool("alternate", true);
		AttackLast[client] = 0.0;
	}
	else if(!StrContains(ability, "rage_slam", false))
	{
		Rage_Slam(client, ability, cfg);
	}
	else if(!StrContains(ability, "rage_color", false))
	{
		Rage_Color(client, cfg);
	}
	else if(!StrContains(ability, "rage_fog", false))
	{
		Rage_Fog(client, cfg);
	}
	else if(!StrContains(ability, "rage_taunt", false))
	{
		Rage_Taunt(client, ability, cfg);
	}
	else if(!StrContains(ability, "rage_command", false))
	{
		Rage_Command(client, cfg);
	}
	else if(!StrContains(ability, "rage_model", false))
	{
		Rage_Model(client, ability, cfg);
	}
	else if(!StrContains(ability, "rage_class", false))
	{
		char buffer[16];
		cfg.GetString("class", buffer, sizeof(buffer));
		TFClassType class = TF2_GetClass(buffer);
		if(class == TFClass_Unknown)
		{
			LogError("[Boss] rage_class has no class called '%s'", buffer);
		}
		else
		{
			Rage_Class(client, class, cfg);
		}
	}
	else if(!StrContains(ability, "rage_scale", false))
	{
		Rage_Scale(client, cfg);
	}
	else if(!StrContains(ability, "rage_gravity", false))
	{
		Rage_Gravity(client, cfg);
	}
	else if(!StrContains(ability, "rage_next_hit", false))
	{
		strcopy(NextHitAbility[client], sizeof(NextHitAbility[]), ability);
		if(!NextHitUntil[client] || NextHitUntil[client] < GetGameTime() || !cfg.GetBool("add"))
			NextHitsLeft[client] = 0;
		
		NextHitsLeft[client] += cfg.GetInt("hits", 1);
		float duration = cfg.GetFloat("duration", 10.0);
		NextHitUntil[client] = duration > 0.0 ? GetGameTime() + duration : 999999999.0;
	}
	else if(!StrContains(ability, "rage_block_weapon", false))
	{
		Rage_BlockWeapon(client, cfg);
	}
	else if(!StrContains(ability, "rage_outline", false))
	{
		Rage_Outline(client, cfg);
	}
	else if(!StrContains(ability, "rage_particle", false))
	{
		Rage_Particle(client, cfg);
	}
	else if(!StrContains(ability, "rage_sequence", false))
	{
		Rage_Sequence(client, cfg);
	}
	else if(!StrContains(ability, "rage_delay", false))
	{
		Rage_Delay(client, ability, cfg);
	}
	else if(!StrContains(ability, "rage_switch_team", false))
	{
		Rage_SwitchTeam(client, cfg);
	}
	else if(!StrContains(ability, "rage_pull", false))
	{
		Rage_Pull(client, cfg);
	}
	else if(!StrContains(ability, "rage_abduct", false))
	{
		Rage_Abduct(client, ability, cfg);
	}
	else if(!StrContains(ability, "rage_bombs", false))
	{
		Rage_Bombs(client, ability, cfg);
	}
	else if(!StrContains(ability, "rage_noclip", false))
	{
		Rage_Noclip(client, cfg);
	}
	else if(!StrContains(ability, "rage_scramble", false))
	{
		Rage_Scramble(client, cfg);
	}
	else if(!StrContains(ability, "rage_projectiles", false))
	{
		Rage_Projectiles(client, ability, cfg);
	}
	else if(!StrContains(ability, "rage_beam", false))
	{
		Rage_Beam(client, ability, cfg);
	}
	else if(!StrContains(ability, "rage_disguise", false))
	{
		Rage_Disguise(client, ability, cfg);
	}
	else if(!StrContains(ability, "rage_disarm", false))
	{
		Rage_Disarm(client, cfg);
	}
	else if(!StrContains(ability, "rage_charm", false))
	{
		Rage_Charm(client, cfg);
	}
	else if(!StrContains(ability, "rage_skin", false))
	{
		Rage_Skin(client, cfg);
	}
	else if(!StrContains(ability, "rage_revive_boss", false))
	{
		Rage_ReviveBoss(client, cfg);
	}
	else if(!StrContains(ability, "rage_lives", false))
	{
		Rage_Lives(client, ability, cfg);
	}
	else if(!StrContains(ability, "rage_prop", false))
	{
		Rage_Prop(client, ability, cfg);
	}
	else if(!StrContains(ability, "rage_trap", false))
	{
		Rage_Trap(client, ability, cfg);
	}
	else if(!StrContains(ability, "rage_restore_loadout", false))
	{
		TF2Tools_RemoveCondition(client, TFCond_Cloaked);
		TF2Tools_RemoveCondition(client, TFCond_Zoomed);
		TF2Tools_RemoveCondition(client, TFCond_Slowed);
		FF2R_EquipBoss(client);
	}
}

public Action OnPlayerRunCmd(int client, int &buttons, int &impulse, float vel[3], float angles[3])
{
	if(CharmUntil[client] && Charmed(client, buttons, vel, angles))
		return Plugin_Changed;
	
	if(ScrambleUntil[client])
	{
		if(GetGameTime() > ScrambleUntil[client] || !IsPlayerAlive(client))
			ScrambleUntil[client] = 0.0;
		else if(GetURandomFloat() < ScrambleChance[client])
			return Plugin_Handled;
	}
	
	bool changed = AttackUntil[client] && AttackAlone(client, buttons);
	
	if(HasBhop[client] && Bhop(client, buttons))
		changed = true;
	
	if(HasClimb[client] && Climb(client, buttons))
		changed = true;
	
	if(HasSwing[client] && (buttons & IN_ATTACK) && !CanSwing(client))
	{
		buttons &= ~IN_ATTACK;
		changed = true;
	}
	
	return changed ? Plugin_Changed : Plugin_Continue;
}

public void OnPlayerRunCmdPost(int client, int buttons)
{
	if(BeamAt[client] && GetGameTime() >= BeamAt[client])
		Beam(client);
	
	if(HasConditions[client])
		HoldConditions(client, buttons);
	
	for(int i; i < ImmuneCount[client]; i++)
	{
		if(TF2_IsPlayerInCondition(client, Immune[client][i]) && (ImmuneWhile[client] < 0 || TF2_IsPlayerInCondition(client, view_as<TFCond>(ImmuneWhile[client]))))
			TF2Tools_RemoveCondition(client, Immune[client][i]);
	}
	
	if(HidesOutline[client] && GetEntProp(client, Prop_Send, "m_bGlowEnabled"))
		SetEntProp(client, Prop_Send, "m_bGlowEnabled", false);
	
	if(ButtonCount[client])
		CheckButtons(client, buttons);
	
	if(MoveState[client])
		CheckMove(client);
	
	if(TouchUntil[client])
		CheckTouch(client);
	
	if(NoclipUntil[client])
		CheckNoclip(client);
	
	if(ShieldUntil[client] && GetGameTime() > ShieldUntil[client])
		FinishShield(client);
	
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
	
	if(HasFlap[client] && (buttons & IN_JUMP))
		Flap(client);
	
	if(HasRageRegen[client])
		RageRegen(client);
	
	if(HasDrainBeam[client] && (buttons & IN_ATTACK) && GetGameTime() >= DrainAt[client])
		DrainBeam(client);
	
	if(GrabAbility[client][0])
		CheckGrab(client, buttons);
	
	if(HasGlide[client])
		Glide(client, buttons);
	
	if(HasHudText[client] && !(buttons & IN_SCORE) && IsPlayerAlive(client))
		DrawHudText(client);
}

// Presses the button whenever the weapon is ready, so other uses of the button are not in the way
bool AttackAlone(int client, int &buttons)
{
	float time = GetGameTime();
	if(time > AttackUntil[client] || !IsPlayerAlive(client))
	{
		AttackUntil[client] = 0.0;
		return false;
	}
	
	int weapon = GetEntPropEnt(client, Prop_Send, "m_hActiveWeapon");
	if(weapon == -1)
		return false;
	
	float next = GetEntPropFloat(weapon, Prop_Send, "m_flNextPrimaryAttack");
	if(next > AttackLast[client])
	{
		AttackSecond[client] = !AttackSecond[client];
		AttackLast[client] = next;
	}
	
	if(time < next)
		return false;
	
	char classname[36];
	GetEntityClassname(weapon, classname, sizeof(classname));
	buttons |= (AttackAlternate[client] && AttackSecond[client] && StrEqual(classname, "tf_weapon_fists")) ? IN_ATTACK2 : IN_ATTACK;
	return true;
}

void Rage_Text(int client, ConfigData cfg)
{
	int players[MAXTF2PLAYERS];
	for(int group; group < Group_MAX; group++)
	{
		if(!cfg.GetBool(GroupNames[group], group != Group_Target))
			continue;
		
		int count = GetGroup(client, group, cfg, players);
		for(int i; i < count; i++)
		{
			ShowText(client, players[i], cfg);
		}
	}
	
	if(!cfg.GetBool("dead", true))
		return;
	
	for(int target = 1; target <= MaxClients; target++)
	{
		if(target != client && IsClientInGame(target) && !IsPlayerAlive(target))
			ShowText(client, target, cfg);
	}
}

void ShowText(int client, int target, ConfigData cfg)
{
	if(IsFakeClient(target))
		return;
	
	char lang[8], key[16], text[256], type[8], name[64];
	GetLanguageInfo(GetClientLanguage(target), lang, sizeof(lang));
	FormatEx(key, sizeof(key), "text_%s", lang);
	if(!cfg.GetString(key, text, sizeof(text)) && !cfg.GetString("text", text, sizeof(text)) && !cfg.GetString("text_en", text, sizeof(text)))
		return;
	
	GetClientName(client, name, sizeof(name));
	ReplaceString(text, sizeof(text), "{boss}", name, false);
	int other = GetTarget(client);
	if(other)
	{
		GetClientName(other, name, sizeof(name));
		ReplaceString(text, sizeof(text), "{target}", name, false);
	}
	
	cfg.GetString("type", type, sizeof(type), "hud");
	if(StrEqual(type, "chat", false))
	{
		CPrintToChat(target, "%s", text);
		return;
	}
	
	ReplaceString(text, sizeof(text), "\\n", "\n");
	if(StrEqual(type, "center", false))
	{
		PrintCenterText(target, "%s", text);
	}
	else if(StrEqual(type, "hint", false))
	{
		PrintHintText(target, "%s", text);
	}
	else
	{
		int color[4] = {255, 255, 255, 255};
		GetColor(cfg, color);
		SetHudTextParams(cfg.GetFloat("x", -1.0), cfg.GetFloat("y", 0.3), cfg.GetFloat("duration", 5.0), color[0], color[1], color[2], color[3], _, _, 0.1, 0.5);
		ShowSyncHudText(target, SyncText, "%s", text);
	}
}

void DrawHudText(int client)
{
	float time = GetEngineTime();
	if(HudTextAt[client] > time || !FF2R_GetClientHud(client))
		return;
	
	HudTextAt[client] = time + 0.2;
	
	BossData boss = FF2R_GetBossData(client);
	if(!boss)
		return;
	
	AbilityData cfg = boss.GetAbility("special_hud_text");
	if(!cfg)
		return;
	
	char lang[8], key[16], text[256];
	GetLanguageInfo(GetClientLanguage(client), lang, sizeof(lang));
	FormatEx(key, sizeof(key), "text_%s", lang);
	if(!cfg.GetString(key, text, sizeof(text)) && !cfg.GetString("text", text, sizeof(text)))
		cfg.GetString("text_en", text, sizeof(text));
	
	SetHudTextParams(cfg.GetFloat("x", -1.0), cfg.GetFloat("y", 0.78), 0.35, cfg.GetInt("red", 255), cfg.GetInt("green", 255), cfg.GetInt("blue", 255), 255, _, _, 0.01, 0.5);
	ShowSyncHudText(client, SyncHud, "%s", text);
}

void OnPlayerDeath(Event event, const char[] name, bool dontBroadcast)
{
	int client = GetClientOfUserId(event.GetInt("userid"));
	if(client && !(event.GetInt("death_flags") & TF_DEATHFLAG_DEADRINGER))
	{
		ReleaseHold(client);
		UndoChanges(client);
		EndTouch(client);
		EndShield(client);
		EndNoclip(client);
		SwitchBack(client);
		NormalGravity(client);
		RemoveProp(client);
		CharmUntil[client] = 0.0;
		delete DisarmTimer[client];
		int attacker = GetClientOfUserId(event.GetInt("attacker"));
		if(attacker && attacker != client)
			ChangeRagdoll(attacker, client);
		
		DropReviveMarker(client);
		StartRespawn(client);
	}
}

void OnRoundStart(Event event, const char[] name, bool dontBroadcast)
{
	for(int client = 1; client <= MaxClients; client++)
	{
		LivesUsed[client] = 0;
		MarkersLeft[client] = 0;
		PlayersLeftDone[client] = false;
	}
}

public void FF2R_OnAliveChanged2(const int[] alive, const int[] total, int teams)
{
	RoundState state = GameRules_GetRoundState();
	if(state != RoundState_RoundRunning && state != RoundState_Stalemate)
		return;
	
	for(int client = 1; client <= MaxClients; client++)
	{
		if(PlayersLeftDone[client] || !IsClientInGame(client) || !IsPlayerAlive(client))
			continue;
		
		BossData boss = FF2R_GetBossData(client);
		if(!boss)
			continue;
		
		AbilityData cfg = boss.GetAbility("special_players_left");
		if(!cfg.IsMyPlugin())
			continue;
		
		int count;
		int team = GetClientTeam(client);
		for(int i = TFTeam_Spectator + 1; i < teams; i++)
		{
			if(i != team)
				count += alive[i];
		}
		
		if(count > 0 && count <= cfg.GetInt("players", 3))
		{
			PlayersLeftDone[client] = !cfg.GetBool("repeat", false);
			DoSlots(client, cfg, "low", "high");
		}
	}
}

public Action FF2R_OnMusicStart(int client, FF2RMusicInfo info)
{
	// Music for the end of the round stays
	RoundState state = GameRules_GetRoundState();
	if(!MusicBy || (state != RoundState_RoundRunning && state != RoundState_Stalemate))
		return Plugin_Continue;
	
	info = Music;
	return Plugin_Changed;
}

void Rage_TargetNear(int client, ConfigData cfg)
{
	int players[MAXTF2PLAYERS];
	int count = GetGroup(client, Group_Enemies, cfg, players);
	if(!count)
	{
		DoSlots(client, cfg, "miss_low", "miss_high");
		return;
	}
	
	bool random = cfg.GetBool("random", false);
	float pos1[3], pos2[3];
	GetClientAbsOrigin(client, pos1);
	
	for(int left = cfg.GetInt("count", 1); left > 0 && count > 0; left--)
	{
		int best;
		if(random)
		{
			best = GetURandomInt() % count;
		}
		else
		{
			float nearest;
			for(int i; i < count; i++)
			{
				GetClientAbsOrigin(players[i], pos2);
				float distance = GetVectorDistance(pos1, pos2);
				if(!i || distance < nearest)
				{
					best = i;
					nearest = distance;
				}
			}
		}
		
		int target = players[best];
		players[best] = players[--count];
		if(!IsPlayerAlive(target))	// What the slots did to another one can kill too
			continue;
		
		SetTarget(client, target);
		DoSlots(client, cfg, "low", "high");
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
	int target = GetTarget(client);
	if(!target || !IsPlayerAlive(target))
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

void Rage_TargetAim(int client, ConfigData cfg)
{
	int target = Aim_GetTarget(client, cfg.GetFloat("distance", 10000.0), cfg.GetFloat("width", 20.0), cfg.GetBool("friendly") ? -1 : GetClientTeam(client));
	if(target)
	{
		SetTarget(client, target);
		DoSlots(client, cfg, "low", "high");
	}
	else
	{
		SetTarget(client, 0);
		DoSlots(client, cfg, "miss_low", "miss_high");
	}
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

void CopyWeapons(int client, int target, ConfigData cfg)
{
	if(!SDKGiveNamedItem)
		return;
	
	bool melee = cfg.GetBool("melee");
	TFClassType class = TF2_GetPlayerClass(target);
	bool skipTools = class == TFClass_Engineer && !cfg.GetBool("tools");
	
	// Leave the old class's effects behind before its weapons are gone
	TF2Tools_RemoveCondition(client, TFCond_Cloaked);
	TF2Tools_RemoveCondition(client, TFCond_Zoomed);
	TF2Tools_RemoveCondition(client, TFCond_Slowed);
	
	for(int slot = TFWeaponSlot_Primary; slot <= TFWeaponSlot_Item2; slot++)
	{
		if(slot != TFWeaponSlot_Melee || melee)
			TF2Tools_RemoveWeaponSlot(client, slot);
	}
	
	int entity = MaxClients + 1;
	while((entity = FindEntityByClassname(entity, "tf_wearable*")) != -1)
	{
		if(GetEntPropEnt(entity, Prop_Send, "m_hOwnerEntity") == client && IsWeaponWearable(entity))
			TF2Tools_RemoveWearable(client, entity);
	}
	
	if(cfg.GetBool("class", true))
	{
		TF2_SetPlayerClass(client, class, _, false);
		FF2R_UpdateBossAttributes(client);
	}
	
	int active = -1;
	for(int slot = TFWeaponSlot_Item2; slot >= TFWeaponSlot_Primary; slot--)
	{
		if((slot == TFWeaponSlot_Melee && !melee) || (skipTools && slot > TFWeaponSlot_Melee))
			continue;
		
		int weapon = GetPlayerWeaponSlot(target, slot);
		if(weapon == -1)
			continue;
		
		entity = CopyItem(client, weapon, class);
		if(entity == -1)
			continue;
		
		EquipPlayerWeapon(client, entity);
		
		if(HasEntProp(entity, Prop_Send, "m_iSpellCharges"))
		{
			SetEntProp(entity, Prop_Send, "m_iSpellCharges", GetEntProp(weapon, Prop_Send, "m_iSpellCharges"));
			SetEntProp(entity, Prop_Send, "m_iSelectedSpellIndex", GetEntProp(weapon, Prop_Send, "m_iSelectedSpellIndex"));
		}
		
		int ammo = GetEntProp(entity, Prop_Send, "m_iPrimaryAmmoType");
		if(ammo != -1)
		{
			// The boss can still have ammo of its old class, which may be over the new limit
			SetEntProp(client, Prop_Send, "m_iAmmo", 0, _, ammo);
			GivePlayerAmmo(client, 9999, ammo, true);
		}
		
		if(slot <= TFWeaponSlot_Melee)
			active = entity;
	}
	
	// Shields and boots
	entity = MaxClients + 1;
	while((entity = FindEntityByClassname(entity, "tf_wearable*")) != -1)
	{
		if(GetEntPropEnt(entity, Prop_Send, "m_hOwnerEntity") == target && IsWeaponWearable(entity))
		{
			int wearable = CopyItem(client, entity, class);
			if(wearable != -1)
				EquipWearable(client, wearable);
		}
	}
	
	if(active == -1)
		active = GetPlayerWeaponSlot(client, TFWeaponSlot_Melee);
	
	if(active != -1)
		SetEntPropEnt(client, Prop_Send, "m_hActiveWeapon", active);
	
	float time = GetGameTime() + cfg.GetFloat("delay", 1.0);
	SetEntPropFloat(client, Prop_Send, "m_flNextAttack", time);
	SetEntPropFloat(client, Prop_Send, "m_flStealthNextChangeTime", time);
}

// Gives the client a copy of a weapon or wearable, including its attributes
int CopyItem(int client, int item, TFClassType class)
{
	char classname[64], netclass[64];
	GetEntityClassname(item, classname, sizeof(classname));
	GetEntityNetClass(item, netclass, sizeof(netclass));
	
	int offset = FindSendPropInfo(netclass, "m_Item");
	if(offset < 1)
		return -1;
	
	bool sapper = class == TFClass_Spy && (StrEqual(classname, "tf_weapon_builder") || StrEqual(classname, "tf_weapon_sapper"));
	int entity = SDKCall(SDKGiveNamedItem, client, classname, sapper ? view_as<int>(TFObject_Sapper) : 0, GetEntityAddress(item) + view_as<Address>(offset), true);
	if(entity == -1)
		return -1;
	
	SetEntProp(entity, Prop_Send, "m_bValidatedAttachedEntity", true);
	return entity;
}

void EquipWearable(int client, int entity)
{
	static Handle call;
	if(!call)
	{
		GameData gamedata = new GameData("sm-tf2.games");
		StartPrepSDKCall(SDKCall_Player);
		PrepSDKCall_SetVirtual(gamedata.GetOffset("RemoveWearable") - 1);
		PrepSDKCall_AddParameter(SDKType_CBaseEntity, SDKPass_Pointer);
		call = EndPrepSDKCall();
		delete gamedata;
	}
	
	if(call)
		SDKCall(call, client, entity);
}

// If a wearable takes up a weapon slot, unlike a cosmetic
bool IsWeaponWearable(int entity)
{
	if(GetEntProp(entity, Prop_Send, "m_bDisguiseWearable"))
		return false;
	
	switch(GetEntProp(entity, Prop_Send, "m_iItemDefinitionIndex"))
	{
		case 57, 131, 133, 231, 405, 406, 444, 608, 642, 1099, 1144:
			return true;
	}
	return false;
}

void Rage_TargetBoss(int client, int target, const char[] ability, ConfigData cfg)
{
	if(!cfg.GetBool("allow bosses") && FF2R_GetBossData(target))
		return;
	
	ConfigData character = cfg.GetSection("character");
	if(!character)
	{
		LogError("[Boss] '%s' is missing 'character'", ability);
		return;
	}
	
	FF2R_SetClientMinion(target, cfg.GetBool("minion"));
	FF2R_CreateBoss(target, character, GetClientTeam(client));
}

void Rage_Sequence(int client, ConfigData cfg)
{
	char buffer[128], buffers[24][8];
	cfg.GetString("slots", buffer, sizeof(buffer));
	int count = ExplodeString(buffer, ";", buffers, sizeof(buffers), sizeof(buffers[]));
	
	int next = cfg.GetInt("next");
	if(next >= count)
		next = cfg.GetBool("repeat", true) ? 0 : count - 1;
	
	cfg.SetInt("next", next + 1);
	
	int slot = StringToInt(buffers[next]);
	FF2R_DoBossSlot(client, slot, slot);
}

void Rage_Delay(int client, const char[] ability, ConfigData cfg)
{
	// Counts uses, so an older wait can tell that a newer one replaced it
	int uses = cfg.GetInt("uses") + 1;
	cfg.SetInt("uses", uses);
	
	float delay = cfg.GetFloat("delay", 2.0) + cfg.GetFloat("add") * (uses - 1);
	
	char text[4];
	if(cfg.GetString("text", text, sizeof(text)))
		ShowDelay(client, uses, GetGameTime() + delay, ability);
	
	DataPack pack;
	CreateDataTimer(delay, Timer_Delay, pack, TIMER_FLAG_NO_MAPCHANGE);
	pack.WriteCell(GetClientUserId(client));
	pack.WriteCell(BossLife[client]);
	pack.WriteCell(uses);
	pack.WriteString(ability);
}

void ShowDelay(int client, int uses, float until, const char[] ability)
{
	DataPack pack;
	CreateDataTimer(0.2, Timer_ShowDelay, pack, TIMER_FLAG_NO_MAPCHANGE|TIMER_REPEAT);
	pack.WriteCell(GetClientUserId(client));
	pack.WriteCell(BossLife[client]);
	pack.WriteCell(uses);
	pack.WriteFloat(until);
	pack.WriteString(ability);
}

Action Timer_ShowDelay(Handle timer, DataPack pack)
{
	pack.Reset();
	int client = GetClientOfUserId(pack.ReadCell());
	if(!client || pack.ReadCell() != BossLife[client] || !IsPlayerAlive(client))
		return Plugin_Stop;
	
	int uses = pack.ReadCell();
	int left = RoundToCeil(pack.ReadFloat() - GetGameTime());
	char ability[64];
	pack.ReadString(ability, sizeof(ability));
	
	BossData boss = FF2R_GetBossData(client);
	AbilityData cfg;
	if(boss)
		cfg = boss.GetAbility(ability);
	
	if(!cfg || left <= 0 || cfg.GetInt("uses") != uses)
		return Plugin_Stop;
	
	char text[256], buffer[16];
	cfg.GetString("text", text, sizeof(text));
	IntToString(left, buffer, sizeof(buffer));
	ReplaceString(text, sizeof(text), "%d", buffer);
	FormatEx(buffer, sizeof(buffer), "%d:%02d", left / 60, left % 60);
	ReplaceString(text, sizeof(text), "%t", buffer);
	
	bool everyone = cfg.GetBool("everyone", false);
	SetHudTextParams(-1.0, 0.25, 0.35, left <= 30 ? 255 : 0, left > 10 ? 255 : 0, 0, 255, _, _, 0.01, 0.1);
	for(int target = 1; target <= MaxClients; target++)
	{
		if(target == client || (everyone && IsClientInGame(target)))
			ShowSyncHudText(target, SyncDelay, "%s", text);
	}
	return Plugin_Continue;
}

Action Timer_Delay(Handle timer, DataPack pack)
{
	pack.Reset();
	int client = GetClientOfUserId(pack.ReadCell());
	if(!client || pack.ReadCell() != BossLife[client] || !IsPlayerAlive(client))
		return Plugin_Continue;
	
	int uses = pack.ReadCell();
	char ability[64];
	pack.ReadString(ability, sizeof(ability));
	
	BossData boss = FF2R_GetBossData(client);
	if(!boss)
		return Plugin_Continue;
	
	AbilityData cfg = boss.GetAbility(ability);
	if(cfg && (!cfg.GetBool("restart", true) || cfg.GetInt("uses") == uses))
		DoSlots(client, cfg, "low", "high");
	
	return Plugin_Continue;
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

void Rage_Condition(int client, ConfigData cfg)
{
	char buffer[256];
	int players[MAXTF2PLAYERS];
	float chance = cfg.GetFloat("chance", 100.0) / 100.0;
	bool remove = cfg.GetBool("remove", false);
	for(int group; group < Group_MAX; group++)
	{
		if(!cfg.GetString(GroupNames[group], buffer, sizeof(buffer)))
			continue;
		
		int count = GetGroup(client, group, cfg, players);
		for(int i; i < count; i++)
		{
			AddConditions(players[i], buffer, client, chance, remove);
		}
	}
}

// Reads "condition ; duration ; condition ; duration"
void AddConditions(int client, const char[] list, int inflictor, float chance = 1.0, bool remove = false)
{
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
}

// Keeps the conditions of special_condition on the boss, and takes the rage they cost
void HoldConditions(int client, int buttons)
{
	BossData boss = FF2R_GetBossData(client);
	AbilityData cfg;
	if(boss)
		cfg = boss.GetAbility("special_condition");
	
	if(!cfg || !IsPlayerAlive(client))
	{
		StopConditions(client);
		return;
	}
	
	int button = cfg.GetInt("button");
	bool down = button > 0 && (buttons & (1 << button));
	bool pressed = down && !ConditionsHeld[client];
	ConditionsHeld[client] = down;
	
	float time = GetGameTime();
	bool on = ConditionsOn[client];
	bool wanted = button <= 0 || (cfg.GetBool("hold", true) ? down : on != pressed);
	
	// Only the button is checked every frame
	float passed = time - ConditionsAt[client];
	if(on == wanted && passed >= 0.0 && passed < 0.1)
		return;
	
	ConditionsAt[client] = time;
	
	if(button > 0)
	{
		if(on && wanted)
		{
			// Not too much after a freeze
			float rage = boss.GetFloat("charge0") - cfg.GetFloat("drain") * (passed < 0.0 || passed > 0.5 ? 0.1 : passed);
			boss.SetFloat("charge0", rage > 0.0 ? rage : 0.0);
			wanted = rage > 0.0 || cfg.GetFloat("drain") <= 0.0;
		}
		else if(wanted)
		{
			float rage = boss.GetFloat("charge0");
			float cost = cfg.GetFloat("cost");
			wanted = rage >= cfg.GetFloat("minimum") && rage >= cost && time >= ConditionsReadyAt[client];
			if(wanted)
				boss.SetFloat("charge0", rage - cost);
		}
		
		if(!wanted)
		{
			StopConditions(client);
			return;
		}
	}
	
	SetConditions(client, cfg, true);
	if(!on)
	{
		ConditionsOn[client] = true;
		ConditionsReadyAt[client] = time + cfg.GetFloat("cooldown");
		DoSlots(client, cfg, "low", "high");
	}
}

void StopConditions(int client)
{
	if(!ConditionsOn[client])
		return;
	
	ConditionsOn[client] = false;
	
	BossData boss = FF2R_GetBossData(client);
	if(boss)
	{
		AbilityData cfg = boss.GetAbility("special_condition");
		if(cfg)
		{
			SetConditions(client, cfg, false);
			if(IsPlayerAlive(client))
				DoSlots(client, cfg, "end_low", "end_high");
		}
	}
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

void Rage_ButtonUses(int client, ConfigData cfg)
{
	char ability[64];
	cfg.GetString("ability", ability, sizeof(ability));
	for(int i; i < ButtonCount[client]; i++)
	{
		if(!StrEqual(ability, ButtonAbility[client][i], false))
			continue;
		
		int uses = cfg.GetInt("uses", 1);
		ButtonUses[client][i] = cfg.GetBool("add", false) ? ButtonUses[client][i] + uses : uses;
		ButtonTextAt[client] = 0.0;
		return;
	}
	
	LogError("[Boss] rage_button_uses found no button called '%s'", ability);
}

void Rage_Chain(int client, ConfigData cfg)
{
	float damage = cfg.GetFloat("damage", 100.0);
	float multiply = cfg.GetFloat("multiply", 0.66);
	float distance = cfg.GetFloat("distance", 1000.0);
	int most = cfg.GetInt("players");
	bool sight = cfg.GetBool("sight", false);
	int type = cfg.GetInt("type", 1024);
	
	int color[4];
	if(!GetColor(cfg, color))
		color = {255, 100, 255, 255};
	
	int next;
	if(cfg.GetBool("target", false))
		next = GetTarget(client);
	else
		next = -1;
	
	bool hit[MAXTF2PLAYERS];
	int count;
	
	float from[3], to[3];
	GetClientAbsOrigin(client, from);
	from[2] += 30.0;
	
	int players[MAXTF2PLAYERS];
	int enemies = GetGroup(client, Group_Enemies, null, players);
	while(count < enemies && (most < 1 || count < most))
	{
		if(next == -1)
		{
			float closest = distance;
			for(int i; i < enemies; i++)
			{
				if(hit[players[i]] || !IsPlayerAlive(players[i]))
					continue;
				
				GetClientAbsOrigin(players[i], to);
				to[2] += 30.0;
				
				float away = GetVectorDistance(from, to);
				if(away > closest)
					continue;
				
				if(sight)
				{
					TR_TraceRayFilter(from, to, MASK_SOLID_BRUSHONLY, RayType_EndPoint, TraceNoEntities);
					if(TR_DidHit())
						continue;
				}
				
				closest = away;
				next = players[i];
			}
		}
		
		if(next < 1)
			break;
		
		hit[next] = true;
		count++;
		
		GetClientAbsOrigin(next, to);
		to[2] += 30.0;
		TE_SetupBeamPoints(from, to, LightningSprite, 0, 0, 35, 1.0, 25.0, 25.0, 0, 10.0, color, 40);
		TE_SendToAll();
		FF2R_EmitBossSoundToAll("sound_chain", client, _, next, _, SNDLEVEL_TRAIN);
		
		SDKHooks_TakeDamage(next, client, client, damage, type, _, _, to);
		
		damage *= multiply;
		from = to;
		next = -1;
	}
	
	if(!count)
		DoSlots(client, cfg, "miss_low", "miss_high");
}

void Rage_Damage(int client, const char[] ability, ConfigData cfg)
{
	if(StartRepeat(client, ability, cfg))
		DoDamage(client, cfg);
}

// Does the same part again a few times, for parts with "repeat" and "interval"
bool StartRepeat(int client, const char[] ability, ConfigData cfg)
{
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
	else
		DoDamage(client, cfg);
	
	return left > 0 ? Plugin_Continue : Plugin_Stop;
}

void DoDamage(int client, ConfigData cfg)
{
	int type = cfg.GetInt("type");
	float share = cfg.GetFloat("max health");
	float falloff = cfg.GetFloat("falloff");
	float minimum = cfg.GetFloat("minimum");
	float distance = cfg.GetFloat("distance", NO_LIMIT);
	
	// Hits in a row do more and more damage
	float combo = cfg.GetFloat("combo");
	if(ComboUntil[client] < GetGameTime())
		Combo[client] = 0.0;
	
	float multiply = combo > 0.0 ? 1.0 + Combo[client] : 1.0;
	bool hit;
	float heal = cfg.GetFloat("heal"), healed;
	
	float pos1[3], pos2[3];
	GetClientAbsOrigin(client, pos1);
	
	int players[MAXTF2PLAYERS];
	for(int group = Group_Target; group <= Group_Enemies; group++)
	{
		float damage = cfg.GetFloat(GroupNames[group]);
		if(damage <= 0.0)
			continue;
		
		int count = GetGroup(client, group, cfg, players);
		if(group == Group_Enemies)
			count = PickShare(players, count, cfg.GetFloat("share", 1.0));
		
		for(int i; i < count; i++)
		{
			float amount = damage + share * float(GetEntProp(players[i], Prop_Data, "m_iMaxHealth"));
			if(falloff > 0.0 && distance > 0.0)
			{
				GetClientAbsOrigin(players[i], pos2);
				float part = GetVectorDistance(pos1, pos2) / distance;
				amount *= 1.0 - falloff * (part > 1.0 ? 1.0 : part);
				if(amount < minimum)
					amount = minimum;
			}
			
			if(amount > 0.0)
			{
				hit = true;
				healed += amount * multiply * heal;
				SDKHooks_TakeDamage(players[i], client, client, amount * multiply, type | DMG_PREVENT_PHYSICS_FORCE);
			}
		}
	}
	
	if(healed >= 1.0 && IsPlayerAlive(client))
	{
		int health = GetClientHealth(client) + RoundToFloor(healed);
		BossData boss = FF2R_GetBossData(client);
		int maximum = boss ? boss.MaxHealth * boss.Lives : health;
		SetEntityHealth(client, health > maximum ? maximum : health);
	}
	
	if(hit && combo > 0.0)
	{
		Combo[client] += combo;
		ComboUntil[client] = (ComboUntil[client] > GetGameTime() ? ComboUntil[client] : GetGameTime()) + cfg.GetFloat("combo time", 2.0);
	}
}

// Moves random players to the front of the list. Gives how many that are
int PickShare(int[] players, int count, float share)
{
	if(share >= 1.0 || count < 1)
		return count;
	
	int picked = RoundToCeil(count * share);
	if(picked < 1)
		picked = 1;
	
	for(int i; i < picked; i++)
	{
		int other = GetRandomInt(i, count - 1);
		int player = players[other];
		players[other] = players[i];
		players[i] = player;
	}
	return picked;
}

void Rage_Music(int client, const char[] ability, ConfigData cfg)
{
	FF2RMusicInfo info;
	if(!cfg.GetString("path", info.path, sizeof(info.path)) || !PrecacheSound(info.path))
	{
		LogError("[Boss] '%s' is missing 'path', or the file can't be used: '%s'", ability, info.path);
		return;
	}
	
	info.duration = cfg.GetFloat("time", 60.0);
	cfg.GetString("name", info.name, sizeof(info.name));
	cfg.GetString("artist", info.artist, sizeof(info.artist));
	
	FF2R_StopMusic();
	Music = info;
	MusicBy = client;
	FF2R_PlayMusic();
	
	delete MusicTimer;
	float duration = cfg.GetFloat("duration");
	if(duration > 0.0)
		MusicTimer = CreateTimer(duration, Timer_EndMusic);
}

Action Timer_EndMusic(Handle timer)
{
	MusicTimer = null;
	if(MusicBy)
	{
		FF2R_StopMusic();
		MusicBy = 0;
		FF2R_PlayMusic();
	}
	return Plugin_Continue;
}

// The round is over, so FF2 takes care of what plays next
void EndMusic(int client)
{
	if(MusicBy == client)
	{
		MusicBy = 0;
		delete MusicTimer;
	}
}

void Rage_Shield(int client, const char[] ability, ConfigData cfg)
{
	float duration = cfg.GetFloat("duration", 10.0);
	int players[MAXTF2PLAYERS];
	for(int group; group < Group_MAX; group++)
	{
		if(!IsChosen(cfg, group, Group_Boss))
			continue;
		
		int count = GetGroup(client, group, cfg, players);
		for(int i; i < count; i++)
		{
			int target = players[i];
			EndShield(target);
			SDKHook(target, SDKHook_OnTakeDamageAlive, ShieldTakeDamage);
			
			ShieldBy[target] = client;
			strcopy(ShieldAbility[target], sizeof(ShieldAbility[]), ability);
			ShieldHealth[target] = cfg.GetFloat("health");
			ShieldUntil[target] = GetGameTime() + (duration > 0.0 ? duration : 99999.0);
		}
	}
}

Action PlayerTakeDamage(int victim, int &attacker, int &inflictor, float &damage, int &damagetype, int &weapon, float damageForce[3], float damagePosition[3], int damagecustom)
{
	bool player = attacker > 0 && attacker <= MaxClients;
	if(HasSteady[victim] && !(damagetype & DMG_PREVENT_PHYSICS_FORCE) && IsSteady(victim, attacker, inflictor))
	{
		// The rest still has to see this hit, so this only changes what it does
		damagetype |= DMG_PREVENT_PHYSICS_FORCE;
		Action action = PlayerTakeDamageRest(victim, attacker, player, damage, damagetype, weapon);
		return action > Plugin_Changed ? action : Plugin_Changed;
	}
	return PlayerTakeDamageRest(victim, attacker, player, damage, damagetype, weapon);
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

Action PlayerTakeDamageRest(int victim, int attacker, bool player, float &damage, int damagetype, int weapon)
{
	if(player && attacker != victim && HasDamageLimit[attacker])
	{
		BossData boss = FF2R_GetBossData(attacker);
		AbilityData cfg;
		if(boss)
			cfg = boss.GetAbility("special_damage_limit");
		
		if(!cfg)
			return Plugin_Continue;
		
		float most = cfg.GetFloat("damage", 65.0);
		if(damage <= most)
			return Plugin_Continue;
		
		char wanted[36], classname[36];
		if(cfg.GetString("classname", wanted, sizeof(wanted)))
		{
			if(weapon == -1 || !GetEntityClassname(weapon, classname, sizeof(classname)) || !StrEqual(wanted, classname))
				return Plugin_Continue;
		}
		
		damage = most;
		return Plugin_Changed;
	}
	
	if(player || !HasHazard[victim] || HazardReadyAt[victim] > GetGameTime() || (!attacker && (damagetype & DMG_FALL)))
		return Plugin_Continue;
	
	BossData boss = FF2R_GetBossData(victim);
	AbilityData cfg;
	if(boss)
		cfg = boss.GetAbility("special_hazard");
	
	if(!cfg || damage < cfg.GetFloat("damage", 50.0))
		return Plugin_Continue;
	
	HazardReadyAt[victim] = GetGameTime() + cfg.GetFloat("cooldown", 1.0);
	bool block = cfg.GetBool("block", false);
	DoSlots(victim, cfg, "low", "high");
	return block ? Plugin_Handled : Plugin_Continue;
}

void EndShield(int client)
{
	if(ShieldUntil[client])
	{
		ShieldUntil[client] = 0.0;
		SDKUnhook(client, SDKHook_OnTakeDamageAlive, ShieldTakeDamage);
	}
}

// Ends it and activates the slots for that
void FinishShield(int client)
{
	EndShield(client);
	
	BossData boss = FF2R_GetBossData(client);
	if(!boss || ShieldBy[client] != client)
		return;
	
	AbilityData cfg = boss.GetAbility(ShieldAbility[client]);
	if(cfg)
		DoSlots(client, cfg, "low", "high");
}

Action ShieldTakeDamage(int victim, int &attacker, int &inflictor, float &damage, int &damagetype, int &weapon, float damageForce[3], float damagePosition[3], int damagecustom)
{
	if(damage <= 0.0 || attacker < 1 || attacker > MaxClients || attacker == victim)
		return Plugin_Continue;
	
	BossData boss = FF2R_GetBossData(ShieldBy[victim]);
	AbilityData cfg;
	if(boss)
		cfg = boss.GetAbility(ShieldAbility[victim]);
	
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
	float heal = cfg.GetFloat("heal");
	if(heal > 0.0)
	{
		int health = GetClientHealth(victim) + RoundToCeil(damage * (1.0 - through) * heal);
		BossData own = FF2R_GetBossData(victim);
		int maximum = own ? own.MaxHealth * own.Lives : GetEntProp(victim, Prop_Data, "m_iMaxHealth");
		SetEntityHealth(victim, health > maximum ? maximum : health);
	}
	
	if(ShieldHealth[victim] > 0.0)
	{
		ShieldHealth[victim] -= damage * (1.0 - through);
		if(ShieldHealth[victim] <= 0.0)
		{
			FF2R_EmitBossSoundToAll("sound_shield_break", victim, _, victim, _, SNDLEVEL_TRAFFIC);
			ShieldSoundAt[victim] = GetGameTime() + 0.1;
			FinishShield(victim);
		}
	}
	
	if(ShieldSoundAt[victim] < GetGameTime())
	{
		ShieldSoundAt[victim] = GetGameTime() + 0.1;
		FF2R_EmitBossSoundToAll("sound_shield_block", victim, _, victim, _, SNDLEVEL_TRAFFIC);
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

void Rage_Ammo(int client, ConfigData cfg)
{
	static const char Types[][] = { "primary", "secondary", "metal" };
	
	bool add = cfg.GetBool("add", false);
	int players[MAXTF2PLAYERS];
	for(int group; group < Group_MAX; group++)
	{
		if(!IsChosen(cfg, group, Group_Boss))
			continue;
		
		int count = GetGroup(client, group, cfg, players);
		for(int i; i < count; i++)
		{
			for(int type; type < sizeof(Types); type++)
			{
				int amount = cfg.GetInt(Types[type], -1);
				if(amount < 0)
					continue;
				
				if(add)
					amount += GetEntProp(players[i], Prop_Data, "m_iAmmo", _, type + 1);
				
				SetEntProp(players[i], Prop_Data, "m_iAmmo", amount, _, type + 1);
			}
		}
	}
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
				AttributeUses.SetValue(key, ++uses);
				if(!running)
					AttributeBefore.SetValue(key, before);
				
				TF2Attrib_SetByDefIndex(players[i], index, value);
				
				DataPack pack;
				CreateDataTimer(duration, Timer_Attribute, pack);
				pack.WriteCell(GetClientUserId(players[i]));
				pack.WriteCell(index);
				pack.WriteCell(uses);
			}
			
			// Speed only changes when the game looks at it again
			TF2Tools_AddCondition(players[i], TFCond_SpeedBuffAlly, 0.001);
		}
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
	if(!AttributeUses.GetValue(key, uses) || uses != pack.ReadCell())
		return Plugin_Continue;
	
	float before = NO_VALUE;
	AttributeBefore.GetValue(key, before);
	AttributeUses.Remove(key);
	AttributeBefore.Remove(key);
	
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
		
		if(IsPlayerAlive(client))
			TF2Tools_AddCondition(client, TFCond_SpeedBuffAlly, 0.001);
	}
	return Plugin_Continue;
}

void Rage_Check(int client, ConfigData cfg)
{
	bool right = true;
	int condition = cfg.GetInt("condition", -1);
	if(condition >= 0 && !TF2_IsPlayerInCondition(client, view_as<TFCond>(condition)))
		right = false;
	
	condition = cfg.GetInt("without", -1);
	if(condition >= 0 && TF2_IsPlayerInCondition(client, view_as<TFCond>(condition)))
		right = false;
	
	condition = cfg.GetInt("target condition", -1);
	if(condition >= 0)
	{
		int target = GetTarget(client);
		if(target < 1 || target > MaxClients || !IsClientInGame(target) || !TF2_IsPlayerInCondition(target, view_as<TFCond>(condition)))
			right = false;
	}
	
	int lives = cfg.GetInt("lives");
	if(lives > 0 && FF2R_GetBossData(client).Lives != lives)
		right = false;
	
	if(cfg.GetBool("ground") && !(GetEntityFlags(client) & FL_ONGROUND))
		right = false;
	
	if(right)
	{
		DoSlots(client, cfg, "low", "high");
	}
	else
	{
		DoSlots(client, cfg, "else low", "else high");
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

void Rage_Strike(int client, const char[] ability, ConfigData cfg)
{
	int times = cfg.GetInt("count", 1);
	if(cfg.GetBool("target", false) || cfg.GetBool("enemies", false))
	{
		int players[MAXTF2PLAYERS];
		int count = GetGroup(client, cfg.GetBool("enemies", false) ? Group_Enemies : Group_Target, cfg, players);
		
		float share = cfg.GetFloat("share", 1.0);
		if(share < 1.0 && count > 1)
		{
			SortIntegers(players, count, Sort_Random);
			count = RoundToNearest(count * share);
			if(count < 1)
				count = 1;
		}
		
		for(int i; i < count; i++)
		{
			StrikeOnce(client, ability, cfg, players[i]);
			RepeatStrike(client, ability, cfg, GetClientUserId(players[i]), times);
		}
		return;
	}
	
	StrikeOnce(client, ability, cfg, 0);
	RepeatStrike(client, ability, cfg, 0, times);
}

void StrikeOnce(int client, const char[] ability, ConfigData cfg, int target)
{
	float pos[3];
	if(target)
	{
		GetClientAbsOrigin(target, pos);
	}
	else if(cfg.GetBool("aim", true))
	{
		float ang[3];
		GetClientEyePosition(client, pos);
		GetClientEyeAngles(client, ang);
		
		Handle trace = TR_TraceRayFilterEx(pos, ang, MASK_SHOT, RayType_Infinite, TraceRay_NoPlayers);
		TR_GetEndPosition(pos, trace);
		delete trace;
	}
	else
	{
		GetClientAbsOrigin(client, pos);
	}
	
	StrikeAt(client, ability, cfg, pos);
	if(cfg.GetBool("hammer"))
		DropHammer(target ? target : client, pos);
}

void RepeatStrike(int client, const char[] ability, ConfigData cfg, int target, int times)
{
	if(times < 2)
		return;
	
	DataPack pack;
	CreateDataTimer(cfg.GetFloat("interval", 0.5), Timer_RepeatStrike, pack, TIMER_FLAG_NO_MAPCHANGE|TIMER_REPEAT);
	pack.WriteCell(GetClientUserId(client));
	pack.WriteCell(BossLife[client]);
	pack.WriteCell(target);
	pack.WriteString(ability);
	pack.WriteCell(times - 1);
}

Action Timer_RepeatStrike(Handle timer, DataPack pack)
{
	pack.Reset();
	int client = GetClientOfUserId(pack.ReadCell());
	if(!client || pack.ReadCell() != BossLife[client] || !IsPlayerAlive(client))
		return Plugin_Stop;
	
	int target = pack.ReadCell();
	if(target)
	{
		target = GetClientOfUserId(target);
		if(!target || !IsPlayerAlive(target))
			return Plugin_Stop;
	}
	
	char ability[64];
	pack.ReadString(ability, sizeof(ability));
	
	BossData boss = FF2R_GetBossData(client);
	AbilityData cfg;
	if(boss)
		cfg = boss.GetAbility(ability);
	
	if(!cfg)
		return Plugin_Stop;
	
	DataPackPos at = pack.Position;
	int left = pack.ReadCell();
	StrikeOnce(client, ability, cfg, target);
	if(left < 2)
		return Plugin_Stop;
	
	pack.Position = at;
	pack.WriteCell(left - 1);
	return Plugin_Continue;
}

// The hammer of Helltower, which comes from behind the player
void DropHammer(int client, const float where[3])
{
	static const char Models[][] = { "models/props_halloween/hammer_gears_mechanism.mdl", "models/props_halloween/hammer_mechanism.mdl", "models/props_halloween/bell_button.mdl" };
	static const char SwingSound[] = "misc/halloween/strongman_fast_swing_01.wav";
	
	// Leaves room for the rest of the map
	if(GetEntityCount() > GetMaxEntities() - 300)
		return;
	
	float ang[3], forwards[3], pos[3];
	GetClientEyeAngles(client, ang);
	ang[0] = 0.0;
	ang[2] = 0.0;
	GetAngleVectors(ang, forwards, NULL_VECTOR, NULL_VECTOR);
	
	pos = where;
	pos[0] -= forwards[0] * 750.0;
	pos[1] -= forwards[1] * 750.0;
	pos[2] += 350.0;
	
	for(int i; i < sizeof(Models); i++)
	{
		int entity = CreateEntityByName("prop_dynamic");
		if(entity == -1)
			return;
		
		if(i == 2)
		{
			pos[0] += forwards[0] * 600.0;
			pos[1] += forwards[1] * 600.0;
			pos[2] -= 100.0;
			ang[1] += 180.0;
		}
		
		PrecacheModel(Models[i]);
		DispatchKeyValue(entity, "model", Models[i]);
		DispatchKeyValue(entity, "solid", "0");
		TeleportEntity(entity, pos, ang);
		DispatchSpawn(entity);
		
		SetVariantString(i == 2 ? "OnUser2 !self:SetAnimation:hit:1.3:1" : "OnUser2 !self:SetAnimation:smash:0:1");
		AcceptEntityInput(entity, "AddOutput");
		AcceptEntityInput(entity, "FireUser2");
		SetVariantString("OnUser1 !self:Kill::3.0:1");
		AcceptEntityInput(entity, "AddOutput");
		AcceptEntityInput(entity, "FireUser1");
	}
	
	PrecacheSound(SwingSound);
	EmitSoundToAll(SwingSound, _, _, _, _, 0.25, _, _, where);
}

void StrikeAt(int client, const char[] ability, ConfigData cfg, const float pos[3])
{
	// The sounds come from here
	int entity = CreateEntityByName("info_target");
	if(entity == -1)
		return;
	
	DispatchSpawn(entity);
	SetEdictFlags(entity, FL_EDICT_ALWAYS);
	TeleportEntity(entity, pos);
	
	float delay = cfg.GetFloat("delay", 6.0);
	if(delay <= 0.0)
	{
		int color[4] = { 0, 255, 255, 255 };
		GetColor(cfg, color);
		StrikeHit(client, entity, cfg, pos, color);
		KillLater(entity);
		return;
	}
	
	DataPack pack;
	CreateDataTimer(0.1, Timer_Strike, pack, TIMER_FLAG_NO_MAPCHANGE|TIMER_REPEAT);
	pack.WriteCell(EntIndexToEntRef(entity));
	pack.WriteCell(GetClientUserId(client));
	pack.WriteCell(BossLife[client]);
	pack.WriteFloatArray(pos, sizeof(pos));
	pack.WriteFloat(GetGameTime() + delay);
	pack.WriteString(ability);
	pack.WriteCell(0);
}

Action Timer_Strike(Handle timer, DataPack pack)
{
	pack.Reset();
	int entity = EntRefToEntIndex(pack.ReadCell());
	if(entity == INVALID_ENT_REFERENCE)
		return Plugin_Stop;
	
	AbilityData cfg;
	int client = GetClientOfUserId(pack.ReadCell());
	if(client && pack.ReadCell() == BossLife[client])
	{
		float pos[3];
		pack.ReadFloatArray(pos, sizeof(pos));
		float left = pack.ReadFloat() - GetGameTime();
		
		char ability[64];
		pack.ReadString(ability, sizeof(ability));
		
		BossData boss = FF2R_GetBossData(client);
		if(boss)
			cfg = boss.GetAbility(ability);
		
		if(cfg)
		{
			DataPackPos at = pack.Position;
			int tick = pack.ReadCell();
			pack.Position = at;
			pack.WriteCell(tick + 1);
			
			int color[4] = { 0, 255, 255, 255 };
			GetColor(cfg, color);
			
			if(left > 0.0)
			{
				if(cfg.GetBool("beams", true))
					StrikeWarning(client, entity, pos, left, tick, color);
				return Plugin_Continue;
			}
			
			StrikeHit(client, entity, cfg, pos, color);
		}
	}
	
	if(cfg)
	{
		KillLater(entity);
	}
	else
	{
		RemoveEntity(entity);
	}
	return Plugin_Stop;
}

// Eight beams that turn around the place and move in
void StrikeWarning(int client, int entity, const float pos[3], float left, int tick, const int color[4])
{
	if(!(tick % 10))
		FF2R_EmitBossSoundToAll("sound_strike_warning", client, _, entity, _, SNDLEVEL_TRAFFIC);
	
	float distance = left * 50.0 + 20.0;
	for(int i; i < 8; i++)
	{
		float angle = DegToRad(i * 45.0 + tick * 5.0);
		float start[3], end[3];
		start[0] = pos[0] + Cosine(angle) * distance;
		start[1] = pos[1] + Sine(angle) * distance;
		start[2] = pos[2];
		end = start;
		end[2] += 1500.0;
		TE_SetupBeamPoints(start, end, BeamSprite, 0, 0, 0, 0.15, 15.0, 15.0, 0, 1.0, color, 3);
		TE_SendToAll();
	}
}

void StrikeHit(int client, int entity, ConfigData cfg, const float pos[3], const int color[4])
{
	float radius = cfg.GetFloat("radius", 500.0);
	if(cfg.GetBool("beams", true))
	{
		float end[3];
		end = pos;
		end[2] += 1500.0;
		for(int i = 1; i < 5; i++)
		{
			TE_SetupBeamPoints(pos, end, BeamSprite, 0, 0, 0, 5.0 - i, 25.0 * i, 25.0 * i, 0, 1.0, color, 3);
			TE_SendToAll();
		}
		
		end = pos;
		end[2] += 20.0;
		TE_SetupBeamRingPoint(end, 1.0, radius * 2.0, BeamSprite, 0, 0, 0, 0.7, 60.0, 5.0, color, 0, 0);
		TE_SendToAll();
	}
	
	if(cfg.GetBool("shake"))
		ShakeGround(pos, radius * 2.0);
	
	char effect[64];
	if(cfg.GetString("particle", effect, sizeof(effect), "asplode_hoodoo"))
		AttachParticle(entity, effect, 5.0, 0.0);
	
	if(cfg.GetString("particle2", effect, sizeof(effect)))
		AttachParticle(entity, effect, 5.0, 0.0);
	
	FF2R_EmitBossSoundToAll("sound_strike", client, _, entity, _, SNDLEVEL_AIRCRAFT);
	
	float damage = cfg.GetFloat("damage", 800.0);
	float falloff = cfg.GetFloat("falloff", 1.0);
	float curve = cfg.GetFloat("curve", 1.0);
	float push = cfg.GetFloat("push", 1000.0);
	bool airborne = cfg.GetBool("airborne", true);
	int team = GetClientTeam(client);
	for(int target = 1; target <= MaxClients; target++)
	{
		if(!IsClientInGame(target) || !IsPlayerAlive(target) || GetClientTeam(target) == team)
			continue;
		
		float vec[3];
		GetClientAbsOrigin(target, vec);
		float distance = GetVectorDistance(pos, vec);
		if(radius <= 0.0 || distance > radius || (!airborne && !NearGround(target)))
			continue;
		
		if(push != 0.0)
			PushAway(target, pos, push);
		
		float amount = damage * (1.0 - falloff * CurveDistance(distance / radius, curve));
		if(amount > 0.0)
			SDKHooks_TakeDamage(target, client, client, amount, DMG_BLAST|DMG_PREVENT_PHYSICS_FORCE);
	}
	
	damage *= cfg.GetFloat("buildings");
	if(damage <= 0.0 || radius <= 0.0)
		return;
	
	int building = -1;
	while((building = FindEntityByClassname(building, "obj_*")) != -1)
	{
		if(GetEntProp(building, Prop_Send, "m_iTeamNum") == team || GetEntProp(building, Prop_Send, "m_bCarried") || GetEntProp(building, Prop_Send, "m_bPlacing"))
			continue;
		
		float vec[3];
		GetEntPropVector(building, Prop_Data, "m_vecAbsOrigin", vec);
		float distance = GetVectorDistance(pos, vec);
		if(distance > radius)
			continue;
		
		float amount = damage * (1.0 - falloff * CurveDistance(distance / radius, curve));
		if(amount > 0.0)
			SDKHooks_TakeDamage(building, client, client, amount, DMG_BLAST);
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

void Rage_Touch(int client, const char[] ability, ConfigData cfg)
{
	EndTouch(client);
	strcopy(TouchAbility[client], sizeof(TouchAbility[]), ability);
	TouchUntil[client] = GetGameTime() + cfg.GetFloat("duration", 10.0);
	if(cfg.GetBool("through", true))
		SetEntProp(client, Prop_Send, "m_CollisionGroup", 2);	// COLLISION_GROUP_DEBRIS_TRIGGER
}

void EndTouch(int client)
{
	if(TouchUntil[client])
	{
		TouchUntil[client] = 0.0;
		SetEntProp(client, Prop_Send, "m_CollisionGroup", 5);	// COLLISION_GROUP_PLAYER
	}
}

// Players who can walk through each other don't touch for the game, so this compares their boxes
void CheckTouch(int client)
{
	float time = GetGameTime();
	if(time > TouchUntil[client])
	{
		EndTouch(client);
		return;
	}
	
	BossData boss = FF2R_GetBossData(client);
	AbilityData cfg;
	if(boss)
		cfg = boss.GetAbility(TouchAbility[client]);
	
	if(!cfg)
	{
		EndTouch(client);
		return;
	}
	
	float reach = cfg.GetFloat("reach", 4.0);
	float pos[3], mins1[3], maxs1[3];
	GetClientAbsOrigin(client, pos);
	GetClientMins(client, mins1);
	GetClientMaxs(client, maxs1);
	
	if(cfg.GetFloat("buildings") > 0.0)
		TouchBuildings(client, cfg, pos, mins1, maxs1, reach);
	
	int team = GetClientTeam(client);
	for(int target = 1; target <= MaxClients; target++)
	{
		if(target == client || time < TouchedAt[target] || !IsClientInGame(target) || !IsPlayerAlive(target) || GetClientTeam(target) == team)
			continue;
		
		float vec[3], mins2[3], maxs2[3];
		GetClientAbsOrigin(target, vec);
		GetClientMins(target, mins2);
		GetClientMaxs(target, maxs2);
		SubtractVectors(vec, pos, vec);
		
		if(!BoxesTouch(vec, mins1, maxs1, mins2, maxs2, reach))
			continue;
		
		// Walls only matter to a long reach
		if(reach > 24.0 && !CanSeeFrom(client, target))
			continue;
		
		if(cfg.GetBool("front", true))
		{
			float ang[3];
			GetClientEyeAngles(client, ang);
			ang[0] = 0.0;
			GetAngleVectors(ang, ang, NULL_VECTOR, NULL_VECTOR);
			if(GetVectorDotProduct(vec, ang) < 0.0)
				continue;
		}
		
		TouchedAt[target] = time + cfg.GetFloat("interval", 0.5);
		
		float push = cfg.GetFloat("push");
		if(push > 0.0)
			PushAway(target, pos, push);
		
		TouchEffects(client, target, cfg);
		SDKHooks_TakeDamage(target, client, client, cfg.GetFloat("damage", 500.0), cfg.GetInt("type", DMG_CRUSH) | DMG_PREVENT_PHYSICS_FORCE);
	}
}

void TouchBuildings(int client, ConfigData cfg, const float pos[3], const float mins1[3], const float maxs1[3], float reach)
{
	static float touchedAt[2048];
	
	float time = GetGameTime();
	float interval = cfg.GetFloat("interval", 0.5);
	int team = GetClientTeam(client);
	int entity = -1;
	while((entity = FindEntityByClassname(entity, "obj_*")) != -1)
	{
		if(GetEntProp(entity, Prop_Send, "m_iTeamNum") == team || GetEntProp(entity, Prop_Send, "m_bCarried") || GetEntProp(entity, Prop_Send, "m_bPlacing"))
			continue;
		
		// The time can be from another building or map
		if(time < touchedAt[entity] && touchedAt[entity] - time <= interval)
			continue;
		
		float vec[3], mins2[3], maxs2[3];
		GetEntPropVector(entity, Prop_Data, "m_vecAbsOrigin", vec);
		GetEntPropVector(entity, Prop_Send, "m_vecMins", mins2);
		GetEntPropVector(entity, Prop_Send, "m_vecMaxs", maxs2);
		SubtractVectors(vec, pos, vec);
		if(!BoxesTouch(vec, mins1, maxs1, mins2, maxs2, reach))
			continue;
		
		touchedAt[entity] = time + interval;
		TouchEffects(client, entity, cfg);
		SDKHooks_TakeDamage(entity, client, client, cfg.GetFloat("buildings"), DMG_GENERIC);
	}
}

void TouchEffects(int client, int target, ConfigData cfg)
{
	char effect[64];
	if(cfg.GetString("particle", effect, sizeof(effect)))
		AttachParticle(target, effect, 1.0, 40.0);
	
	FF2R_EmitBossSoundToAll("sound_touch", client, _, target, _, SNDLEVEL_TRAFFIC);
}

// If two boxes are closer than "reach", with "vec" as the way from the first to the second
bool BoxesTouch(const float vec[3], const float mins1[3], const float maxs1[3], const float mins2[3], const float maxs2[3], float reach)
{
	for(int i; i < 3; i++)
	{
		if(vec[i] + mins2[i] > maxs1[i] + reach || vec[i] + maxs2[i] < mins1[i] - reach)
			return false;
	}
	return true;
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

void OnArenaStart(Event event, const char[] name, bool dontBroadcast)
{
	for(int client = 1; client <= MaxClients; client++)
	{
		if(!IsClientInGame(client))
			continue;
		
		BossData boss = FF2R_GetBossData(client);
		if(boss)
			StartSlots(client, boss);
	}
}

void StartSlots(int client, BossData boss)
{
	StringMapSnapshot snap = boss.Snapshot();
	int length = snap.Length;
	for(int i; i < length; i++)
	{
		char key[64];
		snap.GetKey(i, key, sizeof(key));
		if(StrContains(key, "special_start", false))
			continue;
		
		AbilityData cfg = boss.GetAbility(key);
		if(!cfg.IsMyPlugin())
			continue;
		
		StartedLife[client] = BossLife[client];
		
		// Never at once, the other plugins may not know this boss yet
		float delay = cfg.GetFloat("delay");
		DataPack pack;
		CreateDataTimer(delay > 0.1 ? delay : 0.1, Timer_StartSlots, pack, TIMER_FLAG_NO_MAPCHANGE);
		pack.WriteCell(GetClientUserId(client));
		pack.WriteCell(BossLife[client]);
		pack.WriteString(key);
	}
	delete snap;
}

Action Timer_StartSlots(Handle timer, DataPack pack)
{
	pack.Reset();
	int client = GetClientOfUserId(pack.ReadCell());
	if(!client || !IsPlayerAlive(client) || pack.ReadCell() != BossLife[client])
		return Plugin_Continue;
	
	char key[64];
	pack.ReadString(key, sizeof(key));
	
	BossData boss = FF2R_GetBossData(client);
	if(boss)
	{
		AbilityData cfg = boss.GetAbility(key);
		if(cfg)
			DoSlots(client, cfg, "low", "high");
	}
	return Plugin_Continue;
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

void FindButtons(int client, BossData cfg)
{
	ButtonCount[client] = 0;
	ButtonsHeld[client] = -1;	// Buttons already held don't count
	ButtonTextAt[client] = 0.0;
	
	StringMapSnapshot snap = cfg.Snapshot();
	int length = snap.Length;
	for(int i; i < length && ButtonCount[client] < MAX_BUTTONS; i++)
	{
		char key[64];
		snap.GetKey(i, key, sizeof(key));
		if(StrContains(key, "special_button", false) || !cfg.GetAbility(key).IsMyPlugin())
			continue;
		
		// By name, so their texts are always in the same order
		int at = ButtonCount[client]++;
		for(; at > 0 && strcmp(key, ButtonAbility[client][at - 1], false) < 0; at--)
		{
			strcopy(ButtonAbility[client][at], sizeof(ButtonAbility[][]), ButtonAbility[client][at - 1]);
		}
		strcopy(ButtonAbility[client][at], sizeof(ButtonAbility[][]), key);
	}
	delete snap;
	
	for(int i; i < MAX_BUTTONS; i++)
	{
		ButtonReadyAt[client][i] = 0.0;
		ButtonUses[client][i] = 0;
		ButtonFullAt[client][i] = 0.0;
		ButtonSince[client][i] = 0.0;
	}
}

void CheckButtons(int client, int buttons)
{
	int pressed = buttons & ~ButtonsHeld[client];
	int released = ButtonsHeld[client] & ~buttons;
	ButtonsHeld[client] = buttons;
	
	BossData boss = FF2R_GetBossData(client);
	if(!boss || !IsPlayerAlive(client))
		return;
	
	if(buttons || released)
	{
		for(int i; i < ButtonCount[client]; i++)
		{
			AbilityData cfg = boss.GetAbility(ButtonAbility[client][i]);
			if(!cfg)
				continue;
			
			int button = 1 << cfg.GetInt("button", 13);
			float hold = cfg.GetFloat("hold");
			if(hold > 0.0)
			{
				if((pressed & button) && ButtonReady(client, boss, cfg, i))
					ButtonSince[client][i] = GetGameTime();
				
				if(!(released & button) || !ButtonSince[client][i])
					continue;
				
				bool full = GetGameTime() - ButtonSince[client][i] >= hold;
				ButtonSince[client][i] = 0.0;
				
				float ang[3];
				GetClientEyeAngles(client, ang);
				float look = cfg.GetFloat("look");
				if(!full || (look > 0.0 && ang[0] > -look))
					continue;
			}
			else if(!((cfg.GetBool("repeat", false) ? buttons : pressed) & button))
			{
				continue;
			}
			
			if(!ButtonReady(client, boss, cfg, i))
				continue;
			
			boss.SetFloat("charge0", boss.GetFloat("charge0") - cfg.GetFloat("cost"));
			ButtonReadyAt[client][i] = GetGameTime() + cfg.GetFloat("cooldown");
			ButtonTextAt[client] = 0.0;
			if(cfg.GetInt("charges") > 0)
			{
				float full = ButtonFullAt[client][i];
				float time = GetGameTime();
				ButtonFullAt[client][i] = (full > time ? full : time) + cfg.GetFloat("recharge", 5.0);
			}
			
			if(cfg.GetBool("limited", false))
				ButtonUses[client][i]--;
			
			// One press only does one thing
			DoSlots(client, cfg, "low", "high");
			return;
		}
	}
	
	float time = GetEngineTime();
	if(time >= ButtonTextAt[client] && !(buttons & IN_SCORE) && FF2R_GetClientHud(client))
	{
		ButtonTextAt[client] = time + 0.2;
		DrawButtonTexts(client, boss);
	}
}

bool ButtonReady(int client, BossData boss, ConfigData cfg, int index)
{
	if(GetGameTime() < ButtonReadyAt[client][index] || boss.GetFloat("charge0") < cfg.GetFloat("cost") || MoveState[client])
		return false;
	
	if(cfg.GetInt("charges") > 0 && ButtonCharges(client, cfg, index) < 1)
		return false;
	
	if(ButtonUses[client][index] < 1 && cfg.GetBool("limited", false))
		return false;
	
	if(TF2_IsPlayerInCondition(client, TFCond_Dazed) || TF2_IsPlayerInCondition(client, TFCond_Taunting))
		return false;
	
	int flags = GetEntityFlags(client);
	if(GetEntProp(client, Prop_Send, "m_nWaterLevel") > 1)
		return cfg.GetBool("water");
	
	return cfg.GetBool((flags & FL_ONGROUND) ? "ground" : "air", true);
}

int ButtonCharges(int client, ConfigData cfg, int index)
{
	int charges = cfg.GetInt("charges");
	float left = ButtonFullAt[client][index] - GetGameTime();
	if(left <= 0.0)
		return charges;
	
	float recharge = cfg.GetFloat("recharge", 5.0);
	return recharge > 0.0 ? charges - RoundToCeil(left / recharge - 0.001) : charges;
}

// Two texts at the same place, one for each color. A line is empty in one of them
void DrawButtonTexts(int client, BossData boss)
{
	char lang[8], key[16], ready[256], waiting[256];
	GetLanguageInfo(GetClientLanguage(client), lang, sizeof(lang));
	FormatEx(key, sizeof(key), "text_%s", lang);
	
	bool any;
	float y = 0.62;
	for(int i; i < ButtonCount[client]; i++)
	{
		AbilityData cfg = boss.GetAbility(ButtonAbility[client][i]);
		if(!cfg)
			continue;
		
		if(!i)
			y = cfg.GetFloat("y", 0.62);
		
		char text[64];
		if(!cfg.GetString(key, text, sizeof(text)) && !cfg.GetString("text", text, sizeof(text)))
			cfg.GetString("text_en", text, sizeof(text));
		
		if(cfg.GetBool("limited", false))
		{
			if(ButtonUses[client][i] < 1)
				continue;
			
			if(text[0])
				Format(text, sizeof(text), "%s (%dx)", text, ButtonUses[client][i]);
		}
		
		int charges = cfg.GetInt("charges");
		if(text[0] && charges > 0)
			Format(text, sizeof(text), "%s [%d / %d]", text, ButtonCharges(client, cfg, i), charges);
		
		if(text[0])
			any = true;
		
		if(ButtonReady(client, boss, cfg, i))
		{
			float hold = cfg.GetFloat("hold");
			if(text[0] && hold > 0.0 && ButtonSince[client][i])
			{
				int part = RoundToFloor((GetGameTime() - ButtonSince[client][i]) / hold * 100.0);
				Format(text, sizeof(text), "%s (%d%%)", text, part > 100 ? 100 : part);
			}
			
			Format(ready, sizeof(ready), "%s%s\n", ready, text);
			StrCat(waiting, sizeof(waiting), " \n");
		}
		else
		{
			int left = RoundToCeil(ButtonReadyAt[client][i] - GetGameTime());
			if(text[0] && left > 0)
				Format(text, sizeof(text), "%s (%d)", text, left);
			
			Format(waiting, sizeof(waiting), "%s%s\n", waiting, text);
			StrCat(ready, sizeof(ready), " \n");
		}
	}
	
	if(!any)
		return;
	
	SetHudTextParams(-1.0, y, 0.35, 255, 255, 255, 255, _, _, 0.01, 0.1);
	ShowSyncHudText(client, SyncButtons, "%s", ready);
	SetHudTextParams(-1.0, y, 0.35, 192, 0, 0, 255, _, _, 0.01, 0.1);
	ShowSyncHudText(client, SyncButtonsRed, "%s", waiting);
}

void StartMove(int client, const char[] ability, ConfigData cfg, int state)
{
	EndMove(client);
	strcopy(MoveAbility[client], sizeof(MoveAbility[]), ability);
	MoveSince[client] = GetGameTime();
	MoveState[client] = state;
	SetConditions(client, cfg, true, "conditions");
}

void EndMove(int client, bool land = false)
{
	int state = MoveState[client];
	if(!state)
		return;
	
	MoveState[client] = Move_None;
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

// If a boss lets its enemies come back, starts the wait for a player who died
void StartRespawn(int client)
{
	RoundState state = GameRules_GetRoundState();
	if(FF2R_GetBossData(client) || (state != RoundState_RoundRunning && state != RoundState_Stalemate))
		return;
	
	AbilityData cfg;
	int lives, by;
	int team = GetClientTeam(client);
	for(int target = 1; target <= MaxClients; target++)
	{
		if(!IsClientInGame(target) || !IsPlayerAlive(target) || GetClientTeam(target) == team)
			continue;
		
		BossData boss = FF2R_GetBossData(target);
		if(!boss)
			continue;
		
		AbilityData ability = boss.GetAbility("special_respawn");
		if(ability.IsMyPlugin() && ability.GetInt("lives", 2) > lives)
		{
			cfg = ability;
			lives = ability.GetInt("lives", 2);
			by = target;
		}
	}
	
	if(!by || LivesUsed[client] >= lives)
		return;
	
	LivesUsed[client]++;
	float delay = cfg.GetFloat("delay", 10.0);
	
	char buffer[PLATFORM_MAX_PATH];
	cfg.GetString("text", buffer, sizeof(buffer), "You will be back in %d seconds. Lives left: %d");
	if(buffer[0])
	{
		ReplaceStringEx(buffer, sizeof(buffer), "%d", "{1}");
		ReplaceStringEx(buffer, sizeof(buffer), "%d", "{2}");
		
		char number[12];
		IntToString(RoundToCeil(delay), number, sizeof(number));
		ReplaceString(buffer, sizeof(buffer), "{1}", number);
		IntToString(lives - LivesUsed[client], number, sizeof(number));
		ReplaceString(buffer, sizeof(buffer), "{2}", number);
		PrintHintText(client, "%s", buffer);
	}
	
	float pos[3];
	GetClientAbsOrigin(client, pos);
	if(cfg.GetString("model", buffer, sizeof(buffer)) && PrecacheModel(buffer))
	{
		int entity = CreateEntityByName("prop_dynamic_override");
		if(entity != -1)
		{
			DispatchKeyValue(entity, "model", buffer);
			DispatchKeyValue(entity, "solid", "0");
			DispatchSpawn(entity);
			TeleportEntity(entity, pos);
			
			FormatEx(buffer, sizeof(buffer), "OnUser1 !self:Kill::%.1f:1", delay);
			SetVariantString(buffer);
			AcceptEntityInput(entity, "AddOutput");
			AcceptEntityInput(entity, "FireUser1");
		}
	}
	
	DataPack pack;
	CreateDataTimer(delay, Timer_Respawn, pack, TIMER_FLAG_NO_MAPCHANGE);
	pack.WriteCell(GetClientUserId(client));
	pack.WriteCell(GetClientUserId(by));
	pack.WriteCell(BossLife[by]);
	pack.WriteCell(team);
	pack.WriteFloatArray(pos, sizeof(pos));
}

Action Timer_Respawn(Handle timer, DataPack pack)
{
	pack.Reset();
	int client = GetClientOfUserId(pack.ReadCell());
	int by = GetClientOfUserId(pack.ReadCell());
	RoundState state = GameRules_GetRoundState();
	if(!client || !by || pack.ReadCell() != BossLife[by] || !IsPlayerAlive(by) || (state != RoundState_RoundRunning && state != RoundState_Stalemate))
		return Plugin_Continue;
	
	// Something else can have brought them back already
	int team = pack.ReadCell();
	if(IsPlayerAlive(client) || GetClientTeam(client) != team || FF2R_GetBossData(client))
		return Plugin_Continue;
	
	AbilityData cfg;
	BossData boss = FF2R_GetBossData(by);
	if(boss)
		cfg = boss.GetAbility("special_respawn");
	
	if(!cfg)
		return Plugin_Continue;
	
	TF2_RespawnPlayer(client);
	if(!IsPlayerAlive(client))
		return Plugin_Continue;
	
	float pos[3];
	switch(cfg.GetInt("place", 2))
	{
		case 0:
		{
			pack.ReadFloatArray(pos, sizeof(pos));
			TeleportEntity(client, pos);
		}
		case 1:
		{
			int players[MAXTF2PLAYERS], count;
			for(int target = 1; target <= MaxClients; target++)
			{
				if(target != client && IsClientInGame(target) && IsPlayerAlive(target) && GetClientTeam(target) == team)
					players[count++] = target;
			}
			
			if(count)
			{
				int target = players[GetURandomInt() % count];
				GetClientAbsOrigin(target, pos);
				if(GetEntityFlags(target) & FL_DUCKING)
					MoveDucked(client, pos);
				else
					TeleportEntity(client, pos);
			}
		}
	}
	
	float uber = cfg.GetFloat("uber", 5.0);
	if(uber > 0.0)
		TF2_AddCondition(client, TFCond_UberchargedCanteen, uber);
	
	FF2R_EmitBossSoundToAll("sound_respawn", by, _, client, _, SNDLEVEL_TRAFFIC);
	return Plugin_Continue;
}

void Rage_Class(int client, TFClassType class, ConfigData cfg)
{
	float duration = cfg.GetFloat("duration");
	int players[MAXTF2PLAYERS];
	for(int group; group < Group_MAX; group++)
	{
		if(!IsChosen(cfg, group, Group_Boss))
			continue;
		
		int count = GetGroup(client, group, cfg, players);
		for(int i; i < count; i++)
		{
			int target = players[i];
			delete ClassTimer[target];
			if(duration > 0.0)
			{
				if(ClassOld[target] == TFClass_Unknown)
					ClassOld[target] = TF2_GetPlayerClass(target);
				
				ClassBy[target] = client;
				ClassTimer[target] = CreateTimer(duration, Timer_UndoClass, target);
			}
			else
			{
				ClassOld[target] = TFClass_Unknown;
			}
			
			TF2_SetPlayerClass(target, class, _, false);
			if(FF2R_GetBossData(target))
				FF2R_UpdateBossAttributes(target);
			else if(SDKSetSpeed)
				SDKCall(SDKSetSpeed, target);
		}
	}
}

Action Timer_UndoClass(Handle timer, int client)
{
	ClassTimer[client] = null;
	UndoClass(client);
	return Plugin_Continue;
}

void UndoClass(int client)
{
	delete ClassTimer[client];
	if(ClassOld[client] == TFClass_Unknown)
		return;
	
	TF2_SetPlayerClass(client, ClassOld[client], _, false);
	ClassOld[client] = TFClass_Unknown;
	if(FF2R_GetBossData(client))
	{
		FF2R_UpdateBossAttributes(client);
	}
	else if(IsPlayerAlive(client))
	{
		int health = GetClientHealth(client);
		TF2Tools_RegeneratePlayer(client);
		
		int maximum = GetEntProp(client, Prop_Data, "m_iMaxHealth");
		SetEntityHealth(client, health > maximum ? maximum : health);
	}
}

void Rage_Model(int client, const char[] ability, ConfigData cfg)
{
	char model[PLATFORM_MAX_PATH];
	if(!cfg.GetString("model", model, sizeof(model)) || !PrecacheModel(model))
	{
		LogError("[Boss] '%s' is missing 'model', or the file can't be used: '%s'", ability, model);
		return;
	}
	
	float duration = cfg.GetFloat("duration", 10.0);
	bool animations = cfg.GetBool("animations", true);
	
	int players[MAXTF2PLAYERS];
	for(int group; group < Group_MAX; group++)
	{
		if(!IsChosen(cfg, group, Group_Boss))
			continue;
		
		int count = GetGroup(client, group, cfg, players);
		for(int i; i < count; i++)
		{
			int target = players[i];
			if(!ModelBy[target])
			{
				GetEntPropString(target, Prop_Send, "m_iszCustomModel", ModelOld[target], sizeof(ModelOld[]));
				ModelOldAnims[target] = view_as<bool>(GetEntProp(target, Prop_Send, "m_bUseClassAnimations"));
			}
			
			ModelBy[target] = client;
			delete ModelTimer[target];
			if(duration > 0.0)
				ModelTimer[target] = CreateTimer(duration, Timer_UndoModel, target);
			
			SetModel(target, model, animations);
		}
	}
}

void SetModel(int client, const char[] model, bool animations)
{
	SetVariantString(model);
	AcceptEntityInput(client, "SetCustomModelWithClassAnimations");
	SetEntProp(client, Prop_Send, "m_bUseClassAnimations", animations);
}

Action Timer_UndoModel(Handle timer, int client)
{
	ModelTimer[client] = null;
	UndoModel(client);
	return Plugin_Continue;
}

void UndoModel(int client)
{
	if(ModelBy[client])
	{
		ModelBy[client] = 0;
		delete ModelTimer[client];
		SetModel(client, ModelOld[client], ModelOldAnims[client]);
	}
}

void Rage_Scale(int client, ConfigData cfg)
{
	float duration = cfg.GetFloat("duration", 10.0);
	
	int players[MAXTF2PLAYERS];
	for(int group; group < Group_MAX; group++)
	{
		float scale = cfg.GetFloat(GroupNames[group]);
		if(scale <= 0.0)
			continue;
		
		int count = GetGroup(client, group, cfg, players);
		for(int i; i < count; i++)
		{
			int target = players[i];
			ScaleBy[target] = client;
			delete ScaleTimer[target];
			ScaleTimer[target] = CreateTimer(duration, Timer_UndoScale, target);
			SetEntPropFloat(target, Prop_Send, "m_flModelScale", scale);
		}
	}
}

Action Timer_UndoScale(Handle timer, int client)
{
	ScaleTimer[client] = null;
	UndoScale(client);
	return Plugin_Continue;
}

void UndoScale(int client, bool removed = false)
{
	if(ScaleBy[client])
	{
		ScaleBy[client] = 0;
		delete ScaleTimer[client];
		SetEntPropFloat(client, Prop_Send, "m_flModelScale", removed ? 1.0 : GetSpecialScale(client));
	}
}

// The size a player has when nothing is changing it
float GetSpecialScale(int client)
{
	BossData boss = FF2R_GetBossData(client);
	if(boss)
	{
		AbilityData cfg = boss.GetAbility("special_scale");
		if(cfg.IsMyPlugin())
			return cfg.GetFloat("scale", 1.0);
	}
	return 1.0;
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

void PlayerTookDamage(int victim, int attacker, int inflictor, float damage, int damagetype, int weapon, const float damageForce[3], const float damagePosition[3], int damagecustom)
{
	if(IsShot(inflictor) && ShotStun[inflictor] > 0.0 && IsPlayerAlive(victim))
		TF2Tools_StunPlayer(victim, ShotStun[inflictor], 0.0, TF_STUNFLAGS_NORMALBONK, attacker);
	
	if(attacker < 1 || attacker > MaxClients || !NextHitUntil[attacker] || victim == attacker || GetClientTeam(victim) == GetClientTeam(attacker))
		return;
	
	BossData boss = FF2R_GetBossData(attacker);
	AbilityData cfg;
	if(boss && NextHitUntil[attacker] > GetGameTime())
		cfg = boss.GetAbility(NextHitAbility[attacker]);
	
	if(!cfg)
	{
		NextHitUntil[attacker] = 0.0;
		return;
	}
	
	if(!(damagetype & DMG_CLUB) && cfg.GetBool("melee", true))
		return;
	
	if(--NextHitsLeft[attacker] < 1)
		NextHitUntil[attacker] = 0.0;
	
	SetTarget(attacker, victim);
	
	// Not during the hit, because the slots can take the weapon that is hitting
	DataPack pack = new DataPack();
	pack.WriteCell(GetClientUserId(attacker));
	pack.WriteCell(BossLife[attacker]);
	RequestFrame(Frame_NextHit, pack);
}

int GetClosestEnemy(int client)
{
	int closest;
	float pos[3], other[3], best;
	GetClientAbsOrigin(client, pos);
	int team = GetClientTeam(client);
	for(int i = 1; i <= MaxClients; i++)
	{
		if(!IsClientInGame(i) || !IsPlayerAlive(i) || GetClientTeam(i) == team)
			continue;
		
		GetClientAbsOrigin(i, other);
		float distance = GetVectorDistance(pos, other, true);
		if(!closest || distance < best)
		{
			closest = i;
			best = distance;
		}
	}
	return closest;
}

void Frame_NextHit(DataPack pack)
{
	pack.Reset();
	int client = GetClientOfUserId(pack.ReadCell());
	bool same = client && pack.ReadCell() == BossLife[client] && IsPlayerAlive(client);
	delete pack;
	
	if(!same)
		return;
	
	BossData boss = FF2R_GetBossData(client);
	AbilityData cfg;
	if(boss)
		cfg = boss.GetAbility(NextHitAbility[client]);
	
	if(cfg)
		DoSlots(client, cfg, "low", "high");
}

void Rage_BlockWeapon(int client, ConfigData cfg)
{
	int slot = cfg.GetInt("weapon");
	float until = GetGameTime() + cfg.GetFloat("duration", 10.0);
	
	int players[MAXTF2PLAYERS];
	for(int group; group < Group_MAX; group++)
	{
		if(!IsChosen(cfg, group, Group_Target))
			continue;
		
		int count = GetGroup(client, group, cfg, players);
		for(int i; i < count; i++)
		{
			int target = players[i];
			BlockedSlot[target] = slot;
			BlockedUntil[target] = until;
			
			int weapon = GetPlayerWeaponSlot(target, slot);
			if(weapon == -1 || weapon != GetEntPropEnt(target, Prop_Send, "m_hActiveWeapon"))
				continue;
			
			// Take out the first other weapon, melee first
			for(int a = TFWeaponSlot_Melee; a >= TFWeaponSlot_Primary; a--)
			{
				int other = a == slot ? -1 : GetPlayerWeaponSlot(target, a);
				char classname[36];
				if(other != -1 && GetEntityClassname(other, classname, sizeof(classname)))
				{
					FakeClientCommand(target, "use %s", classname);
					break;
				}
			}
		}
	}
}

Action PlayerSwitchWeapon(int client, int weapon)
{
	if(!BlockedUntil[client] || weapon == -1)
		return Plugin_Continue;
	
	if(BlockedUntil[client] < GetGameTime())
	{
		BlockedUntil[client] = 0.0;
		return Plugin_Continue;
	}
	
	return GetPlayerWeaponSlot(client, BlockedSlot[client]) == weapon ? Plugin_Handled : Plugin_Continue;
}

void Rage_Outline(int client, ConfigData cfg)
{
	float duration = cfg.GetFloat("duration", 8.0);
	
	int players[MAXTF2PLAYERS];
	for(int group; group < Group_MAX; group++)
	{
		if(!IsChosen(cfg, group, Group_Enemies))
			continue;
		
		int count = GetGroup(client, group, cfg, players);
		for(int i; i < count; i++)
		{
			int target = players[i];
			OutlineBy[target] = client;
			delete OutlineTimer[target];
			OutlineTimer[target] = CreateTimer(duration, Timer_UndoOutline, target);
			SetEntProp(target, Prop_Send, "m_bGlowEnabled", true);
		}
	}
}

Action Timer_UndoOutline(Handle timer, int client)
{
	OutlineTimer[client] = null;
	UndoOutline(client);
	return Plugin_Continue;
}

void UndoOutline(int client)
{
	if(OutlineBy[client])
	{
		OutlineBy[client] = 0;
		delete OutlineTimer[client];
		SetEntProp(client, Prop_Send, "m_bGlowEnabled", false);
	}
}

void Rage_Particle(int client, ConfigData cfg)
{
	char effect[64];
	if(!cfg.GetString("particle", effect, sizeof(effect)))
		return;
	
	float duration = cfg.GetFloat("duration", 3.0);
	float height = cfg.GetFloat("height", 40.0);
	
	char attachment[64];
	cfg.GetString("attachment", attachment, sizeof(attachment));
	
	int players[MAXTF2PLAYERS];
	for(int group; group < Group_MAX; group++)
	{
		if(!IsChosen(cfg, group, Group_Boss))
			continue;
		
		int count = GetGroup(client, group, cfg, players);
		for(int i; i < count; i++)
		{
			AttachParticle(players[i], effect, duration, height, attachment);
		}
	}
}

void Rage_Color(int client, ConfigData cfg)
{
	int color[4];
	if(!GetColor(cfg, color))
		return;
	
	float duration = cfg.GetFloat("duration", 10.0);
	
	int players[MAXTF2PLAYERS];
	for(int group; group < Group_MAX; group++)
	{
		if(!IsChosen(cfg, group, Group_Boss))
			continue;
		
		int count = GetGroup(client, group, cfg, players);
		for(int i; i < count; i++)
		{
			int target = players[i];
			ColorBy[target] = client;
			delete ColorTimer[target];
			if(duration > 0.0)
				ColorTimer[target] = CreateTimer(duration, Timer_UndoColor, target);
			
			SetColor(target, color[0], color[1], color[2], color[3]);
		}
	}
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
	return boss && boss.GetAbility("special_color").IsMyPlugin();
}

// Later, so weapons and cosmetics are there too
void Frame_SpecialColor(int userid)
{
	int client = GetClientOfUserId(userid);
	int color[4];
	if(client && !ColorBy[client] && IsPlayerAlive(client) && HasSpecialColor(client) && GetColor(FF2R_GetBossData(client).GetAbility("special_color"), color))
		SetColor(client, color[0], color[1], color[2], color[3]);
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

void Rage_Fog(int client, ConfigData cfg)
{
	EndFog();
	
	int color[4] = { 255, 255, 255, 255 };
	GetColor(cfg, color);
	
	int fog = CreateEntityByName("env_fog_controller");
	if(fog == -1)
		return;
	
	char buffer[32];
	FormatEx(buffer, sizeof(buffer), "%d %d %d", color[0], color[1], color[2]);
	DispatchKeyValue(fog, "targetname", "ff2r_fog");
	DispatchKeyValue(fog, "fogenable", "1");
	DispatchKeyValue(fog, "fogcolor", buffer);
	DispatchKeyValue(fog, "fogcolor2", buffer);
	DispatchKeyValueFloat(fog, "fogstart", cfg.GetFloat("start", 64.0));
	DispatchKeyValueFloat(fog, "fogend", cfg.GetFloat("end", 384.0));
	DispatchKeyValueFloat(fog, "fogmaxdensity", cfg.GetFloat("density", 1.0));
	DispatchSpawn(fog);
	AcceptEntityInput(fog, "TurnOn");
	
	FogRef = EntIndexToEntRef(fog);
	FogBy = client;
	
	float duration = cfg.GetFloat("duration", 8.0);
	if(duration > 0.0)
		FogTimer = CreateTimer(duration, Timer_EndFog);
	
	bool boss = cfg.GetBool("boss", true);
	bool enemies = cfg.GetBool("enemies", true);
	bool allies = cfg.GetBool("allies", true);
	int team = GetClientTeam(client);
	for(int target = 1; target <= MaxClients; target++)
	{
		if(!IsClientInGame(target) || !(target == client ? boss : GetClientTeam(target) == team ? allies : enemies))
			continue;
		
		int before = GetEntPropEnt(target, Prop_Send, "m_PlayerFog.m_hCtrl");
		FogBefore[target] = before == -1 ? INVALID_ENT_REFERENCE : EntIndexToEntRef(before);
		FogOn[target] = true;
		SetEntPropEnt(target, Prop_Send, "m_PlayerFog.m_hCtrl", fog);
	}
}

Action Timer_EndFog(Handle timer)
{
	FogTimer = null;
	EndFog();
	return Plugin_Continue;
}

void EndFog()
{
	delete FogTimer;
	FogBy = 0;
	
	int fog = EntRefToEntIndex(FogRef);
	FogRef = INVALID_ENT_REFERENCE;
	
	for(int target = 1; target <= MaxClients; target++)
	{
		if(!FogOn[target])
			continue;
		
		FogOn[target] = false;
		
		// A respawn or an area of the map can have changed it in the meantime
		if(IsClientInGame(target) && GetEntPropEnt(target, Prop_Send, "m_PlayerFog.m_hCtrl") == fog)
			SetEntPropEnt(target, Prop_Send, "m_PlayerFog.m_hCtrl", EntRefToEntIndex(FogBefore[target]));
	}
	
	if(fog != -1)
		RemoveEntity(fog);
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

void Rage_Command(int client, ConfigData cfg)
{
	char command[256], ending[256];
	cfg.GetString("command", command, sizeof(command));
	cfg.GetString("end", ending, sizeof(ending));
	bool asPlayer = cfg.GetBool("as player", false);
	float duration = cfg.GetFloat("duration");
	
	bool anyone;
	int players[MAXTF2PLAYERS];
	for(int group; group < Group_MAX; group++)
	{
		if(!cfg.GetBool(GroupNames[group], false))
			continue;
		
		anyone = true;
		int count = GetGroup(client, group, cfg, players);
		for(int i; i < count; i++)
		{
			RunCommand(players[i], command, asPlayer);
			if(ending[0])
				RunCommandLater(players[i], ending, asPlayer, duration);
		}
	}
	
	if(!anyone)
	{
		RunCommand(0, command, false);
		if(ending[0])
			RunCommandLater(0, ending, false, duration);
	}
}

void RunCommand(int client, const char[] command, bool asPlayer)
{
	if(!command[0])
		return;
	
	char buffer[256], player[16];
	strcopy(buffer, sizeof(buffer), command);
	if(client)
	{
		FormatEx(player, sizeof(player), "#%d", GetClientUserId(client));
		ReplaceString(buffer, sizeof(buffer), "{player}", player);
	}
	
	if(asPlayer && client)
	{
		FakeClientCommand(client, "%s", buffer);
	}
	else
	{
		ServerCommand("%s", buffer);
	}
}

void RunCommandLater(int client, const char[] command, bool asPlayer, float delay)
{
	// Also runs when the boss is gone, so nothing stays on
	DataPack pack;
	CreateDataTimer(delay, Timer_Command, pack);
	pack.WriteCell(client ? GetClientUserId(client) : 0);
	pack.WriteCell(asPlayer);
	pack.WriteString(command);
}

Action Timer_Command(Handle timer, DataPack pack)
{
	pack.Reset();
	int userid = pack.ReadCell();
	int client = userid ? GetClientOfUserId(userid) : 0;
	if(userid && !client)
		return Plugin_Continue;
	
	bool asPlayer = pack.ReadCell();
	char command[256];
	pack.ReadString(command, sizeof(command));
	RunCommand(client, command, asPlayer);
	return Plugin_Continue;
}

Action OnKillIcon(Event event, const char[] name, bool dontBroadcast)
{
	int attacker = GetClientOfUserId(event.GetInt("attacker"));
	BossData boss;
	if(attacker)
		boss = FF2R_GetBossData(attacker);
	
	if(!boss)
		return Plugin_Continue;
	
	AbilityData cfg = boss.GetAbility("special_kill_icon");
	if(!cfg.IsMyPlugin())
		return Plugin_Continue;
	
	ConfigData icons = cfg.GetSection("icons");
	if(!icons)
		return Plugin_Continue;
	
	char key[64], icon[64];
	if(event.GetInt("weapon_def_index", -1) >= 0)
	{
		IntToString(event.GetInt("weapon_def_index"), key, sizeof(key));
		icons.GetString(key, icon, sizeof(icon));
	}
	
	if(!icon[0])
	{
		event.GetString("weapon", key, sizeof(key));
		if(!key[0] || !icons.GetString(key, icon, sizeof(icon)))
			icons.GetString("*", icon, sizeof(icon));
	}
	
	if(!icon[0])
		return Plugin_Continue;
	
	event.SetString("weapon", icon);
	event.SetString("weapon_logclassname", icon);
	return Plugin_Changed;
}

void UndoChanges(int client)
{
	UndoColor(client);
	UndoOutline(client);
	UndoSpeed(client);
	UndoModel(client);
	UndoScale(client);
	UndoGravity(client);
	UndoDizzy(client);
	UndoClass(client);
}

// For players who are leaving
void ForgetChanges(int client)
{
	SpeedBy[client] = 0;
	SpeedHooked[client] = false;
	HasSpecialSpeed[client] = false;
	ModelBy[client] = 0;
	ScaleBy[client] = 0;
	GravityBy[client] = 0;
	OutlineBy[client] = 0;
	ColorBy[client] = 0;
	DizzyBy[client] = 0;
	DizzyLife[client]++;
	TouchedAt[client] = 0.0;
	delete ColorTimer[client];
	delete ModelTimer[client];
	delete ScaleTimer[client];
	delete GravityTimer[client];
	delete OutlineTimer[client];
	delete ClassTimer[client];
	ClassOld[client] = TFClass_Unknown;
	ClassBy[client] = 0;
	Combo[client] = 0.0;
	ComboUntil[client] = 0.0;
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
	
	BossData boss = FF2R_GetBossData(client);
	AbilityData cfg;
	if(boss)
		cfg = boss.GetAbility("special_climb");
	
	float time = GetGameTime();
	if(!cfg || !(buttons & (1 << cfg.GetInt("button", 11))) || ClimbReadyAt[client] > time || !IsPlayerAlive(client)
		|| (GetEntityFlags(client) & (FL_ONGROUND|FL_INWATER)) || !FindWall(client, cfg.GetFloat("distance", 45.0)))
	{
		EndClimb(client);
		return false;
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
		return false;
	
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

void FindHits(int client, BossData cfg)
{
	HitCount[client] = 0;
	
	StringMapSnapshot snap = cfg.Snapshot();
	int length = snap.Length;
	for(int i; i < length && HitCount[client] < MAX_HITS; i++)
	{
		char key[64];
		snap.GetKey(i, key, sizeof(key));
		if(StrContains(key, "special_hit", false) || !cfg.GetAbility(key).IsMyPlugin())
			continue;
		
		HitReadyAt[client][HitCount[client]] = 0.0;
		HitStreak[client][HitCount[client]] = 0;
		strcopy(HitAbility[client][HitCount[client]], sizeof(HitAbility[][]), key);
		HitCount[client]++;
	}
	delete snap;
}

// If a list such as "5 ; 1105" has a number
bool ListHas(const char[] list, int number)
{
	char buffers[24][12];
	int count = ExplodeString(list, ";", buffers, sizeof(buffers), sizeof(buffers[]));
	for(int i; i < count; i++)
	{
		if(StringToInt(buffers[i]) == number)
			return true;
	}
	return false;
}

bool HitCounts(int attacker, int victim, int damagetype, ConfigData cfg)
{
	bool ranged = cfg.GetBool("ranged", false);
	if((damagetype & DMG_CLUB) ? ranged : (!ranged && cfg.GetBool("melee", true)))
		return false;
	
	if(GetURandomFloat() >= cfg.GetFloat("chance", 1.0))
		return false;
	
	char weapons[128];
	if(cfg.GetString("weapons", weapons, sizeof(weapons)))
	{
		int weapon = GetEntPropEnt(attacker, Prop_Send, "m_hActiveWeapon");
		if(weapon == -1 || !ListHas(weapons, GetEntProp(weapon, Prop_Send, "m_iItemDefinitionIndex")))
			return false;
	}
	
	int condition = cfg.GetInt("condition", -1);
	if(condition != -1 && !TF2_IsPlayerInCondition(attacker, view_as<TFCond>(condition)))
		return false;
	
	condition = cfg.GetInt("target condition", -1);
	if(condition != -1 && !TF2_IsPlayerInCondition(victim, view_as<TFCond>(condition)))
		return false;
	
	condition = cfg.GetInt("target without", -1);
	return condition == -1 || !TF2_IsPlayerInCondition(victim, view_as<TFCond>(condition));
}

void PlayerTakeDamagePost(int victim, int attacker, int inflictor, float damage, int damagetype)
{
	static bool active;	// What this activates can hurt players too
	if(active || damage <= 0.0 || attacker < 1 || attacker > MaxClients || attacker == victim || !HitCount[attacker] || !IsPlayerAlive(victim))
		return;
	
	if(GetClientTeam(attacker) == GetClientTeam(victim))
		return;
	
	BossData boss = FF2R_GetBossData(attacker);
	if(!boss)
		return;
	
	// Check all of them first, because one can give the condition that another one looks for
	bool counts[MAX_HITS];
	int hits = HitCount[attacker];
	for(int i; i < hits; i++)
	{
		AbilityData cfg = boss.GetAbility(HitAbility[attacker][i]);
		counts[i] = cfg && HitReadyAt[attacker][i] <= GetGameTime() && HitCounts(attacker, victim, damagetype, cfg);
		
		int every = counts[i] ? cfg.GetInt("every", 1) : 1;
		if(every > 1)
		{
			float within = cfg.GetFloat("within");
			if(within > 0.0 && GetGameTime() > HitStreakAt[attacker][i] + within)
				HitStreak[attacker][i] = 0;
			
			HitStreakAt[attacker][i] = GetGameTime();
			counts[i] = ++HitStreak[attacker][i] >= every;
			if(counts[i])
				HitStreak[attacker][i] = 0;
		}
	}
	
	active = true;
	for(int i; i < hits; i++)
	{
		if(!counts[i])
			continue;
		
		// What the one before did can have changed the boss
		boss = FF2R_GetBossData(attacker);
		AbilityData cfg;
		if(boss)
			cfg = boss.GetAbility(HitAbility[attacker][i]);
		
		if(!cfg)
			break;
		
		HitReadyAt[attacker][i] = GetGameTime() + cfg.GetFloat("cooldown");
		SetTarget(attacker, victim);
		DoSlots(attacker, cfg, "low", "high");
	}
	active = false;
}

void DropReviveMarker(int client)
{
	RoundState state = GameRules_GetRoundState();
	if(FF2R_GetBossData(client) && !FF2R_GetClientMinion(client) || (state != RoundState_RoundRunning && state != RoundState_Stalemate))
		return;
	
	int team = GetClientTeam(client);
	for(int target = 1; target <= MaxClients; target++)
	{
		if(target == client || !IsClientInGame(target) || !IsPlayerAlive(target))
			continue;
		
		BossData boss = FF2R_GetBossData(target);
		if(!boss)
			continue;
		
		AbilityData cfg = boss.GetAbility("special_revive_markers");
		if(!cfg.IsMyPlugin() || !(GetClientTeam(target) == team ? cfg.GetBool("allies", false) : cfg.GetBool("enemies", true)))
			continue;
		
		int limit = cfg.GetInt("limit");
		if(limit > 0 && MarkersLeft[client] >= limit)
			continue;
		
		MarkersLeft[client]++;
		int entity = CreateEntityByName("entity_revive_marker");
		if(entity == -1)
			return;
		
		
		float pos[3], ang[3];
		GetClientAbsOrigin(client, pos);
		GetClientAbsAngles(client, ang);
		pos[2] += 50.0;
		TeleportEntity(entity, pos, ang);
		SetEntPropEnt(entity, Prop_Send, "m_hOwner", client);
		SetEntProp(entity, Prop_Send, "m_iTeamNum", team);
		SetEntProp(entity, Prop_Send, "m_nBody", GetEntProp(client, Prop_Send, "m_iClass") - 1);
		DispatchSpawn(entity);
		
		static int offset;
		if(!offset)
			offset = FindSendPropInfo("CTFPlayer", "m_nForcedSkin");
		
		SetEntDataEnt2(client, offset + 4, entity);	// m_hReviveMarker
		
		float duration = cfg.GetFloat("duration", 30.0);
		if(duration > 0.0)
			KillAfter(entity, duration);
		
		return;
	}
}

void KillAfter(int entity, float time)
{
	char buffer[64];
	FormatEx(buffer, sizeof(buffer), "OnUser1 !self:Kill::%.1f:1", time);
	SetVariantString(buffer);
	AcceptEntityInput(entity, "AddOutput");
	AcceptEntityInput(entity, "FireUser1");
}

void Rage_SwitchTeam(int client, ConfigData cfg)
{
	if(cfg.GetBool("back", false))
	{
		for(int target = 1; target <= MaxClients; target++)
		{
			if(SwitchedBy[target] == client)
				SwitchBack(target);
		}
		return;
	}
	
	float duration = cfg.GetFloat("duration", 8.0);
	float uber = cfg.GetFloat("uber", 1.0);
	int team = GetClientTeam(client);
	
	int left;
	for(int target = 1; target <= MaxClients; target++)
	{
		if(IsClientInGame(target) && IsPlayerAlive(target) && GetClientTeam(target) != team)
			left++;
	}
	
	int players[MAXTF2PLAYERS];
	for(int group = Group_Target; group <= Group_Enemies; group++)
	{
		if(!IsChosen(cfg, group, Group_Enemies))
			continue;
		
		int count = GetGroup(client, group, cfg, players);
		for(int i; i < count && left > 1; i++)
		{
			int target = players[i];
			if(FF2R_GetBossData(target) || GetClientTeam(target) == team || TF2_IsPlayerInCondition(target, TFCond_Ubercharged))
				continue;
			
			if(!SwitchedBy[target])
				SwitchedFrom[target] = GetClientTeam(target);
			
			SwitchedBy[target] = client;
			delete SwitchTimer[target];
			if(duration > 0.0)
				SwitchTimer[target] = CreateTimer(duration, Timer_SwitchBack, target);
			
			SetTeamAlive(target, team);
			left--;
			if(uber > 0.0)
				TF2Tools_AddCondition(target, TFCond_Ubercharged, uber);
			
			FF2R_EmitBossSoundToAll("sound_switch_team", client, _, target, _, SNDLEVEL_TRAFFIC);
		}
	}
}

// The game kills players who change teams, unless they are dead already
void SetTeamAlive(int client, int team)
{
	int state = GetEntProp(client, Prop_Send, "m_lifeState");
	SetEntProp(client, Prop_Send, "m_lifeState", 2);
	ChangeClientTeam(client, team);
	SetEntProp(client, Prop_Send, "m_lifeState", state);
}

Action Timer_SwitchBack(Handle timer, int client)
{
	SwitchTimer[client] = null;
	SwitchBack(client);
	return Plugin_Continue;
}

void SwitchBack(int client)
{
	if(!SwitchedBy[client])
		return;
	
	SwitchedBy[client] = 0;
	delete SwitchTimer[client];
	if(GetClientTeam(client) > TFTeam_Spectator && GetClientTeam(client) != SwitchedFrom[client] && !FF2R_GetBossData(client))
		SetTeamAlive(client, SwitchedFrom[client]);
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
				SetEntityGravity(target, 0.001);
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
	SetEntityGravity(client, GetSpecialGravity(client));
	return Plugin_Continue;
}

void NormalGravity(int client)
{
	if(WeightlessTimer[client] || Abducted[client])
	{
		delete WeightlessTimer[client];
		Abducted[client] = false;
		SetEntityGravity(client, GetSpecialGravity(client));
	}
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
			SetEntityGravity(client, 0.001);
			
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
				SetEntityGravity(client, 1.0);
		}
	}
	
	if(AbductBeams.Length)
		return Plugin_Continue;
	
	AbductTimer = null;
	return Plugin_Stop;
}

void Rage_Bombs(int client, const char[] ability, ConfigData cfg)
{
	float interval = cfg.GetFloat("interval", 0.32);
	if(interval < 0.1)
		interval = 0.1;
	
	DataPack pack;
	CreateDataTimer(interval, Timer_Bombs, pack, TIMER_FLAG_NO_MAPCHANGE|TIMER_REPEAT);
	pack.WriteCell(GetClientUserId(client));
	pack.WriteCell(BossLife[client]);
	pack.WriteFloat(GetGameTime() + cfg.GetFloat("duration", 8.0));
	pack.WriteString(ability);
}

Action Timer_Bombs(Handle timer, DataPack pack)
{
	pack.Reset();
	int client = GetClientOfUserId(pack.ReadCell());
	if(!client || pack.ReadCell() != BossLife[client] || !IsPlayerAlive(client) || GetGameTime() > pack.ReadFloat())
		return Plugin_Stop;
	
	char ability[64];
	pack.ReadString(ability, sizeof(ability));
	
	BossData boss = FF2R_GetBossData(client);
	AbilityData cfg;
	if(boss)
		cfg = boss.GetAbility(ability);
	
	if(!cfg)
		return Plugin_Stop;
	
	char model[PLATFORM_MAX_PATH];
	if(cfg.GetString("model", model, sizeof(model)))
		PrecacheModel(model);
	
	float speed = cfg.GetFloat("speed", 500.0);
	float pos[3], vel[3];
	GetClientEyePosition(client, pos);
	
	int minimum = cfg.GetInt("minimum", 3);
	int maximum = cfg.GetInt("maximum", 5);
	int count = GetRandomInt(minimum, maximum > minimum ? maximum : minimum);
	for(int i; i < count; i++)
	{
		int entity = CreateEntityByName("tf_projectile_pipe");
		if(entity == -1)
			break;
		
		vel[0] = GetRandomFloat(-speed, speed);
		vel[1] = GetRandomFloat(-speed, speed);
		SetEntProp(entity, Prop_Send, "m_iTeamNum", GetClientTeam(client));
		SetEntPropFloat(entity, Prop_Data, "m_flDamage", cfg.GetFloat("damage", 55.0));
		SetEntPropEnt(entity, Prop_Send, "m_hOwnerEntity", client);
		SetEntPropEnt(entity, Prop_Send, "m_hThrower", client);
		DispatchSpawn(entity);
		SetEntPropFloat(entity, Prop_Data, "m_flDetonateTime", GetGameTime() + cfg.GetFloat("fuse", 3.0));
		if(model[0])
			SetEntityModel(entity, model);
		
		TeleportEntity(entity, pos, vel, vel);
	}
	
	return Plugin_Continue;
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

public void OnEntityCreated(int entity, const char[] classname)
{
	if(!StrContains(classname, "tf_projectile_"))
		SDKHook(entity, SDKHook_SpawnPost, ProjectileSpawnPost);
}

int GetProjectileOwner(int entity)
{
	int owner = GetEntPropEnt(entity, Prop_Send, "m_hOwnerEntity");
	if(owner > MaxClients && HasEntProp(owner, Prop_Send, "m_hBuilder"))
		owner = GetEntPropEnt(owner, Prop_Send, "m_hBuilder");
	
	return (owner > 0 && owner <= MaxClients && IsClientInGame(owner)) ? owner : 0;
}

void ProjectileSpawnPost(int entity)
{
	if(HasEntProp(entity, Prop_Send, "m_hOwnerEntity"))
		RequestFrame(Frame_ProjectileSpawned, EntIndexToEntRef(entity));	// The game doesn't always know the owner yet
}

void Frame_ProjectileSpawned(int ref)
{
	int entity = EntRefToEntIndex(ref);
	int client = entity == INVALID_ENT_REFERENCE ? 0 : GetProjectileOwner(entity);
	if(!client)
		return;
	
	BossData boss = FF2R_GetBossData(client);
	AbilityData cfg;
	if(boss)
	{
		cfg = boss.GetAbility("special_projectile_blast");
		if(cfg.IsMyPlugin())
		{
			char kind[64], classname[64];
			GetEntityClassname(entity, classname, sizeof(classname));
			if(!cfg.GetString("projectile", kind, sizeof(kind)) || StrEqual(kind, classname, false))
				SDKHook(entity, SDKHook_Think, ProjectileThink);
		}
		
		cfg = boss.GetAbility("special_projectile_effect");
	}
	
	char particle[64];
	if(!cfg.IsMyPlugin() || !cfg.GetString("particle", particle, sizeof(particle)))
		return;
	
	int count = cfg.GetInt("count", 1);
	for(int i; i < count; i++)
	{
		AttachParticle(entity, particle, 30.0, 0.0);
	}
}

void ProjectileThink(int entity)
{
	int client = GetProjectileOwner(entity);
	BossData boss;
	if(client)
		boss = FF2R_GetBossData(client);
	
	AbilityData cfg;
	if(boss)
		cfg = boss.GetAbility("special_projectile_blast");
	
	if(!cfg)
		return;
	
	float pos1[3], pos2[3], distances[MAXTF2PLAYERS];
	GetEntPropVector(entity, Prop_Data, "m_vecAbsOrigin", pos1);
	
	int players[MAXTF2PLAYERS];
	int count = GetGroup(client, Group_Enemies, null, players);
	float closest = 99999.0;
	for(int i; i < count; i++)
	{
		GetClientAbsOrigin(players[i], pos2);
		distances[i] = GetVectorDistance(pos1, pos2);
		pos2[2] += 41.0;
		float middle = GetVectorDistance(pos1, pos2);
		if(middle < distances[i])
			distances[i] = middle;
		
		if(distances[i] < closest)
			closest = distances[i];
	}
	
	if(closest > cfg.GetFloat("distance", 80.0))
		return;
	
	SDKUnhook(entity, SDKHook_Think, ProjectileThink);
	
	char buffer[PLATFORM_MAX_PATH];
	if(cfg.GetString("particle", buffer, sizeof(buffer), "ExplosionCore_MidAir"))
		ShowParticle(pos1, buffer, 1.0);
	
	if(cfg.GetString("sound", buffer, sizeof(buffer), "weapons/explode3.wav"))
	{
		PrecacheSound(buffer);
		EmitSoundToAll(buffer, SOUND_FROM_WORLD, _, SNDLEVEL_TRAFFIC, _, _, _, _, pos1);
	}
	
	float radius = cfg.GetFloat("radius", 80.0);
	float damage = cfg.GetFloat("damage", 40.0);
	RemoveEntity(entity);
	
	for(int i; i < count; i++)
	{
		if(distances[i] <= radius)
			SDKHooks_TakeDamage(players[i], client, client, damage, DMG_BLAST|DMG_PREVENT_PHYSICS_FORCE);
	}
}

void Rage_Projectiles(int client, const char[] ability, ConfigData cfg)
{
	int count = cfg.GetInt("count", 1);
	float interval = cfg.GetFloat("interval");
	if(interval <= 0.0)
	{
		for(int i; i < count; i++)
		{
			ShootProjectile(client, cfg, i);
		}
		return;
	}
	
	if(interval < 0.01)
		interval = 0.01;
	
	if(cfg.GetBool("freeze", false))
		HoldPlayer(client, interval * float(count), true);
	
	DataPack pack;
	
	// Timers are only checked every 0.1 seconds, below that several shots go at once
	int burst = interval < 0.1 ? RoundToNearest(0.1 / interval) : 1;
	CreateDataTimer(interval < 0.1 ? 0.1 : interval, Timer_Projectiles, pack, TIMER_FLAG_NO_MAPCHANGE|TIMER_REPEAT);
	pack.WriteCell(GetClientUserId(client));
	pack.WriteCell(BossLife[client]);
	pack.WriteString(ability);
	pack.WriteCell(count);
	pack.WriteCell(burst);
	pack.WriteCell(0);
}

Action Timer_Projectiles(Handle timer, DataPack pack)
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
	
	int count = pack.ReadCell();
	int burst = pack.ReadCell();
	DataPackPos position = pack.Position;
	int shot = pack.ReadCell();
	
	for(int i; i < burst && shot < count; i++)
	{
		ShootProjectile(client, cfg, shot);
		shot++;
	}
	
	pack.Position = position;
	pack.WriteCell(shot);
	return shot < count ? Plugin_Continue : Plugin_Stop;
}

// Turns the angles to a random enemy near the crosshair that the boss can see
bool AimAtEnemy(int client, const float pos[3], float ang[3], float limit)
{
	int players[MAXTF2PLAYERS], found[MAXTF2PLAYERS];
	int count = GetGroup(client, Group_Enemies, null, players);
	int amount;
	
	float look[3], pos2[3], vec[3];
	GetAngleVectors(ang, look, NULL_VECTOR, NULL_VECTOR);
	for(int i; i < count; i++)
	{
		if(!CanSeeFrom(client, players[i]))
			continue;
		
		GetClientEyePosition(players[i], pos2);
		MakeVectorFromPoints(pos, pos2, vec);
		NormalizeVector(vec, vec);
		
		float dot = GetVectorDotProduct(look, vec);
		if(dot > 1.0)
			dot = 1.0;
		
		if(RadToDeg(ArcCosine(dot)) <= limit)
			found[amount++] = players[i];
	}
	
	if(!amount)
		return false;
	
	GetClientEyePosition(found[GetURandomInt() % amount], pos2);
	pos2[2] -= 20.0;
	MakeVectorFromPoints(pos, pos2, vec);
	GetVectorAngles(vec, ang);
	return true;
}

void ShootProjectile(int client, ConfigData cfg, int shot)
{
	char classname[48], from[16];
	cfg.GetString("classname", classname, sizeof(classname), "tf_projectile_rocket");
	cfg.GetString("from", from, sizeof(from), "eyes");
	
	float pos[3], ang[3], vel[3];
	if(StrEqual(from, "eyes", false))
	{
		float spread = cfg.GetFloat("spread");
		GetClientEyePosition(client, pos);
		GetClientEyeAngles(client, ang);
		
		float limit = cfg.GetFloat("auto aim");
		if(limit > 0.0 && !AimAtEnemy(client, pos, ang, limit))
			return;
		
		ang[0] -= cfg.GetFloat("pitch");
		ang[1] += float(shot) * cfg.GetFloat("turn");
		ang[0] += GetRandomFloat(-spread, spread);
		ang[1] += GetRandomFloat(-spread, spread);
	}
	else
	{
		bool sky = StrEqual(from, "sky", false);
		float radius = cfg.GetFloat("radius", 450.0);
		GetClientAbsOrigin(client, pos);
		pos[0] += GetRandomFloat(-radius, radius);
		pos[1] += GetRandomFloat(-radius, radius);
		pos[2] += sky ? cfg.GetFloat("height", 800.0) : 10.0;
		ang[0] = sky ? GetRandomFloat(50.0, 89.5) : -90.0;
		ang[1] = GetRandomFloat(-180.0, 180.0);
		
		// Below a roof they fall from the ceiling
		if(sky)
		{
			float start[3];
			GetClientEyePosition(client, start);
			TR_TraceRayFilter(start, pos, MASK_SOLID, RayType_EndPoint, TraceRay_NoPlayers);
			if(TR_DidHit())
			{
				TR_GetEndPosition(pos);
				pos[2] -= 20.0;
			}
		}
	}
	
	GetAngleVectors(ang, vel, NULL_VECTOR, NULL_VECTOR);
	ScaleVector(vel, cfg.GetFloat("speed", 1100.0));
	
	int entity = CreateEntityByName(classname);
	if(entity == -1)
	{
		LogError("[Boss] '%s' is not a kind of projectile", classname);
		return;
	}
	
	int team = GetClientTeam(client);
	bool pipe = !StrContains(classname, "tf_projectile_pipe");
	float damage = cfg.GetFloat("damage", 60.0);
	
	char buffer[PLATFORM_MAX_PATH];
	bool crit;
	if(cfg.GetString("crit", buffer, sizeof(buffer)))
		crit = StrEqual(buffer, "true", false) || GetURandomFloat() < StringToFloat(buffer);
	
	SetEntPropEnt(entity, Prop_Send, "m_hOwnerEntity", client);
	SetEntProp(entity, Prop_Send, "m_iTeamNum", team);
	SetEntProp(entity, Prop_Send, "m_nSkin", team - 2);
	if(HasEntProp(entity, Prop_Send, "m_hThrower"))
		SetEntPropEnt(entity, Prop_Send, "m_hThrower", client);
	
	if(HasEntProp(entity, Prop_Send, "m_bCritical"))
		SetEntProp(entity, Prop_Send, "m_bCritical", crit);
	
	if(pipe)
		SetEntPropFloat(entity, Prop_Data, "m_flDamage", damage);
	
	TeleportEntity(entity, pos, ang, NULL_VECTOR);
	DispatchSpawn(entity);
	
	// Rockets and the likes keep their damage behind this one
	static int offset;
	if(!offset)
		offset = FindSendPropInfo("CTFProjectile_Rocket", "m_iDeflected") + 4;
	
	if(pipe)
		SetEntPropFloat(entity, Prop_Data, "m_flDetonateTime", GetGameTime() + cfg.GetFloat("fuse", 2.0));
	else if(StrEqual(classname, "tf_projectile_rocket") || StrEqual(classname, "tf_projectile_sentryrocket"))
		SetEntDataFloat(entity, offset, damage, true);
	
	if(cfg.GetString("model", buffer, sizeof(buffer)) && PrecacheModel(buffer))
		SetEntityModel(entity, buffer);
	
	TeleportEntity(entity, pos, ang, vel);
	
	if(cfg.GetString("particle", buffer, sizeof(buffer)))
		AttachParticle(entity, buffer, 30.0, 0.0);
	
	if(entity < sizeof(ShotRef))
	{
		ShotRef[entity] = EntIndexToEntRef(entity);
		ShotStun[entity] = cfg.GetFloat("stun");
		ShotBlast[entity] = cfg.GetFloat("blast");
		ShotRadius[entity] = cfg.GetFloat("blast radius", 150.0);
		ShotBuildings[entity] = cfg.GetFloat("blast buildings");
		ShotLow[entity] = cfg.GetInt("blast low", cfg.GetInt("blast high"));
		ShotHigh[entity] = cfg.GetInt("blast high", ShotLow[entity]);
	}
	
	if(cfg.GetString("sound", buffer, sizeof(buffer)))
	{
		PrecacheSound(buffer);
		EmitSoundToAll(buffer, StrEqual(from, "eyes", false) ? client : entity, SNDCHAN_STATIC, SNDLEVEL_TRAFFIC);
	}
}

// If it is a projectile of "rage_projectiles"
bool IsShot(int entity)
{
	return entity > MaxClients && entity < sizeof(ShotRef) && ShotRef[entity] && ShotRef[entity] == EntIndexToEntRef(entity);
}

void BlastShot(int entity)
{
	float damage = ShotBlast[entity];
	float buildings = ShotBuildings[entity];
	ShotRef[entity] = 0;
	int low = ShotLow[entity], high = ShotHigh[entity];
	if(damage <= 0.0 && buildings <= 0.0 && !low)
		return;
	
	int client = GetProjectileOwner(entity);
	if(!client || !IsPlayerAlive(client))
		return;
	
	float pos1[3], pos2[3];
	GetEntPropVector(entity, Prop_Data, "m_vecAbsOrigin", pos1);
	int players[MAXTF2PLAYERS];
	int count = GetGroup(client, Group_Enemies, null, players);
	for(int i; i < count; i++)
	{
		GetClientAbsOrigin(players[i], pos2);
		if(GetVectorDistance(pos1, pos2) > ShotRadius[entity])
			continue;
		
		if(damage > 0.0)
			SDKHooks_TakeDamage(players[i], client, client, damage, DMG_BLAST|DMG_PREVENT_PHYSICS_FORCE);
		
		if(low && IsPlayerAlive(players[i]))
		{
			SetTarget(client, players[i]);
			FF2R_DoBossSlot(client, low, high);
		}
	}
	
	if(buildings <= 0.0)
		return;
	
	int team = GetClientTeam(client);
	int building = -1;
	while((building = FindEntityByClassname(building, "obj_*")) != -1)
	{
		if(GetEntProp(building, Prop_Send, "m_iTeamNum") == team)
			continue;
		
		GetEntPropVector(building, Prop_Data, "m_vecAbsOrigin", pos2);
		if(GetVectorDistance(pos1, pos2) <= ShotRadius[entity])
			SDKHooks_TakeDamage(building, client, client, buildings, DMG_BLAST);
	}
}

public void OnEntityDestroyed(int entity)
{
	if(entity <= MaxClients || !IsValidEntity(entity))
		return;
	
	if(IsShot(entity))
		BlastShot(entity);
	
	if(!AnyBlackHole)
		return;
	
	char classname[48], wanted[48];
	GetEntityClassname(entity, classname, sizeof(classname));
	if(StrContains(classname, "tf_projectile_") || !HasEntProp(entity, Prop_Send, "m_hOwnerEntity"))
		return;
	
	int client = GetProjectileOwner(entity);
	if(!client || !IsPlayerAlive(client))
		return;
	
	BossData boss = FF2R_GetBossData(client);
	AbilityData cfg;
	if(boss)
		cfg = boss.GetAbility("special_black_hole");
	
	if(!cfg.IsMyPlugin())
		return;
	
	cfg.GetString("classname", wanted, sizeof(wanted), "tf_projectile_rocket");
	if(!StrEqual(classname, wanted, false))
		return;
	
	if(!BlackHoles)
		BlackHoles = new ArrayList(sizeof(BlackHole));
	
	int count;
	BlackHole hole;
	for(int i = BlackHoles.Length - 1; i >= 0; i--)
	{
		BlackHoles.GetArray(i, hole);
		if(hole.Boss == client)
			count++;
	}
	
	if(count >= cfg.GetInt("limit", 5))
		return;
	
	float duration = cfg.GetFloat("duration", 4.0);
	hole.Boss = client;
	hole.Life = BossLife[client];
	hole.Until = GetGameTime() + duration;
	hole.Radius = cfg.GetFloat("radius", 300.0);
	hole.Force = cfg.GetFloat("force", 200.0);
	hole.Damage = cfg.GetFloat("damage", 5.0);
	GetEntPropVector(entity, Prop_Data, "m_vecAbsOrigin", hole.Pos);
	BlackHoles.PushArray(hole);
	
	if(!BlackHoleTimer)
		BlackHoleTimer = CreateTimer(0.1, Timer_BlackHoles, _, TIMER_REPEAT);
	
	if(cfg.GetString("particle", wanted, sizeof(wanted)))
	{
		ShowParticle(hole.Pos, wanted, duration);
	}
	else
	{
		ShowParticle(hole.Pos, "eb_tp_vortex01", duration);
		ShowParticle(hole.Pos, "raygun_projectile_blue_crit", duration);
		ShowParticle(hole.Pos, "eyeboss_vortex_blue", duration);
	}
}

void ShowParticle(const float pos[3], const char[] effect, float duration)
{
	int entity = CreateEntityByName("info_particle_system");
	if(entity == -1)
		return;
	
	TeleportEntity(entity, pos);
	DispatchKeyValue(entity, "effect_name", effect);
	DispatchSpawn(entity);
	ActivateEntity(entity);
	AcceptEntityInput(entity, "Start");
	KillAfter(entity, duration);
}

Action Timer_BlackHoles(Handle timer)
{
	BlackHole hole;
	float pos[3], vel[3];
	int players[MAXTF2PLAYERS];
	for(int i = BlackHoles.Length - 1; i >= 0; i--)
	{
		BlackHoles.GetArray(i, hole);
		int client = hole.Boss;
		if(!IsClientInGame(client) || BossLife[client] != hole.Life || GetGameTime() > hole.Until)
		{
			BlackHoles.Erase(i);
			continue;
		}
		
		int count = GetGroup(client, Group_Enemies, null, players);
		for(int a; a < count; a++)
		{
			int target = players[a];
			GetClientAbsOrigin(target, pos);
			pos[2] += 40.0;
			if(GetVectorDistance(pos, hole.Pos, true) > hole.Radius * hole.Radius)
				continue;
			
			SubtractVectors(hole.Pos, pos, vel);
			NormalizeVector(vel, vel);
			ScaleVector(vel, hole.Force);
			if(vel[2] > 0.0 && vel[2] < 270.0)
				vel[2] = 270.0;	// Less doesn't lift them off the ground
			
			TeleportEntity(target, NULL_VECTOR, NULL_VECTOR, vel);
			if(hole.Damage > 0.0)
				SDKHooks_TakeDamage(target, client, client, hole.Damage, DMG_SHOCK|DMG_PREVENT_PHYSICS_FORCE);
		}
	}
	
	if(BlackHoles.Length)
		return Plugin_Continue;
	
	BlackHoleTimer = null;
	return Plugin_Stop;
}

void Rage_Beam(int client, const char[] ability, ConfigData cfg)
{
	float duration = cfg.GetFloat("duration");
	if(duration < 0.0)
	{
		EndBeam(client);
		return;
	}
	
	float delay = cfg.GetFloat("delay", 1.0);
	strcopy(BeamAbility[client], sizeof(BeamAbility[]), ability);
	BeamStarted[client] = false;
	BeamAt[client] = GetGameTime() + delay;
	BeamUntil[client] = BeamAt[client] + duration;
	GetClientEyeAngles(client, BeamAngles[client]);
	
	float total = delay + duration;
	if(total > 0.0)
	{
		if(cfg.GetBool("freeze", true))
			HoldPlayer(client, total + 0.1, true);
		
		if(cfg.GetBool("uber", false))
			TF2Tools_AddCondition(client, TFCond_Ubercharged, total + 0.4, client);
	}
	
	if(delay <= 0.0)
		return;
	
	FF2R_EmitBossSoundToAll("sound_beam_charge", client, _, client, SNDCHAN_STATIC, SNDLEVEL_TRAFFIC);
	
	char effect[64];
	if(cfg.GetString("particle", effect, sizeof(effect)))
		AttachParticle(client, effect, delay, 60.0);
}

void EndBeam(int client)
{
	if(BeamAt[client])
	{
		BeamAt[client] = 0.0;
		ReleaseHold(client);
		FF2R_EmitBossSoundToAll("sound_beam_end", client, _, client, SNDCHAN_STATIC, SNDLEVEL_TRAFFIC);
	}
}

void Beam(int client)
{
	BossData boss = FF2R_GetBossData(client);
	AbilityData cfg;
	if(boss && IsPlayerAlive(client))
		cfg = boss.GetAbility(BeamAbility[client]);
	
	float time = GetGameTime();
	if(!cfg || (BeamStarted[client] && time >= BeamUntil[client]))
	{
		if(cfg)
			EndBeam(client);
		
		BeamAt[client] = 0.0;
		return;
	}
	
	if(!BeamStarted[client])
	{
		BeamStarted[client] = true;
		FF2R_EmitBossSoundToAll("sound_beam_start", client, _, client, SNDCHAN_STATIC, SNDLEVEL_TRAFFIC);
	}
	
	float interval = cfg.GetFloat("interval", 0.1);
	if(interval < 0.05)
		interval = 0.05;
	
	BeamAt[client] = time + interval;
	float show = time + interval < BeamUntil[client] ? interval + 0.05 : 0.5;
	
	float pos[3], ang[3], end[3];
	GetClientEyePosition(client, pos);
	if(cfg.GetBool("turn", true))
		GetClientEyeAngles(client, ang);
	else
		ang = BeamAngles[client];
	
	pos[2] += cfg.GetFloat("height");
	
	float distance = cfg.GetFloat("distance", 2000.0);
	float radius = cfg.GetFloat("width", 20.0) / 2.0;
	GetAngleVectors(ang, ang, NULL_VECTOR, NULL_VECTOR);
	end = ang;
	ScaleVector(end, distance);
	AddVectors(pos, end, end);
	
	Handle trace = TR_TraceRayFilterEx(pos, end, MASK_SOLID_BRUSHONLY, RayType_EndPoint, TraceRay_NoPlayers);
	if(TR_DidHit(trace))
		TR_GetEndPosition(end, trace);
	delete trace;
	
	float length = GetVectorDistance(pos, end);
	float near = cfg.GetFloat("damage", 20.0);
	float far = cfg.GetFloat("far damage", near);
	int team = GetClientTeam(client);
	for(int target = 1; target <= MaxClients; target++)
	{
		if(target == client || !IsClientInGame(target) || !IsPlayerAlive(target) || GetClientTeam(target) == team)
			continue;
		
		float part = BeamHits(target, pos, ang, length, radius);
		if(part >= 0.0)
			SDKHooks_TakeDamage(target, client, client, near + (far - near) * part / distance, DMG_ENERGYBEAM|DMG_PREVENT_PHYSICS_FORCE);
	}
	
	near = cfg.GetFloat("buildings", 20.0);
	far = cfg.GetFloat("far buildings", near);
	if(near > 0.0 || far > 0.0)
	{
		int entity = -1;
		while((entity = FindEntityByClassname(entity, "obj_*")) != -1)
		{
			if(GetEntProp(entity, Prop_Send, "m_iTeamNum") == team)
				continue;
			
			float part = BeamHits(entity, pos, ang, length, radius);
			if(part >= 0.0)
				SDKHooks_TakeDamage(entity, client, client, near + (far - near) * part / distance, DMG_ENERGYBEAM);
		}
	}
	
	int color[4] = { 255, 125, 80, 255 };
	GetColor(cfg, color);
	
	pos[2] -= 10.0;	// Not in the boss's own view
	float width = radius * 2.0;
	if(width > 100.0)
		width = 100.0;
	else if(width < 2.0)
		width = 2.0;
	
	TE_SetupBeamPoints(pos, end, BeamSprite, 0, 0, 0, show, width, width, 0, 0.0, color, 3);
	TE_SendToAll();
	color = { 255, 255, 255, 255 };
	TE_SetupBeamPoints(pos, end, BeamSprite, 0, 0, 0, show, width * 0.4, width * 0.4, 0, 0.0, color, 3);
	TE_SendToAll();
}

// How far along the beam something is hit, -1.0 if it isn't
float BeamHits(int entity, const float start[3], const float dir[3], float length, float radius)
{
	float pos[3], mins[3], maxs[3], vec[3];
	GetEntPropVector(entity, Prop_Data, "m_vecAbsOrigin", pos);
	GetEntPropVector(entity, Prop_Send, "m_vecMins", mins);
	GetEntPropVector(entity, Prop_Send, "m_vecMaxs", maxs);
	
	// The point of the beam that is nearest to the middle
	for(int i; i < 3; i++)
	{
		vec[i] = pos[i] + (mins[i] + maxs[i]) / 2.0 - start[i];
	}
	
	float part = GetVectorDotProduct(vec, dir);
	if(part < 0.0)
		part = 0.0;
	else if(part > length)
		part = length;
	
	for(int i; i < 3; i++)
	{
		float point = start[i] + dir[i] * part - pos[i];
		if(point < mins[i] - radius || point > maxs[i] + radius)
			return -1.0;
	}
	return part;
}

void Rage_Disguise(int client, const char[] ability, ConfigData cfg)
{
	float delay = cfg.GetFloat("delay");
	if(delay <= 0.0)
	{
		Disguise(client, cfg);
		return;
	}
	
	TF2Tools_AddCondition(client, TFCond_Disguising, delay, client);
	DataPack pack;
	CreateDataTimer(delay, Timer_Disguise, pack, TIMER_FLAG_NO_MAPCHANGE);
	pack.WriteCell(GetClientUserId(client));
	pack.WriteCell(BossLife[client]);
	pack.WriteString(ability);
}

Action Timer_Disguise(Handle timer, DataPack pack)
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
		Disguise(client, cfg);
	
	return Plugin_Continue;
}

void Disguise(int client, ConfigData cfg)
{
	int players[MAXTF2PLAYERS];
	int count = GetGroup(client, Group_Enemies, null, players);
	if(!count)
		return;
	
	int target = players[GetURandomInt() % count];
	TFClassType class;
	char buffer[16];
	cfg.GetString("class", buffer, sizeof(buffer), "random");
	if(StrEqual(buffer, "target", false))
	{
		target = GetTarget(client);
		if(!target)
			return;
	}
	else if(!StrEqual(buffer, "random", false))
	{
		class = TF2_GetClass(buffer);
	}
	
	if(class == TFClass_Unknown)
		class = TF2_GetPlayerClass(target);
	
	float duration = cfg.GetFloat("duration", 10.0);
	
	// A custom model would still show through the disguise
	if(!ModelBy[client])
	{
		GetEntPropString(client, Prop_Send, "m_iszCustomModel", ModelOld[client], sizeof(ModelOld[]));
		ModelOldAnims[client] = view_as<bool>(GetEntProp(client, Prop_Send, "m_bUseClassAnimations"));
	}
	ModelBy[client] = client;
	delete ModelTimer[client];
	SetModel(client, "", true);
	
	TF2_AddCondition(client, TFCond_Disguised, duration > 0.0 ? duration : TFCondDuration_Infinite);
	SetEntProp(client, Prop_Send, "m_nDisguiseTeam", GetClientTeam(target));
	SetEntProp(client, Prop_Send, "m_nDisguiseClass", class);
	SetEntPropEnt(client, Prop_Send, "m_hDisguiseTarget", target);
	SetEntProp(client, Prop_Send, "m_iDisguiseHealth", GetClientHealth(target));
	Disguised[client] = true;
}

public void TF2_OnConditionRemoved(int client, TFCond condition)
{
	if(condition == TFCond_Disguised && Disguised[client])
	{
		Disguised[client] = false;
		UndoModel(client);
	}
}

void Rage_Disarm(int client, ConfigData cfg)
{
	char buffer[32], buffers[6][8];
	cfg.GetString("slots", buffer, sizeof(buffer), "0 ; 1");
	int slots = ExplodeString(buffer, ";", buffers, sizeof(buffers), sizeof(buffers[]));
	int amount = cfg.GetInt("random");
	if(amount < 1 || amount > slots)
		amount = slots;
	
	float duration = cfg.GetFloat("duration");
	
	int players[MAXTF2PLAYERS];
	for(int group = Group_Target; group <= Group_Enemies; group++)
	{
		if(!IsChosen(cfg, group, Group_Enemies))
			continue;
		
		int count = GetGroup(client, group, cfg, players);
		for(int i; i < count; i++)
		{
			int target = players[i];
			int order[6];
			for(int a; a < slots; a++)
			{
				order[a] = StringToInt(buffers[a]);
			}
			SortIntegers(order, slots, Sort_Random);
			
			for(int a; a < amount; a++)
			{
				TF2_RemoveWeaponSlot(target, order[a]);
			}
			
			for(int slot; slot < 3; slot++)
			{
				int weapon = GetPlayerWeaponSlot(target, slot);
				if(weapon != -1)
				{
					SetEntPropEnt(target, Prop_Send, "m_hActiveWeapon", weapon);
					break;
				}
			}
			
			if(duration > 0.0 && !FF2R_GetBossData(target))
			{
				delete DisarmTimer[target];
				DisarmTimer[target] = CreateTimer(duration, Timer_Rearm, target);
			}
		}
	}
}

Action Timer_Rearm(Handle timer, int client)
{
	DisarmTimer[client] = null;
	if(IsPlayerAlive(client) && !FF2R_GetBossData(client))
	{
		int health = GetClientHealth(client);
		TF2_RegeneratePlayer(client);
		SetEntityHealth(client, health);
	}
	return Plugin_Continue;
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

void Rage_Skin(int client, ConfigData cfg)
{
	char buffer[16];
	cfg.GetString("skin", buffer, sizeof(buffer), "1");
	int skin = StrEqual(buffer, "random", false) ? GetURandomInt() % cfg.GetInt("count", 2) : StringToInt(buffer);
	SetEntProp(client, Prop_Send, "m_bForcedSkin", true);
	SetEntProp(client, Prop_Send, "m_nForcedSkin", skin);
	HasSkin[client] = true;
	
	delete SkinTimer[client];
	float duration = cfg.GetFloat("duration");
	if(duration > 0.0)
		SkinTimer[client] = CreateTimer(duration, Timer_UndoSkin, client);
}

Action Timer_UndoSkin(Handle timer, int client)
{
	SkinTimer[client] = null;
	UndoSkin(client);
	return Plugin_Continue;
}

void UndoSkin(int client)
{
	delete SkinTimer[client];
	if(HasSkin[client])
	{
		HasSkin[client] = false;
		SetEntProp(client, Prop_Send, "m_bForcedSkin", false);
		SetEntProp(client, Prop_Send, "m_nForcedSkin", 0);
	}
}

void ChangeRagdoll(int attacker, int client)
{
	BossData boss = FF2R_GetBossData(attacker);
	AbilityData cfg;
	if(boss)
		cfg = boss.GetAbility("special_ragdoll");
	
	char type[16];
	if(!cfg.IsMyPlugin() || !cfg.GetString("type", type, sizeof(type), "ice"))
		return;
	
	DataPack pack = new DataPack();
	pack.WriteCell(GetClientUserId(client));
	pack.WriteString(type);
	RequestFrame(Frame_Ragdoll, pack);
}

void Frame_Ragdoll(DataPack pack)
{
	pack.Reset();
	int client = GetClientOfUserId(pack.ReadCell());
	char type[16];
	pack.ReadString(type, sizeof(type));
	delete pack;
	
	int old = client ? GetEntPropEnt(client, Prop_Send, "m_hRagdoll") : -1;
	if(old == -1)
		return;
	
	if(StrEqual(type, "none", false))
	{
		RemoveEntity(old);
		return;
	}
	
	// Players already know the old one, so it needs a new one
	int entity = CreateEntityByName("tf_ragdoll");
	if(entity == -1)
		return;
	
	float vec[3];
	GetEntPropVector(old, Prop_Send, "m_vecRagdollOrigin", vec);
	SetEntPropVector(entity, Prop_Send, "m_vecRagdollOrigin", vec);
	GetEntPropVector(old, Prop_Send, "m_vecRagdollVelocity", vec);
	SetEntPropVector(entity, Prop_Send, "m_vecRagdollVelocity", vec);
	GetEntPropVector(old, Prop_Send, "m_vecForce", vec);
	SetEntPropVector(entity, Prop_Send, "m_vecForce", vec);
	SetEntProp(entity, Prop_Send, "m_iTeam", GetEntProp(old, Prop_Send, "m_iTeam"));
	SetEntProp(entity, Prop_Send, "m_iClass", GetEntProp(old, Prop_Send, "m_iClass"));
	SetEntProp(entity, Prop_Send, "m_nForceBone", GetEntProp(old, Prop_Send, "m_nForceBone"));
	if(HasEntProp(entity, Prop_Send, "m_hPlayer"))
		SetEntPropEnt(entity, Prop_Send, "m_hPlayer", client);
	else
		SetEntProp(entity, Prop_Send, "m_iPlayerIndex", client);
	
	char prop[24];
	if(StrEqual(type, "gold", false))
		prop = "m_bGoldRagdoll";
	else if(StrEqual(type, "ash", false))
		prop = "m_bBecomeAsh";
	else if(StrEqual(type, "fire", false))
		prop = "m_bBurning";
	else if(StrEqual(type, "electro", false))
		prop = "m_bElectrocuted";
	else if(StrEqual(type, "gibs", false))
		prop = "m_bGib";
	else if(StrEqual(type, "cloak", false))
		prop = "m_bCloaked";
	else
		prop = "m_bIceRagdoll";
	
	if(HasEntProp(entity, Prop_Send, prop))
		SetEntProp(entity, Prop_Send, prop, true);
	
	RemoveEntity(old);
	DispatchSpawn(entity);
	SetEntPropEnt(client, Prop_Send, "m_hRagdoll", entity);
	KillAfter(entity, 15.0);
}

Action OnFootstep(int clients[MAXPLAYERS], int &numClients, char sample[PLATFORM_MAX_PATH], int &entity, int &channel, float &volume, int &level, int &pitch, int &flags, char soundEntry[PLATFORM_MAX_PATH], int &seed)
{
	static bool active;	// The new sound comes by here too
	if(active || entity < 1 || entity > MaxClients || !Stomps[entity] || StrContains(sample, "footsteps/", false) == -1)
		return Plugin_Continue;
	
	BossData boss = FF2R_GetBossData(entity);
	AbilityData cfg;
	if(boss)
		cfg = boss.GetAbility("special_footsteps");
	
	if(!cfg)
		return Plugin_Continue;
	
	float distance = cfg.GetFloat("distance", 500.0);
	float strength = cfg.GetFloat("strength", 15.0);
	
	float pos1[3], pos2[3];
	GetClientAbsOrigin(entity, pos1);
	for(int target = 1; strength > 0.0 && target <= MaxClients; target++)
	{
		if(target == entity || !IsClientInGame(target) || IsFakeClient(target) || GetClientTeam(target) == GetClientTeam(entity))
			continue;
		
		GetClientAbsOrigin(target, pos2);
		float amplitude = strength * (1.0 - GetVectorDistance(pos1, pos2) / distance);
		if(amplitude > 0.0)
		{
			BfWrite msg = view_as<BfWrite>(StartMessageOne("Shake", target, USERMSG_BLOCKHOOKS));
			msg.WriteByte(0);
			msg.WriteFloat(amplitude);
			msg.WriteFloat(5.0);
			msg.WriteFloat(1.0);
			EndMessage();
		}
	}
	
	active = true;
	bool played = FF2R_EmitBossSoundToAll("sound_footstep", entity, _, entity, SNDCHAN_BODY, cfg.GetInt("level", SNDLEVEL_NORMAL));
	active = false;
	return played ? Plugin_Stop : Plugin_Continue;
}

void Rage_ReviveBoss(int client, ConfigData cfg)
{
	int team = GetClientTeam(client);
	int players[MAXTF2PLAYERS], count;
	for(int target = 1; target <= MaxClients; target++)
	{
		if(target != client && IsClientInGame(target) && !IsPlayerAlive(target) && GetClientTeam(target) == team && FF2R_GetBossData(target) && !FF2R_GetClientMinion(target))
			players[count++] = target;
	}
	
	SortIntegers(players, count, Sort_Random);
	
	float pos[3], ang[3];
	GetClientAbsOrigin(client, pos);
	GetClientEyeAngles(client, ang);
	ang[0] = 0.0;
	
	int amount = cfg.GetInt("amount", 1);
	for(int i; i < count && i < amount; i++)
	{
		TF2Tools_RespawnPlayer(players[i]);
		TeleportEntity(players[i], pos, ang, NULL_VECTOR);
		
		DataPack pack;
		CreateDataTimer(0.3, Timer_RevivedHealth, pack, TIMER_FLAG_NO_MAPCHANGE);	// After the boss got their weapons
		pack.WriteCell(GetClientUserId(players[i]));
		pack.WriteFloat(cfg.GetFloat("health", 0.2));
	}
}

Action Timer_RevivedHealth(Handle timer, DataPack pack)
{
	pack.Reset();
	int client = GetClientOfUserId(pack.ReadCell());
	BossData boss = client ? FF2R_GetBossData(client) : null;
	if(boss && IsPlayerAlive(client))
	{
		int health = RoundFloat(boss.MaxHealth * pack.ReadFloat());
		SetEntityHealth(client, health > 1 ? health : 1);
	}
	return Plugin_Continue;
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

void Rage_Trap(int client, const char[] ability, ConfigData cfg)
{
	char model[PLATFORM_MAX_PATH];
	if(!cfg.GetString("model", model, sizeof(model)) || !PrecacheModel(model))
	{
		LogError("[Boss] '%s' is missing 'model', or the file can't be used: '%s'", ability, model);
		return;
	}
	
	float throwing = cfg.GetFloat("throw");
	int entity = CreateEntityByName(throwing > 0.0 ? "prop_physics_multiplayer" : "prop_dynamic_override");
	if(entity == -1)
		return;
	
	float pos[3], ang[3], vec[3];
	GetClientEyePosition(client, pos);
	GetClientEyeAngles(client, ang);
	
	DispatchKeyValue(entity, "model", model);
	DispatchKeyValue(entity, "solid", "6");
	DispatchKeyValueFloat(entity, "modelscale", cfg.GetFloat("scale", 1.0));
	DispatchKeyValue(entity, "disableshadows", "1");
	
	if(throwing > 0.0)
	{
		DispatchKeyValue(entity, "spawnflags", "12288");
		GetAngleVectors(ang, vec, NULL_VECTOR, NULL_VECTOR);
		for(int i; i < 3; i++)
		{
			pos[i] += vec[i] * 50.0;
			vec[i] *= throwing;
		}
	}
	else
	{
		Handle trace = TR_TraceRayFilterEx(pos, ang, MASK_SOLID, RayType_Infinite, TraceRay_NoPlayers);
		TR_GetEndPosition(pos, trace);
		TR_GetPlaneNormal(trace, vec);
		delete trace;
		
		float height = cfg.GetFloat("height", 90.0);
		for(int i; i < 3; i++)
		{
			pos[i] += vec[i] * height;
		}
		
		// Upright on the ground, and away from a wall
		float yaw = ang[1];
		GetVectorAngles(vec, ang);
		ang[0] += 90.0;
		if(vec[2] > 0.99 || vec[2] < -0.99)
			ang[1] = yaw;
	}
	
	TeleportEntity(entity, pos, ang, NULL_VECTOR);
	DispatchSpawn(entity);
	ActivateEntity(entity);
	SetEntPropEnt(entity, Prop_Send, "m_hOwnerEntity", client);
	SetEntProp(entity, Prop_Send, "m_CollisionGroup", 13);	// Shots hit it, players walk through
	
	if(throwing > 0.0)
	{
		TeleportEntity(entity, NULL_VECTOR, NULL_VECTOR, vec);
		FF2R_EmitBossSoundToAll("sound_trap", client, _, entity, _, SNDLEVEL_TRAFFIC);
	}
	
	int health = cfg.GetInt("health");
	if(health > 0)
	{
		SetEntProp(entity, Prop_Data, "m_iHealth", health);
		SetEntProp(entity, Prop_Data, "m_takedamage", 2);
		SDKHook(entity, SDKHook_OnTakeDamage, TrapTakeDamage);
	}
	else
	{
		SetEntProp(entity, Prop_Data, "m_takedamage", 0);
	}
	
	float now = GetGameTime();
	DataPack pack;
	CreateDataTimer(0.1, Timer_Trap, pack, TIMER_FLAG_NO_MAPCHANGE|TIMER_REPEAT);
	pack.WriteCell(EntIndexToEntRef(entity));
	pack.WriteCell(GetClientUserId(client));
	pack.WriteCell(BossLife[client]);
	pack.WriteFloat(now + cfg.GetFloat("delay", 2.0));
	pack.WriteFloat(now + cfg.GetFloat("duration", 30.0));
	pack.WriteFloatArray(pos, sizeof(pos));
	pack.WriteString(ability);
	pack.WriteCell(throwing > 0.0);
}

// The boss's own team can't break it
Action TrapTakeDamage(int entity, int &attacker, int &inflictor, float &damage, int &damagetype)
{
	int owner = GetEntPropEnt(entity, Prop_Send, "m_hOwnerEntity");
	if(owner > 0 && owner <= MaxClients && attacker > 0 && attacker <= MaxClients && GetClientTeam(owner) == GetClientTeam(attacker))
		return Plugin_Handled;
	
	return Plugin_Continue;
}

Action Timer_Trap(Handle timer, DataPack pack)
{
	static float hurtAt[MAXTF2PLAYERS];
	
	pack.Reset();
	int entity = EntRefToEntIndex(pack.ReadCell());
	if(entity == INVALID_ENT_REFERENCE)
		return Plugin_Stop;
	
	int client = GetClientOfUserId(pack.ReadCell());
	bool same = client && pack.ReadCell() == BossLife[client];
	float start, end, last[3];
	char ability[64];
	if(same)
	{
		start = pack.ReadFloat();
		end = pack.ReadFloat();
	}
	
	float now = GetGameTime();
	BossData boss;
	if(same)
		boss = FF2R_GetBossData(client);
	
	if(!boss || now >= end)
	{
		RemoveEntity(entity);
		return Plugin_Stop;
	}
	
	DataPackPos position = pack.Position;
	pack.ReadFloatArray(last, sizeof(last));
	pack.ReadString(ability, sizeof(ability));
	bool works = view_as<bool>(pack.ReadCell());
	
	AbilityData cfg = boss.GetAbility(ability);
	if(!cfg)
	{
		RemoveEntity(entity);
		return Plugin_Stop;
	}
	
	float pos[3];
	GetEntPropVector(entity, Prop_Data, "m_vecAbsOrigin", pos);
	float speed = GetVectorDistance(pos, last) * 10.0;
	
	if(now < start)
		return Plugin_Continue;
	
	if(!works)
	{
		char animation[64];
		if(cfg.GetString("animation", animation, sizeof(animation)))
		{
			SetVariantString(animation);
			AcceptEntityInput(entity, "SetAnimation");
		}
		FF2R_EmitBossSoundToAll("sound_trap", client, _, entity, _, SNDLEVEL_TRAFFIC);
	}
	
	pack.Position = position;
	pack.WriteFloatArray(pos, sizeof(pos));
	pack.WriteString(ability);
	pack.WriteCell(true);
	
	float damage = cfg.GetFloat("damage", 100.0);
	float throwing = cfg.GetFloat("throw");
	if(throwing > 0.0)
	{
		if(speed < cfg.GetFloat("minimum speed", 200.0))
			return Plugin_Continue;
		
		if(speed < throwing)
			damage *= speed / throwing;
	}
	
	float mins1[3], maxs1[3], mins2[3], maxs2[3], pos2[3];
	GetEntPropVector(entity, Prop_Send, "m_vecMins", mins1);
	GetEntPropVector(entity, Prop_Send, "m_vecMaxs", maxs1);
	float reach = cfg.GetFloat("reach", 15.0);
	
	// The box of the model turns with it, so the longest side counts for every direction
	float size;
	for(int i; i < 3; i++)
	{
		if(FloatAbs(mins1[i]) > size)
			size = FloatAbs(mins1[i]);
		
		if(FloatAbs(maxs1[i]) > size)
			size = FloatAbs(maxs1[i]);
	}
	size = size * cfg.GetFloat("scale", 1.0) + reach;
	
	int players[MAXTF2PLAYERS];
	int count = GetGroup(client, Group_Enemies, null, players);
	float interval = cfg.GetFloat("interval", 0.5);
	for(int i; i < count; i++)
	{
		int target = players[i];
		if(now < hurtAt[target] && hurtAt[target] - now <= interval)
			continue;
		
		// The closest place of the player to the middle of the trap
		GetClientAbsOrigin(target, pos2);
		GetClientMins(target, mins2);
		GetClientMaxs(target, maxs2);
		float distance;
		for(int a; a < 3; a++)
		{
			float apart = pos[a] < pos2[a] + mins2[a] ? pos2[a] + mins2[a] - pos[a] : pos[a] > pos2[a] + maxs2[a] ? pos[a] - pos2[a] - maxs2[a] : 0.0;
			distance += apart * apart;
		}
		
		// A thrown one moved since the last time
		if(distance > size * size && (throwing <= 0.0 || !PassedBy(last, pos, pos2, size)))
			continue;
		
		hurtAt[target] = now + interval;
		FF2R_EmitBossSoundToAll("sound_trap_hit", client, _, target, _, SNDLEVEL_TRAFFIC);
		
		float bleed = cfg.GetFloat("bleed");
		if(bleed > 0.0)
			TF2Tools_MakeBleed(target, client, bleed);
		
		SDKHooks_TakeDamage(target, client, client, damage, DMG_SLASH|DMG_PREVENT_PHYSICS_FORCE);
	}
	return Plugin_Continue;
}

// If something that moved from one place to the other came close to a player
bool PassedBy(const float from[3], const float to[3], const float feet[3], float reach)
{
	float middle[3], path[3], vec[3];
	middle = feet;
	middle[2] += 40.0;
	MakeVectorFromPoints(from, to, path);
	MakeVectorFromPoints(from, middle, vec);
	
	float length = GetVectorDotProduct(path, path);
	float part = length > 0.0 ? GetVectorDotProduct(vec, path) / length : 0.0;
	part = part < 0.0 ? 0.0 : part > 1.0 ? 1.0 : part;
	for(int i; i < 3; i++)
	{
		path[i] = from[i] + path[i] * part;
	}
	return GetVectorDistance(path, middle) <= reach + 40.0;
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

public Action TF2_CalcIsAttackCritical(int client, int weapon, char[] classname, bool &result)
{
	if(HasWallHit[client] && weapon == GetPlayerWeaponSlot(client, TFWeaponSlot_Melee))
		WallHit(client, weapon);
	
	if(HasSwing[client])
		Swing(client, weapon);
	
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

bool IsSwingWeapon(int client, int weapon, ConfigData cfg)
{
	int slot = cfg.GetInt("weapon slot", 2);
	return slot < 0 || weapon == GetPlayerWeaponSlot(client, slot);
}

bool CanSwing(int client)
{
	BossData boss = FF2R_GetBossData(client);
	AbilityData cfg;
	if(boss)
		cfg = boss.GetAbility("special_swing");
	
	return !cfg || boss.GetFloat("charge0") >= cfg.GetFloat("cost") || !IsSwingWeapon(client, GetEntPropEnt(client, Prop_Send, "m_hActiveWeapon"), cfg);
}

void Swing(int client, int weapon)
{
	BossData boss = FF2R_GetBossData(client);
	AbilityData cfg;
	if(boss)
		cfg = boss.GetAbility("special_swing");
	
	if(!cfg || !IsSwingWeapon(client, weapon, cfg))
		return;
	
	float cost = cfg.GetFloat("cost");
	if(cost > 0.0)
	{
		float rage = boss.GetFloat("charge0") - cost;
		boss.SetFloat("charge0", rage > 0.0 ? rage : 0.0);
	}
	
	if(GetGameTime() < SwingReadyAt[client])
		return;
	
	SwingReadyAt[client] = GetGameTime() + cfg.GetFloat("cooldown");
	DoSlots(client, cfg, "low", "high");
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

void DrainBeam(int client)
{
	BossData boss = FF2R_GetBossData(client);
	AbilityData cfg;
	if(boss)
		cfg = boss.GetAbility("special_drain_beam");
	
	int weapon = GetEntPropEnt(client, Prop_Send, "m_hActiveWeapon");
	if(!cfg || weapon == -1 || !IsPlayerAlive(client))
		return;
	
	char needed[36], classname[36];
	if(!cfg.GetString("weapon", needed, sizeof(needed)))
		needed = "tf_weapon_medigun";
	
	GetEntityClassname(weapon, classname, sizeof(classname));
	if(!StrEqual(needed, classname))
		return;
	
	int target = Aim_GetTarget(client, cfg.GetFloat("distance", 450.0), cfg.GetFloat("width", 40.0), GetClientTeam(client));
	if(!target)
		return;
	
	float interval = cfg.GetFloat("interval", 0.15);
	if(interval < 0.05)
		interval = 0.05;
	
	DrainAt[client] = GetGameTime() + interval;
	
	int color[4] = { 255, 60, 60, 255 };
	GetColor(cfg, color);
	
	float start[3], end[3];
	GetClientEyePosition(client, start);
	start[2] -= 15.0;	// Not in the boss's own view
	GetClientAbsOrigin(target, end);
	end[2] += 45.0;
	TE_SetupBeamPoints(start, end, BeamSprite, 0, 0, 0, interval + 0.05, 8.0, 8.0, 0, 2.0, color, 10);
	TE_SendToAll();
	
	if(TF2_IsPlayerInCondition(target, TFCond_Ubercharged) || TF2_IsPlayerInCondition(target, TFCond_UberchargedHidden))
		return;
	
	float stun = cfg.GetFloat("stun");
	if(stun > 0.0)
		TF2_StunPlayer(target, stun, 0.0, TF_STUNFLAGS_SMALLBONK, client);
	
	int heal = cfg.GetInt("heal");
	if(heal > 0)
	{
		int health = GetClientHealth(client);
		int limit = boss.MaxHealth;
		if(health < limit)
			SetEntityHealth(client, health + heal > limit ? limit : health + heal);
	}
	
	float damage = cfg.GetFloat("damage", 6.0);
	if(damage > 0.0)
		SDKHooks_TakeDamage(target, client, client, damage, DMG_SHOCK|DMG_PREVENT_PHYSICS_FORCE, weapon);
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
