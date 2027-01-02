/*
	Parts that decide when something happens: they wait for something, choose or check, and use the slots of other parts.
	The other parts are in the other ff2r_..._abilities plugins. Together they build an ability, whichever plugin they are from.
	
	The "rage_target_..." abilities pick the boss's target, and other parts work on it.
	Abilities in the same slot activate in no particular order. Use different slots when the order matters.
	
	Parts that affect players have a setting for each group: "boss", "target", "enemies" and "allies".
	Most of these also have "aimed enemy", "nearest enemy" and "random enemy": groups of one enemy, within "distance".
	Groups that are left out are not affected. The boss is not one of the allies.
	"distance" is how close to the boss enemies and allies have to be. If left blank, there is no limit.
	"angle" is how far from the boss's crosshair enemies and allies can be, in degrees. Needs line of sight. No max angle if left blank.
	"targets" chooses players and places in more detail, such as the 2 enemies closest to where the boss looks. See docs/targets.md.
	
	"special_start"	// Activates slots when the round starts or the boss joins later. Use other names for more than one, such as "special_start_late"
	{
		"delay"			"0.0"		// Delay after the start
		"low"			"10"		// Lowest slot to activate. Uses "high" if left blank
		"high"			"10"		// Highest slot to activate. Uses "low" if left blank
		
		"plugin_name"	"ff2r_trigger_abilities"
	}
	
	"special_button"	// Activates slots with a button. Use other names for up to four, such as "special_button_slam"
	{
		"button"		"13"		// Button (11=M2, 13=Reload, 25=M3)
		"cost"			"20.0"		// Rage cost
		"cooldown"		"10.0"		// Cooldown
		"charges"		"0"			// Max stored uses. "cooldown" becomes the time between two uses. 0 disables charges
		"recharge"		"5.0"		// Time to regain a use with "charges"
		"hold"			"0.0"		// Time to hold the button. Activates on release
		"repeat"		"false"		// If it repeats while the button is held. Limited by "cooldown"
		"look"			"0.0"		// Minimum upward angle on release with "hold", in degrees. Super Jump uses 45
		"ground"		"true"		// If it works on the ground
		"air"			"true"		// If it works in midair
		"water"			"false"		// If it works in water
		"low"			"10"		// Lowest slot to activate. Uses "high" if left blank
		"high"			"10"		// Highest slot to activate. Uses "low" if left blank
		"text"			"Lunge: RELOAD"	// Text shown to the boss. Red when unavailable. Can use "text_en", etc.
		"y"				"0.62"		// Vertical position of all button texts. Only read from the first button
		"limited"		"false"		// If it needs uses from "rage_button_uses". Hides the text when out of uses
		
		"plugin_name"	"ff2r_trigger_abilities"
	}
	
	"rage_button_uses"	// Gives uses for a "special_button" with "limited"
	{
		"slot"			"0"						// Ability slot
		"ability"		"special_button_chain"	// Ability name of the button
		"uses"			"3"						// Amount of uses
		"add"			"false"					// If to add to the uses left. Replaces them if false
		
		"plugin_name"	"ff2r_trigger_abilities"
	}
	
	"special_hit"	// Activates slots when the boss hurts an enemy, who becomes the target. Use other names for up to four, such as "special_hit_freeze"
	{
		"low"			"10"		// Lowest slot to activate. Uses "high" if left blank
		"high"			"10"		// Highest slot to activate. Uses "low" if left blank
		"melee"			"true"		// If only melee hits count
		"ranged"		"false"		// If only non-melee hits count
		"cooldown"		"0.0"		// Cooldown between hits that count
		"chance"		"1.0"		// Chance per hit (0.0 to 1.0)
		"condition"		""			// Condition the boss needs. No requirement if left blank
		"target condition"	""		// Condition the enemy needs before the hit. No requirement if left blank
		"target without"	""		// Condition the enemy can't have before the hit. No requirement if left blank
		"weapons"		""		// Item indexes of weapons that count, such as "5 ; 1105". All weapons count if left blank
		"every"			"1"		// Hits needed to activate, such as 3 for every third hit
		"within"		"0.0"	// Max time between hits with "every" before the count resets. 0 means no limit
		
		"plugin_name"	"ff2r_trigger_abilities"
	}
	
	"special_swing"	// Activates slots when the boss attacks. Can cost rage
	{
		"weapon slot"	"2"			// Weapon slot (0=Primary, 1=Secondary, 2=Melee, -1=All)
		"cost"			"0.0"		// Rage cost per attack. The weapon doesn't work without enough rage
		"cooldown"		"0.0"		// Cooldown for the slots. Attacks still cost rage during this
		
		"low"			"10"		// Lowest slot to activate. Uses "high" if left blank
		"high"			"10"		// Highest slot to activate. Uses "low" if left blank
		
		"plugin_name"	"ff2r_trigger_abilities"
	}
	
	"special_jar"	// Activates slots for each player hit by the boss's thrown jar, who becomes the target. Needs a "tf_weapon_jar"
	{
		"low"			"10"		// Lowest slot to activate per enemy hit. Uses "high" if left blank
		"high"			"10"		// Highest slot to activate per enemy hit. Uses "low" if left blank
		"ally_low"		""			// Lowest slot to activate per ally hit, including the boss. Uses "ally_high" if left blank
		"ally_high"		""			// Highest slot to activate per ally hit, including the boss. Uses "ally_low" if left blank
		"radius"		"200.0"		// Splash radius
		"usual"			"false"		// If enemies also get the jar's normal effect
		"model"			""			// Model of the thrown jar. Uses the default model if left blank
		
		"plugin_name"	"ff2r_trigger_abilities"
	}
	
	"special_airblast"	// Activates slots when the boss airblasts an enemy, who becomes the target
	{
		"low"			"10"		// Lowest slot to activate. Uses "high" if left blank
		"high"			"10"		// Highest slot to activate. Uses "low" if left blank
		
		"plugin_name"	"ff2r_trigger_abilities"
	}
	
	"special_stabbed"	// Activates slots when a Spy backstabs the boss. The Spy becomes the target
	{
		"low"			"10"		// Lowest slot to activate. Uses "high" if left blank
		"high"			"10"		// Highest slot to activate. Uses "low" if left blank
		
		"plugin_name"	"ff2r_trigger_abilities"
	}
	
	"special_kill_streak"	// Activates slots on a killstreak
	{
		"kills"			"3"			// Kills needed
		"time"			"8.0"		// Max time between kills
		"low"			"10"		// Lowest slot to activate. Uses "high" if left blank
		"high"			"10"		// Highest slot to activate. Uses "low" if left blank
		
		"plugin_name"	"ff2r_trigger_abilities"
	}
	
	"special_round_end"	// Activates slots when the round ends, even if the boss is dead
	{
		"win_low"		""			// Lowest slot to activate when the boss wins. Uses "win_high" if left blank
		"win_high"		""			// Highest slot to activate when the boss wins. Uses "win_low" if left blank
		"lose_low"		""			// Lowest slot to activate when the boss loses. Uses "lose_high" if left blank
		"lose_high"		""			// Highest slot to activate when the boss loses. Uses "lose_low" if left blank
		
		"plugin_name"	"ff2r_trigger_abilities"
	}
	
	"special_countdown"	// A countdown for everyone that activates slots at the end
	{
		"time"			"180"		// Time in seconds
		"text"			"%s"		// Text with the timer. Can use "text_en", etc.
		"y"				"0.25"		// Vertical position (0.0-1.0)
		"win"			""			// Who wins at the end. "boss", "enemies" or "draw". Nobody if left blank
		"low"			""			// Lowest slot to activate at the end. Uses "high" if left blank
		"high"			""			// Highest slot to activate at the end. Uses "low" if left blank
		
		"plugin_name"	"ff2r_trigger_abilities"
	}
	
	"special_players_left"	// Activates slots when only a few enemies are left
	{
		"players"		"3"			// Enemies left
		"repeat"		"false"		// If it activates again for each death after that
		"low"			"10"		// Lowest slot to activate. Uses "high" if left blank
		"high"			"10"		// Highest slot to activate. Uses "low" if left blank
		
		"plugin_name"	"ff2r_trigger_abilities"
	}
	
	"special_land"	// Activates slots when the boss lands on the ground after a jump or fall
	{
		"height"		"100.0"		// Minimum height of the fall
		"cooldown"		"0.0"		// Cooldown
		"low"			"10"		// Lowest slot to activate. Uses "high" if left blank
		"high"			"10"		// Highest slot to activate. Uses "low" if left blank
		
		"plugin_name"	"ff2r_trigger_abilities"
	}
	
	"special_hazard"	// Activates slots when the map hurts the boss, such as falling in a pit
	{
		"damage"		"50.0"		// Minimum damage
		"cooldown"		"1.0"		// Cooldown
		"block"			"false"		// If to block the damage
		"low"			"10"		// Lowest slot to activate. Uses "high" if left blank
		"high"			"10"		// Highest slot to activate. Uses "low" if left blank
		
		"plugin_name"	"ff2r_trigger_abilities"
	}
	
	"special_sense"	// Activates slots when a nearby enemy does something dangerous. That enemy becomes the target
	{
		"decloak"		"800.0"		// Max distance of a decloaking Spy. 0 to disable
		"sentry"		"800.0"		// Max distance of an Engineer building a sentry gun. 0 to disable
		"uber"			"800.0"		// Max distance of a player who becomes invulnerable. 0 to disable
		"banner"		"800.0"		// Max distance of a Soldier using a banner or a charging Demoman. 0 to disable
		"aim"			"2000.0"	// Max distance of a scoped Sniper aiming at the boss. 0 to disable
		"cooldown"		"10.0"		// Cooldown per player
		"low"			"10"		// Lowest slot to activate. Uses "high" if left blank
		"high"			"10"		// Highest slot to activate. Uses "low" if left blank
		
		"plugin_name"	"ff2r_trigger_abilities"
	}
	
	"rage_next_hit"	// The boss's next hits activate slots. The hurt enemy becomes the target
	{
		"slot"			"0"			// Ability slot
		"hits"			"1"			// Amount of hits
		"add"			"false"		// If to add to the hits left
		"duration"		"10.0"		// Time limit. 0 means no limit
		"melee"			"true"		// If only melee hits count
		"low"			"10"		// Lowest slot to activate. Uses "high" if left blank
		"high"			"10"		// Highest slot to activate. Uses "low" if left blank
		
		"plugin_name"	"ff2r_trigger_abilities"
	}
	
	"rage_next_voice"	// The boss's next voice commands, such as calling for a Medic, activate slots
	{
		"slot"			"0"			// Ability slot
		"calls"			"1"			// Amount of voice commands
		"duration"		"10.0"		// Time limit. 0 means no limit
		"low"			"10"		// Lowest slot to activate. Uses "high" if left blank
		"high"			"10"		// Highest slot to activate. Uses "low" if left blank
		
		"plugin_name"	"ff2r_trigger_abilities"
	}
	
	"rage_target_class"	// Activates a slot based on the target's class
	{
		"slot"			"10"		// Ability slot
		"closest"		"false"		// If to target the closest enemy first
		"scout"			"11"		// Slot for Scouts. None if left blank
		"soldier"		"12"		// Slot for Soldiers
		"pyro"			"13"		// Slot for Pyros
		"demoman"		"14"		// Slot for Demomen
		"heavy"			"15"		// Slot for Heavies
		"engineer"		"16"		// Slot for Engineers
		"medic"			"17"		// Slot for Medics
		"sniper"		"18"		// Slot for Snipers
		"spy"			"19"		// Slot for Spies
		"cooldown"		"0.0"		// Cooldown
		
		"plugin_name"	"ff2r_trigger_abilities"
	}
	
	"rage_check"	// Activates slots if all requirements are met
	{
		"slot"			"0"			// Ability slot
		"condition"		""			// Condition the boss needs. No requirement if left blank
		"without"		""			// Condition the boss can't have. No requirement if left blank
		"target condition"	""		// Condition the target needs. No requirement if left blank
		"lives"			"0"			// Exact amount of lives left. 0 means any
		"ground"		"false"		// If the boss has to be on the ground
		"enemies"		"0"			// Amount of enemies needed within "distance"
		"odd"			"false"		// If there has to be an odd number of enemies within "distance"
		"distance"		""			// Max distance of enemies for the two above. No max range if left blank
		"low"			"11"		// Lowest slot to activate. Uses "high" if left blank
		"high"			"11"		// Highest slot to activate. Uses "low" if left blank
		"else low"		""			// Lowest slot to activate if a requirement isn't met. Uses "else high" if left blank
		"else high"		""			// Highest slot to activate if a requirement isn't met. Uses "else low" if left blank
		
		"plugin_name"	"ff2r_trigger_abilities"
	}
	
	"rage_sequence"	// Activates the next slot in a list each use
	{
		"slot"			"0"			// Ability slot
		"slots"			"10 ; 11 ; 12"	// Slots to activate
		"repeat"		"true"		// If the list starts over after the last slot. Keeps using the last slot if false
		
		"plugin_name"	"ff2r_trigger_abilities"
	}
	
	"rage_delay"	// Activates slots after a delay
	{
		"slot"			"0"		// Ability slot
		"delay"			"2.0"	// Time to wait
		"restart"		"true"	// If using it again restarts the delay. Both delays run if false
		"add"			"0.0"	// Delay added per previous use
		"low"			"11"	// Lowest slot to activate. Uses "high" if left blank
		"high"			"11"	// Highest slot to activate. Uses "low" if left blank
		"text"			""		// Text during the delay. %d is the seconds left, %t is a timer such as 2:05
		"everyone"		"false"	// If everyone sees the text. Only the boss if false
		
		"plugin_name"	"ff2r_trigger_abilities"
	}
	
	"rage_repeat"	// Activates slots several times
	{
		"slot"			"0"		// Ability slot
		"count"			"3"		// Amount of times. 0 means no limit
		"interval"		"1.0"	// Time between them
		"restart"		"false"	// If using it again stops the earlier series. Both continue if false
		"low"			"10"	// Lowest slot to activate. Uses "high" if left blank
		"high"			"10"	// Highest slot to activate. Uses "low" if left blank
		
		"plugin_name"	"ff2r_trigger_abilities"
	}
	
	"rage_choice"	// Cycle through a list with a button. Rage activates the selected slot. Use other names for up to four
	{
		"slot"			"0"			// Ability slot
		"button"		"13"		// Button to select the next one (11=M2, 13=Reload, 25=M3)
		"names"			"First ; Second"	// Names in the list
		"low"			"10"		// Slot of the first name. Each next name uses the next slot
		"costs"			""			// Rage cost for each, such as "0 ; 25". Does nothing without enough rage
		"text"			"RELOAD: %s"	// Text with the selected name. Can use "text_en", etc.
		"y"				"0.68"		// Vertical position (0.0-1.0)
		
		"plugin_name"	"ff2r_trigger_abilities"
	}
	
	"rage_hold_button"	// Activates slots based on how long a button is held. Start it with a "special_button" on the same button
	{
		"slot"			"0"			// Ability slot
		"button"		"0"			// Button (0=Attack, 11=Alt-fire, 13=Reload, 25=Special attack)
		"low"			"10"		// Slot for a short hold
		"half"			"0.75"		// Hold time for "half low"
		"half low"		""			// Slot for a medium hold. Same as "low" if left blank
		"full"			"2.0"		// Hold time for "full low"
		"full low"		""			// Slot for a long hold. Same as "half low" if left blank
		"maximum"		"0.0"		// Max hold time. Counts as a release after this. 0.0 means no limit
		"sound delay"	"1.0"		// Delay before "sound_hold_button"
		"loop delay"	"3.9"		// Delay before "sound_hold_button_loop"
		"loop interval"	"1.35"		// Time between loops
		
		"plugin_name"	"ff2r_trigger_abilities"
	}

	"sound_hold_button"
	{
		"weapons/cow_mangler_over_charge.wav"	""
	}

	"sound_hold_button_loop"
	{
		"weapons/cow_mangler_idle.wav"	""
	}
	
	"special_power"	// Dead enemies raise the boss's power from 0.0 to 1.0. Each power level activates a slot
	{
		"half"			"0.5"		// Fraction of dead enemies needed for 0.5 power
		"full"			"0.85"		// Fraction of dead enemies needed for 1.0 power
		"levels"		"0.0 ; 0.5 ; 1.0"	// Power needed for each level (Max 16 levels)
		"low"			"10"		// Slot of the first level, also used at the start. Each next level uses the next slot
		"text"			"Power: %d%"	// Text with the power. Can use "text_en", etc.
		"y"				"0.02"		// Vertical position (0.0-1.0)
		
		"plugin_name"	"ff2r_trigger_abilities"
	}
	
	"rage_power"	// Activates a slot based on "special_power" and uses up power
	{
		"slot"			"0"			// Ability slot
		"levels"		"0.0 ; 0.5 ; 1.0"	// Power needed for each level
		"low"			"20"		// Slot of the first level. Each next level uses the next slot
		"use"			"0.0"		// Fraction of the power to use up (1.0=All)
		
		"plugin_name"	"ff2r_trigger_abilities"
	}
	
	"rage_dice"	// Activates a random slot. "special_rerolls" allows rerolls
	{
		"slot"			"0"			// Ability slot
		"low"			"10"		// Lowest slot
		"high"			"15"		// Highest slot
		"names"			"Snake eyes ; Nothing ; Full house"	// Name of each slot, from lowest to highest. Shown to the boss
		"boss"			"false"		// If the boss also gets their own roll and becomes the target. Only with another group
		"target"		"false"		// If the target gets their own roll
		"enemies"		"false"		// If every enemy gets their own roll and becomes the target. Can't be rerolled
		"allies"		"false"		// If every ally gets their own roll. Use a second "rage_dice" for the boss
		"aimed enemy"	"false"		// If the enemy under the crosshair gets their own roll
		"nearest enemy"	"false"		// If the nearest enemy gets their own roll
		"random enemy"	"false"		// If a random enemy gets their own roll
		"distance"		""			// Max distance of enemies and allies. No max range if left blank
		"targets"		""			// Section that chooses the players instead of these settings, see docs/targets.md
		"no repeats"	"0"			// Last rolls a player can't get again (0 to 4)
		"one at a time"	"false"		// If players can't roll again during the "time" of their last roll
		"rolls"						// More about each slot, for players who get their own roll
		{
			"1"						// Number of the slot, 1 is the lowest one
			{
				"name"			"Snake eyes"	// Name. Replaces the one in "names"
				"description"	""		// Text after the name in chat
				"sound"			""		// Sound from the player
				"time"			"0.0"	// Seconds to count down next to the name on the player's screen
				"kind"			""		// Kind, such as "good". Every kind has the same chance, however many slots it has
				"class"			""		// Classes that can get it, such as "scout ; spy". Every class if left blank
				"weapon"		""		// Weapons of which the player needs one, such as "tf_weapon_medigun ; tf_weapon_jar". The start of the classname is enough
				"again"			"false"	// If the player also rolls once more
			}
		}
		
		"plugin_name"	"ff2r_trigger_abilities"
	}
	
	"special_rerolls"	// Shows "rage_dice" rolls to the boss and allows rerolls
	{
		"start"			"2"			// Starting rerolls
		"maximum"		"5"			// Max rerolls
		"damage"		"1000.0"	// Damage to earn a reroll (0=None)
		"button"		"13"		// Reroll button (11=M2, 13=Reload, 25=M3)
		"time"			"4.0"		// Time to reroll before the roll counts
		"cooldown"		"10.0"		// Cooldown between rerolls
		"text"			"{result}. Press RELOAD to roll again ({left} left)"	// Text shown to the boss. Can use "text_en", etc.
		"sound"			""			// Reroll sound
		
		"plugin_name"	"ff2r_trigger_abilities"
	}
	
	"rage_gaze"	// Activates slots for every enemy who looks at the boss. That enemy becomes the target
	{
		"slot"			"0"			// Ability slot
		"duration"		"15.0"		// Duration
		"angle"			"45.0"		// Max angle from the enemy's crosshair, in degrees
		"distance"		"0.0"		// Max distance (0=No limit)
		"reverse"		"false"		// If it checks which enemies the boss looks at instead
		"cooldown"		"6.0"		// Cooldown per enemy
		"low"			"10"		// Lowest slot to activate. Uses "high" if left blank
		"high"			"10"		// Highest slot to activate. Uses "low" if left blank
		
		"plugin_name"	"ff2r_trigger_abilities"
	}
	
	"rage_mark"	// Gives enemies random marks with different effects, such as card suits
	{
		"slot"			"0"			// Ability slot
		"duration"		"20.0"		// Duration. 0 lasts the rest of the round
		"marks"			"2"			// Amount of different marks (Max 8)
		"particles"		"superrare_burning1 ; superrare_burning2"	// Particle effect for each mark
		"texts"			"You're worth a lot ; You take more damage"	// Text shown to the marked player for each mark
		"damage"		"1.0 ; 2.0"	// Damage multiplier from the boss's team for each mark
		"blasts"		"100.0 ; 0.0"	// Explosion damage to other enemies on death for each mark
		"blast radius"	"300.0"		// Explosion radius
		"low"			"10"		// Slot to activate when a player with the first mark dies. Each next mark uses the next slot
		"alive"			""			// Slot to activate every second for each living player with the first mark, who becomes the target. Each next mark uses the next slot
		
		"plugin_name"	"ff2r_trigger_abilities"
	}
	
	"rage_change_setting"	// Changes a setting of another ability for the rest of the round. Use other names for more than one
	{
		"slot"			"0"			// Ability slot
		"ability"		"special_mobility"	// Ability name
		"setting"		"options"	// Setting name. Only works for settings that are read during the round
		"value"			"2"			// New value, or the number to add or multiply by
		"change"		"set"		// How to change it. "set", "add" or "multiply". The last two need the other ability to have a number for the setting
		"minimum"		""			// Lowest number after adding or multiplying. No limit if left blank
		"maximum"		""			// Highest number after adding or multiplying. No limit if left blank
		
		"plugin_name"	"ff2r_trigger_abilities"
	}
	
	"rage_command"	// Runs a console command, for effects from other plugins. Use a normal ability instead if there is one
	{
		"slot"			"0"			// Ability slot
		"command"		"sm_freeze {player} 5"	// Command. {player} is replaced with each affected player
		"end"			""			// Command to run when the duration ends
		"duration"		"0.0"		// Duration
		"as player"		"false"		// If the player runs the command. The server runs it if false
		"boss"			"false"		// If to run it for the boss. Runs once if no group is on
		"target"		"false"		// If to run it for the target
		"enemies"		"false"		// If to run it for enemies
		"allies"		"false"		// If to run it for allies
		"aimed enemy"	"false"		// If to run it for the enemy under the crosshair
		"nearest enemy"	"false"		// If to run it for the nearest enemy
		"random enemy"	"false"		// If to run it for a random enemy
		"distance"		""			// Max distance of enemies and allies. No max range if left blank
		"targets"		""			// Section that chooses the players instead of these settings, see docs/targets.md
		
		"plugin_name"	"ff2r_trigger_abilities"
	}
	
	"special_timer"	// Repeatedly activates slots during the round. Use other names for up to four, such as "special_timer_slow"
	{
		"interval"		"10.0"		// Time between activations
		"max interval"	""			// Max time with random intervals. "interval" is the minimum. Not random if left blank
		"low"			"10"		// Lowest slot to activate. Uses "high" if left blank
		"high"			"10"		// Highest slot to activate. Uses "low" if left blank
		
		"plugin_name"	"ff2r_trigger_abilities"
	}
	
	"special_water"	// Repeatedly activates slots while a player is in water. Another player than the boss becomes the target
	{
		"boss"			"true"		// If it works for the boss
		"enemies"		"false"		// If it works for enemies
		"allies"		"false"		// If it works for allies
		"targets"		""			// Section that chooses the players instead of these settings, see docs/targets.md
		"interval"		"1.0"		// Time between activations
		"depth"			"1"			// Minimum depth (1=Feet, 2=Half, 3=Under water)
		"damage"		"0.0"		// Damage to each player each time
		"low"			"10"		// Lowest slot to activate. Uses "high" if left blank
		"high"			"10"		// Highest slot to activate. Uses "low" if left blank
		
		"plugin_name"	"ff2r_trigger_abilities"
	}
	
	"rage_target_aim"	// Targets the enemy under the crosshair
	{
		"slot"			"0"			// Ability slot
		"distance"		"10000.0"	// Max distance
		"width"			"20.0"		// Max distance from the crosshair
		"friendly"		"false"		// If teammates can be targeted
		
		"low"			"10"		// Lowest slot to activate if a target was found. Uses "high" if left blank
		"high"			"10"		// Highest slot to activate if a target was found. Uses "low" if left blank
		"miss_low"		""			// Lowest slot to activate without a target. Uses "miss_high" if left blank
		"miss_high"		""			// Highest slot to activate without a target. Uses "miss_low" if left blank
		
		"plugin_name"	"ff2r_trigger_abilities"
	}
	
	"rage_target_near"	// Targets the nearest enemy
	{
		"slot"			"0"			// Ability slot
		"distance"		"800.0"		// Max distance. No max range if left blank
		"random"		"false"		// If to target a random enemy in range instead
		"count"			"1"			// Amount of enemies. Activates the slots for each one
		"low"			"10"		// Lowest slot to activate if a target was found. Uses "high" if left blank
		"high"			"10"		// Highest slot to activate if a target was found. Uses "low" if left blank
		"miss_low"		""			// Lowest slot to activate without a target
		"miss_high"		""			// Highest slot to activate without a target. Uses "miss_low" if left blank
		
		"plugin_name"	"ff2r_trigger_abilities"
	}

	"rage_target_each"	// Activates slots for each chosen player, who is the target during them. Players are chosen once, so every ability gets the same ones
	{
		"slot"			"0"			// Ability slot
		"boss"			"false"		// If to choose the boss
		"target"		"false"		// If to choose the target
		"enemies"		"true"		// If to choose enemies
		"allies"		"false"		// If to choose allies
		"aimed enemy"	"false"		// If to choose the enemy under the crosshair
		"nearest enemy"	"false"		// If to choose the nearest enemy
		"random enemy"	"false"		// If to choose a random enemy
		"distance"		""			// Max distance of enemies and allies. No max range if left blank
		"targets"		""			// Section that chooses the players instead of these settings, see docs/targets.md
		"low"			"10"		// Lowest slot to activate for each player. Uses "high" if left blank
		"high"			"10"		// Highest slot to activate for each player. Uses "low" if left blank
		"miss_low"		""			// Lowest slot to activate if nobody was found. Uses "miss_high" if left blank
		"miss_high"		""			// Highest slot to activate if nobody was found. Uses "miss_low" if left blank
		
		"plugin_name"	"ff2r_trigger_abilities"
	}

	"rage_random_slot"	// Activates random slots
	{
		"slot"			"0"	// Ability slot
		
		"low"			"10"	// Lowest slot to activate
		"high"			"14"	// Highest slot to activate
		"count"			"1"		// Amount of unique slots to activate
		"repeat"		"false"	// If can cast the same slot when count is enabled
		
		"plugin_name"	"ff2r_trigger_abilities"
	}

	"special_interval"	// Repeatedly activates slots
	{
		"mintime"	"20.0"	// Minimum time between activations. Uses "maxtime" if left blank. Formulas supported, "n" is the amount of living players, at most 32
		"maxtime"	"20.0"	// Maximum time between activations. Uses "mintime" if left blank. Formulas supported, "n" is the amount of living players, at most 32

		"low"		"6"		// Lowest slot to activate. Uses "high" if left blank
		"high"		"6"		// Highest slot to activate. Uses "low" if left blank
		
		"rand"		"false"	// If to randomly pick one ability slot instead of all

		"plugin_name"	"ff2r_trigger_abilities"
	}


	"ff2r_trigger_abilities"
	{
		"nopassive"	"0"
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

#include "freak_fortress_2/aim.sp"
#include "freak_fortress_2/formula_parser.sp"
#include "freak_fortress_2/parts.sp"
#include "freak_fortress_2/kill_target.sp"
#include "freak_fortress_2/subplugin.sp"
#include "freak_fortress_2/tf2tools.sp"
#include "freak_fortress_2/abilities/interval.sp"

Handle SyncDelay;
Handle SyncButtons;
Handle SyncButtonsRed;

int StartedLife[MAXTF2PLAYERS] = {-1, ...};	// The BossLife that "special_start" was used in
int StartedTick[MAXTF2PLAYERS];	// When
int StartCount[MAXTF2PLAYERS];	// Changes whenever "special_start" is used, so only the last one counts
int BossLife[MAXTF2PLAYERS];	// Changes whenever a boss is removed, so old timers can tell

bool PlayersLeftDone[MAXTF2PLAYERS];

bool HasSwing[MAXTF2PLAYERS];
float SwingReadyAt[MAXTF2PLAYERS];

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
int NextHitBusy;	// Client whose "rage_next_hit" is activating its slots, which can hurt players too
float NextVoiceFrom[MAXTF2PLAYERS];
float NextVoiceUntil[MAXTF2PLAYERS];	// 0.0 when voice commands do nothing special
char NextVoiceAbility[MAXTF2PLAYERS][64];
int NextVoicesLeft[MAXTF2PLAYERS];

bool HasHazard[MAXTF2PLAYERS];
float HazardReadyAt[MAXTF2PLAYERS];

#define MAX_HITS	4
int HitCount[MAXTF2PLAYERS];
char HitAbility[MAXTF2PLAYERS][MAX_HITS][64];
float HitReadyAt[MAXTF2PLAYERS][MAX_HITS];
ArrayList HitChecks;	// Hits that are being taken now, the innermost one last
int HitStreak[MAXTF2PLAYERS][MAX_HITS];	// Hits for "every"
float HitStreakAt[MAXTF2PLAYERS][MAX_HITS];

#define MASK_WALLS		(CONTENTS_SOLID|CONTENTS_WINDOW|CONTENTS_GRATE)

enum struct HitCheck
{
	int victim;
	int attacker;
	bool fits[MAX_HITS];	// If the victim had the right conditions before the hit
}

enum struct Jar
{
	int ref;
	int client;	// Userid of the boss
	int life;
	bool seen;
	float pos[3];
}

ArrayList JarList;

bool HasJar[MAXTF2PLAYERS];

#define MAX_CHOICES		4

bool HasKillStreak[MAXTF2PLAYERS];
int StreakKills[MAXTF2PLAYERS];
float StreakAt[MAXTF2PLAYERS];

bool HasStabbed[MAXTF2PLAYERS];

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

bool HasAirblast[MAXTF2PLAYERS];

float HoldSince[MAXTF2PLAYERS];	// 0.0 when no button is held
float HoldSoundAt[MAXTF2PLAYERS];
bool HoldLoops[MAXTF2PLAYERS];
char HoldAbility[MAXTF2PLAYERS][64];

#define MAX_LEVELS	16

bool HasPower[MAXTF2PLAYERS];
int PowerDead[MAXTF2PLAYERS];	// Enemies who died
float PowerUsed[MAXTF2PLAYERS];
int PowerLevel[MAXTF2PLAYERS];
float PowerAt[MAXTF2PLAYERS];
Handle SyncPower;

#define MAX_TIMERS	4
int TimerCount[MAXTF2PLAYERS];
char TimerAbility[MAXTF2PLAYERS][MAX_TIMERS][64];
float TimerAt[MAXTF2PLAYERS][MAX_TIMERS];

bool HasLand[MAXTF2PLAYERS];
float LandReadyAt[MAXTF2PLAYERS];
float LandHighest[MAXTF2PLAYERS];
bool LandInAir[MAXTF2PLAYERS];

bool HasWater[MAXTF2PLAYERS];
float WaterAt[MAXTF2PLAYERS];

bool HasSense[MAXTF2PLAYERS];
float SenseAt[MAXTF2PLAYERS];
float SensedUntil[MAXTF2PLAYERS][MAXTF2PLAYERS];	// Boss, then the enemy

float GazeUntil[MAXTF2PLAYERS];
float GazeAt[MAXTF2PLAYERS];
char GazeAbility[MAXTF2PLAYERS][64];
float GazedUntil[MAXTF2PLAYERS][MAXTF2PLAYERS];	// Boss, then the enemy

char DiceAbility[MAXTF2PLAYERS][64];	// Empty when no roll waits for the boss
int DiceSlot[MAXTF2PLAYERS];
float DiceUntil[MAXTF2PLAYERS];
int LastRolls[MAXTF2PLAYERS][4];	// Slots, the last one first
char RollName[MAXTF2PLAYERS][64];
float RollUntil[MAXTF2PLAYERS];
int RollBoss[MAXTF2PLAYERS];	// User id of the boss whose dice it was
Handle RollTimer[MAXTF2PLAYERS];
bool HasRerolls[MAXTF2PLAYERS];
int Rerolls[MAXTF2PLAYERS];
float RerollAt[MAXTF2PLAYERS];
float RerollDamage[MAXTF2PLAYERS];
bool RerollHeld[MAXTF2PLAYERS];
Handle SyncDice;

#define MAX_ROLLS	5	// With "again" for every roll
#define REPEAT_ENDLESS	-1

#define MAXMARKS	8
int Mark[MAXTF2PLAYERS];	// 0 for none
int MarkBy[MAXTF2PLAYERS];	// Boss who gave the mark
float MarkUntil[MAXTF2PLAYERS];
float MarkDamage[MAXTF2PLAYERS];
int MarkEffect[MAXTF2PLAYERS] = {INVALID_ENT_REFERENCE, ...};
char MarkAbility[MAXTF2PLAYERS][64];	// Of the boss
float MarkAt[MAXTF2PLAYERS];	// Of the boss

public Plugin myinfo =
{
	name		=	"Freak Fortress 2: Overtime - Trigger Abilities",
	author		=	"Batfoxkid, Autismobox",
	description	=	"Parts that decide when something happens",
	version		=	PLUGIN_VERSION,
	url			=	"https://github.com/Autismobox-TF2/Freak-Fortress-2-Overtime"
};

public void OnPluginStart()
{
	SyncDelay = CreateHudSynchronizer();
	SyncButtons = CreateHudSynchronizer();
	SyncButtonsRed = CreateHudSynchronizer();

	JarList = new ArrayList(sizeof(Jar));
	HitChecks = new ArrayList(sizeof(HitCheck));

	SyncCountdown = CreateHudSynchronizer();
	SyncPower = CreateHudSynchronizer();

	SyncDice = CreateHudSynchronizer();

	HookEvent("teamplay_round_start", OnRoundStart, EventHookMode_PostNoCopy);
	HookEvent("arena_round_start", OnArenaStart, EventHookMode_PostNoCopy);
	HookEvent("player_death", OnPlayerDeath);
	HookEvent("object_deflected", OnAirblast);
	HookEvent("teamplay_round_win", OnRoundEnd);
	HookEvent("player_builtobject", OnBuild);
	AddCommandListener(OnVoiceCommand, "voicemenu");
	HookEvent("player_death", OnMarkedDeath);
	KillTarget_PluginStart();

	TF2Tools_PluginStart();

	for(int client = 1; client <= MaxClients; client++)
	{
		if(IsClientInGame(client))
			OnClientPutInServer(client);
	}

	for(int i; i < sizeof(SyncChoice); i++)
	{
		SyncChoice[i] = CreateHudSynchronizer();
	}

	Subplugin_PluginStart();
}

void FF2R_PluginLoaded()
{
	Subplugin_CreateBosses();
}

public void OnMapEnd()
{
	Interval_RoundEnd();
	JarList.Clear();

	CountdownBoss = 0;
	for(int client = 1; client <= MaxClients; client++)
	{
		ForgetClient(client);
		ChoiceTextAt[client] = 0.0;	// The clock starts over on the next map
	}
}

public void OnClientPutInServer(int client)
{
	for(int i; i < sizeof(LastRolls[]); i++)
	{
		LastRolls[client][i] = NO_SLOT;
	}
	EndRoll(client);
	
	SDKHook(client, SDKHook_OnTakeDamage, HazardTakeDamage);
	SDKHook(client, SDKHook_OnTakeDamageAlivePost, PlayerTookDamage);
	SDKHook(client, SDKHook_OnTakeDamage, HitTakeDamage);
	SDKHook(client, SDKHook_OnTakeDamagePost, PlayerTakeDamagePost);

	SDKHook(client, SDKHook_OnTakeDamagePost, StabbedTakeDamagePost);

	SDKHook(client, SDKHook_OnTakeDamageAlive, PlayerTakeDamage);
}

public void OnClientDisconnect(int client)
{
	EndMark(client);
	ForgetBoss(client);
}

void OnRoundStart(Event event, const char[] name, bool dontBroadcast)
{
	for(int client = 1; client <= MaxClients; client++)
	{
		PlayersLeftDone[client] = false;
		StartedLife[client] = -1;
	}

	ClearAll();
}

public void FF2R_OnBossCreated(int client, BossData cfg, bool setup)
{
	Interval_BossCreated(client, cfg, setup);
	
	if(setup)
		PlayersLeftDone[client] = false;
	
	RoundState state = GameRules_GetRoundState();
	if(!setup && StartedLife[client] != BossLife[client] && (state == RoundState_RoundRunning || state == RoundState_Stalemate))
		StartSlots(client, cfg, 0.3);	// They get their normal weapons 0.1 seconds after this, and lose all others

	FindButtons(client, cfg);
	
	TimerCount[client] = 0;
	if(!setup)
		FindTimers(client, cfg);

	HasHazard[client] = cfg.GetAbility("special_hazard").IsMyPlugin();
	HazardReadyAt[client] = 0.0;
	
	HasSwing[client] = cfg.GetAbility("special_swing").IsMyPlugin();
	SwingReadyAt[client] = 0.0;
	FindHits(client, cfg);

	HasJar[client] = cfg.GetAbility("special_jar").IsMyPlugin();

	HasKillStreak[client] = cfg.GetAbility("special_kill_streak").IsMyPlugin();
	StreakKills[client] = 0;
	
	HasStabbed[client] = cfg.GetAbility("special_stabbed").IsMyPlugin();

	HasAirblast[client] = cfg.GetAbility("special_airblast").IsMyPlugin();
	
	HoldSince[client] = 0.0;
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

	HasLand[client] = cfg.GetAbility("special_land").IsMyPlugin();
	LandReadyAt[client] = 0.0;
	LandInAir[client] = false;
	
	HasWater[client] = cfg.GetAbility("special_water").IsMyPlugin();
	WaterAt[client] = 0.0;
	HasSense[client] = cfg.GetAbility("special_sense").IsMyPlugin();
	SenseAt[client] = 0.0;
	
	ability = cfg.GetAbility("special_rerolls");
	bool had = HasRerolls[client];
	HasRerolls[client] = ability.IsMyPlugin();
	if(HasRerolls[client] && (!setup || !had))
	{
		Rerolls[client] = ability.GetInt("start", 2);
		RerollDamage[client] = 0.0;
		RerollAt[client] = 0.0;
	}
}

public void FF2R_OnBossRemoved(int client)
{
	Interval_BossRemoved(client);
	
	ButtonCount[client] = 0;
	TimerCount[client] = 0;
	
	BossLife[client]++;
	EndMarksOf(client);
	HasSwing[client] = false;
	HitCount[client] = 0;
	HasHazard[client] = false;
	HasLand[client] = false;
	
	NextHitUntil[client] = 0.0;
	NextVoiceUntil[client] = 0.0;

	HasJar[client] = false;

	HasKillStreak[client] = false;
	HasStabbed[client] = false;
	ChoiceCount[client] = 0;
	
	HasAirblast[client] = false;
	HasPower[client] = false;
	HoldSince[client] = 0.0;
	ForgetNoticed(client);
}

public void FF2R_OnBossModifier(int client, ConfigData cfg)
{
	Interval_BossModifier(FF2R_GetBossData(client), cfg);
}

public void FF2R_OnAbility(int client, const char[] ability, AbilityData cfg)
{
	if(!StrContains(ability, "rage_choice", false))
	{
		for(int i; i < ChoiceCount[client]; i++)
		{
			if(StrEqual(ChoiceAbility[client][i], ability, false))
			{
				if(PayChoice(client, cfg, ChoiceAt[client][i]))
				{
					int slot = GetSlot(cfg, "low");
					if(slot != NO_SLOT)
						DoSlot(client, slot + ChoiceAt[client][i], slot + ChoiceAt[client][i]);
				}
				break;
			}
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
			
			int slot = GetSlot(cfg, "low");
			if(slot != NO_SLOT)
				DoSlot(client, slot + level, slot + level);
		}
	}
	else if(!StrContains(ability, "rage_change_setting", false))
		Rage_ChangeSetting(client, cfg);

	if(!StrContains(ability, "rage_random_slot", false))
		Rage_RandomSlot(client, cfg);
	else if(!StrContains(ability, "rage_dice", false))
		Rage_Dice(client, ability, cfg);
	else if(!StrContains(ability, "rage_mark", false))
		Rage_Mark(client, ability, cfg);
	else if(!StrContains(ability, "rage_gaze", false))
	{
		strcopy(GazeAbility[client], sizeof(GazeAbility[]), ability);
		GazeUntil[client] = GetGameTime() + cfg.GetFloat("duration", 15.0);
	}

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
		Rage_TargetAim(client, cfg);
	else if(!StrContains(ability, "rage_target_near", false))
		Rage_TargetNear(client, cfg);
	else if(!StrContains(ability, "rage_target_each", false))
		Rage_TargetEach(client, ability, cfg);
	else if(!StrContains(ability, "rage_button_uses", false))
		Rage_ButtonUses(client, cfg);
	else if(!StrContains(ability, "rage_check", false))
		Rage_Check(client, cfg);
	else if(!StrContains(ability, "rage_command", false))
		Rage_Command(client, cfg);
	else if(!StrContains(ability, "rage_next_hit", false))
	{
		strcopy(NextHitAbility[client], sizeof(NextHitAbility[]), ability);
		if(!NextHitUntil[client] || NextHitUntil[client] < GetGameTime() || !cfg.GetBool("add"))
			NextHitsLeft[client] = 0;
		
		NextHitsLeft[client] += cfg.GetInt("hits", 1);
		float duration = cfg.GetFloat("duration", 10.0);
		NextHitUntil[client] = duration > 0.0 ? GetGameTime() + duration : 999999999.0;
	}
	else if(!StrContains(ability, "rage_next_voice", false))
	{
		float duration = cfg.GetFloat("duration", 10.0);
		strcopy(NextVoiceAbility[client], sizeof(NextVoiceAbility[]), ability);
		NextVoicesLeft[client] = cfg.GetInt("calls", 1);
		NextVoiceFrom[client] = GetGameTime();
		NextVoiceUntil[client] = duration > 0.0 ? GetGameTime() + duration : 999999999.0;
	}
	else if(!StrContains(ability, "rage_sequence", false))
		Rage_Sequence(client, cfg);
	else if(!StrContains(ability, "rage_delay", false))
		Rage_Delay(client, ability, cfg);
	else if(!StrContains(ability, "rage_repeat", false))
		Rage_Repeat(client, ability, cfg);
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

	if(HasSwing[client] && (buttons & IN_ATTACK) && !CanSwing(client))
	{
		buttons &= ~IN_ATTACK;
		changed = true;
	}
	
	return changed ? Plugin_Changed : Plugin_Continue;
}

public void OnPlayerRunCmdPost(int client, int buttons)
{
	if(ButtonCount[client])
		CheckButtons(client, buttons);

	if(ChoiceCount[client])
		RunChoices(client, buttons);

	if(HoldSince[client])
		RunHold(client, buttons);
	
	if(HasPower[client])
		RunPower(client);

	if(TimerCount[client])
		RunTimers(client);

	if(HasWater[client])
		CheckWater(client);
	
	if(HasLand[client])
		CheckLand(client);
	
	if(HasSense[client])
		CheckAim(client);
	
	if(GazeUntil[client])
		CheckGaze(client);
	
	if(DiceAbility[client][0])
		CheckDice(client, buttons);
	
	if(Mark[client] && MarkUntil[client] && GetGameTime() >= MarkUntil[client])
		EndMark(client);
	
	if(MarkAbility[client][0])
		CheckMarks(client);
}

public void FF2R_OnAliveChanged2(const int[] alive, const int[] total, int teams)
{
	Interval_AliveChanged(alive, teams);
	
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

void Rage_RandomSlot(int client, ConfigData cfg)
{
	int count = cfg.GetInt("count", 1);
	int low = GetSlot(cfg, "low", GetSlot(cfg, "high"));
	int high = GetSlot(cfg, "high", low);
	if(low == NO_SLOT)
		return;
	
	if(count < 2 || cfg.GetBool("repeat"))
	{
		for(int i; i < count; i++)
		{
			DoSlot(client, GetRandomInt(low, high));
		}
	}
	else
	{
		int range = high - low + 1;
		if(range < 1)
			return;
		
		// Each slot only once, so never more than there are
		if(count > range)
			count = range;
		
		int[] slots = new int[range];
		
		for(int i; i < range; i++)
		{
			slots[i] = low + i;
		}
		
		SortIntegers(slots, range, Sort_Random);
		
		for(int i; i < count; i++)
		{
			DoSlot(client, slots[i]);
		}
	}
}

void Rage_TargetNear(int client, ConfigData cfg)
{
	int players[MAXTF2PLAYERS];
	int count = GetGroup(client, Group_Enemies, cfg, players);
	if(!count)
	{
		SetTarget(client, 0);
		DoSlots(client, cfg, "miss_low", "miss_high");
		return;
	}
	
	bool random = cfg.GetBool("random", false);
	for(int left = cfg.GetInt("count", 1); left > 0 && count > 0; left--)
	{
		int best = random ? GetURandomInt() % count : GetNearest(client, players, count);
		int target = players[best];
		players[best] = players[--count];
		if(!IsPlayerAlive(target))	// What the slots did to another one can kill too
			continue;
		
		SetTarget(client, target);
		DoSlots(client, cfg, "low", "high");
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

void Rage_TargetEach(int client, const char[] ability, ConfigData cfg)
{
	// Everyone first, as the slots can move players, and two groups can have the same one
	int found[MAXTF2PLAYERS], amount;
	bool had[MAXTF2PLAYERS];
	for(int group; group < Group_MAX; group++)
	{
		if(!IsChosen(cfg, group, Group_Enemies))
			continue;
		
		int players[MAXTF2PLAYERS];
		int count = GetGroup(client, group, cfg, players);
		for(int i; i < count; i++)
		{
			if(had[players[i]])
				continue;
			
			had[players[i]] = true;
			found[amount++] = players[i];
		}
	}
	
	if(!amount)
	{
		DoSlots(client, cfg, "miss_low", "miss_high");
		return;
	}
	
	BossData boss = FF2R_GetBossData(client);
	int before = boss.GetInt("target userid");	// Also one that just died
	int aboutBefore = boss.GetInt("slot userid");
	for(int i; i < amount; i++)
	{
		if(!IsClientInGame(found[i]) || !IsPlayerAlive(found[i]))	// What the slots did to another one can kill too
			continue;
		
		SetTarget(client, found[i]);
		boss.SetInt("slot userid", GetClientUserId(found[i]));	// For "rage_delay", which gives them back as the target
		DoSlots(client, cfg, "low", "high");
		
		// The slots can end the boss
		boss = FF2R_GetBossData(client);
		if(boss)
			boss.SetInt("slot userid", aboutBefore);
		
		cfg = boss ? boss.GetAbility(ability) : null;
		if(!cfg)
			return;
	}
	
	// Other abilities keep the target they had
	boss.SetInt("target userid", before);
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
	DoSlot(client, slot, slot);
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
	
	// Not when an ability in the same slot chose another target, or none
	BossData boss = FF2R_GetBossData(client);
	int about = boss.GetInt("slot userid");
	if(boss.GetInt("target userid") != about)
		about = 0;
	
	DataPack pack;
	CreateDataTimer(delay, Timer_Delay, pack, TIMER_FLAG_NO_MAPCHANGE);
	pack.WriteCell(GetClientUserId(client));
	pack.WriteCell(BossLife[client]);
	pack.WriteCell(uses);
	pack.WriteCell(GetKilledUserId(client));
	pack.WriteCell(about);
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
	int killed = pack.ReadCell();
	int about = pack.ReadCell();
	char ability[64];
	pack.ReadString(ability, sizeof(ability));
	
	BossData boss = FF2R_GetBossData(client);
	if(!boss)
		return Plugin_Continue;
	
	AbilityData cfg = boss.GetAbility(ability);
	if(!cfg || (cfg.GetBool("restart", true) && cfg.GetInt("uses") != uses))
		return Plugin_Continue;
	
	if(!about)
	{
		DoSlotsForKill(client, killed, cfg, "low", "high");
		return Plugin_Continue;
	}
	
	// The slot that started the wait was about a player, such as the Spy of a backstab. They are the target again
	int before = boss.GetInt("target userid");
	int aboutBefore = boss.GetInt("slot userid");
	boss.SetInt("target userid", about);
	boss.SetInt("slot userid", about);
	DoSlotsForKill(client, killed, cfg, "low", "high");
	
	// The slots can end the round, and with it the boss
	boss = FF2R_GetBossData(client);
	if(boss)
	{
		boss.SetInt("slot userid", aboutBefore);
		if(boss.GetInt("target userid") == about)
			boss.SetInt("target userid", before);
	}
	
	return Plugin_Continue;
}

void Rage_Repeat(int client, const char[] ability, ConfigData cfg)
{
	// Counts uses, so a series can tell that a newer one replaced it
	int uses = cfg.GetInt("uses") + 1;
	cfg.SetInt("uses", uses);
	
	int target = GetTarget(client);
	int count = cfg.GetInt("count", 3);
	char buffer[4];
	bool endless = !count && cfg.GetString("count", buffer, sizeof(buffer));	// A blank count does nothing
	if(count > 1 || endless)
		StartRepeat(client, ability, cfg, uses, target ? GetClientUserId(target) : 0, endless ? REPEAT_ENDLESS : count - 1);
	
	if(count > 0 || endless)
		DoSlots(client, cfg, "low", "high");
}

void StartRepeat(int client, const char[] ability, ConfigData cfg, int uses, int target, int left)
{
	float interval = GetRepeatInterval(cfg);
	DataPack pack;
	CreateDataTimer(interval, Timer_Repeat, pack, TIMER_FLAG_NO_MAPCHANGE|TIMER_REPEAT);
	pack.WriteCell(GetClientUserId(client));
	pack.WriteCell(BossLife[client]);
	pack.WriteCell(uses);
	pack.WriteFloat(interval);
	pack.WriteString(ability);
	pack.WriteCell(target);
	pack.WriteCell(left);
}

float GetRepeatInterval(ConfigData cfg)
{
	float interval = cfg.GetFloat("interval", 1.0);
	return interval > 0.1 ? interval : 0.1;
}

Action Timer_Repeat(Handle timer, DataPack pack)
{
	pack.Reset();
	int client = GetClientOfUserId(pack.ReadCell());
	if(!client || pack.ReadCell() != BossLife[client] || !IsPlayerAlive(client))
		return Plugin_Stop;
	
	int uses = pack.ReadCell();
	float interval = pack.ReadFloat();
	char ability[64];
	pack.ReadString(ability, sizeof(ability));
	int target = pack.ReadCell();
	DataPackPos position = pack.Position;
	int left = pack.ReadCell();
	if(left != REPEAT_ENDLESS)
	{
		left--;
		pack.Position = position;
		pack.WriteCell(left);
	}
	
	BossData boss = FF2R_GetBossData(client);
	AbilityData cfg;
	if(boss)
		cfg = boss.GetAbility(ability);
	
	if(!cfg || (cfg.GetBool("restart", false) && cfg.GetInt("uses") != uses))
		return Plugin_Stop;
	
	// Every time works on the target that the first time had
	int before = boss.GetInt("target userid");
	boss.SetInt("target userid", target);
	DoSlots(client, cfg, "low", "high");
	
	// The slots can end the round, and with it the boss
	boss = FF2R_GetBossData(client);
	if(boss && boss.GetInt("target userid") == target)
		boss.SetInt("target userid", before);
	
	if(!boss || !left)
		return Plugin_Stop;
	
	// "rage_change_setting" can change the interval in the meantime
	cfg = boss.GetAbility(ability);
	if(!cfg)
		return Plugin_Stop;
	
	if(GetRepeatInterval(cfg) == interval)
		return Plugin_Continue;
	
	StartRepeat(client, ability, cfg, uses, target, left);
	return Plugin_Stop;
}

void Rage_ChangeSetting(int client, ConfigData cfg)
{
	char name[64], setting[64], value[256], change[16];
	BossData boss = FF2R_GetBossData(client);
	if(!boss || !cfg.GetString("ability", name, sizeof(name)) || !cfg.GetString("setting", setting, sizeof(setting)) || !cfg.GetString("value", value, sizeof(value)))
		return;
	
	AbilityData other = boss.GetAbility(name);
	if(!other)
		return;
	
	cfg.GetString("change", change, sizeof(change));
	bool multiply = StrEqual(change, "multiply", false);
	if(!multiply && !StrEqual(change, "add", false))
	{
		other.Set(setting, value);
		return;
	}
	
	// Only the other ability knows what it uses when the setting is left out
	char buffer[256];
	if(!other.GetString(setting, buffer, sizeof(buffer)))
	{
		LogError("[Boss] rage_change_setting needs a number for '%s' of '%s'", setting, name);
		return;
	}
	
	float number = StringToFloat(buffer);
	if(multiply)
	{
		number *= StringToFloat(value);
	}
	else
	{
		number += StringToFloat(value);
	}
	
	if(cfg.GetString("minimum", buffer, sizeof(buffer)) && number < StringToFloat(buffer))
		number = StringToFloat(buffer);
	
	if(cfg.GetString("maximum", buffer, sizeof(buffer)) && number > StringToFloat(buffer))
		number = StringToFloat(buffer);
	
	other.SetFloat(setting, number);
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

void CheckLand(int client)
{
	float pos[3];
	GetClientAbsOrigin(client, pos);
	
	// Water and flying aren't falls
	if(!IsPlayerAlive(client) || (GetEntityFlags(client) & FL_INWATER) || GetEntityMoveType(client) != MOVETYPE_WALK)
	{
		LandInAir[client] = false;
		return;
	}
	
	if(!(GetEntityFlags(client) & FL_ONGROUND))
	{
		if(!LandInAir[client] || pos[2] > LandHighest[client])
			LandHighest[client] = pos[2];
		
		LandInAir[client] = true;
		return;
	}
	
	if(!LandInAir[client])
		return;
	
	LandInAir[client] = false;
	BossData boss = FF2R_GetBossData(client);
	AbilityData cfg;
	if(boss)
		cfg = boss.GetAbility("special_land");
	
	if(!cfg || LandReadyAt[client] > GetGameTime() || LandHighest[client] - pos[2] < cfg.GetFloat("height", 100.0))
		return;
	
	LandReadyAt[client] = GetGameTime() + cfg.GetFloat("cooldown");
	DoSlots(client, cfg, "low", "high");
}

Action HazardTakeDamage(int victim, int &attacker, int &inflictor, float &damage, int &damagetype, int &weapon, float damageForce[3], float damagePosition[3], int damagecustom)
{
	bool player = attacker > 0 && attacker <= MaxClients;
	return PlayerTakeDamageRest(victim, attacker, player, damage, damagetype);
}

Action PlayerTakeDamageRest(int victim, int attacker, bool player, float &damage, int damagetype)
{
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
	
	int enemies = cfg.GetInt("enemies");
	bool odd = cfg.GetBool("odd", false);
	if(enemies > 0 || odd)
	{
		int players[MAXTF2PLAYERS];
		int count = GetGroupWithin(client, Group_Enemies, GetMaxDistance(cfg), 0.0, players);
		if(count < enemies || (odd && !(count % 2)))
			right = false;
	}
	
	if(right)
	{
		DoSlots(client, cfg, "low", "high");
	}
	else
	{
		DoSlots(client, cfg, "else low", "else high");
	}
}

void OnArenaStart(Event event, const char[] name, bool dontBroadcast)
{
	for(int client = 1; client <= MaxClients; client++)
	{
		if(!IsClientInGame(client))
			continue;
		
		// FF2 told about the boss just before this. They have their weapons already, so start again without the longer wait
		if(StartedLife[client] == BossLife[client] && StartedTick[client] != GetGameTickCount())
			continue;
		
		BossData boss = FF2R_GetBossData(client);
		if(boss)
			StartSlots(client, boss);
	}
}

void StartSlots(int client, BossData boss, float least = 0.1)
{
	StartCount[client]++;
	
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
		StartedTick[client] = GetGameTickCount();
		
		// Never at once, the other plugins may not know this boss yet
		float delay = cfg.GetFloat("delay");
		DataPack pack;
		CreateDataTimer(delay > least ? delay : least, Timer_StartSlots, pack, TIMER_FLAG_NO_MAPCHANGE);
		pack.WriteCell(GetClientUserId(client));
		pack.WriteCell(BossLife[client]);
		pack.WriteCell(StartCount[client]);
		pack.WriteString(key);
	}
	delete snap;
}

Action Timer_StartSlots(Handle timer, DataPack pack)
{
	pack.Reset();
	int client = GetClientOfUserId(pack.ReadCell());
	if(!client || !IsPlayerAlive(client) || pack.ReadCell() != BossLife[client] || pack.ReadCell() != StartCount[client])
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
	if(boss.GetBool("moving", false))	// In the middle of "rage_lunge" or "rage_slam"
		return false;
	
	if(GetGameTime() < ButtonReadyAt[client][index] || boss.GetFloat("charge0") < cfg.GetFloat("cost"))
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

void PlayerTookDamage(int victim, int attacker, int inflictor, float damage, int damagetype, int weapon, const float damageForce[3], const float damagePosition[3], int damagecustom)
{
	if(attacker < 1 || attacker > MaxClients || !NextHitUntil[attacker] || attacker == NextHitBusy || victim == attacker || GetClientTeam(victim) == GetClientTeam(attacker))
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
	{
		NextHitBusy = client;
		DoSlots(client, cfg, "low", "high");
		NextHitBusy = 0;
	}
}

Action OnVoiceCommand(int client, const char[] command, int args)
{
	// Not the call that started the rage and so this ability
	if(client < 1 || !NextVoiceUntil[client] || GetGameTime() <= NextVoiceFrom[client] || !IsPlayerAlive(client))
		return Plugin_Continue;
	
	BossData boss = FF2R_GetBossData(client);
	AbilityData cfg;
	if(boss && NextVoiceUntil[client] > GetGameTime())
		cfg = boss.GetAbility(NextVoiceAbility[client]);
	
	if(!cfg || --NextVoicesLeft[client] < 1)
		NextVoiceUntil[client] = 0.0;
	
	if(cfg)
		DoSlots(client, cfg, "low", "high");
	
	return Plugin_Continue;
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
		if(!IsGroupOn(cfg, group))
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

bool HitCounts(int attacker, int damagetype, ConfigData cfg)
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
	return condition == -1 || TF2_IsPlayerInCondition(attacker, view_as<TFCond>(condition));
}

bool TargetFits(int victim, ConfigData cfg)
{
	int condition = cfg.GetInt("target condition", -1);
	if(condition != -1 && !TF2_IsPlayerInCondition(victim, view_as<TFCond>(condition)))
		return false;
	
	condition = cfg.GetInt("target without", -1);
	return condition == -1 || !TF2_IsPlayerInCondition(victim, view_as<TFCond>(condition));
}

// The hit itself can give a condition, such as with a weapon that marks for death
Action HitTakeDamage(int victim, int &attacker, int &inflictor, float &damage, int &damagetype)
{
	if(attacker < 1 || attacker > MaxClients || attacker == victim || !HitCount[attacker])
		return Plugin_Continue;
	
	BossData boss = FF2R_GetBossData(attacker);
	if(!boss)
		return Plugin_Continue;
	
	// Nothing is left from an earlier tick, unless a hit never ended
	static int tick;
	if(tick != GetGameTickCount())
	{
		tick = GetGameTickCount();
		HitChecks.Clear();
	}
	
	HitCheck check;
	check.victim = victim;
	check.attacker = attacker;
	
	int hits = HitCount[attacker];
	for(int i; i < hits; i++)
	{
		AbilityData cfg = boss.GetAbility(HitAbility[attacker][i]);
		check.fits[i] = cfg && TargetFits(victim, cfg);
	}
	
	HitChecks.PushArray(check);
	return Plugin_Continue;
}

// Another plugin can hurt the same enemy in the middle of a hit, so every hit has its own check
bool EndHitCheck(int victim, int attacker, HitCheck check)
{
	for(int i = HitChecks.Length - 1; i >= 0; i--)
	{
		HitChecks.GetArray(i, check);
		if(check.victim == victim && check.attacker == attacker)
		{
			HitChecks.Erase(i);
			return true;
		}
	}
	return false;
}

void PlayerTakeDamagePost(int victim, int attacker, int inflictor, float damage, int damagetype)
{
	HitCheck check;
	bool checked = EndHitCheck(victim, attacker, check);
	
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
		if(!checked)	// Another plugin gave this hit to the boss
			check.fits[i] = cfg && TargetFits(victim, cfg);
		
		counts[i] = cfg && check.fits[i] && HitReadyAt[attacker][i] <= GetGameTime() && HitCounts(attacker, damagetype, cfg);
		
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

public Action TF2_CalcIsAttackCritical(int client, int weapon, char[] classname, bool &result)
{
	if(HasSwing[client])
		Swing(client, weapon);
	
	return Plugin_Continue;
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

// Ends everything that is going on
void ClearAll()
{
	JarList.Clear();

	CountdownBoss = 0;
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
	if(JarList.Length)
		RunJars();

	float time = GetGameTime();

	if(CountdownBoss && time >= CountdownAt)
		RunCountdown(time);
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

public void OnEntityCreated(int entity, const char[] classname)
{
	if(!StrContains(classname, "tf_projectile_jar"))
		RequestFrame(Frame_Jar, EntIndexToEntRef(entity));
}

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

void ForgetClient(int client)
{
	HasPower[client] = false;
	HoldSince[client] = 0.0;
}

void OnPlayerDeath(Event event, const char[] name, bool dontBroadcast)
{
	int client = GetClientOfUserId(event.GetInt("userid"));
	if(!client || (event.GetInt("death_flags") & TF_DEATHFLAG_DEADRINGER))
		return;
	
	EndRoll(client);

	for(int boss = 1; boss <= MaxClients; boss++)
	{
		if(HasPower[boss] && boss != client && GetClientTeam(boss) != GetClientTeam(client))
			PowerDead[boss]++;
	}
	
	int attacker = GetClientOfUserId(event.GetInt("attacker"));
	if(attacker && attacker != client && HasKillStreak[attacker] && GetClientTeam(attacker) != GetClientTeam(client))
		CountKill(attacker);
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

void StabbedTakeDamagePost(int victim, int attacker, int inflictor, float damage, int damagetype, int weapon, const float damageForce[3], const float damagePosition[3], int damagecustom)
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
	
	active = false;
}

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
	
	char win[12];
	if(cfg.GetString("win", win, sizeof(win)))
	{
		int team = GetClientTeam(client);
		if(StrEqual(win, "enemies", false))
		{
			team = team == 2 ? 3 : 2;
		}
		else if(StrEqual(win, "draw", false))
		{
			team = 0;
		}
		
		WinRound(team);
	}
}

void WinRound(int team)
{
	int entity = CreateEntityByName("game_round_win");
	if(entity == -1)
		return;
	
	DispatchKeyValue(entity, "force_map_reset", "1");
	DispatchSpawn(entity);
	SetVariantInt(team);
	AcceptEntityInput(entity, "SetTeam");
	AcceptEntityInput(entity, "RoundWin");
	RemoveEntity(entity);
}

void OnRoundEnd(Event event, const char[] name, bool dontBroadcast)
{
	Interval_RoundEnd();
	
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
	int slot = GetSlot(cfg, "low");
	if(held >= cfg.GetFloat("half", 0.75))
		slot = GetSlot(cfg, "half low", slot);
	
	if(held >= cfg.GetFloat("full", 2.0))
		slot = GetSlot(cfg, "full low", slot);
	
	if(slot != NO_SLOT)
		DoSlot(client, slot, slot);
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
			int slot = GetSlot(cfg, "low");
			if(slot != NO_SLOT)
				DoSlot(client, slot + (level > last ? last + 1 : level), slot + level);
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

void ForgetBoss(int client)
{
	BossLife[client]++;
	HasWater[client] = false;
	HasSense[client] = false;
	HasRerolls[client] = false;
	DiceAbility[client][0] = 0;
	EndRollsOf(GetClientUserId(client));
	EndMarksOf(client);
	ForgetNoticed(client);
}

// The next boss of this player starts without the cooldowns of this one
void ForgetNoticed(int client)
{
	GazeUntil[client] = 0.0;
	for(int target; target < sizeof(SensedUntil[]); target++)
	{
		GazedUntil[client][target] = 0.0;
		SensedUntil[client][target] = 0.0;
	}
}

// Gets one part of a list such as "a ; b ; c"
bool GetListPart(ConfigData cfg, const char[] key, int part, char[] buffer, int length)
{
	char list[1024], parts[16][128];
	buffer[0] = 0;
	if(!cfg.GetString(key, list, sizeof(list)))
		return false;
	
	int count = ExplodeString(list, ";", parts, sizeof(parts), sizeof(parts[]));
	if(part < 0 || part >= count)
		return false;
	
	strcopy(buffer, length, parts[part]);
	TrimString(buffer);
	return view_as<bool>(buffer[0]);
}

void Rage_Dice(int client, const char[] ability, ConfigData cfg)
{
	int low = GetSlot(cfg, "low", GetSlot(cfg, "high"));
	int high = GetSlot(cfg, "high", low);
	if(low == NO_SLOT)
		return;
	
	bool everyone, rolled[MAXTF2PLAYERS];
	bool single = cfg.GetBool("one at a time", false);
	
	for(int group = Group_Target; group < Group_MAX; group++)
	{
		if(IsGroupOn(cfg, group))
			everyone = true;
	}
	
	// Without the others it is the usual roll of the boss
	for(int group = everyone ? Group_Boss : Group_MAX; group < Group_MAX; group++)
	{
		if(!IsGroupOn(cfg, group))
			continue;
		
		int before = GetTarget(client);
		int players[MAXTF2PLAYERS];
		int count = GetGroup(client, group, cfg, players);
		for(int i; i < count; i++)
		{
			// A roll before this one can kill, and two groups can have the same player
			if(rolled[players[i]] || !IsPlayerAlive(players[i]))
				continue;
			
			if(single && RollUntil[players[i]] > GetGameTime())
				continue;
			
			rolled[players[i]] = true;
			
			for(int rolls; rolls < MAX_ROLLS && IsPlayerAlive(players[i]); rolls++)
			{
				if(!RollFor(client, players[i], cfg, low, high))
					break;
			}
		}
		SetTarget(client, before);
	}
	
	if(everyone)
		return;
	
	if(DiceAbility[client][0])	// The roll before this one counts now
		EndDice(client);
	
	strcopy(DiceAbility[client], sizeof(DiceAbility[]), ability);
	DiceSlot[client] = GetRandomInt(low, high);
	
	AbilityData rerolls = GetRerolls(client);
	if(!rerolls || Rerolls[client] < 1 || GetGameTime() < RerollAt[client])
	{
		EndDice(client);
		return;
	}
	
	DiceUntil[client] = GetGameTime() + rerolls.GetFloat("time", 4.0);
	RerollHeld[client] = true;	// The button has to be pressed again when it is also the one that rolled
	ShowDice(client, cfg, rerolls);
}

// Returns if the player has to roll again
bool RollFor(int client, int target, ConfigData cfg, int low, int high)
{
	int slot = PickSlot(target, cfg, low, high);
	if(slot == NO_SLOT)
		return false;
	
	for(int i = sizeof(LastRolls[]) - 1; i > 0; i--)
	{
		LastRolls[target][i] = LastRolls[target][i - 1];
	}
	LastRolls[target][0] = slot;
	
	char name[128], buffer[256];
	GetListPart(cfg, "names", slot - low, name, sizeof(name));
	
	bool again;
	ConfigData roll = GetRoll(cfg, slot - low + 1);
	if(roll)
	{
		if(roll.GetString("name", buffer, sizeof(buffer)))
			strcopy(name, sizeof(name), buffer);
		
		again = roll.GetBool("again", false);
		
		if(roll.GetString("sound", buffer, sizeof(buffer)))
		{
			PrecacheSound(buffer);
			EmitSoundToAll(buffer, target);
		}
		
		float time = roll.GetFloat("time");
		if(time > 0.0)
		{
			ShowRoll(target, name, time);
			RollBoss[target] = GetClientUserId(client);
		}
		
		roll.GetString("description", buffer, sizeof(buffer));
	}
	
	if(name[0])
	{
		if(roll && buffer[0])
			PrintToChat(target, "%s: %s", name, buffer);
		else
			PrintToChat(target, "%s", name);
	}
	
	SetTarget(client, target);
	DoSlot(client, slot, slot);
	return again && FF2R_GetBossData(client);
}

ConfigData GetRoll(ConfigData cfg, int number)
{
	ConfigData rolls = cfg.GetSection("rolls");
	char key[16];
	IntToString(number, key, sizeof(key));
	return rolls ? rolls.GetSection(key) : null;
}

// A random slot that fits the player. When too few are left, the oldest rolls can come back
int PickSlot(int target, ConfigData cfg, int low, int high)
{
	int avoid = cfg.GetInt("no repeats");
	if(avoid < 0)
		avoid = 0;
	else if(avoid > sizeof(LastRolls[]))
		avoid = sizeof(LastRolls[]);
	
	ConfigData rolls = cfg.GetSection("rolls");
	if(!rolls && avoid < 1)
		return GetRandomInt(low, high);
	
	int slot = NO_SLOT;
	for(; slot == NO_SLOT && avoid >= 0; avoid--)
	{
		slot = PickNewSlot(target, cfg, rolls, low, high, avoid);
	}
	return slot;
}

int PickNewSlot(int target, ConfigData cfg, ConfigData rolls, int low, int high, int avoid)
{
	int slot = NO_SLOT;
	ArrayList slots = new ArrayList(2);	// Slot, and which kind it is
	ArrayList kinds = new ArrayList(ByteCountToCells(32));
	for(int i = low; i <= high; i++)
	{
		bool had;
		for(int a; a < avoid; a++)
		{
			if(LastRolls[target][a] == i)
				had = true;
		}
		if(had)
			continue;
		
		char kind[32];
		ConfigData roll = rolls ? GetRoll(cfg, i - low + 1) : null;
		if(roll)
		{
			if(!FitsRoll(target, roll))
				continue;
			
			roll.GetString("kind", kind, sizeof(kind));
		}
		
		int index = kinds.FindString(kind);
		if(index == -1)
			index = kinds.PushString(kind);
		
		slots.Set(slots.Push(i), index, 1);
	}
	
	if(slots.Length)
	{
		int kind = GetURandomInt() % kinds.Length;
		for(int i = slots.Length - 1; i >= 0; i--)
		{
			if(slots.Get(i, 1) != kind)
				slots.Erase(i);
		}
		slot = slots.Get(GetURandomInt() % slots.Length);
	}
	
	delete slots;
	delete kinds;
	return slot;
}

bool FitsRoll(int client, ConfigData roll)
{
	char buffer[256], list[16][48], name[64];
	if(roll.GetString("class", buffer, sizeof(buffer)))
	{
		bool fits;
		int count = ExplodeString(buffer, ";", list, sizeof(list), sizeof(list[]));
		for(int i; i < count; i++)
		{
			TrimString(list[i]);
			if(TF2Tools_GetClass(list[i]) == TF2_GetPlayerClass(client))
				fits = true;
		}
		if(!fits)
			return false;
	}
	
	if(roll.GetString("weapon", buffer, sizeof(buffer)))
	{
		int count = ExplodeString(buffer, ";", list, sizeof(list), sizeof(list[]));
		int length = GetEntPropArraySize(client, Prop_Send, "m_hMyWeapons");
		for(int i; i < length; i++)
		{
			int weapon = GetEntPropEnt(client, Prop_Send, "m_hMyWeapons", i);
			if(weapon <= MaxClients || !GetEntityClassname(weapon, name, sizeof(name)))
				continue;
			
			for(int a; a < count; a++)
			{
				TrimString(list[a]);
				if(list[a][0] && !StrContains(name, list[a], false))
					return true;
			}
		}
		return false;
	}
	return true;
}

// The effects of a roll end with the boss, so the countdown does too
void EndRollsOf(int user)
{
	for(int client = 1; client <= MaxClients; client++)
	{
		if(RollBoss[client] == user)
			EndRoll(client);
	}
}

void EndRoll(int client)
{
	RollBoss[client] = 0;
	RollUntil[client] = 0.0;	// The timer stops by itself
}

// Counts down on the screen of the player, until it ends or they roll something else
void ShowRoll(int client, const char[] name, float time)
{
	strcopy(RollName[client], sizeof(RollName[]), name);
	RollUntil[client] = GetGameTime() + time;
	delete RollTimer[client];
	RollTimer[client] = CreateTimer(1.0, Timer_ShowRoll, client, TIMER_REPEAT);
	TriggerTimer(RollTimer[client]);
}

Action Timer_ShowRoll(Handle timer, int client)
{
	int left = RoundToCeil(RollUntil[client] - GetGameTime());
	if(!IsClientInGame(client) || !IsPlayerAlive(client) || left < 1 || left > 9999)
	{
		RollTimer[client] = null;
		return Plugin_Stop;
	}
	
	SetHudTextParams(-1.0, 0.18, 1.2, 255, 255, 255, 255, 0, 0.0, 0.0, 0.0);
	ShowSyncHudText(client, SyncDice, "%s: %d", RollName[client], left);
	return Plugin_Continue;
}

AbilityData GetRerolls(int client)
{
	BossData boss = FF2R_GetBossData(client);
	if(!boss)
		return null;
	
	AbilityData cfg = boss.GetAbility("special_rerolls");
	return cfg.IsMyPlugin() ? cfg : null;
}

void ShowDice(int client, ConfigData cfg, ConfigData rerolls)
{
	char text[256], buffer[128];
	GetLanguageInfo(GetClientLanguage(client), buffer, sizeof(buffer));
	Format(buffer, sizeof(buffer), "text_%s", buffer);
	if(!rerolls.GetString(buffer, text, sizeof(text)))
		rerolls.GetString("text", text, sizeof(text), "{result}. Press RELOAD to roll again ({left} left)");
	
	ReplaceString(text, sizeof(text), "\\n", "\n");
	
	int low = GetSlot(cfg, "low", GetSlot(cfg, "high"));
	if(!GetListPart(cfg, "names", DiceSlot[client] - low, buffer, sizeof(buffer)))
		IntToString(DiceSlot[client] - low + 1, buffer, sizeof(buffer));
	
	ReplaceString(text, sizeof(text), "{result}", buffer);
	IntToString(Rerolls[client], buffer, sizeof(buffer));
	ReplaceString(text, sizeof(text), "{left}", buffer);
	
	SetHudTextParams(-1.0, 0.3, DiceUntil[client] - GetGameTime(), 255, 200, 60, 255);
	ShowSyncHudText(client, SyncDice, "%s", text);
}

void CheckDice(int client, int buttons)
{
	BossData boss = FF2R_GetBossData(client);
	AbilityData cfg = boss ? boss.GetAbility(DiceAbility[client]) : null;
	AbilityData rerolls = GetRerolls(client);
	if(!cfg || !rerolls || !IsPlayerAlive(client))
	{
		DiceAbility[client][0] = 0;
		return;
	}
	
	bool held = view_as<bool>(buttons & (1 << rerolls.GetInt("button", 13)));
	if(held && !RerollHeld[client] && Rerolls[client] > 0)
	{
		Rerolls[client]--;
		RerollAt[client] = GetGameTime() + rerolls.GetFloat("cooldown", 10.0);
		
		int low = GetSlot(cfg, "low", GetSlot(cfg, "high"));
		DiceSlot[client] = GetRandomInt(low, GetSlot(cfg, "high", low));
		
		char sound[PLATFORM_MAX_PATH];
		if(rerolls.GetString("sound", sound, sizeof(sound)))
		{
			PrecacheSound(sound);
			EmitSoundToClient(client, sound);
		}
		
		EndDice(client);
		return;
	}
	
	RerollHeld[client] = held;
	if(GetGameTime() >= DiceUntil[client])
		EndDice(client);
}

// The roll counts
void EndDice(int client)
{
	BossData boss = FF2R_GetBossData(client);
	AbilityData cfg = boss ? boss.GetAbility(DiceAbility[client]) : null;
	DiceAbility[client][0] = 0;
	ClearSyncHud(client, SyncDice);
	if(!cfg)
		return;
	
	int low = GetSlot(cfg, "low", GetSlot(cfg, "high"));
	char name[128];
	if(GetListPart(cfg, "names", DiceSlot[client] - low, name, sizeof(name)))
		PrintToChat(client, "%s", name);
	
	DoSlot(client, DiceSlot[client], DiceSlot[client]);
}

void GainRerolls(int client, float damage)
{
	AbilityData cfg = GetRerolls(client);
	float needed = cfg ? cfg.GetFloat("damage", 1000.0) : 0.0;
	if(needed <= 0.0)
		return;
	
	int maximum = cfg.GetInt("maximum", 5);
	RerollDamage[client] += damage;
	while(RerollDamage[client] >= needed)
	{
		RerollDamage[client] -= needed;
		if(Rerolls[client] < maximum)
			Rerolls[client]++;
	}
}

void Rage_Mark(int client, const char[] ability, ConfigData cfg)
{
	strcopy(MarkAbility[client], sizeof(MarkAbility[]), ability);
	MarkAt[client] = GetGameTime() + 1.0;
	
	int marks = cfg.GetInt("marks", 2);
	if(marks > MAXMARKS)
		marks = MAXMARKS;
	
	float duration = cfg.GetFloat("duration", 20.0);
	int players[MAXTF2PLAYERS];
	int count = GetGroup(client, Group_Enemies, cfg, players);
	char buffer[128];
	for(int i; i < count; i++)
	{
		int target = players[i];
		EndMark(target);
		Mark[target] = GetRandomInt(1, marks);
		MarkBy[target] = client;
		MarkUntil[target] = duration > 0.0 ? GetGameTime() + duration : 0.0;
		MarkDamage[target] = GetListPart(cfg, "damage", Mark[target] - 1, buffer, sizeof(buffer)) ? StringToFloat(buffer) : 1.0;
		
		if(GetListPart(cfg, "texts", Mark[target] - 1, buffer, sizeof(buffer)))
			PrintToChat(target, "%s", buffer);
		
		if(GetListPart(cfg, "particles", Mark[target] - 1, buffer, sizeof(buffer)))
			MarkEffect[target] = MarkParticle(target, buffer);
	}
}

int MarkParticle(int client, const char[] effect)
{
	int entity = CreateEntityByName("info_particle_system");
	if(entity == -1)
		return INVALID_ENT_REFERENCE;
	
	float pos[3];
	GetClientAbsOrigin(client, pos);
	TeleportEntity(entity, pos);
	DispatchKeyValue(entity, "effect_name", effect);
	DispatchSpawn(entity);
	SetVariantString("!activator");
	AcceptEntityInput(entity, "SetParent", client);
	ActivateEntity(entity);
	AcceptEntityInput(entity, "Start");
	if(IsEndlessEffect(effect))
		WatchParticle(entity, client, 600.0, 0.0, true);
	return EntIndexToEntRef(entity);
}

// The marks a boss gave end with the boss
void EndMarksOf(int client)
{
	MarkAbility[client][0] = 0;
	for(int target = 1; target <= MaxClients; target++)
	{
		if(MarkBy[target] == client)
			EndMark(target);
	}
}

void EndMark(int client)
{
	Mark[client] = 0;
	MarkBy[client] = 0;
	if(MarkEffect[client] != INVALID_ENT_REFERENCE)
	{
		RemoveParticle(EntRefToEntIndex(MarkEffect[client]));
		MarkEffect[client] = INVALID_ENT_REFERENCE;
	}
}

// Every second, activates the "alive" slots
void CheckMarks(int client)
{
	if(GetGameTime() < MarkAt[client])
		return;
	
	MarkAt[client] = GetGameTime() + 1.0;
	
	BossData boss = FF2R_GetBossData(client);
	AbilityData cfg = boss ? boss.GetAbility(MarkAbility[client]) : null;
	int low = cfg ? GetSlot(cfg, "alive") : NO_SLOT;
	if(low == NO_SLOT)
		return;
	
	int before = GetTarget(client);
	for(int target = 1; target <= MaxClients; target++)
	{
		if(Mark[target] && MarkBy[target] == client && IsClientInGame(target) && IsPlayerAlive(target))
		{
			SetTarget(client, target);
			DoSlot(client, low + Mark[target] - 1, low + Mark[target] - 1);
		}
	}
	SetTarget(client, before);
}

void OnMarkedDeath(Event event, const char[] name, bool dontBroadcast)
{
	int victim = GetClientOfUserId(event.GetInt("userid"));
	if(!victim || !Mark[victim] || (event.GetInt("death_flags") & TF_DEATHFLAG_DEADRINGER))
		return;
	
	int mark = Mark[victim];
	int client = MarkBy[victim];
	EndMark(victim);
	
	BossData boss = FF2R_GetBossData(client);
	AbilityData cfg = boss ? boss.GetAbility(MarkAbility[client]) : null;
	if(!cfg)
		return;
	
	char buffer[128];
	if(GetListPart(cfg, "blasts", mark - 1, buffer, sizeof(buffer)) && StringToFloat(buffer) > 0.0)
		MarkBlast(client, victim, StringToFloat(buffer), cfg.GetFloat("blast radius", 300.0));
	
	int low = GetSlot(cfg, "low");
	if(low != NO_SLOT)
		DoSlot(client, low + mark - 1, low + mark - 1);
}

// The body of a marked player blows up
void MarkBlast(int client, int victim, float damage, float radius)
{
	float pos1[3], pos2[3];
	GetClientAbsOrigin(victim, pos1);
	
	int entity = CreateEntityByName("info_particle_system");
	if(entity != -1)
	{
		TeleportEntity(entity, pos1);
		DispatchKeyValue(entity, "effect_name", "mvm_tank_destroy");
		DispatchSpawn(entity);
		ActivateEntity(entity);
		AcceptEntityInput(entity, "Start");
		SetVariantString("OnUser1 !self:Kill::5.0:1");
		AcceptEntityInput(entity, "AddOutput");
		AcceptEntityInput(entity, "FireUser1");
	}
	EmitSoundToAll("items/pumpkin_explode3.wav", victim);
	
	int players[MAXTF2PLAYERS];
	int count = GetGroup(client, Group_Enemies, null, players);
	for(int i; i < count; i++)
	{
		if(players[i] == victim || !IsPlayerAlive(players[i]))	// One blast can set off the next
			continue;
		
		GetClientAbsOrigin(players[i], pos2);
		if(GetVectorDistance(pos1, pos2) <= radius)
			SDKHooks_TakeDamage(players[i], client, client, damage, DMG_BLAST|DMG_ALWAYSGIB);
	}
}

void CheckGaze(int client)
{
	float time = GetGameTime();
	if(time < GazeAt[client])
		return;
	
	GazeAt[client] = time + 0.1;
	
	BossData boss = FF2R_GetBossData(client);
	AbilityData cfg;
	if(boss && IsPlayerAlive(client) && time < GazeUntil[client])
		cfg = boss.GetAbility(GazeAbility[client]);
	
	if(!cfg)
	{
		GazeUntil[client] = 0.0;
		return;
	}
	
	float distance = cfg.GetFloat("distance");
	float angle = cfg.GetFloat("angle", 45.0);
	bool reverse = cfg.GetBool("reverse", false);
	int team = GetClientTeam(client);
	float pos1[3], pos2[3];
	GetClientAbsOrigin(client, pos1);
	
	for(int target = 1; target <= MaxClients; target++)
	{
		if(GazedUntil[client][target] > time || !IsClientInGame(target) || !IsPlayerAlive(target) || GetClientTeam(target) == team)
			continue;
		
		GetClientAbsOrigin(target, pos2);
		if((distance > 0.0 && GetVectorDistance(pos1, pos2) > distance) || !(reverse ? LooksAt(client, target, angle) : LooksAt(target, client, angle)))
			continue;
		
		GazedUntil[client][target] = time + cfg.GetFloat("cooldown", 6.0);
		SetTarget(client, target);
		DoSlots(client, cfg, "low", "high");
	}
}

Action PlayerTakeDamage(int victim, int &attacker, int &inflictor, float &damage, int &damagetype, int &weapon, float damageForce[3], float damagePosition[3], int damagecustom)
{
	bool changed;
	if(Mark[victim] && MarkDamage[victim] != 1.0 && attacker > 0 && attacker <= MaxClients && IsClientInGame(MarkBy[victim]) && GetClientTeam(attacker) == GetClientTeam(MarkBy[victim]))
	{
		damage *= MarkDamage[victim];
		changed = true;
	}
	
	if(damage > 0.0 && attacker > 0 && attacker <= MaxClients && attacker != victim && HasRerolls[attacker])
		GainRerolls(attacker, damage);

	return changed ? Plugin_Changed : Plugin_Continue;
}

void FindTimers(int client, BossData cfg)
{
	StringMapSnapshot snap = cfg.Snapshot();
	int length = snap.Length;
	for(int i; i < length && TimerCount[client] < MAX_TIMERS; i++)
	{
		char key[64];
		snap.GetKey(i, key, sizeof(key));
		if(StrContains(key, "special_timer", false))
			continue;
		
		AbilityData ability = cfg.GetAbility(key);
		if(!ability.IsMyPlugin())
			continue;
		
		TimerAt[client][TimerCount[client]] = GetGameTime() + TimerInterval(ability);
		strcopy(TimerAbility[client][TimerCount[client]++], sizeof(TimerAbility[][]), key);
	}
	delete snap;
}

float TimerInterval(AbilityData cfg)
{
	float least = cfg.GetFloat("interval", 10.0);
	float most = cfg.GetFloat("max interval", least);
	return most > least ? GetRandomFloat(least, most) : least;
}

void RunTimers(int client)
{
	if(!IsPlayerAlive(client))
		return;
	
	float time = GetGameTime();
	for(int i; i < TimerCount[client]; i++)
	{
		if(time < TimerAt[client][i])
			continue;
		
		BossData boss = FF2R_GetBossData(client);
		AbilityData cfg;
		if(boss)
			cfg = boss.GetAbility(TimerAbility[client][i]);
		
		if(!cfg)
			return;
		
		TimerAt[client][i] = time + TimerInterval(cfg);
		DoSlots(client, cfg, "low", "high");
	}
}

void CheckWater(int client)
{
	float time = GetGameTime();
	if(time < WaterAt[client] || !IsPlayerAlive(client))
		return;
	
	AbilityData cfg = FF2R_GetBossData(client).GetAbility("special_water");
	if(!cfg)
		return;
	
	int depth = cfg.GetInt("depth", 1);
	if(depth < 1)
		depth = 1;
	
	ContinueTargets(cfg);
	
	int players[MAXTF2PLAYERS], found[MAXTF2PLAYERS], amount;
	for(int group; group < Group_MAX; group++)
	{
		if((group != Group_Boss && group != Group_Enemies && group != Group_Allies && group != Group_Listed) || !IsChosen(cfg, group, Group_Boss))
			continue;
		
		int count = GetGroup(client, group, group == Group_Listed ? cfg : null, players);
		for(int i; i < count; i++)
		{
			if(GetEntProp(players[i], Prop_Send, "m_nWaterLevel") >= depth)
				found[amount++] = players[i];
		}
	}
	
	if(!amount)
		return;
	
	WaterAt[client] = time + cfg.GetFloat("interval", 1.0);
	float damage = cfg.GetFloat("damage");
	for(int i; i < amount; i++)
	{
		// The slots of an earlier player can end the boss
		if(i)
		{
			BossData boss = FF2R_GetBossData(client);
			cfg = boss ? boss.GetAbility("special_water") : null;
			if(!cfg)
				return;
		}
		
		if(!IsClientInGame(found[i]))
			continue;
		
		if(found[i] != client)
			SetTarget(client, found[i]);
		
		DoSlots(client, cfg, "low", "high");
		if(damage > 0.0 && IsPlayerAlive(found[i]))
			SDKHooks_TakeDamage(found[i], 0, 0, damage, DMG_DROWN|DMG_PREVENT_PHYSICS_FORCE);
	}
}

public void TF2_OnConditionAdded(int client, TFCond condition)
{
	switch(condition)
	{
		case TFCond_Ubercharged:
		{
			Sense(client, "uber");
		}
		case TFCond_Charging:
		{
			Sense(client, "banner");
		}
		case TFCond_Buffed, TFCond_DefenseBuffed, TFCond_RegenBuffed:
		{
			if(TF2_GetPlayerClass(client) == TFClass_Soldier && GetEntProp(client, Prop_Send, "m_bRageDraining"))
				Sense(client, "banner");
		}
	}
}

public void TF2_OnConditionRemoved(int client, TFCond condition)
{
	if(condition == TFCond_Cloaked && IsPlayerAlive(client))
		Sense(client, "decloak");
}

void OnBuild(Event event, const char[] name, bool dontBroadcast)
{
	int client = GetClientOfUserId(event.GetInt("userid"));
	if(client && event.GetInt("object") == view_as<int>(TFObject_Sentry))
		Sense(client, "sentry");
}

// Warns every boss that is near enough
void Sense(int target, const char[] what, int only = 0)
{
	int team = GetClientTeam(target);
	for(int client = 1; client <= MaxClients; client++)
	{
		if(!HasSense[client] || (only && client != only) || GetGameTime() < SensedUntil[client][target] || !IsClientInGame(client) || !IsPlayerAlive(client) || GetClientTeam(client) == team)
			continue;
		
		AbilityData cfg = FF2R_GetBossData(client).GetAbility("special_sense");
		if(!cfg)
			continue;
		
		float pos1[3], pos2[3];
		GetClientAbsOrigin(client, pos1);
		GetClientAbsOrigin(target, pos2);
		if(GetVectorDistance(pos1, pos2) > cfg.GetFloat(what))
			continue;
		
		SensedUntil[client][target] = GetGameTime() + cfg.GetFloat("cooldown", 10.0);
		SetTarget(client, target);
		DoSlots(client, cfg, "low", "high");
	}
}

void CheckAim(int client)
{
	if(GetGameTime() < SenseAt[client] || !IsPlayerAlive(client))
		return;
	
	SenseAt[client] = GetGameTime() + 0.2;
	
	for(int target = 1; target <= MaxClients; target++)
	{
		if(target != client && IsClientInGame(target) && IsPlayerAlive(target) && TF2_IsPlayerInCondition(target, TFCond_Zoomed) && GetClientAimTarget(target, true) == client)
			Sense(target, "aim", client);
	}
}
