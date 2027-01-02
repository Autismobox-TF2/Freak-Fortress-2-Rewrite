/*
	Powers and curses that any player can have for a while, such as the effects of a dice roll.
	The other parts are in the other ff2r_..._abilities plugins. Together they build an ability, whichever plugin they are from.
	
	Every part here has a setting for each group: "boss", "target", "enemies", "allies", "aimed enemy", "nearest enemy" and "random enemy".
	It works on the target when no group is chosen. The boss is not one of the allies.
	"distance" is how close to the boss enemies and allies have to be. If left blank, there is no limit.
	"angle" is how far from the boss's crosshair enemies and allies can be, in degrees. Needs line of sight. No max angle if left blank.
	"targets" chooses players and places in more detail, such as the 2 enemies closest to where the boss looks. See docs/targets.md.
	The enemies of a player are the other team, so a power can also turn one of the boss's enemies against the boss.
	Bosses can't hurt themselves, so a power that hurts its own player does nothing to the boss's health.
	A power ends when the player dies, and when the boss who gave it is gone. Giving it again starts it over.
	With two numbers, such as "2.0 ; 4.0", the game picks one in between each time.
	
	"rage_toxic"	// Players hurt their enemies nearby
	{
		"slot"			"0"				// Ability slot
		"duration"		"10.0"			// Duration. 0 lasts until the round ends
		"damage"		"20.0"			// Damage per hit
		"interval"		"0.2"			// Time between hits. Higher than "duration" hits once
		"radius"		"192.0"			// Radius
		"particle"		"god_rays_fog"	// Particle effect for each hit. No effect if left blank
		"edge particle"	""				// Particle effects for each hit, such as "a ; b". Up to 8, each at a random spot on the edge. Only for effects that end by themselves. {team} becomes "red" or "blue", the player's team
		"sound"			""				// Sound during it
		"pitch"			"100"			// Pitch of the sound
		"boss"			"false"			// If the boss gets this
		"target"		"true"			// If the target gets this
		"enemies"		"false"			// If enemies get this
		"allies"		"false"			// If allies get this
		"aimed enemy"	"false"			// If the enemy under the crosshair gets this
		"nearest enemy"	"false"			// If the nearest enemy gets this
		"random enemy"	"false"			// If a random enemy gets this
		"distance"		""				// Max distance of enemies and allies
		"targets"		""				// Section that chooses the players instead of these settings, see docs/targets.md
		
		"plugin_name"	"ff2r_power_abilities"
	}
	
	"rage_aura_conditions"	// Players give conditions to themselves and their teammates nearby
	{
		"slot"			"0"			// Ability slot
		"duration"		"10.0"		// Duration. 0 lasts until the round ends
		"conditions"	"11"		// Conditions, see https://wiki.teamfortress.com/wiki/Cheats#addcond
		"radius"		"270.0"		// Radius
		"mark"			"false"		// If the player with the aura is marked for death
		"boss"			"false"		// If the boss gets this
		"target"		"true"		// If the target gets this
		"enemies"		"false"		// If enemies get this
		"allies"		"false"		// If allies get this
		"aimed enemy"	"false"		// If the enemy under the crosshair gets this
		"nearest enemy"	"false"		// If the nearest enemy gets this
		"random enemy"	"false"		// If a random enemy gets this
		"distance"		""			// Max distance of enemies and allies
		"targets"		""			// Section that chooses the players instead of these settings, see docs/targets.md
		
		"plugin_name"	"ff2r_power_abilities"
	}
	
	"rage_aura_heal"	// Players heal themselves and their teammates nearby, except cloaked and disguised Spies
	{
		"slot"			"0"			// Ability slot
		"duration"		"10.0"		// Duration. 0 lasts until the round ends
		"amount"		"2"			// Health per heal
		"interval"		"0.1"		// Time between heals
		"radius"		"270.0"		// Radius. 0 only heals the player
		"overheal"		"1.0"		// Max health to heal up to, as a multiplier of max health
		"particle"		""			// Particle effect on who is healed. {team} becomes "red" or "blue", the player's team
		"sound"			""			// Sound from who is healed, until their health is full
		"full sound"	""			// Sound from who gets to full health
		"boss"			"false"		// If the boss gets this
		"target"		"true"		// If the target gets this
		"enemies"		"false"		// If enemies get this
		"allies"		"false"		// If allies get this
		"aimed enemy"	"false"		// If the enemy under the crosshair gets this
		"nearest enemy"	"false"		// If the nearest enemy gets this
		"random enemy"	"false"		// If a random enemy gets this
		"distance"		""			// Max distance of enemies and allies
		"targets"		""			// Section that chooses the players instead of these settings, see docs/targets.md
		
		"plugin_name"	"ff2r_power_abilities"
	}
	
	"rage_hits"	// Hits of players activate slots. The hurt player becomes the target
	{
		"slot"			"0"			// Ability slot
		"duration"		"10.0"		// Duration. 0 lasts until the round ends
		"minimum"		"5.0"		// Minimum damage of the hit
		"cooldown"		"0.0"		// Cooldown per player
		"melee"			"true"		// If melee hits count
		"low"			"10"		// Lowest slot to activate. Uses "high" if left blank
		"high"			"10"		// Highest slot to activate. Uses "low" if left blank
		"cooldown low"	""			// Lowest slot to activate for hits during the cooldown. No slot if both are left blank
		"cooldown high"	""			// Highest slot to activate for hits during the cooldown
		"boss"			"false"		// If the boss gets this
		"target"		"true"		// If the target gets this
		"enemies"		"false"		// If enemies get this
		"allies"		"false"		// If allies get this
		"aimed enemy"	"false"		// If the enemy under the crosshair gets this
		"nearest enemy"	"false"		// If the nearest enemy gets this
		"random enemy"	"false"		// If a random enemy gets this
		"distance"		""			// Max distance of enemies and allies
		"targets"		""			// Section that chooses the players instead of these settings, see docs/targets.md
		
		"plugin_name"	"ff2r_power_abilities"
	}
	
	"rage_voice"	// Voice commands of players activate slots. The player becomes the target
	{
		"slot"			"0"			// Ability slot
		"duration"		"10.0"		// Duration. 0 lasts until the round ends
		"cooldown"		"2.0"		// Cooldown per player
		"uses"			"0"			// Max uses per player. 0 means no limit
		"low"			"10"		// Lowest slot to activate. Uses "high" if left blank
		"high"			"10"		// Highest slot to activate. Uses "low" if left blank
		"boss"			"false"		// If the boss gets this
		"target"		"true"		// If the target gets this
		"enemies"		"false"		// If enemies get this
		"allies"		"false"		// If allies get this
		"aimed enemy"	"false"		// If the enemy under the crosshair gets this
		"nearest enemy"	"false"		// If the nearest enemy gets this
		"random enemy"	"false"		// If a random enemy gets this
		"distance"		""			// Max distance of enemies and allies
		"targets"		""			// Section that chooses the players instead of these settings, see docs/targets.md
		
		"plugin_name"	"ff2r_power_abilities"
	}
	
	"rage_mirror"	// Players take the damage they deal
	{
		"slot"			"0"			// Ability slot
		"duration"		"10.0"		// Duration. 0 lasts until the round ends
		"multiplier"	"1.0"		// Multiplier of the damage they take
		"boss"			"false"		// If the boss gets this
		"target"		"true"		// If the target gets this
		"enemies"		"false"		// If enemies get this
		"allies"		"false"		// If allies get this
		"aimed enemy"	"false"		// If the enemy under the crosshair gets this
		"nearest enemy"	"false"		// If the nearest enemy gets this
		"random enemy"	"false"		// If a random enemy gets this
		"distance"		""			// Max distance of enemies and allies
		"targets"		""			// Section that chooses the players instead of these settings, see docs/targets.md
		
		"plugin_name"	"ff2r_power_abilities"
	}
	
	"rage_heartbeat"	// Players lose health with every heartbeat until they hurt someone
	{
		"slot"			"0"			// Ability slot
		"duration"		"10.0"		// Duration. 0 lasts until the round ends
		"minimum"		"1"			// Minimum damage per beat
		"maximum"		"3"			// Maximum damage per beat
		"interval"		"0.5"		// Time between heartbeats. Each has two beats
		"pause"			"3.0"		// Time without heartbeats at the start and after hurting an enemy
		"boss"			"false"		// If the boss gets this
		"target"		"true"		// If the target gets this
		"enemies"		"false"		// If enemies get this
		"allies"		"false"		// If allies get this
		"aimed enemy"	"false"		// If the enemy under the crosshair gets this
		"nearest enemy"	"false"		// If the nearest enemy gets this
		"random enemy"	"false"		// If a random enemy gets this
		"distance"		""			// Max distance of enemies and allies
		"targets"		""			// Section that chooses the players instead of these settings, see docs/targets.md
		
		"plugin_name"	"ff2r_power_abilities"
	}
	
	"rage_set_health"	// Sets the health of players
	{
		"slot"			"0"			// Ability slot
		"health"		"7"			// Health
		"boss"			"false"		// If the boss gets this
		"target"		"true"		// If the target gets this
		"enemies"		"false"		// If enemies get this
		"allies"		"false"		// If allies get this
		"aimed enemy"	"false"		// If the enemy under the crosshair gets this
		"nearest enemy"	"false"		// If the nearest enemy gets this
		"random enemy"	"false"		// If a random enemy gets this
		"distance"		""			// Max distance of enemies and allies
		"targets"		""			// Section that chooses the players instead of these settings, see docs/targets.md
		
		"plugin_name"	"ff2r_power_abilities"
	}
	
	"rage_view_kick"	// Kicks the view of players when they fire
	{
		"slot"			"0"				// Ability slot
		"duration"		"10.0"			// Duration. 0 lasts until the round ends
		"interval"		"0.0"			// Time between kicks. 0 kicks when they fire
		"up"			"20.0 ; 80.0"	// Minimum and maximum upward kick in degrees. Below 0 kicks down
		"sideways"		"25.0"			// Max sideways kick and tilt in degrees
		"flash"			"false"			// If the screen flashes in a random color
		"boss"			"false"			// If the boss gets this
		"target"		"true"			// If the target gets this
		"enemies"		"false"			// If enemies get this
		"allies"		"false"			// If allies get this
		"aimed enemy"	"false"			// If the enemy under the crosshair gets this
		"nearest enemy"	"false"			// If the nearest enemy gets this
		"random enemy"	"false"			// If a random enemy gets this
		"distance"		""				// Max distance of enemies and allies
		"targets"		""				// Section that chooses the players instead of these settings, see docs/targets.md
		
		"plugin_name"	"ff2r_power_abilities"
	}
	
	"rage_shake"	// Shakes the screen of players. Gets weaker over time
	{
		"slot"			"0"			// Ability slot
		"duration"		"10.0"		// Duration. 0 lasts until the round ends
		"amplitude"		"25.0"		// Shake strength
		"frequency"		"25.0"		// Shake speed
		"boss"			"false"		// If the boss gets this
		"target"		"true"		// If the target gets this
		"enemies"		"false"		// If enemies get this
		"allies"		"false"		// If allies get this
		"aimed enemy"	"false"		// If the enemy under the crosshair gets this
		"nearest enemy"	"false"		// If the nearest enemy gets this
		"random enemy"	"false"		// If a random enemy gets this
		"distance"		""			// Max distance of enemies and allies
		"targets"		""			// Section that chooses the players instead of these settings, see docs/targets.md
		
		"plugin_name"	"ff2r_power_abilities"
	}
	
	"rage_blind"	// Turns the screen of players dark
	{
		"slot"			"0"			// Ability slot
		"duration"		"10.0"		// Duration. 0 lasts until the round ends
		"alpha"			"254"		// Darkness (0 to 255). 255 is black
		"marks"			"true"		// If they see marks on visible enemies
		"clear"			"0.2"		// Time they can see again after hitting an enemy
		"boss"			"false"		// If the boss gets this
		"target"		"true"		// If the target gets this
		"enemies"		"false"		// If enemies get this
		"allies"		"false"		// If allies get this
		"aimed enemy"	"false"		// If the enemy under the crosshair gets this
		"nearest enemy"	"false"		// If the nearest enemy gets this
		"random enemy"	"false"		// If a random enemy gets this
		"distance"		""			// Max distance of enemies and allies
		"targets"		""			// Section that chooses the players instead of these settings, see docs/targets.md
		
		"plugin_name"	"ff2r_power_abilities"
	}
	
	"rage_beacon"	// A sound and a ring show where players are
	{
		"slot"			"0"					// Ability slot
		"duration"		"10.0"				// Duration. 0 lasts until the round ends
		"interval"		"0.5"				// Time between rings
		"radius"		"375.0"				// Ring radius
		"sound"			"buttons/blip1.wav"	// Sound for each ring. No sound if left blank
		"boss"			"false"				// If the boss gets this
		"target"		"true"				// If the target gets this
		"enemies"		"false"				// If enemies get this
		"allies"		"false"				// If allies get this
		"aimed enemy"	"false"				// If the enemy under the crosshair gets this
		"nearest enemy"	"false"				// If the nearest enemy gets this
		"random enemy"	"false"				// If a random enemy gets this
		"distance"		""					// Max distance of enemies and allies
		"targets"		""					// Section that chooses the players instead of these settings, see docs/targets.md
		
		"plugin_name"	"ff2r_power_abilities"
	}
	
	"rage_lag"	// Teleports players back to where they just were
	{
		"slot"			"0"			// Ability slot
		"duration"		"10.0"		// Duration. 0 lasts until the round ends
		"interval"		"0.6 ; 1.4"	// Minimum and maximum time between teleports
		"back"			"0.3 ; 0.8"	// Minimum and maximum time between remembering where they are
		"boss"			"false"		// If the boss gets this
		"target"		"true"		// If the target gets this
		"enemies"		"false"		// If enemies get this
		"allies"		"false"		// If allies get this
		"aimed enemy"	"false"		// If the enemy under the crosshair gets this
		"nearest enemy"	"false"		// If the nearest enemy gets this
		"random enemy"	"false"		// If a random enemy gets this
		"distance"		""			// Max distance of enemies and allies
		"targets"		""			// Section that chooses the players instead of these settings, see docs/targets.md
		
		"plugin_name"	"ff2r_power_abilities"
	}
	
	"rage_no_stairs"	// Players can't walk up stairs without jumping
	{
		"slot"			"0"			// Ability slot
		"duration"		"10.0"		// Duration. 0 lasts until the round ends
		"boss"			"false"		// If the boss gets this
		"target"		"true"		// If the target gets this
		"enemies"		"false"		// If enemies get this
		"allies"		"false"		// If allies get this
		"aimed enemy"	"false"		// If the enemy under the crosshair gets this
		"nearest enemy"	"false"		// If the nearest enemy gets this
		"random enemy"	"false"		// If a random enemy gets this
		"distance"		""			// Max distance of enemies and allies
		"targets"		""			// Section that chooses the players instead of these settings, see docs/targets.md
		
		"plugin_name"	"ff2r_power_abilities"
	}
	
	"rage_hop"	// Players can't stop jumping
	{
		"slot"			"0"										// Ability slot
		"duration"		"10.0"									// Duration. 0 lasts until the round ends
		"up"			"300.0"									// Upward speed of the jumps
		"forward"		"0.0"									// Speed in the direction they walk. Above 0 they can only move by jumping
		"interval"		"0.25"									// Time on the ground before the next jump
		"sounds"		"misc/halloween/duck_pickup_neg_01.wav"	// Sounds of the jumps, such as "a.wav ; b.wav". Up to 8, picked at random. No sound if left blank
		"boss"			"false"									// If the boss gets this
		"target"		"true"									// If the target gets this
		"enemies"		"false"									// If enemies get this
		"allies"		"false"									// If allies get this
		"aimed enemy"	"false"									// If the enemy under the crosshair gets this
		"nearest enemy"	"false"									// If the nearest enemy gets this
		"random enemy"	"false"									// If a random enemy gets this
		"distance"		""										// Max distance of enemies and allies
		"targets"		""										// Section that chooses the players instead of these settings, see docs/targets.md
		
		"plugin_name"	"ff2r_power_abilities"
	}
	
	"rage_drunk_walk"	// Every step of players has a random speed and turns their view
	{
		"slot"			"0"			// Ability slot
		"duration"		"10.0"		// Duration. 0 lasts until the round ends
		"turn"			"15.0"		// Max turn in degrees
		"minimum"		"0.35"		// Minimum speed multiplier
		"maximum"		"1.8"		// Maximum speed multiplier
		"boss"			"false"		// If the boss gets this
		"target"		"true"		// If the target gets this
		"enemies"		"false"		// If enemies get this
		"allies"		"false"		// If allies get this
		"aimed enemy"	"false"		// If the enemy under the crosshair gets this
		"nearest enemy"	"false"		// If the nearest enemy gets this
		"random enemy"	"false"		// If a random enemy gets this
		"distance"		""			// Max distance of enemies and allies
		"targets"		""			// Section that chooses the players instead of these settings, see docs/targets.md
		
		"plugin_name"	"ff2r_power_abilities"
	}
	
	"rage_slow_blast"	// Players slow down until they get hurt by a blast, over and over
	{
		"slot"			"0"				// Ability slot
		"duration"		"10.0"			// Duration. 0 lasts until the round ends
		"damage"		"20.0 ; 35.0"	// Minimum and maximum damage
		"speed"			"2.0"			// Speed multiplier at the start
		"slowdown"		"0.8"			// Speed multiplier for each second
		"stop"			"0.6"			// Speed multiplier at which the blast comes
		"boss"			"false"			// If the boss gets this
		"target"		"true"			// If the target gets this
		"enemies"		"false"			// If enemies get this
		"allies"		"false"			// If allies get this
		"aimed enemy"	"false"			// If the enemy under the crosshair gets this
		"nearest enemy"	"false"			// If the nearest enemy gets this
		"random enemy"	"false"			// If a random enemy gets this
		"distance"		""				// Max distance of enemies and allies
		"targets"		""				// Section that chooses the players instead of these settings, see docs/targets.md
		
		"plugin_name"	"ff2r_power_abilities"
	}
	
	"rage_cough"	// Players cough, which hurts them and infects their enemies nearby
	{
		"slot"				"0"				// Ability slot
		"duration"			"10.0"			// Duration. 0 lasts until the round ends
		"damage"			"5.0 ; 10.0"	// Minimum and maximum damage per cough
		"interval"			"2.0 ; 4.0"		// Minimum and maximum time between coughs
		"radius"			"100.0"			// Radius to infect enemies. 0 infects nobody
		"infected coughs"	"3"				// Times infected enemies cough
		"infected damage"	"0.8"			// Damage multiplier for infected enemies
		"boss"				"false"			// If the boss gets this
		"target"			"true"			// If the target gets this
		"enemies"			"false"			// If enemies get this
		"allies"			"false"			// If allies get this
		"aimed enemy"		"false"			// If the enemy under the crosshair gets this
		"nearest enemy"		"false"			// If the nearest enemy gets this
		"random enemy"		"false"			// If a random enemy gets this
		"distance"			""				// Max distance of enemies and allies
		"targets"		""					// Section that chooses the players instead of these settings, see docs/targets.md
		
		"plugin_name"		"ff2r_power_abilities"
	}
	
	"rage_smite"	// Lightning strikes players and keeps shocking them
	{
		"slot"			"0"			// Ability slot
		"duration"		"10.0"		// Duration. 0 lasts until the round ends
		"damage"		"0.2"		// Damage of the lightning, as a fraction of max health. Never kills
		"shocks"		"true"		// If shocks follow the lightning
		"shock damage"	"0.04"		// Damage of each tick, as a fraction of max health
		"ticks"			"3"			// Damage ticks per shock
		"interval"		"2.3 ; 3.3"	// Minimum and maximum time between shocks. Taking damage makes it 1 second shorter
		"slowdown"		"0.2"		// Speed multiplier during a shock
		"crits"			"true"		// If they crit during a shock
		"boss"			"false"		// If the boss gets this
		"target"		"true"		// If the target gets this
		"enemies"		"false"		// If enemies get this
		"allies"		"false"		// If allies get this
		"aimed enemy"	"false"		// If the enemy under the crosshair gets this
		"nearest enemy"	"false"		// If the nearest enemy gets this
		"random enemy"	"false"		// If a random enemy gets this
		"distance"		""			// Max distance of enemies and allies
		"targets"		""			// Section that chooses the players instead of these settings, see docs/targets.md
		
		"plugin_name"	"ff2r_power_abilities"
	}
	
	"rage_paranoia"	// Players hear and see Spies that aren't there
	{
		"slot"			"0"			// Ability slot
		"duration"		"10.0"		// Duration. 0 lasts until the round ends
		"interval"		"2.5 ; 4.0"	// Minimum and maximum time between them
		"boss"			"false"		// If the boss gets this
		"target"		"true"		// If the target gets this
		"enemies"		"false"		// If enemies get this
		"allies"		"false"		// If allies get this
		"aimed enemy"	"false"		// If the enemy under the crosshair gets this
		"nearest enemy"	"false"		// If the nearest enemy gets this
		"random enemy"	"false"		// If a random enemy gets this
		"distance"		""			// Max distance of enemies and allies
		"targets"		""			// Section that chooses the players instead of these settings, see docs/targets.md
		
		"plugin_name"	"ff2r_power_abilities"
	}
	
	"rage_weapon_mixup"	// Players switch to their next weapon after every shot
	{
		"slot"			"0"			// Ability slot
		"duration"		"10.0"		// Duration. 0 lasts until the round ends
		"interval"		"1.0"		// Time before they switch without a shot. 0 never does
		"boss"			"false"		// If the boss gets this
		"target"		"true"		// If the target gets this
		"enemies"		"false"		// If enemies get this
		"allies"		"false"		// If allies get this
		"aimed enemy"	"false"		// If the enemy under the crosshair gets this
		"nearest enemy"	"false"		// If the nearest enemy gets this
		"random enemy"	"false"		// If a random enemy gets this
		"distance"		""			// Max distance of enemies and allies
		"targets"		""			// Section that chooses the players instead of these settings, see docs/targets.md
		
		"plugin_name"	"ff2r_power_abilities"
	}
	
	"rage_weapon_cases"	// Packs the primary and secondary weapons of players into cases. Breaking a case gives the weapon back
	{
		"slot"			"0"			// Ability slot
		"duration"		"10.0"		// Duration. 0 lasts until the round ends
		"health"		"100"		// Case health. Only the player and teammates can break it
		"speed"			"2000.0"	// Throw speed
		"heal"			"true"		// If breaking a case fully heals the player
		"boss"			"false"		// If the boss gets this
		"target"		"true"		// If the target gets this
		"enemies"		"false"		// If enemies get this
		"allies"		"false"		// If allies get this
		"aimed enemy"	"false"		// If the enemy under the crosshair gets this
		"nearest enemy"	"false"		// If the nearest enemy gets this
		"random enemy"	"false"		// If a random enemy gets this
		"distance"		""			// Max distance of enemies and allies
		"targets"		""			// Section that chooses the players instead of these settings, see docs/targets.md
		
		"plugin_name"	"ff2r_power_abilities"
	}
	
	"rage_tether_bomb"	// Ties players to a bomb that kills them at the end, unless it is destroyed
	{
		"slot"			"0"			// Ability slot
		"duration"		"10.0"		// Duration. 0 lasts until the round ends
		"health"		"780"		// Bomb health
		"range"			"128.0"		// Max distance from the bomb
		"pull"			"300.0"		// Speed at which they are pulled back
		"boss"			"false"		// If the boss gets this
		"target"		"true"		// If the target gets this
		"enemies"		"false"		// If enemies get this
		"allies"		"false"		// If allies get this
		"aimed enemy"	"false"		// If the enemy under the crosshair gets this
		"nearest enemy"	"false"		// If the nearest enemy gets this
		"random enemy"	"false"		// If a random enemy gets this
		"distance"		""			// Max distance of enemies and allies
		"targets"		""			// Section that chooses the players instead of these settings, see docs/targets.md
		
		"plugin_name"	"ff2r_power_abilities"
	}
	
	"rage_head_bomb"	// Turns the head of players into a bomb that explodes at the end
	{
		"slot"			"0"			// Ability slot
		"duration"		"10.0"		// Duration. 0 lasts until the round ends
		"damage"		"270.0"		// Damage to their enemies
		"radius"		"512.0"		// Explosion radius. Needs line of sight
		"ignite"		"false"		// If to ignite enemies and the player
		"kill"			"true"		// If the explosion kills the player
		"resistance"	"0.75"		// Multiplier of the damage they take before it explodes
		"headshot"		"0.1"		// Multiplier of the damage they take from headshots
		"boss"			"false"		// If the boss gets this
		"target"		"true"		// If the target gets this
		"enemies"		"false"		// If enemies get this
		"allies"		"false"		// If allies get this
		"aimed enemy"	"false"		// If the enemy under the crosshair gets this
		"nearest enemy"	"false"		// If the nearest enemy gets this
		"random enemy"	"false"		// If a random enemy gets this
		"distance"		""			// Max distance of enemies and allies
		"targets"		""			// Section that chooses the players instead of these settings, see docs/targets.md
		
		"plugin_name"	"ff2r_power_abilities"
	}
	
	"rage_firework"	// Launches players into the air, where they explode
	{
		"slot"			"0"			// Ability slot
		"speed"			"4096.0"	// Upward speed
		"delay"			"0.5"		// Time before the explosion
		"damage"		"0.0"		// Damage to the player. Below 0 kills
		"ignite"		"true"		// If to ignite the player
		"boss"			"false"		// If the boss gets this
		"target"		"true"		// If the target gets this
		"enemies"		"false"		// If enemies get this
		"allies"		"false"		// If allies get this
		"aimed enemy"	"false"		// If the enemy under the crosshair gets this
		"nearest enemy"	"false"		// If the nearest enemy gets this
		"random enemy"	"false"		// If a random enemy gets this
		"distance"		""			// Max distance of enemies and allies
		"targets"		""			// Section that chooses the players instead of these settings, see docs/targets.md
		
		"plugin_name"	"ff2r_power_abilities"
	}
	
	"rage_fly"	// Players can fly. They can't go through walls
	{
		"slot"			"0"			// Ability slot
		"duration"		"10.0"		// Duration. 0 lasts until the round ends
		"boss"			"false"		// If the boss gets this
		"target"		"true"		// If the target gets this
		"enemies"		"false"		// If enemies get this
		"allies"		"false"		// If allies get this
		"aimed enemy"	"false"		// If the enemy under the crosshair gets this
		"nearest enemy"	"false"		// If the nearest enemy gets this
		"random enemy"	"false"		// If a random enemy gets this
		"distance"		""			// Max distance of enemies and allies
		"targets"		""			// Section that chooses the players instead of these settings, see docs/targets.md
		
		"plugin_name"	"ff2r_power_abilities"
	}
	
	"rage_invisible"	// Makes players invisible
	{
		"slot"			"0"			// Ability slot
		"duration"		"10.0"		// Duration. 0 lasts until the round ends
		"blink"			"0.5"		// Time they can be seen after firing or getting hurt
		"bump"			"false"		// If bumping into an enemy counts too
		"particle"		""			// Particle effect over their body at that moment. Only for effects that end by themselves. {team} becomes "red" or "blue", the player's team
		"sound"			""			// Sound from them at that moment
		"boss"			"false"		// If the boss gets this
		"target"		"true"		// If the target gets this
		"enemies"		"false"		// If enemies get this
		"allies"		"false"		// If allies get this
		"aimed enemy"	"false"		// If the enemy under the crosshair gets this
		"nearest enemy"	"false"		// If the nearest enemy gets this
		"random enemy"	"false"		// If a random enemy gets this
		"distance"		""			// Max distance of enemies and allies
		"targets"		""			// Section that chooses the players instead of these settings, see docs/targets.md
		
		"plugin_name"	"ff2r_power_abilities"
	}
	
	"rage_second_life"	// Players only fake their death. A voice command brings them back
	{
		"slot"			"0"			// Ability slot
		"duration"		"10.0"		// Duration. 0 lasts until the round ends
		"health"		"0.8"		// Health when they come back, as a fraction of max health
		"less"			"0.75"		// Multiplier of that health for each time after the first
		"delay"			"3.0"		// Time before they can come back. They always do at the end
		"uber"			"2.0"		// ÜberCharge duration when they come back
		"boss"			"false"		// If the boss gets this
		"target"		"true"		// If the target gets this
		"enemies"		"false"		// If enemies get this
		"allies"		"false"		// If allies get this
		"aimed enemy"	"false"		// If the enemy under the crosshair gets this
		"nearest enemy"	"false"		// If the nearest enemy gets this
		"random enemy"	"false"		// If a random enemy gets this
		"distance"		""			// Max distance of enemies and allies
		"targets"		""			// Section that chooses the players instead of these settings, see docs/targets.md
		
		"plugin_name"	"ff2r_power_abilities"
	}
	
	"rage_next_crit"	// The next attack of players crits
	{
		"slot"			"0"			// Ability slot
		"duration"		"0.0"		// Time limit. 0 means no limit
		"boss"			"false"		// If the boss gets this
		"target"		"true"		// If the target gets this
		"enemies"		"false"		// If enemies get this
		"allies"		"false"		// If allies get this
		"aimed enemy"	"false"		// If the enemy under the crosshair gets this
		"nearest enemy"	"false"		// If the nearest enemy gets this
		"random enemy"	"false"		// If a random enemy gets this
		"distance"		""			// Max distance of enemies and allies
		"targets"		""			// Section that chooses the players instead of these settings, see docs/targets.md
		
		"plugin_name"	"ff2r_power_abilities"
	}
	
	"rage_endless_ammo"	// Players get full ammo, and don't use any
	{
		"slot"			"0"			// Ability slot
		"duration"		"10.0"		// Duration. 0 lasts until the round ends
		"reload"		"false"		// If they still have to reload
		"boss"			"false"		// If the boss gets this
		"target"		"true"		// If the target gets this
		"enemies"		"false"		// If enemies get this
		"allies"		"false"		// If allies get this
		"aimed enemy"	"false"		// If the enemy under the crosshair gets this
		"nearest enemy"	"false"		// If the nearest enemy gets this
		"random enemy"	"false"		// If a random enemy gets this
		"distance"		""			// Max distance of enemies and allies
		"targets"		""			// Section that chooses the players instead of these settings, see docs/targets.md
		
		"plugin_name"	"ff2r_power_abilities"
	}
	
	"rage_full_meters"	// Keeps the meters of players full
	{
		"slot"			"0"			// Ability slot
		"duration"		"10.0"		// Duration. 0 lasts until the round ends
		"uber"			"true"		// If to keep the ÜberCharge of Medics full
		"cloak"			"true"		// If to keep the cloak of Spies full
		"charge"		"true"		// If to keep the charge of Sniper Rifles and bows full
		"boss"			"false"		// If the boss gets this
		"target"		"true"		// If the target gets this
		"enemies"		"false"		// If enemies get this
		"allies"		"false"		// If allies get this
		"aimed enemy"	"false"		// If the enemy under the crosshair gets this
		"nearest enemy"	"false"		// If the nearest enemy gets this
		"random enemy"	"false"		// If a random enemy gets this
		"distance"		""			// Max distance of enemies and allies
		"targets"		""			// Section that chooses the players instead of these settings, see docs/targets.md
		
		"plugin_name"	"ff2r_power_abilities"
	}
	
	"rage_multiply_ammo"	// Multiplies the ammo of players
	{
		"slot"			"0"			// Ability slot
		"clip"			"5.0"		// Multiplier of the loaded ammo
		"reserve"		"5.0"		// Multiplier of the other ammo. Weapons without a clip only use this
		"boss"			"false"		// If the boss gets this
		"target"		"true"		// If the target gets this
		"enemies"		"false"		// If enemies get this
		"allies"		"false"		// If allies get this
		"aimed enemy"	"false"		// If the enemy under the crosshair gets this
		"nearest enemy"	"false"		// If the nearest enemy gets this
		"random enemy"	"false"		// If a random enemy gets this
		"distance"		""			// Max distance of enemies and allies
		"targets"		""			// Section that chooses the players instead of these settings, see docs/targets.md
		
		"plugin_name"	"ff2r_power_abilities"
	}
	
	"rage_throwables"	// Sets how many throwables players have, such as baseballs, Jarate and Sandviches
	{
		"slot"			"0"			// Ability slot
		"amount"		"20"		// Amount
		"boss"			"false"		// If the boss gets this
		"target"		"true"		// If the target gets this
		"enemies"		"false"		// If enemies get this
		"allies"		"false"		// If allies get this
		"aimed enemy"	"false"		// If the enemy under the crosshair gets this
		"nearest enemy"	"false"		// If the nearest enemy gets this
		"random enemy"	"false"		// If a random enemy gets this
		"distance"		""			// Max distance of enemies and allies
		"targets"		""			// Section that chooses the players instead of these settings, see docs/targets.md
		
		"plugin_name"	"ff2r_power_abilities"
	}
	
	"rage_homing_shots"	// Projectiles of players turn towards their enemies
	{
		"slot"			"0"			// Ability slot
		"duration"		"10.0"		// Duration. 0 lasts until the round ends
		"turn"			"720.0"		// Turn speed in degrees per second
		"speed"			"0.5"		// Speed multiplier once they follow an enemy
		"delay"			"0.2"		// Time before a projectile starts to turn
		"boss"			"false"		// If the boss gets this
		"target"		"true"		// If the target gets this
		"enemies"		"false"		// If enemies get this
		"allies"		"false"		// If allies get this
		"aimed enemy"	"false"		// If the enemy under the crosshair gets this
		"nearest enemy"	"false"		// If the nearest enemy gets this
		"random enemy"	"false"		// If a random enemy gets this
		"distance"		""			// Max distance of enemies and allies
		"targets"		""			// Section that chooses the players instead of these settings, see docs/targets.md
		
		"plugin_name"	"ff2r_power_abilities"
	}
	
	"rage_traitor_shots"	// Projectiles of players that miss come back as fireballs
	{
		"slot"			"0"			// Ability slot
		"duration"		"10.0"		// Duration. 0 lasts until the round ends
		"delay"			"1.0"		// Time before a projectile comes back
		"speed"			"600.0"		// Fireball speed
		"turn"			"360.0"		// Fireball turn speed in degrees per second
		"boss"			"false"		// If the boss gets this
		"target"		"true"		// If the target gets this
		"enemies"		"false"		// If enemies get this
		"allies"		"false"		// If allies get this
		"aimed enemy"	"false"		// If the enemy under the crosshair gets this
		"nearest enemy"	"false"		// If the nearest enemy gets this
		"random enemy"	"false"		// If a random enemy gets this
		"distance"		""			// Max distance of enemies and allies
		"targets"		""			// Section that chooses the players instead of these settings, see docs/targets.md
		
		"plugin_name"	"ff2r_power_abilities"
	}
	
	"rage_heavy_shots"	// Rockets of players fall down
	{
		"slot"			"0"			// Ability slot
		"duration"		"10.0"		// Duration. 0 lasts until the round ends
		"gravity"		"533.0"		// Downward acceleration. TF2's gravity is 800
		"boss"			"false"		// If the boss gets this
		"target"		"true"		// If the target gets this
		"enemies"		"false"		// If enemies get this
		"allies"		"false"		// If allies get this
		"aimed enemy"	"false"		// If the enemy under the crosshair gets this
		"nearest enemy"	"false"		// If the nearest enemy gets this
		"random enemy"	"false"		// If a random enemy gets this
		"distance"		""			// Max distance of enemies and allies
		"targets"		""			// Section that chooses the players instead of these settings, see docs/targets.md
		
		"plugin_name"	"ff2r_power_abilities"
	}
	
	"rage_explosive_shots"	// Arrows and crossbow bolts of players explode
	{
		"slot"			"0"			// Ability slot
		"duration"		"10.0"		// Duration. 0 lasts until the round ends
		"damage"		"100.0"		// Damage
		"radius"		"80.0"		// Explosion radius
		"force"			"100.0"		// Push speed
		"boss"			"false"		// If the boss gets this
		"target"		"true"		// If the target gets this
		"enemies"		"false"		// If enemies get this
		"allies"		"false"		// If allies get this
		"aimed enemy"	"false"		// If the enemy under the crosshair gets this
		"nearest enemy"	"false"		// If the nearest enemy gets this
		"random enemy"	"false"		// If a random enemy gets this
		"distance"		""			// Max distance of enemies and allies
		"targets"		""			// Section that chooses the players instead of these settings, see docs/targets.md
		
		"plugin_name"	"ff2r_power_abilities"
	}
	
	"rage_ambush"	// A crocodile snaps at everyone where players stand
	{
		"slot"			"0"			// Ability slot
		"duration"		"10.0"		// Duration. 0 lasts until the round ends
		"delay"			"1.0"		// Time before it snaps
		"radius"		"100.0"		// Radius
		"damage"		"150.0"		// Damage to their enemies
		"self damage"	"150.0"		// Damage to the player
		"boss"			"false"		// If the boss gets this
		"target"		"true"		// If the target gets this
		"enemies"		"false"		// If enemies get this
		"allies"		"false"		// If allies get this
		"aimed enemy"	"false"		// If the enemy under the crosshair gets this
		"nearest enemy"	"false"		// If the nearest enemy gets this
		"random enemy"	"false"		// If a random enemy gets this
		"distance"		""			// Max distance of enemies and allies
		"targets"		""			// Section that chooses the players instead of these settings, see docs/targets.md
		
		"plugin_name"	"ff2r_power_abilities"
	}
	
	"rage_bat_swarm"	// Voice commands turn players into a slow, invulnerable swarm of bats, and back
	{
		"slot"			"0"			// Ability slot
		"duration"		"10.0"		// Duration. 0 lasts until the round ends
		"windup"		"0.5 ; 2.5"	// Minimum and maximum time to change. They can't move meanwhile. Longer with more duration left
		"interval"		"0.35"		// Time between bats
		"count"			"2"			// Bats at a time
		"bat duration"	"1.0"		// Bat lifetime
		"speed"			"0.25"		// Speed multiplier
		"boss"			"false"		// If the boss gets this
		"target"		"true"		// If the target gets this
		"enemies"		"false"		// If enemies get this
		"allies"		"false"		// If allies get this
		"aimed enemy"	"false"		// If the enemy under the crosshair gets this
		"nearest enemy"	"false"		// If the nearest enemy gets this
		"random enemy"	"false"		// If a random enemy gets this
		"distance"		""			// Max distance of enemies and allies
		"targets"		""			// Section that chooses the players instead of these settings, see docs/targets.md
		
		"plugin_name"	"ff2r_power_abilities"
	}
	
	"rage_pumpkins"	// Places a line of pumpkin bombs in front of players
	{
		"slot"			"0"			// Ability slot
		"count"			"5"			// Amount
		"interval"		"0.25"		// Time between pumpkins
		"space"			"100.0"		// Distance between pumpkins
		"fuse"			"1.0"		// Time before a pumpkin explodes
		"damage"		"80.0"		// Damage
		"radius"		"150.0"		// Explosion radius
		"boss"			"false"		// If the boss gets this
		"target"		"true"		// If the target gets this
		"enemies"		"false"		// If enemies get this
		"allies"		"false"		// If allies get this
		"aimed enemy"	"false"		// If the enemy under the crosshair gets this
		"nearest enemy"	"false"		// If the nearest enemy gets this
		"random enemy"	"false"		// If a random enemy gets this
		"distance"		""			// Max distance of enemies and allies
		"targets"		""			// Section that chooses the players instead of these settings, see docs/targets.md
		
		"plugin_name"	"ff2r_power_abilities"
	}
	
	"rage_light_spear"	// Players throw a spear of lightning. It slows down enemies and speeds up teammates
	{
		"slot"			"0"			// Ability slot
		"speed"			"1600.0"	// Speed
		"damage"		"10.0"		// Damage per tick. The first tick deals double damage
		"ticks"			"5"			// Damage ticks
		"slowdown"		"0.2"		// Speed multiplier of the enemy during the ticks
		"boost"			"2.0"		// Speed boost duration for teammates
		"boss"			"false"		// If the boss gets this
		"target"		"true"		// If the target gets this
		"enemies"		"false"		// If enemies get this
		"allies"		"false"		// If allies get this
		"aimed enemy"	"false"		// If the enemy under the crosshair gets this
		"nearest enemy"	"false"		// If the nearest enemy gets this
		"random enemy"	"false"		// If a random enemy gets this
		"distance"		""			// Max distance of enemies and allies
		"targets"		""			// Section that chooses the players instead of these settings, see docs/targets.md
		
		"plugin_name"	"ff2r_power_abilities"
	}
	
	"rage_star_orb"	// Players cast a slow orb that shoots stars at their enemies. A new one replaces the last one
	{
		"slot"			"0"			// Ability slot
		"speed"			"200.0"		// Orb speed
		"lifetime"		"3.5"		// Orb lifetime
		"delay"			"1.0"		// Time before the first star
		"interval"		"0.25"		// Time between stars
		"damage"		"15.0"		// Star damage
		"star speed"	"800.0"		// Star speed
		"turn"			"360.0"		// Star turn speed in degrees per second
		"boss"			"false"		// If the boss gets this
		"target"		"true"		// If the target gets this
		"enemies"		"false"		// If enemies get this
		"allies"		"false"		// If allies get this
		"aimed enemy"	"false"		// If the enemy under the crosshair gets this
		"nearest enemy"	"false"		// If the nearest enemy gets this
		"random enemy"	"false"		// If a random enemy gets this
		"distance"		""			// Max distance of enemies and allies
		"targets"		""			// Section that chooses the players instead of these settings, see docs/targets.md
		
		"plugin_name"	"ff2r_power_abilities"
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

#include "freak_fortress_2/boss_config.sp"
#include "freak_fortress_2/parts.sp"
#include "freak_fortress_2/projectiles.sp"
#include "freak_fortress_2/subplugin.sp"
#include "freak_fortress_2/tf2tools.sp"

#define FOREVER			99999.0
#define CASES			2	// Primary and secondary
#define SPYSMOKE_STEPS	6

#define MODEL_CASE		"models/props_island/mannco_case_small.mdl"
#define MODEL_BALL		"models/passtime/ball/passtime_ball_halloween.mdl"
#define MODEL_HEADBOMB	"models/props_lakeside_event/bomb_temp_hat.mdl"
#define MODEL_CROCODILE	"models/props_island/crocodile/crocodile.mdl"
#define MODEL_PUMPKIN	"models/props_halloween/pumpkin_explode.mdl"
#define SOUND_FUSE		"misc/halloween/hwn_bomb_fuse.wav"

// The powers that last a while
enum
{
	Power_Toxic = 0,
	Power_AuraConditions,
	Power_AuraHeal,
	Power_Hits,
	Power_Voice,
	Power_Mirror,
	Power_Heartbeat,
	Power_ViewKick,
	Power_Blind,
	Power_Beacon,
	Power_Lag,
	Power_NoStairs,
	Power_Hop,
	Power_DrunkWalk,
	Power_SlowBlast,
	Power_Cough,
	Power_Smite,
	Power_Paranoia,
	Power_WeaponMixup,
	Power_WeaponCases,
	Power_TetherBomb,
	Power_HeadBomb,
	Power_Firework,
	Power_Fly,
	Power_Invisible,
	Power_SecondLife,
	Power_NextCrit,
	Power_EndlessAmmo,
	Power_FullMeters,
	Power_Homing,
	Power_Traitor,
	Power_Heavy,
	Power_Explosive,
	Power_BatSwarm,
	
	Power_MAX
}

static const char PowerNames[Power_MAX][] =
{
	"rage_toxic",
	"rage_aura_conditions",
	"rage_aura_heal",
	"rage_hits",
	"rage_voice",
	"rage_mirror",
	"rage_heartbeat",
	"rage_view_kick",
	"rage_blind",
	"rage_beacon",
	"rage_lag",
	"rage_no_stairs",
	"rage_hop",
	"rage_drunk_walk",
	"rage_slow_blast",
	"rage_cough",
	"rage_smite",
	"rage_paranoia",
	"rage_weapon_mixup",
	"rage_weapon_cases",
	"rage_tether_bomb",
	"rage_head_bomb",
	"rage_firework",
	"rage_fly",
	"rage_invisible",
	"rage_second_life",
	"rage_next_crit",
	"rage_endless_ammo",
	"rage_full_meters",
	"rage_homing_shots",
	"rage_traitor_shots",
	"rage_heavy_shots",
	"rage_explosive_shots",
	"rage_bat_swarm"
};

// One power of one player. What the numbers are for depends on the power
enum struct PowerState
{
	int Boss;			// User id of the boss who gave it, 0 when the player doesn't have it
	char Ability[64];
	float Until;
	float Next;
	float Next2;
	float Value;
	float Value2;
	int Count;
	int Ref;
	float Pos[3];
}

PowerState Powers[(MAXTF2PLAYERS) * Power_MAX];
int PowerCount[MAXTF2PLAYERS];

float SpeedBase[MAXTF2PLAYERS];
float SpeedSet[MAXTF2PLAYERS];		// What the speed was set to, to notice when the game changes it
bool SpeedHooked[MAXTF2PLAYERS];

int CaseRef[MAXTF2PLAYERS][CASES];
bool CaseClosed[MAXTF2PLAYERS][CASES];
int CaseWeapon[MAXTF2PLAYERS][CASES];	// The weapon itself, which nobody holds for now
TFClassType CaseClass[MAXTF2PLAYERS];
int AmmoClip[MAXTF2PLAYERS][3];		// The most seen for each weapon while ammo is endless
int AmmoLeft[MAXTF2PLAYERS][3];
int AmmoWeapon[MAXTF2PLAYERS][3];
float BlindClearAt[MAXTF2PLAYERS];
char ToxicSound[MAXTF2PLAYERS][PLATFORM_MAX_PATH];	// The sound that has to stop, blank for none
char HealSound[MAXTF2PLAYERS][PLATFORM_MAX_PATH];
int HealedBy[MAXTF2PLAYERS];		// Who heals them right now
int FilledBy[MAXTF2PLAYERS];		// Who healed them all the way, until they get hurt. The game drains overheal all the time
int OrbRef[MAXTF2PLAYERS] = {INVALID_ENT_REFERENCE, ...};
float SpearUntil[MAXTF2PLAYERS];
float SpearFactor[MAXTF2PLAYERS];
bool Mirroring;
bool HitsActive;	// What "rage_hits" activates can hurt players too

enum struct Shot
{
	int Ref;
	int User;	// Who fired it
	float At;	// When it was fired
	float Turn;	// Above 0.0 it homes in by itself, without a power of its owner
	int Target;	// User id of the only player it goes for, 0 for any enemy
	bool Following;	// Has found an enemy to follow
}
ArrayList Shots;

enum struct Spear
{
	int Ref;
	int Boss;	// User id
	char Ability[64];
}
ArrayList Spears;

int FadedRef[2049];	// What an entity looked like before it became invisible
RenderMode FadedMode[2049];
int FadedAlpha[2049];

int LaserSprite;
int HaloSprite;

public Plugin myinfo =
{
	name		=	"Freak Fortress 2: Overtime - Power Abilities",
	author		=	"Autismobox",
	description	=	"Powers and curses that any player can have for a while",
	version		=	PLUGIN_VERSION
};

public APLRes AskPluginLoad2(Handle myself, bool late, char[] error, int err_max)
{
	return APLRes_Success;
}

public void OnPluginStart()
{
	Shots = new ArrayList(sizeof(Shot));
	Spears = new ArrayList(sizeof(Spear));
	
	AddCommandListener(OnVoiceMenu, "voicemenu");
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

public void OnPluginEnd()
{
	EndEverything();
}

public void FF2R_PluginLoaded()
{
	Subplugin_CreateBosses();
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
	LaserSprite = PrecacheModel("materials/sprites/laser.vmt");
	HaloSprite = PrecacheModel("materials/sprites/halo01.vmt");
}

public void OnMapEnd()
{
	EndEverything();
	Shots.Clear();
	Spears.Clear();
}

public void OnClientPutInServer(int client)
{
	SDKHook(client, SDKHook_OnTakeDamageAlive, PowerTakeDamage);
	SDKHook(client, SDKHook_OnTakeDamageAlivePost, PowerTakeDamagePost);
	SDKHook(client, SDKHook_StartTouchPost, PowerTouch);
}

public void OnClientDisconnect(int client)
{
	EndPowers(client);
	HealedBy[client] = 0;
	FilledBy[client] = 0;
	SpeedHooked[client] = false;	// The hook goes with the player
	OrbRef[client] = INVALID_ENT_REFERENCE;
}

void OnPlayerDeath(Event event, const char[] name, bool dontBroadcast)
{
	int client = GetClientOfUserId(event.GetInt("userid"));
	if(client && !(event.GetInt("death_flags") & TF_DEATHFLAG_DEADRINGER))
		EndPowers(client);
}

void OnRoundStart(Event event, const char[] name, bool dontBroadcast)
{
	EndEverything();
}

void EndEverything()
{
	for(int client = 1; client <= MaxClients; client++)
	{
		EndPowers(client);
	}
}

public void FF2R_OnBossCreated(int client, BossData cfg, bool setup)
{
}

public void FF2R_OnBossRemoved(int client)
{
	int user = GetClientUserId(client);
	for(int target = 1; target <= MaxClients; target++)
	{
		if(!PowerCount[target])
			continue;
		
		for(int power; power < Power_MAX; power++)
		{
			if(Powers[Slot(target, power)].Boss == user)
				EndPower(target, power, false);
		}
	}
}

public void FF2R_OnAbility(int client, const char[] ability, AbilityData cfg)
{
	for(int power; power < Power_MAX; power++)
	{
		if(!StrContains(ability, PowerNames[power], false))
		{
			int players[MAXTF2PLAYERS];
			int count = GetPlayers(client, cfg, players);
			for(int i; i < count; i++)
			{
				StartPower(client, players[i], power, ability, cfg);
			}
			return;
		}
	}
	
	int players[MAXTF2PLAYERS];
	int count;
	if(!StrContains(ability, "rage_set_health", false))
	{
		count = GetPlayers(client, cfg, players);
		for(int i; i < count; i++)
		{
			SetEntityHealth(players[i], cfg.GetInt("health", 7));
		}
	}
	else if(!StrContains(ability, "rage_shake", false))
	{
		count = GetPlayers(client, cfg, players);
		for(int i; i < count; i++)
		{
			float duration = cfg.GetFloat("duration", 10.0);
			ShakeScreen(players[i], cfg.GetFloat("amplitude", 25.0), cfg.GetFloat("frequency", 25.0), duration > 0.0 ? duration : 300.0);
		}
	}
	else if(!StrContains(ability, "rage_multiply_ammo", false))
	{
		count = GetPlayers(client, cfg, players);
		for(int i; i < count; i++)
		{
			MultiplyAmmo(players[i], cfg.GetFloat("clip", 5.0), cfg.GetFloat("reserve", 5.0));
		}
	}
	else if(!StrContains(ability, "rage_throwables", false))
	{
		count = GetPlayers(client, cfg, players);
		for(int i; i < count; i++)
		{
			SetThrowables(players[i], cfg.GetInt("amount", 20));
		}
	}
	else if(!StrContains(ability, "rage_ambush", false))
	{
		count = GetPlayers(client, cfg, players);
		for(int i; i < count; i++)
		{
			StartAmbush(players[i], cfg);
		}
	}
	else if(!StrContains(ability, "rage_pumpkins", false))
	{
		count = GetPlayers(client, cfg, players);
		for(int i; i < count; i++)
		{
			StartPumpkins(players[i], cfg);
		}
	}
	else if(!StrContains(ability, "rage_light_spear", false))
	{
		count = GetPlayers(client, cfg, players);
		for(int i; i < count; i++)
		{
			ThrowSpear(client, players[i], ability, cfg);
		}
	}
	else if(!StrContains(ability, "rage_star_orb", false))
	{
		count = GetPlayers(client, cfg, players);
		for(int i; i < count; i++)
		{
			CastOrb(players[i], cfg);
		}
	}
}

// Everyone in the chosen groups, once each
int GetPlayers(int client, ConfigData cfg, int found[MAXTF2PLAYERS])
{
	int total;
	bool had[MAXTF2PLAYERS];
	int players[MAXTF2PLAYERS];
	for(int group; group < Group_MAX; group++)
	{
		if(!IsChosen(cfg, group, Group_Target))
			continue;
		
		int count = GetGroup(client, group, cfg, players);
		for(int i; i < count; i++)
		{
			if(!had[players[i]] && IsPlayerAlive(players[i]))
			{
				had[players[i]] = true;
				found[total++] = players[i];
			}
		}
	}
	return total;
}

// -------------------- Powers in general --------------------

int Slot(int client, int power)
{
	return client * Power_MAX + power;
}

bool HasPower(int client, int power)
{
	return client > 0 && client <= MaxClients && PowerCount[client] && Powers[Slot(client, power)].Boss != 0;
}

// The settings, as long as the boss who gave the power still has them
AbilityData PowerConfig(int client, int power)
{
	if(!Subplugin_Enabled())
		return null;
	
	int at = Slot(client, power);
	int boss = GetClientOfUserId(Powers[at].Boss);
	BossData data = boss ? FF2R_GetBossData(boss) : null;
	return data ? data.GetAbility(Powers[at].Ability) : null;
}

// Two numbers with one in between picked at random, or just one number
float GetBetween(ConfigData cfg, const char[] key, float low, float high)
{
	char buffer[64], parts[2][32];
	if(cfg.GetString(key, buffer, sizeof(buffer)))
	{
		int count = ExplodeString(buffer, ";", parts, sizeof(parts), sizeof(parts[]));
		low = StringToFloat(parts[0]);
		high = count > 1 ? StringToFloat(parts[1]) : low;
	}
	return GetRandomFloat(low, high);
}

void GetRange(ConfigData cfg, const char[] key, float &low, float &high)
{
	char buffer[64], parts[2][32];
	if(cfg.GetString(key, buffer, sizeof(buffer)))
	{
		int count = ExplodeString(buffer, ";", parts, sizeof(parts), sizeof(parts[]));
		low = StringToFloat(parts[0]);
		high = count > 1 ? StringToFloat(parts[1]) : low;
	}
}

void StartPower(int boss, int client, int power, const char[] ability, ConfigData cfg)
{
	EndPower(client, power, false);
	
	int at = Slot(client, power);
	float now = GetGameTime();
	float duration = cfg.GetFloat("duration", power == Power_NextCrit ? 0.0 : 10.0);
	
	PowerState state;
	state.Boss = GetClientUserId(boss);
	strcopy(state.Ability, sizeof(state.Ability), ability);
	state.Until = now + (duration > 0.0 ? duration : FOREVER);
	state.Next = now;
	state.Ref = INVALID_ENT_REFERENCE;
	Powers[at] = state;
	PowerCount[client]++;
	
	switch(power)
	{
		case Power_Toxic:
		{
			if(cfg.GetString("sound", ToxicSound[client], sizeof(ToxicSound[])))
				PlayLoop(client, ToxicSound[client], cfg.GetInt("pitch", SNDPITCH_NORMAL), 0.5);
		}
		case Power_Voice, Power_BatSwarm:
			Powers[at].Next = now + 0.05;	// Not for the call that started the rage
		
		case Power_Heartbeat:
			Powers[at].Next = now + cfg.GetFloat("pause", 3.0);
		
		case Power_Blind:
			StartBlind(client, cfg);
		
		case Power_Lag:
			Powers[at].Next2 = now + GetBetween(cfg, "interval", 0.6, 1.4);
		
		case Power_NoStairs:
		{
			Powers[at].Value = GetEntPropFloat(client, Prop_Send, "m_flStepSize");
			if(Powers[at].Value <= 1.0)
				Powers[at].Value = 18.0;
			
			SetEntPropFloat(client, Prop_Send, "m_flStepSize", 1.0);
		}
		case Power_Hop:
			Powers[at].Next = 0.0;
		
		case Power_DrunkWalk:
			SetSpeed(client, power, GetRandomFloat(cfg.GetFloat("minimum", 0.35), cfg.GetFloat("maximum", 1.8)));
		
		case Power_SlowBlast:
			StartSlowBlast(client, cfg);
		
		case Power_Cough:
		{
			Powers[at].Value = 1.0;
			Powers[at].Count = -1;	// No end but the duration
			Powers[at].Next = now + GetBetween(cfg, "interval", 2.0, 4.0);
		}
		case Power_Smite:
			StartSmite(client, cfg);
		
		case Power_Paranoia:
			Powers[at].Next = now + GetBetween(cfg, "interval", 2.5, 4.0);
		
		case Power_WeaponMixup:
			Powers[at].Next = now + cfg.GetFloat("interval", 1.0);
		
		case Power_WeaponCases:
			StartCases(client, cfg);
		
		case Power_TetherBomb:
			StartTether(client, cfg);
		
		case Power_HeadBomb:
			StartHeadBomb(client);
		
		case Power_Firework:
		{
			Powers[at].Until = now + cfg.GetFloat("delay", 0.5);
			StartFirework(client, cfg);
		}
		case Power_Fly:
			SetEntityMoveType(client, MOVETYPE_FLY);
		
		case Power_Invisible:
		{
			SetAlpha(client, 0);
			TF2_AddCondition(client, TFCond_DisguisedAsDispenser);	// Sentry guns don't see them either
		}
		
		case Power_NextCrit:
			TF2_AddCondition(client, TFCond_CritCanteen);
		
		case Power_EndlessAmmo:
			StartEndlessAmmo(client);
		
		case Power_FullMeters:
			FillMeters(client, cfg);
	}
}

void EndPowers(int client)
{
	for(int power; power < Power_MAX && PowerCount[client]; power++)
	{
		EndPower(client, power, false);
	}
}

// "natural" is false when it is cut short, by death for example
void EndPower(int client, int power, bool natural)
{
	int at = Slot(client, power);
	if(!Powers[at].Boss)
		return;
	
	AbilityData cfg = natural ? PowerConfig(client, power) : null;
	PowerState state;
	state = Powers[at];
	Powers[at].Boss = 0;
	PowerCount[client]--;
	
	if(!IsClientInGame(client))
		return;
	
	bool alive = IsPlayerAlive(client);
	switch(power)
	{
		case Power_Toxic:
			StopLoop(client, ToxicSound[client], sizeof(ToxicSound[]));
		
		case Power_AuraHeal:
		{
			for(int target = 1; target <= MaxClients; target++)
			{
				if(FilledBy[target] == client)
					FilledBy[target] = 0;
				
				if(HealedBy[target] == client)
					EndHealing(target);
			}
		}
		case Power_Blind:
			EndBlind(client);
		
		case Power_NoStairs:
			SetEntPropFloat(client, Prop_Send, "m_flStepSize", state.Value);
		
		case Power_DrunkWalk, Power_SlowBlast:
			UpdateSpeed(client);
		
		case Power_Smite:
			EndShock(client, state.Count > 0);
		
		case Power_WeaponCases:
			EndCases(client, natural);
		
		case Power_TetherBomb:
			EndTether(client, state.Ref, natural && alive);
		
		case Power_HeadBomb:
			EndHeadBomb(client, state.Ref, alive ? cfg : null);
		
		case Power_Firework:
		{
			if(cfg && alive)
				BurstFirework(client, cfg);
		}
		case Power_Fly:
		{
			if(alive && GetEntityMoveType(client) == MOVETYPE_FLY)
				SetEntityMoveType(client, MOVETYPE_WALK);
		}
		case Power_Invisible:
		{
			ShowAgain(client);
			TF2_RemoveCondition(client, TFCond_DisguisedAsDispenser);
		}
		
		case Power_SecondLife:
		{
			if(state.Count > 0)
				ComeBack(client, state, cfg);
		}
		case Power_NextCrit:
			TF2_RemoveCondition(client, TFCond_CritCanteen);
		
		case Power_BatSwarm:
		{
			if(state.Count)
				EndSwarm(client, natural);
		}
	}
}

public void OnGameFrame()
{
	if(Shots.Length)
		RunShots();
	
	float now = GetGameTime();
	for(int client = 1; client <= MaxClients; client++)
	{
		if(!PowerCount[client])
			continue;
		
		if(!IsClientInGame(client))
			continue;
		
		for(int power; power < Power_MAX; power++)
		{
			int at = Slot(client, power);
			if(!Powers[at].Boss)
				continue;
			
			if(Powers[at].Until <= now)
			{
				EndPower(client, power, true);
				continue;
			}
			
			AbilityData cfg = PowerConfig(client, power);
			if(cfg)
				RunPower(client, power, at, cfg, now);
			else
				EndPower(client, power, false);
			
			if(!IsPlayerAlive(client))
				break;	// It died of its own power
		}
	}
}

void RunPower(int client, int power, int at, ConfigData cfg, float now)
{
	switch(power)
	{
		case Power_Toxic:
		{
			if(Powers[at].Next <= now)
			{
				Powers[at].Next = now + Least(cfg.GetFloat("interval", 0.2));
				RunToxic(client, cfg);
			}
		}
		case Power_AuraConditions:
		{
			if(Powers[at].Next <= now)
			{
				Powers[at].Next = now + 0.25;
				RunAuraConditions(client, cfg);
			}
		}
		case Power_AuraHeal:
		{
			if(Powers[at].Next <= now)
			{
				Powers[at].Next = now + Least(cfg.GetFloat("interval", 0.1));
				RunAuraHeal(client, cfg);
			}
		}
		case Power_Heartbeat:
		{
			if(Powers[at].Next <= now)
				RunHeartbeat(client, at, cfg, now);
		}
		case Power_ViewKick:
		{
			float interval = cfg.GetFloat("interval");
			if(interval > 0.0 && Powers[at].Next <= now)
			{
				Powers[at].Next = now + interval;
				KickView(client, cfg);
			}
		}
		case Power_Blind:
			RunBlind(client, at, cfg, now);
		
		case Power_Beacon:
		{
			if(Powers[at].Next <= now)
			{
				Powers[at].Next = now + Least(cfg.GetFloat("interval", 0.5));
				RunBeacon(client, cfg);
			}
		}
		case Power_Lag:
			RunLag(client, at, cfg, now);
		
		case Power_NoStairs:
			SetEntPropFloat(client, Prop_Send, "m_flStepSize", 1.0);
		
		case Power_Hop:
			RunHop(client, at, cfg, now);
		
		case Power_DrunkWalk:
			RunDrunkWalk(client, at, cfg, now);
		
		case Power_SlowBlast:
			RunSlowBlast(client, at, cfg, now);
		
		case Power_Cough:
		{
			if(Powers[at].Next <= now)
				RunCough(client, at, cfg, now);
		}
		case Power_Smite:
			RunSmite(client, at, cfg, now);
		
		case Power_Paranoia:
			RunParanoia(client, at, cfg, now);
		
		case Power_WeaponMixup:
		{
			float interval = cfg.GetFloat("interval", 1.0);
			if(interval > 0.0 && Powers[at].Next <= now)
			{
				Powers[at].Next = now + interval;
				NextWeapon(client);
			}
		}
		case Power_WeaponCases:
			RunCases(client, at, now);
		
		case Power_TetherBomb:
			RunTether(client, at, cfg, now);
		
		case Power_HeadBomb:
			RunHeadBomb(client, at, now);
		
		case Power_Fly:
		{
			if(GetEntityMoveType(client) == MOVETYPE_WALK)
				SetEntityMoveType(client, MOVETYPE_FLY);
		}
		case Power_Invisible:
		{
			if(Powers[at].Next <= now)
			{
				Powers[at].Next = now + 0.1;
				SetAlpha(client, Powers[at].Next2 > now ? 90 : 0);
			}
		}
		case Power_SecondLife:
		{
			if(Powers[at].Count > 0)
				StayDown(client);
		}
		case Power_NextCrit:
		{
			if(!TF2_IsPlayerInCondition(client, TFCond_CritCanteen))
				TF2_AddCondition(client, TFCond_CritCanteen);
		}
		case Power_EndlessAmmo:
			RunEndlessAmmo(client, cfg);
		
		case Power_FullMeters:
			FillMeters(client, cfg);
		
		case Power_BatSwarm:
			RunSwarm(client, at, cfg, now);
	}
}

// Once per tick at most
float Least(float interval)
{
	return interval < 0.01 ? 0.01 : interval;
}

// -------------------- Events of players --------------------

Action OnVoiceMenu(int client, const char[] command, int args)
{
	if(client < 1 || client > MaxClients || !PowerCount[client] || !IsPlayerAlive(client))
		return Plugin_Continue;
	
	float now = GetGameTime();
	if(HasPower(client, Power_SecondLife))
	{
		int at = Slot(client, Power_SecondLife);
		if(Powers[at].Count > 0)
		{
			if(Powers[at].Next <= now)
				TryComeBack(client, at);
			
			return Plugin_Handled;	// The dead don't talk
		}
	}
	
	if(HasPower(client, Power_BatSwarm))
		ToggleSwarm(client, Slot(client, Power_BatSwarm), now);
	
	if(HasPower(client, Power_Voice))
	{
		int at = Slot(client, Power_Voice);
		AbilityData cfg = PowerConfig(client, Power_Voice);
		int uses = cfg ? cfg.GetInt("uses") : 0;
		if(cfg && Powers[at].Next <= now && (uses < 1 || Powers[at].Count < uses))
		{
			Powers[at].Next = now + cfg.GetFloat("cooldown", 2.0);
			Powers[at].Count++;
			DoSlotsOn(Powers[at].Boss, client, cfg);
		}
	}
	return Plugin_Continue;
}

// Activates "low" to "high" of the boss with another target, and gives the old target back
void DoSlotsOn(int user, int target, ConfigData cfg, const char[] low = "low", const char[] high = "high")
{
	int boss = GetClientOfUserId(user);
	if(!boss)
		return;
	
	int before = GetTarget(boss);
	SetTarget(boss, target);
	DoSlots(boss, cfg, low, high);
	if(FF2R_GetBossData(boss))
		SetTarget(boss, before);
}

// The game asks this for every attack
public Action TF2_CalcIsAttackCritical(int client, int weapon, char[] weaponname, bool &result)
{
	if(!PowerCount[client])
		return Plugin_Continue;
	
	if(HasPower(client, Power_ViewKick))
	{
		AbilityData cfg = PowerConfig(client, Power_ViewKick);
		if(cfg && cfg.GetFloat("interval") <= 0.0)
			KickView(client, cfg);
	}
	
	if(HasPower(client, Power_Invisible))
		Blink(client);
	
	if(HasPower(client, Power_WeaponMixup))
		Powers[Slot(client, Power_WeaponMixup)].Next = GetGameTime() + 0.1;
	
	if(HasPower(client, Power_NextCrit))
	{
		CreateTimer(0.3, Timer_EndNextCrit, GetClientUserId(client), TIMER_FLAG_NO_MAPCHANGE);
		if(!result)
		{
			result = true;
			return Plugin_Changed;
		}
	}
	return Plugin_Continue;
}

Action Timer_EndNextCrit(Handle timer, int userid)
{
	int client = GetClientOfUserId(userid);
	if(client && HasPower(client, Power_NextCrit))
		EndPower(client, Power_NextCrit, true);
	
	return Plugin_Continue;
}

Action PowerTakeDamage(int victim, int &attacker, int &inflictor, float &damage, int &damagetype, int &weapon, float damageForce[3], float damagePosition[3], int damagecustom)
{
	if(!PowerCount[victim])
		return Plugin_Continue;
	
	bool changed;
	if(HasPower(victim, Power_HeadBomb))
	{
		AbilityData cfg = PowerConfig(victim, Power_HeadBomb);
		if(cfg)
		{
			bool head = damagecustom == TF_CUSTOM_HEADSHOT || damagecustom == TF_CUSTOM_HEADSHOT_DECAPITATION;
			damage *= head ? cfg.GetFloat("headshot", 0.1) : cfg.GetFloat("resistance", 0.75);
			changed = true;
		}
	}
	
	if(HasPower(victim, Power_SecondLife))
	{
		int at = Slot(victim, Power_SecondLife);
		if(Powers[at].Count > 0)
		{
			damage = 0.0;
			return Plugin_Handled;
		}
		
		if(damage >= float(GetClientHealth(victim)) && !HasMoreLives(victim))
		{
			damage = 0.0;
			AbilityData cfg = PowerConfig(victim, Power_SecondLife);
			if(cfg)
			{
				PlayDead(victim, at, cfg);
				return Plugin_Handled;
			}
		}
	}
	return changed ? Plugin_Changed : Plugin_Continue;
}

bool HasMoreLives(int client)
{
	BossData boss = FF2R_GetBossData(client);
	return boss && boss.Lives > 1;
}

void PowerTakeDamagePost(int victim, int attacker, int inflictor, float damage, int damagetype, int weapon, const float damageForce[3], const float damagePosition[3], int damagecustom)
{
	if(damage <= 0.0)
		return;
	
	float now = GetGameTime();
	if(PowerCount[victim])
	{
		if(HasPower(victim, Power_Invisible))
			Blink(victim);
		
		// The shocks are too weak to count
		if(damage > 8.0 && attacker != victim && HasPower(victim, Power_Smite))
			Powers[Slot(victim, Power_Smite)].Next -= 1.0;
	}
	
	if(attacker < 1 || attacker > MaxClients || attacker == victim || !PowerCount[attacker] || !IsClientInGame(attacker) || GetClientTeam(attacker) == GetClientTeam(victim))
		return;
	
	if(HasPower(attacker, Power_Heartbeat))
	{
		AbilityData cfg = PowerConfig(attacker, Power_Heartbeat);
		if(cfg)
		{
			int at = Slot(attacker, Power_Heartbeat);
			Powers[at].Next = now + cfg.GetFloat("pause", 3.0);
			Powers[at].Count = 0;
		}
	}
	
	if(HasPower(attacker, Power_Blind) && BlindClearAt[attacker] <= now)
	{
		AbilityData cfg = PowerConfig(attacker, Power_Blind);
		float clear = cfg ? cfg.GetFloat("clear", 0.2) : 0.0;
		if(clear > 0.0)
		{
			BlindClearAt[attacker] = now + clear;
			Powers[Slot(attacker, Power_Blind)].Next = BlindClearAt[attacker];
			SetBlind(attacker, 0);
		}
	}
	
	if(HasPower(attacker, Power_Hits))
	{
		int at = Slot(attacker, Power_Hits);
		AbilityData cfg = PowerConfig(attacker, Power_Hits);
		if(cfg && !HitsActive && damage >= cfg.GetFloat("minimum", 5.0) && (cfg.GetBool("melee", true) || !(damagetype & DMG_CLUB)))
		{
			bool ready = Powers[at].Next <= now;
			if(ready)
				Powers[at].Next = now + cfg.GetFloat("cooldown");
			
			// Not in the middle of the damage
			DataPack pack = new DataPack();
			pack.WriteCell(GetClientUserId(attacker));
			pack.WriteCell(GetClientUserId(victim));
			pack.WriteCell(ready);
			RequestFrame(Frame_Hits, pack);
		}
	}
	
	if(HasPower(attacker, Power_Mirror) && !Mirroring)
	{
		AbilityData cfg = PowerConfig(attacker, Power_Mirror);
		if(cfg)
		{
			Mirroring = true;
			SDKHooks_TakeDamage(attacker, attacker, attacker, damage * cfg.GetFloat("multiplier", 1.0), DMG_GENERIC|DMG_PREVENT_PHYSICS_FORCE);
			Mirroring = false;
		}
	}
}

void Frame_Hits(DataPack pack)
{
	pack.Reset();
	int client = GetClientOfUserId(pack.ReadCell());
	int victim = GetClientOfUserId(pack.ReadCell());
	bool ready = view_as<bool>(pack.ReadCell());
	delete pack;
	
	if(!client || !victim || !IsPlayerAlive(victim) || !HasPower(client, Power_Hits))
		return;
	
	AbilityData cfg = PowerConfig(client, Power_Hits);
	if(cfg)
	{
		HitsActive = true;
		DoSlotsOn(Powers[Slot(client, Power_Hits)].Boss, victim, cfg, ready ? "low" : "cooldown low", ready ? "high" : "cooldown high");
		HitsActive = false;
	}
}

// -------------------- Helpers --------------------

void PlaySound(int entity, const char[] sound, int level = SNDLEVEL_NORMAL, int pitch = SNDPITCH_NORMAL, float volume = SNDVOL_NORMAL)
{
	PrecacheSound(sound);
	EmitSoundToAll(sound, entity, SNDCHAN_AUTO, level, _, volume, pitch);
}

// A channel of its own, so that it can be stopped
void PlayLoop(int client, const char[] sound, int pitch, float volume)
{
	PrecacheSound(sound);
	EmitSoundToAll(sound, client, SNDCHAN_STATIC, _, _, volume, pitch);
}

void StopLoop(int client, char[] sound, int length)
{
	if(sound[0])
		StopSound(client, SNDCHAN_STATIC, sound);
	
	strcopy(sound, length, "");
}

void PlaySoundAt(const float pos[3], const char[] sound, int level = SNDLEVEL_NORMAL)
{
	PrecacheSound(sound);
	EmitSoundToAll(sound, SOUND_FROM_WORLD, SNDCHAN_AUTO, level, _, _, _, _, pos);
}

// An effect that ends by itself, at one place
void ShowEffect(const char[] effect, const float pos[3], float duration = 2.0)
{
	int entity = CreateEntityByName("info_particle_system");
	if(entity == -1)
		return;
	
	TeleportEntity(entity, pos);
	DispatchKeyValue(entity, "effect_name", effect);
	DispatchSpawn(entity);
	ActivateEntity(entity);
	AcceptEntityInput(entity, "Start");
	if(!EndEndlessAfter(entity, effect, duration))
		RemoveLater(entity, duration);
}

void RemoveLater(int entity, float duration)
{
	char buffer[64];
	FormatEx(buffer, sizeof(buffer), "OnUser1 !self:Kill::%.2f:1", duration);
	SetVariantString(buffer);
	AcceptEntityInput(entity, "AddOutput");
	AcceptEntityInput(entity, "FireUser1");
}

void RemoveRef(int ref)
{
	int entity = ref == INVALID_ENT_REFERENCE ? -1 : EntRefToEntIndex(ref);
	if(entity > MaxClients)
		RemoveEntity(entity);
}

bool CanSee(const float from[3], const float to[3])
{
	Handle trace = TR_TraceRayFilterEx(from, to, MASK_SOLID_BRUSHONLY, RayType_EndPoint, TraceRay_Walls);
	bool hit = TR_DidHit(trace);
	delete trace;
	return !hit;
}

// Projectiles have a box around them, which would block their own view
bool TraceRay_Walls(int entity, int mask)
{
	return !entity || (entity > MaxClients && HasEntProp(entity, Prop_Send, "m_nSolidType") && GetEntProp(entity, Prop_Send, "m_nSolidType") != 2);
}

void GetMiddle(int client, float pos[3])
{
	GetClientAbsOrigin(client, pos);
	pos[2] += 45.0;
}

// The living enemies of a player around a place
int GetEnemies(int client, const float pos[3], float radius, int players[MAXTF2PLAYERS], bool visible = false)
{
	int count;
	int team = GetClientTeam(client);
	if(team <= view_as<int>(TFTeam_Spectator))
		return 0;	// Went to the spectators in the meantime
	
	float at[3];
	for(int target = 1; target <= MaxClients; target++)
	{
		if(target == client || !IsClientInGame(target) || !IsPlayerAlive(target) || GetClientTeam(target) == team || GetClientTeam(target) <= view_as<int>(TFTeam_Spectator))
			continue;
		
		GetMiddle(target, at);
		if(GetVectorDistance(pos, at) <= radius && (!visible || CanSee(pos, at)))
			players[count++] = target;
	}
	return count;
}

void Hurt(int victim, int attacker, float damage, int type)
{
	SDKHooks_TakeDamage(victim, attacker, attacker, ConfigDamage(attacker, damage), type|DMG_PREVENT_PHYSICS_FORCE);
}

// Damage that a player does to themselves without an end to it by accident
void HurtSelf(int client, float damage, bool canKill = true)
{
	int health = GetClientHealth(client);
	if(!canKill && damage >= float(health))
		damage = float(health - 1);
	
	if(damage > 0.0)
		SDKHooks_TakeDamage(client, client, client, damage, DMG_GENERIC|DMG_PREVENT_PHYSICS_FORCE);
}

// Their weapons, cosmetics and themselves
void SetAlpha(int client, int alpha)
{
	SetEntityAlpha(client, alpha);
	
	int length = GetEntPropArraySize(client, Prop_Send, "m_hMyWeapons");
	for(int i; i < length; i++)
	{
		int weapon = GetEntPropEnt(client, Prop_Send, "m_hMyWeapons", i);
		if(weapon > MaxClients)
			SetEntityAlpha(weapon, alpha);
	}
	
	int entity = -1;
	while((entity = FindEntityByClassname(entity, "tf_wearable*")) != -1)
	{
		if(GetEntPropEnt(entity, Prop_Send, "m_hOwnerEntity") == client)
			SetEntityAlpha(entity, alpha);
	}
}

void SetEntityAlpha(int entity, int alpha)
{
	int red, green, blue, old;
	GetEntityRenderColor(entity, red, green, blue, old);
	
	int ref = EntIndexToEntRef(entity);
	if(FadedRef[entity] != ref)
	{
		RenderMode mode = GetEntityRenderMode(entity);
		if(!old || mode == RENDER_ENVIRONMENTAL || mode == RENDER_NONE)
			return;	// Weapons hidden by their config stay hidden
		
		FadedRef[entity] = ref;
		FadedMode[entity] = mode;
		FadedAlpha[entity] = old;
	}
	
	SetEntityRenderMode(entity, RENDER_TRANSCOLOR);
	SetEntityRenderColor(entity, red, green, blue, alpha);
}

// Everything looks like it did before SetAlpha
void ShowAgain(int client)
{
	ShowEntityAgain(client);
	
	int length = GetEntPropArraySize(client, Prop_Send, "m_hMyWeapons");
	for(int i; i < length; i++)
	{
		int weapon = GetEntPropEnt(client, Prop_Send, "m_hMyWeapons", i);
		if(weapon > MaxClients)
			ShowEntityAgain(weapon);
	}
	
	int entity = -1;
	while((entity = FindEntityByClassname(entity, "tf_wearable*")) != -1)
	{
		if(GetEntPropEnt(entity, Prop_Send, "m_hOwnerEntity") == client)
			ShowEntityAgain(entity);
	}
}

void ShowEntityAgain(int entity)
{
	if(FadedRef[entity] != EntIndexToEntRef(entity))
		return;
	
	FadedRef[entity] = 0;
	int red, green, blue, old;
	GetEntityRenderColor(entity, red, green, blue, old);
	SetEntityRenderMode(entity, FadedMode[entity]);
	SetEntityRenderColor(entity, red, green, blue, FadedAlpha[entity]);
}

void Blink(int client)
{
	int at = Slot(client, Power_Invisible);
	AbilityData cfg = PowerConfig(client, Power_Invisible);
	float blink = cfg ? cfg.GetFloat("blink", 0.5) : 0.0;
	if(blink > 0.0)
	{
		Powers[at].Next2 = GetGameTime() + blink;
		Powers[at].Next = 0.0;
	}
	
	if(!cfg || Powers[at].Value2 > GetGameTime())
		return;
	
	Powers[at].Value2 = GetGameTime() + 0.5;
	
	char buffer[PLATFORM_MAX_PATH];
	if(cfg.GetString("particle", buffer, sizeof(buffer)))
	{
		PutTeam(client, buffer, sizeof(buffer));
		int index = GetEffectIndex(buffer);
		if(index != INVALID_STRING_INDEX)
		{
			StartEffect(index, client, 1);	// Follows the player, and can spread over the model
			TE_SendToAll();
		}
	}
	if(cfg.GetString("sound", buffer, sizeof(buffer)))
		PlaySound(client, buffer);
}

void PowerTouch(int client, int other)
{
	if(!PowerCount[client] || other < 1 || other > MaxClients || !HasPower(client, Power_Invisible) || GetClientTeam(client) == GetClientTeam(other))
		return;
	
	AbilityData cfg = PowerConfig(client, Power_Invisible);
	if(cfg && cfg.GetBool("bump", false))
		Blink(client);
}

// -------------------- Speed --------------------

// The speed of several powers multiplies. They keep their part in Value2
float GetSpeedFactor(int client)
{
	static const int Kinds[] = {Power_DrunkWalk, Power_SlowBlast, Power_Smite, Power_BatSwarm};
	float factor = 1.0;
	for(int i; i < sizeof(Kinds); i++)
	{
		int at = Slot(client, Kinds[i]);
		if(Powers[at].Boss && Powers[at].Value2 > 0.0)
			factor *= Powers[at].Value2;
	}
	
	if(SpearUntil[client] > GetGameTime())
		factor *= SpearFactor[client];
	
	return factor;
}

void SetSpeed(int client, int power, float factor)
{
	Powers[Slot(client, power)].Value2 = factor;
	UpdateSpeed(client);
}

void UpdateSpeed(int client)
{
	if(!SpeedHooked[client])
	{
		SpeedHooked[client] = true;
		SpeedSet[client] = -1.0;
		SDKHook(client, SDKHook_PreThinkPost, SpeedThink);
	}
}

void SpeedThink(int client)
{
	float current = GetEntPropFloat(client, Prop_Send, "m_flMaxspeed");
	float factor = IsPlayerAlive(client) ? GetSpeedFactor(client) : 1.0;
	if(factor == 1.0)
	{
		SDKUnhook(client, SDKHook_PreThinkPost, SpeedThink);
		SpeedHooked[client] = false;
		if(current == SpeedSet[client])
			SetEntPropFloat(client, Prop_Send, "m_flMaxspeed", SpeedBase[client]);
		
		if(IsPlayerAlive(client))
			TF2_AddCondition(client, TFCond_SpeedBuffAlly, 0.001);	// The game looks at the speed again
		
		return;
	}
	
	// The game or another ability changed it, so that is the normal speed now
	if(current != SpeedSet[client])
		SpeedBase[client] = current;
	
	if(SpeedBase[client] <= 1.0)
		return;	// Can't move at all
	
	SpeedSet[client] = SpeedBase[client] * factor;
	if(SpeedSet[client] < 2.0)
		SpeedSet[client] = 2.0;	// The game takes 0 for no limit
	
	SetEntPropFloat(client, Prop_Send, "m_flMaxspeed", SpeedSet[client]);
}

// -------------------- Around the player --------------------

void RunToxic(int client, ConfigData cfg)
{
	float pos[3];
	GetMiddle(client, pos);
	
	char particle[64];
	if(GetStringOrBlank(cfg, "particle", particle, sizeof(particle), "god_rays_fog"))
		ShowEffect(particle, pos, 1.0);
	
	float radius = cfg.GetFloat("radius", 192.0);
	char edge[256];
	if(cfg.GetString("edge particle", edge, sizeof(edge)))
	{
		PutTeam(client, edge, sizeof(edge));
		
		char list[8][64];
		int amount = ExplodeString(edge, ";", list, sizeof(list), sizeof(list[]));
		for(int i; i < amount; i++)
		{
			TrimString(list[i]);
			if(!list[i][0])
				continue;
			
			float ang[3], dir[3];
			ang[0] = GetRandomFloat(-90.0, 90.0);
			ang[1] = GetRandomFloat(-180.0, 180.0);
			GetAngleVectors(ang, dir, NULL_VECTOR, NULL_VECTOR);
			ScaleVector(dir, radius);
			AddVectors(pos, dir, dir);
			ShowEffectTo(0, list[i], dir);	// Without an entity, there can be many
		}
	}
	
	float damage = cfg.GetFloat("damage", 20.0);
	int players[MAXTF2PLAYERS];
	int count = GetEnemies(client, pos, radius, players);
	for(int i; i < count; i++)
	{
		Hurt(players[i], client, damage, DMG_BLAST);
	}
}

// Teammates in range, with the player first
int GetFriends(int client, float radius, int players[MAXTF2PLAYERS])
{
	int count;
	players[count++] = client;
	if(radius <= 0.0)
		return count;
	
	int team = GetClientTeam(client);
	float pos[3], at[3];
	GetClientAbsOrigin(client, pos);
	for(int target = 1; target <= MaxClients; target++)
	{
		if(target == client || !IsClientInGame(target) || !IsPlayerAlive(target) || GetClientTeam(target) != team)
			continue;
		
		GetClientAbsOrigin(target, at);
		if(GetVectorDistance(pos, at) <= radius)
			players[count++] = target;
	}
	return count;
}

void RunAuraConditions(int client, ConfigData cfg)
{
	char buffer[128], list[16][8];
	cfg.GetString("conditions", buffer, sizeof(buffer), "11");
	int amount = ExplodeString(buffer, ";", list, sizeof(list), sizeof(list[]));
	
	int players[MAXTF2PLAYERS];
	int count = GetFriends(client, cfg.GetFloat("radius", 270.0), players);
	for(int i; i < count; i++)
	{
		// It would give them away
		if(i && (TF2_IsPlayerInCondition(players[i], TFCond_Cloaked) || TF2_IsPlayerInCondition(players[i], TFCond_Disguised)))
			continue;
		
		for(int a; a < amount; a++)
		{
			TF2Tools_AddCondition(players[i], view_as<TFCond>(StringToInt(list[a])), 0.6, client);
		}
	}
	
	if(cfg.GetBool("mark", false))
		TF2Tools_AddCondition(client, TFCond_MarkedForDeath, 0.6, client);
}

void RunAuraHeal(int client, ConfigData cfg)
{
	int amount = cfg.GetInt("amount", 2);
	float overheal = cfg.GetFloat("overheal", 1.0);
	int players[MAXTF2PLAYERS];
	int count = GetFriends(client, cfg.GetFloat("radius", 270.0), players);
	
	char particle[64], sound[PLATFORM_MAX_PATH];
	cfg.GetString("particle", particle, sizeof(particle));
	PutTeam(client, particle, sizeof(particle));
	
	bool near[MAXTF2PLAYERS];
	for(int i; i < count; i++)
	{
		int target = players[i];
		
		// It would give them away
		if(i && (TF2_IsPlayerInCondition(target, TFCond_Cloaked) || TF2_IsPlayerInCondition(target, TFCond_Disguised)))
			continue;
		
		near[target] = true;
		
		int health = GetClientHealth(target);
		int full = GetMaxHealth(target);
		int max = RoundToFloor(float(full) * overheal);
		if(health < max)
		{
			SetEntityHealth(target, health + amount > max ? max : health + amount);
			
			if(FilledBy[target])
			{
				if(health >= full)
					continue;	// Only overheal that drained
				
				FilledBy[target] = 0;
			}
			
			if(particle[0] && HasRoomForEffects())
				AttachParticle(target, particle, 0.5, GetRandomFloat(10.0, 70.0));
			
			if(!HealedBy[target])
			{
				HealedBy[target] = client;
				if(cfg.GetString("sound", HealSound[target], sizeof(HealSound[])))
					PlayLoop(target, HealSound[target], SNDPITCH_NORMAL, 0.35);
			}
		}
		
		if(health + amount >= max && HealedBy[target] == client)
		{
			EndHealing(target);
			FilledBy[target] = client;
			if(cfg.GetString("full sound", sound, sizeof(sound)))
				PlaySound(target, sound);
		}
	}
	
	// They walked away or died
	for(int target = 1; target <= MaxClients; target++)
	{
		if(HealedBy[target] == client && !near[target])
			EndHealing(target);
	}
}

void EndHealing(int client)
{
	HealedBy[client] = 0;
	if(IsClientInGame(client))
		StopLoop(client, HealSound[client], sizeof(HealSound[]));
}

int GetMaxHealth(int client)
{
	return GetEntProp(GetPlayerResourceEntity(), Prop_Send, "m_iMaxHealth", _, client);
}

void RunBeacon(int client, ConfigData cfg)
{
	static const int Red[] = {255, 75, 75, 255};
	static const int Blue[] = {75, 75, 255, 255};
	
	float pos[3];
	GetClientAbsOrigin(client, pos);
	pos[2] += 10.0;
	float radius = cfg.GetFloat("radius", 375.0);
	if(radius > 10.0)
	{
		int color[4];
		color = GetClientTeam(client) == view_as<int>(TFTeam_Red) ? Red : Blue;
		TE_SetupBeamRingPoint(pos, 10.0, radius, LaserSprite, HaloSprite, 0, 10, 0.6, 10.0, 0.5, color, 10, 0);
		TE_SendToAll();
	}
	
	char sound[PLATFORM_MAX_PATH];
	if(GetStringOrBlank(cfg, "sound", sound, sizeof(sound), "buttons/blip1.wav"))
		PlaySound(client, sound, SNDLEVEL_TRAFFIC);
}

void RunCough(int client, int at, ConfigData cfg, float now)
{
	static const char Coughs[][] = {"ambient/voices/cough1.wav", "ambient/voices/cough2.wav", "ambient/voices/cough3.wav", "ambient/voices/cough4.wav"};
	
	// Two at a time. Value2 is above zero for the second one
	bool second = Powers[at].Value2 > 0.0;
	Powers[at].Value2 = second ? 0.0 : 1.0;
	Powers[at].Next = now + (second ? GetBetween(cfg, "interval", 2.0, 4.0) : 0.25);
	bool last;
	if(second && Powers[at].Count > 0)
	{
		Powers[at].Count--;
		last = !Powers[at].Count;
	}
	
	float scale = Powers[at].Value;
	int user = Powers[at].Boss;
	char ability[64];
	strcopy(ability, sizeof(ability), Powers[at].Ability);
	
	PlaySound(client, Coughs[GetURandomInt() % sizeof(Coughs)]);
	AttachParticle(client, "spell_skeleton_goop_green", 0.5, 70.0);
	
	float pos[3];
	GetMiddle(client, pos);
	float radius = cfg.GetFloat("radius", 100.0);
	int coughs = cfg.GetInt("infected coughs", 3);
	float less = cfg.GetFloat("infected damage", 0.8);
	float damage = GetBetween(cfg, "damage", 5.0, 10.0) * scale;
	
	int boss = GetClientOfUserId(user);
	if(boss && radius > 0.0 && coughs > 0 && Powers[at].Count < 0)	// The infected don't pass it on
	{
		int players[MAXTF2PLAYERS];
		int count = GetEnemies(client, pos, radius, players, true);
		for(int i; i < count; i++)
		{
			if(HasPower(players[i], Power_Cough))
				continue;
			
			StartPower(boss, players[i], Power_Cough, ability, cfg);
			int other = Slot(players[i], Power_Cough);
			Powers[other].Until = now + FOREVER;
			Powers[other].Count = coughs;
			Powers[other].Value = scale * less;
		}
	}
	
	if(last)
		EndPower(client, Power_Cough, true);
	
	HurtSelf(client, damage);
}

// -------------------- View and hearing --------------------

void KickView(int client, ConfigData cfg)
{
	float side = cfg.GetFloat("sideways", 25.0);
	float punch[3];
	punch[0] = -GetBetween(cfg, "up", 20.0, 80.0);
	punch[1] = GetRandomFloat(-side, side);
	punch[2] = GetRandomFloat(-side, side);
	SetEntPropVector(client, Prop_Send, "m_vecPunchAngle", punch);
	
	if(cfg.GetBool("flash", false))
	{
		int color[4];
		for(int i; i < 3; i++)
		{
			color[i] = GetURandomInt() % 256;
		}
		color[3] = 128;
		FadeScreen(client, 0.5, 0.5, 0x0002|0x0010, color);
	}
}

void ShakeScreen(int client, float amplitude, float frequency, float duration)
{
	BfWrite message = view_as<BfWrite>(StartMessageOne("Shake", client));
	if(message)
	{
		message.WriteByte(0);
		message.WriteFloat(amplitude);
		message.WriteFloat(frequency);
		message.WriteFloat(duration);
		EndMessage();
	}
}

// Flags: 1 fades in, 2 fades out, 8 stays, 16 replaces the last one
void FadeScreen(int client, float duration, float hold, int flags, const int color[4])
{
	BfWrite message = view_as<BfWrite>(StartMessageOne("Fade", client));
	if(message)
	{
		message.WriteShort(RoundToNearest(duration * 512.0));
		message.WriteShort(RoundToNearest(hold * 512.0));
		message.WriteShort(flags);
		for(int i; i < sizeof(color); i++)
		{
			message.WriteByte(color[i]);
		}
		EndMessage();
	}
}

void SetBlind(int client, int alpha)
{
	int color[4];
	color[3] = alpha;
	FadeScreen(client, 0.2, 0.2, alpha > 0 ? 0x0002|0x0008|0x0010 : 0x0001|0x0010, color);
}

void StartBlind(int client, ConfigData cfg)
{
	BlindClearAt[client] = 0.0;
	Powers[Slot(client, Power_Blind)].Next = GetGameTime() + 1.0;
	SetBlind(client, cfg.GetInt("alpha", 254));
}

void EndBlind(int client)
{
	SetBlind(client, 0);
}

void RunBlind(int client, int at, ConfigData cfg, float now)
{
	if(Powers[at].Next <= now)
	{
		Powers[at].Next = now + 1.0;	// Another effect can replace it
		SetBlind(client, cfg.GetInt("alpha", 254));
	}
	
	if(Powers[at].Next2 > now || !cfg.GetBool("marks", true))
		return;
	
	Powers[at].Next2 = now + 0.5;
	
	float pos[3], eyes[3];
	GetClientEyePosition(client, eyes);
	int players[MAXTF2PLAYERS];
	int count = GetEnemies(client, eyes, NO_LIMIT, players, true);
	for(int i; i < count; i++)
	{
		if(TF2_IsPlayerInCondition(players[i], TFCond_Cloaked) || TF2_IsPlayerInCondition(players[i], TFCond_Disguised))
			continue;
		
		Event event = CreateEvent("show_annotation", true);
		if(!event)
			return;
		
		GetClientEyePosition(players[i], pos);
		event.SetFloat("worldPosX", pos[0]);
		event.SetFloat("worldPosY", pos[1]);
		event.SetFloat("worldPosZ", pos[2]);
		event.SetInt("follow_entindex", players[i]);
		event.SetInt("id", 91000 + client * 200 + players[i]);
		event.SetFloat("lifetime", 0.8);
		event.SetString("text", "<!>");
		event.SetString("play_sound", "vo/null.wav");
		event.FireToClient(client);
		event.Cancel();
	}
}

void RunParanoia(int client, int at, ConfigData cfg, float now)
{
	static const char Voices[][] =
	{
		"player/spy_cloak.wav", "player/spy_uncloak.wav", "player/spy_uncloak_feigndeath.wav", "player/spy_disguise.wav",
		"vo/spy_laughshort01.mp3", "vo/spy_laughshort02.mp3", "vo/spy_laughshort03.mp3", "vo/spy_laughshort04.mp3", "vo/spy_laughshort05.mp3", "vo/spy_laughshort06.mp3",
		"vo/spy_meleedare01.mp3", "vo/spy_meleedare02.mp3", "vo/spy_sf13_influx_small05.mp3", "vo/spy_sf13_influx_small06.mp3", "vo/spy_mvm_resurrect09.mp3"
	};
	
	if(Powers[at].Next <= now)
	{
		Powers[at].Next = now + GetBetween(cfg, "interval", 2.5, 4.0);
		
		// Somewhere close, but not inside of a wall
		float ang[3], dir[3], pos[3];
		GetClientEyePosition(client, pos);
		ang[1] = GetRandomFloat(-180.0, 180.0);
		GetAngleVectors(ang, dir, NULL_VECTOR, NULL_VECTOR);
		ScaleVector(dir, GetRandomFloat(100.0, 300.0));
		AddVectors(pos, dir, dir);
		TR_TraceRayFilter(pos, dir, MASK_SOLID_BRUSHONLY, RayType_EndPoint, TraceRay_NoPlayers);
		TR_GetEndPosition(pos);
		
		int kind = GetURandomInt() % sizeof(Voices);
		PrecacheSound(Voices[kind]);
		EmitSoundToClient(client, Voices[kind], SOUND_FROM_WORLD, SNDCHAN_AUTO, SNDLEVEL_NORMAL, _, _, _, _, pos);
		
		pos[2] -= 40.0;
		Powers[at].Pos = pos;
		Powers[at].Value = GetRandomFloat(-180.0, 180.0);	// Where the Spy who isn't there walks to
		Powers[at].Count = SPYSMOKE_STEPS;
		Powers[at].Next2 = now;
	}
	
	if(Powers[at].Count > 0 && Powers[at].Next2 <= now)
	{
		Powers[at].Next2 = now + 0.1;
		Powers[at].Count--;
		
		float ang[3], dir[3];
		ang[1] = Powers[at].Value;
		GetAngleVectors(ang, dir, NULL_VECTOR, NULL_VECTOR);
		ScaleVector(dir, 32.0);
		AddVectors(Powers[at].Pos, dir, Powers[at].Pos);
		ShowEffectTo(client, GetClientTeam(client) == view_as<int>(TFTeam_Red) ? "spy_start_disguise_blue" : "spy_start_disguise_red", Powers[at].Pos);
	}
}

// Only one player sees it, or everyone with 0
void ShowEffectTo(int client, const char[] effect, const float pos[3])
{
	int index = GetEffectIndex(effect);
	if(index == INVALID_STRING_INDEX)
		return;
	
	StartEffect(index, 0, 2);	// Stays at its place
	TE_WriteFloat("m_vecOrigin[0]", pos[0]);
	TE_WriteFloat("m_vecOrigin[1]", pos[1]);
	TE_WriteFloat("m_vecOrigin[2]", pos[2]);
	if(client)
	{
		TE_SendToClient(client);
	}
	else
	{
		TE_SendToAll();
	}
}

// -------------------- Walking --------------------

void RunLag(int client, int at, ConfigData cfg, float now)
{
	if(Powers[at].Next2 <= now)
	{
		Powers[at].Next2 = now + GetBetween(cfg, "interval", 0.6, 1.4);
		if(Powers[at].Count && GetEntityMoveType(client) == MOVETYPE_WALK)
			TeleportEntity(client, Powers[at].Pos);
	}
	
	if(Powers[at].Next <= now)
	{
		Powers[at].Next = now + GetBetween(cfg, "back", 0.3, 0.8);
		Powers[at].Count = 1;
		GetClientAbsOrigin(client, Powers[at].Pos);
	}
}

// The direction of the movement keys, false when there is none
bool GetKeyDirection(int client, float dir[3])
{
	int buttons = GetClientButtons(client);
	float forwards = float(view_as<int>((buttons & IN_FORWARD) != 0) - view_as<int>((buttons & IN_BACK) != 0));
	float sideways = float(view_as<int>((buttons & IN_MOVERIGHT) != 0) - view_as<int>((buttons & IN_MOVELEFT) != 0));
	if(forwards == 0.0 && sideways == 0.0)
		return false;
	
	float ang[3], right[3];
	GetClientEyeAngles(client, ang);
	ang[0] = 0.0;
	ang[2] = 0.0;
	GetAngleVectors(ang, dir, right, NULL_VECTOR);
	ScaleVector(dir, forwards);
	ScaleVector(right, sideways);
	AddVectors(dir, right, dir);
	NormalizeVector(dir, dir);
	return true;
}

void RunHop(int client, int at, ConfigData cfg, float now)
{
	if(!(GetEntityFlags(client) & FL_ONGROUND) || GetEntityMoveType(client) != MOVETYPE_WALK)
	{
		Powers[at].Next = 0.0;
		return;
	}
	
	if(!Powers[at].Next)
		Powers[at].Next = now + cfg.GetFloat("interval", 0.25);
	
	float speed = cfg.GetFloat("forward");
	float dir[3];
	bool moves = GetKeyDirection(client, dir);
	if(Powers[at].Next > now || (speed > 0.0 && !moves))
		return;
	
	float vel[3];
	GetEntPropVector(client, Prop_Data, "m_vecAbsVelocity", vel);
	if(speed > 0.0)
	{
		vel[0] = dir[0] * speed;
		vel[1] = dir[1] * speed;
	}
	vel[2] = cfg.GetFloat("up", 300.0);
	
	LiftOff(client);
	TeleportEntity(client, NULL_VECTOR, NULL_VECTOR, vel);
	Powers[at].Next = 0.0;
	
	char buffer[512], sound[PLATFORM_MAX_PATH];
	GetStringOrBlank(cfg, "sounds", buffer, sizeof(buffer), "misc/halloween/duck_pickup_neg_01.wav");
	if(PickSound(buffer, sound, sizeof(sound)))
		PlaySound(client, sound, _, GetRandomInt(80, 120));
}

public Action OnPlayerRunCmd(int client, int &buttons, int &impulse, float vel[3], float angles[3], int &weapon, int &subtype, int &cmdnum, int &tickcount, int &seed, int mouse[2])
{
	if(!PowerCount[client])
		return Plugin_Continue;
	
	Action action = Plugin_Continue;
	if(HasPower(client, Power_Hop))
	{
		// The jumps come by themselves
		if(buttons & IN_JUMP)
		{
			buttons &= ~IN_JUMP;
			action = Plugin_Changed;
		}
		
		AbilityData cfg = PowerConfig(client, Power_Hop);
		if(cfg && cfg.GetFloat("forward") > 0.0 && (GetEntityFlags(client) & FL_ONGROUND))
		{
			vel[0] = 0.0;
			vel[1] = 0.0;
			action = Plugin_Changed;
		}
	}
	
	if(HasPower(client, Power_SecondLife) && Powers[Slot(client, Power_SecondLife)].Count > 0)
	{
		buttons = 0;
		vel[0] = 0.0;
		vel[1] = 0.0;
		vel[2] = 0.0;
		action = Plugin_Changed;
	}
	else if(HasPower(client, Power_BatSwarm) && Powers[Slot(client, Power_BatSwarm)].Count > 0)
	{
		buttons &= ~(IN_ATTACK|IN_ATTACK2);
		action = Plugin_Changed;
	}
	return action;
}

void RunDrunkWalk(int client, int at, ConfigData cfg, float now)
{
	float vel[3];
	GetEntPropVector(client, Prop_Data, "m_vecAbsVelocity", vel);
	vel[2] = 0.0;
	if(Powers[at].Next > now || !(GetEntityFlags(client) & FL_ONGROUND) || GetVectorLength(vel) < 20.0)
		return;
	
	Powers[at].Next = now + 0.35;	// About as often as footsteps
	SetSpeed(client, Power_DrunkWalk, GetRandomFloat(cfg.GetFloat("minimum", 0.35), cfg.GetFloat("maximum", 1.8)));
	
	float turn = cfg.GetFloat("turn", 15.0);
	float ang[3];
	GetClientEyeAngles(client, ang);
	ang[1] += GetRandomFloat(-turn, turn);
	TeleportEntity(client, NULL_VECTOR, ang);
}

void StartSlowBlast(int client, ConfigData cfg)
{
	int at = Slot(client, Power_SlowBlast);
	Powers[at].Value = cfg.GetFloat("speed", 2.0);
	Powers[at].Next = GetGameTime() + 0.1;
	SetSpeed(client, Power_SlowBlast, Powers[at].Value);
}

void RunSlowBlast(int client, int at, ConfigData cfg, float now)
{
	if(Powers[at].Next > now)
		return;
	
	Powers[at].Next = now + 0.1;
	float before = Powers[at].Value;
	Powers[at].Value *= Pow(cfg.GetFloat("slowdown", 0.8), 0.1);
	
	if(before > 1.0 && Powers[at].Value <= 1.0)
	{
		PlaySound(client, "ambient/halloween/windgust_12.wav", _, 50);
		AttachParticle(client, "utaunt_hellpit_parent", 2.5, 0.0);
	}
	
	if(Powers[at].Value > cfg.GetFloat("stop", 0.6))
	{
		SetSpeed(client, Power_SlowBlast, Powers[at].Value);
		return;
	}
	
	Powers[at].Value = cfg.GetFloat("speed", 2.0);
	SetSpeed(client, Power_SlowBlast, Powers[at].Value);
	
	float pos[3];
	GetMiddle(client, pos);
	ShowEffect("ghost_appearation", pos);
	PlaySound(client, "player/fall_damage_dealt.wav");
	HurtSelf(client, GetBetween(cfg, "damage", 20.0, 35.0));
}

// -------------------- Hurting the player --------------------

void RunHeartbeat(int client, int at, ConfigData cfg, float now)
{
	bool second = Powers[at].Count > 0;
	Powers[at].Count = second ? 0 : 1;
	float interval = cfg.GetFloat("interval", 0.5);
	Powers[at].Next = now + (second ? (interval > 0.13 ? interval - 0.12 : 0.01) : 0.12);
	
	PlaySound(client, second ? "player/taunt_yeti_chest_hit7.wav" : "player/taunt_yeti_chest_hit1.wav");
	HurtSelf(client, float(GetRandomInt(cfg.GetInt("minimum", 1), cfg.GetInt("maximum", 3))));
}

void StartSmite(int client, ConfigData cfg)
{
	int at = Slot(client, Power_Smite);
	Powers[at].Next = GetGameTime() + GetBetween(cfg, "interval", 2.3, 3.3);
	
	float pos[3], top[3];
	GetClientAbsOrigin(client, pos);
	top = pos;
	top[0] += GetRandomFloat(-200.0, 200.0);
	top[1] += GetRandomFloat(-200.0, 200.0);
	top[2] += 1500.0;
	TE_SetupBeamPoints(top, pos, LaserSprite, HaloSprite, 0, 0, 0.3, 20.0, 10.0, 0, 1.0, {255, 255, 255, 255}, 3);
	TE_SendToAll();
	ShowEffect("Explosion_ShockWave_01", pos);
	ShowZap(client);
	PlaySound(client, "ambient/explosions/explode_1.wav", SNDLEVEL_TRAFFIC);
	
	HurtSelf(client, float(GetMaxHealth(client)) * cfg.GetFloat("damage", 0.2), false);
}

void ShowZap(int client)
{
	static const char Zaps[][] = {"ambient/energy/zap1.wav", "ambient/energy/zap2.wav", "ambient/energy/zap3.wav"};
	PlaySound(client, Zaps[GetURandomInt() % sizeof(Zaps)]);
	
	float pos[3];
	GetClientAbsOrigin(client, pos);
	ShowEffect(GetClientTeam(client) == view_as<int>(TFTeam_Red) ? "teleportedin_red" : "teleportedin_blue", pos, 0.5);
}

void RunSmite(int client, int at, ConfigData cfg, float now)
{
	int ticks = cfg.GetInt("ticks", 3);
	if(!Powers[at].Count)
	{
		if(Powers[at].Next > now || !cfg.GetBool("shocks", true))
			return;
		
		Powers[at].Count = ticks > 0 ? ticks : 1;
		Powers[at].Next2 = now;
		SetSpeed(client, Power_Smite, cfg.GetFloat("slowdown", 0.2));
		if(cfg.GetBool("crits", true))
			TF2Tools_AddCondition(client, TFCond_CritOnFirstBlood, 0.1 * float(Powers[at].Count), client);
		
		ShowZap(client);
	}
	
	if(Powers[at].Next2 > now)
		return;
	
	Powers[at].Next2 = now + 0.1;
	Powers[at].Count--;
	if(!Powers[at].Count)
	{
		Powers[at].Next = now + GetBetween(cfg, "interval", 2.3, 3.3);
		SetSpeed(client, Power_Smite, 1.0);
	}
	HurtSelf(client, float(GetMaxHealth(client)) * cfg.GetFloat("shock damage", 0.04));
}

void EndShock(int client, bool running)
{
	UpdateSpeed(client);
	if(running)
		TF2Tools_RemoveCondition(client, TFCond_CritOnFirstBlood);
}

void StartFirework(int client, ConfigData cfg)
{
	float vel[3];
	vel[2] = cfg.GetFloat("speed", 4096.0);
	LiftOff(client);
	TeleportEntity(client, NULL_VECTOR, NULL_VECTOR, vel);
	
	AttachParticle(client, "burningplayer_rainbow_flame", cfg.GetFloat("delay", 0.5) + 0.2, 0.0);
	PlaySound(client, "weapons/flare_detonator_launch.wav", SNDLEVEL_TRAFFIC);
	
	if(cfg.GetBool("ignite", true))
		TF2_IgnitePlayer(client, client);
}

void BurstFirework(int client, ConfigData cfg)
{
	float pos[3];
	GetMiddle(client, pos);
	ShowEffect("mvm_pow_gold_seq_firework_mid", pos, 4.0);
	ShowEffect("mvm_tank_destroy_embers", pos, 4.0);
	ShowEffect("Explosion_ShockWave_01", pos);
	PlaySoundAt(pos, "weapons/flare_detonator_explode.wav", SNDLEVEL_GUNFIRE);
	
	float damage = cfg.GetFloat("damage");
	if(damage < 0.0)
		KillPlayer(client, true);
	else if(damage > 0.0)
		HurtSelf(client, damage);
}

void KillPlayer(int client, bool explode)
{
	ForcePlayerSuicide(client, explode);
	if(!IsPlayerAlive(client))
		return;
	
	// Some conditions and other plugins block it
	SDKHooks_TakeDamage(client, client, client, float(GetClientHealth(client)) * 10.0 + 1000.0, explode ? DMG_BLAST : DMG_GENERIC);
}

// -------------------- Bombs --------------------

void StartTether(int client, ConfigData cfg)
{
	int at = Slot(client, Power_TetherBomb);
	PrecacheModel(MODEL_BALL);
	int entity = CreateEntityByName("prop_physics_override");
	if(entity == -1)
		return;
	
	float pos[3];
	GetMiddle(client, pos);
	DispatchKeyValue(entity, "model", MODEL_BALL);
	DispatchKeyValue(entity, "spawnflags", "512");
	DispatchSpawn(entity);
	SetEntPropFloat(entity, Prop_Send, "m_flModelScale", 1.5);
	SetEntProp(entity, Prop_Send, "m_CollisionGroup", 11);	// Players walk through it
	SetEntProp(entity, Prop_Data, "m_takedamage", 2);
	SetEntProp(entity, Prop_Data, "m_iHealth", 1000000);	// Without health the game breaks it on the first hit
	TeleportEntity(entity, pos);
	SDKHook(entity, SDKHook_OnTakeDamage, TetherTakeDamage);
	
	Powers[at].Ref = EntIndexToEntRef(entity);
	Powers[at].Value = cfg.GetFloat("health", 780.0);
	AttachParticle(entity, "merasmus_tp_bits", 60.0, 0.0);
	PlaySound(entity, SOUND_FUSE);
}

Action TetherTakeDamage(int entity, int &attacker, int &inflictor, float &damage, int &damagetype)
{
	int ref = EntIndexToEntRef(entity);
	for(int client = 1; client <= MaxClients; client++)
	{
		int at = Slot(client, Power_TetherBomb);
		if(!Powers[at].Boss || Powers[at].Ref != ref)
			continue;
		
		float pos[3];
		GetEntPropVector(entity, Prop_Data, "m_vecAbsOrigin", pos);
		ShowEffect("merasmus_shoot_bits", pos, 1.0);
		
		Powers[at].Value -= damage;
		if(Powers[at].Value <= 0.0)
			RequestFrame(Frame_FreeTether, GetClientUserId(client));
		break;
	}
	
	damage = 0.0;
	return Plugin_Changed;
}

void Frame_FreeTether(int userid)
{
	int client = GetClientOfUserId(userid);
	if(client && HasPower(client, Power_TetherBomb))
		EndPower(client, Power_TetherBomb, false);
}

void RunTether(int client, int at, ConfigData cfg, float now)
{
	int entity = EntRefToEntIndex(Powers[at].Ref);
	if(entity == -1)
	{
		EndPower(client, Power_TetherBomb, false);
		return;
	}
	
	if(Powers[at].Next > now)
		return;
	
	Powers[at].Next = now + 0.1;
	
	float pos[3], bomb[3], dir[3];
	GetMiddle(client, pos);
	GetEntPropVector(entity, Prop_Data, "m_vecAbsOrigin", bomb);
	TE_SetupBeamPoints(pos, bomb, LaserSprite, 0, 0, 0, 0.12, 2.0, 2.0, 0, 0.0, {80, 255, 80, 255}, 0);
	TE_SendToAll();
	
	if(GetVectorDistance(pos, bomb) <= cfg.GetFloat("range", 128.0) || GetEntityMoveType(client) == MOVETYPE_NONE)
		return;
	
	SubtractVectors(bomb, pos, dir);
	NormalizeVector(dir, dir);
	ScaleVector(dir, cfg.GetFloat("pull", 300.0));
	if((GetEntityFlags(client) & FL_ONGROUND) && dir[2] < 260.0)
		dir[2] = 260.0;	// Enough to leave the ground
	
	TeleportEntity(client, NULL_VECTOR, NULL_VECTOR, dir);
}

void EndTether(int client, int ref, bool explode)
{
	int entity = EntRefToEntIndex(ref);
	if(entity == -1)
		return;
	
	float pos[3];
	GetEntPropVector(entity, Prop_Data, "m_vecAbsOrigin", pos);
	StopSound(entity, SNDCHAN_AUTO, SOUND_FUSE);
	RemoveEntity(entity);
	
	if(!explode)
	{
		ShowEffect("merasmus_spawn_fog", pos, 1.0);
		return;
	}
	
	ShowExplosion(pos);
	KillPlayer(client, true);
}

void ShowExplosion(const float pos[3])
{
	ShowEffect("rd_robot_explosion", pos);
	ShowEffect("rd_robot_explosion_shockwave", pos);
	PlaySoundAt(pos, "weapons/explode3.wav", SNDLEVEL_GUNFIRE);
}

void SetThirdPerson(int client, bool enable)
{
	SetVariantInt(enable ? 1 : 0);
	AcceptEntityInput(client, "SetForcedTauntCam");
}

void StartHeadBomb(int client)
{
	int at = Slot(client, Power_HeadBomb);
	Powers[at].Next = GetGameTime() + 0.75;
	
	PrecacheModel(MODEL_HEADBOMB);
	int entity = CreateEntityByName("prop_dynamic_override");
	if(entity != -1)
	{
		float pos[3];
		GetClientEyePosition(client, pos);
		DispatchKeyValue(entity, "model", MODEL_HEADBOMB);
		DispatchKeyValue(entity, "solid", "0");
		TeleportEntity(entity, pos);
		DispatchSpawn(entity);
		SetVariantString("!activator");
		AcceptEntityInput(entity, "SetParent", client);
		
		static const char Points[][] = {"head", "eyes"};
		for(int i; i < sizeof(Points); i++)
		{
			if(LookupEntityAttachment(client, Points[i]))
			{
				SetVariantString(Points[i]);
				AcceptEntityInput(entity, "SetParentAttachment", client);
				break;
			}
		}
		Powers[at].Ref = EntIndexToEntRef(entity);
	}
	
	SetThirdPerson(client, true);
	PlaySound(client, SOUND_FUSE);
}

void RunHeadBomb(int client, int at, float now)
{
	float left = Powers[at].Until - now;
	if(Powers[at].Next <= now)
	{
		Powers[at].Next = now + (left > 3.0 ? 0.75 : 0.35);
		PlaySound(client, "buttons/button17.wav", _, left > 3.0 ? SNDPITCH_NORMAL : 120);
		SetThirdPerson(client, true);	// Something else can turn it off
	}
	
	if(!Powers[at].Count && left <= 1.0)
	{
		Powers[at].Count = 1;
		PlaySound(client, "weapons/cguard/charging.wav");
	}
}

void EndHeadBomb(int client, int ref, ConfigData cfg)
{
	RemoveRef(ref);
	StopSound(client, SNDCHAN_AUTO, SOUND_FUSE);
	SetThirdPerson(client, false);
	if(!cfg)
		return;
	
	float pos[3];
	GetMiddle(client, pos);
	bool ignite = cfg.GetBool("ignite", false);
	if(ignite)
	{
		ShowEffect("bombinomicon_burningdebris", pos);
		PlaySoundAt(pos, "misc/halloween/spell_fireball_impact.wav", SNDLEVEL_GUNFIRE);
	}
	else
	{
		ShowExplosion(pos);
	}
	
	float damage = cfg.GetFloat("damage", 270.0);
	int players[MAXTF2PLAYERS];
	int count = GetEnemies(client, pos, cfg.GetFloat("radius", 512.0), players, true);
	for(int i; i < count; i++)
	{
		if(ignite)
			TF2_IgnitePlayer(players[i], client);
		
		if(damage > 0.0)
			Hurt(players[i], client, damage, DMG_BLAST);
	}
	
	if(ignite)
		TF2_IgnitePlayer(client, client);
	
	if(cfg.GetBool("kill", true))
		KillPlayer(client, true);
}

// -------------------- Dying twice --------------------

void PlayDead(int client, int at, ConfigData cfg)
{
	Powers[at].Count = 1;
	Powers[at].Next = GetGameTime() + cfg.GetFloat("delay", 3.0);
	if(!Powers[at].Value)
		Powers[at].Value = cfg.GetFloat("health", 0.8);
	
	SetEntityHealth(client, 1);
	
	int entity = CreateEntityByName("tf_ragdoll");
	if(entity != -1)
	{
		float pos[3], vel[3];
		GetClientAbsOrigin(client, pos);
		GetEntPropVector(client, Prop_Data, "m_vecAbsVelocity", vel);
		TeleportEntity(entity, pos);
		SetEntPropVector(entity, Prop_Send, "m_vecRagdollOrigin", pos);
		SetEntPropVector(entity, Prop_Send, "m_vecRagdollVelocity", vel);
		if(HasEntProp(entity, Prop_Send, "m_iPlayerIndex"))
			SetEntProp(entity, Prop_Send, "m_iPlayerIndex", client);
		else
			SetEntPropEnt(entity, Prop_Send, "m_hPlayer", client);
		
		SetEntProp(entity, Prop_Send, "m_iTeam", GetClientTeam(client));
		SetEntProp(entity, Prop_Send, "m_iClass", view_as<int>(TF2_GetPlayerClass(client)));
		DispatchSpawn(entity);
		Powers[at].Ref = EntIndexToEntRef(entity);
	}
	
	TF2_RemoveCondition(client, TFCond_OnFire);
	TF2_RemoveCondition(client, TFCond_Bleeding);
	TF2_RemoveCondition(client, TFCond_Taunting);
	SetEntityMoveType(client, MOVETYPE_NONE);
	SetThirdPerson(client, true);
	StayDown(client);
}

void StayDown(int client)
{
	SetAlpha(client, 0);
	SetEntityMoveType(client, MOVETYPE_NONE);
	SetEntProp(client, Prop_Data, "m_takedamage", 0);
	SetEntPropFloat(client, Prop_Send, "m_flNextAttack", GetGameTime() + 0.5);
	if(!TF2_IsPlayerInCondition(client, TFCond_DisguisedAsDispenser))
		TF2_AddCondition(client, TFCond_DisguisedAsDispenser);	// Sentry guns leave them alone
}

void TryComeBack(int client, int at)
{
	AbilityData cfg = PowerConfig(client, Power_SecondLife);
	PowerState state;
	state = Powers[at];
	
	float next = Powers[at].Value * (cfg ? cfg.GetFloat("less", 0.75) : 0.75);
	Powers[at].Value = next < 0.1 ? 0.1 : next;
	Powers[at].Count = 0;
	Powers[at].Ref = INVALID_ENT_REFERENCE;
	ComeBack(client, state, cfg);
}

void ComeBack(int client, PowerState state, ConfigData cfg)
{
	RemoveRef(state.Ref);
	SetEntProp(client, Prop_Data, "m_takedamage", 2);
	ShowAgain(client);
	SetThirdPerson(client, false);
	TF2_RemoveCondition(client, TFCond_DisguisedAsDispenser);
	SetEntPropFloat(client, Prop_Send, "m_flNextAttack", GetGameTime());
	if(!IsPlayerAlive(client))
		return;
	
	SetEntityMoveType(client, MOVETYPE_WALK);
	int health = RoundToCeil(float(GetMaxHealth(client)) * state.Value);
	SetEntityHealth(client, health < 1 ? 1 : health);
	TF2Tools_AddCondition(client, TFCond_UberchargedCanteen, cfg ? cfg.GetFloat("uber", 2.0) : 2.0, client);
	PlaySound(client, "mvm/mvm_revive.wav");
	AttachParticle(client, "utaunt_elebound_yellow_parent", 1.5, 0.0);
}

// -------------------- Weapons --------------------

void UseWeapon(int client, int weapon)
{
	char classname[64];
	if(weapon > MaxClients && GetEntityClassname(weapon, classname, sizeof(classname)))
		FakeClientCommandEx(client, "use %s", classname);
}

// Primary, secondary, melee and around again
void NextWeapon(int client)
{
	int active = GetEntPropEnt(client, Prop_Send, "m_hActiveWeapon");
	int now = -1;
	for(int slot; slot < 3; slot++)
	{
		if(active > MaxClients && GetPlayerWeaponSlot(client, slot) == active)
			now = slot;
	}
	
	for(int i = 1; i < 3; i++)
	{
		int weapon = GetPlayerWeaponSlot(client, (now + i + 3) % 3);
		if(weapon > MaxClients && weapon != active)
		{
			UseWeapon(client, weapon);
			return;
		}
	}
}

void StartCases(int client, ConfigData cfg)
{
	PrecacheModel(MODEL_CASE);
	
	float eyes[3], ang[3];
	GetClientEyePosition(client, eyes);
	GetClientEyeAngles(client, ang);
	
	for(int slot; slot < CASES; slot++)
	{
		CaseClosed[client][slot] = false;
		CaseRef[client][slot] = INVALID_ENT_REFERENCE;
		CaseWeapon[client][slot] = INVALID_ENT_REFERENCE;
		int weapon = GetPlayerWeaponSlot(client, slot);
		if(weapon == -1)
			continue;
		
		CaseClosed[client][slot] = true;
		CaseWeapon[client][slot] = EntIndexToEntRef(weapon);
		RemovePlayerItem(client, weapon);
		LookHolstered(client, weapon);
		
		int entity = CreateEntityByName("prop_physics_override");
		if(entity == -1)
			continue;
		
		float vel[3], turn[3];
		turn[0] = -10.0;
		turn[1] = ang[1] + GetRandomFloat(-20.0, 20.0);
		GetAngleVectors(turn, vel, NULL_VECTOR, NULL_VECTOR);
		ScaleVector(vel, cfg.GetFloat("speed", 2000.0) * GetRandomFloat(0.5, 1.0));
		
		DispatchKeyValue(entity, "model", MODEL_CASE);
		DispatchKeyValue(entity, "spawnflags", "512");
		DispatchSpawn(entity);
		SetEntProp(entity, Prop_Send, "m_nSkin", GetClientTeam(client) - 2);
		SetEntProp(entity, Prop_Send, "m_CollisionGroup", 11);	// Players walk through it
		SetEntProp(entity, Prop_Data, "m_takedamage", 2);
		SetEntProp(entity, Prop_Data, "m_iHealth", cfg.GetInt("health", 100));
		SetEntPropEnt(entity, Prop_Send, "m_hOwnerEntity", client);
		TeleportEntity(entity, eyes, turn, vel);
		SetEntPropEnt(entity, Prop_Send, "m_hOwnerEntity", -1);	// Or the player can't hit it
		SDKHook(entity, SDKHook_OnTakeDamage, CaseTakeDamage);
		CaseRef[client][slot] = EntIndexToEntRef(entity);
	}
	
	CaseClass[client] = TF2_GetPlayerClass(client);
	UseWeapon(client, GetPlayerWeaponSlot(client, TFWeaponSlot_Melee));
}

// The game draws a weapon without an owner on the player who had it, also a hidden one.
// So for other players it stays a weapon that they carry and don't hold
void LookHolstered(int client, int weapon)
{
	SetEntPropEnt(weapon, Prop_Send, "m_hOwner", client);
	SetEntProp(weapon, Prop_Send, "m_iState", 1);	// WEAPON_IS_CARRIED_BY_PLAYER
	SetEdictFlags(weapon, (GetEdictFlags(weapon) & ~FL_EDICT_DONTSEND)|FL_EDICT_ALWAYS);
}

// Shows the player where the cases are
void RunCases(int client, int at, float now)
{
	if(Powers[at].Next > now)
		return;
	
	Powers[at].Next = now + 0.5;
	bool any;
	for(int slot; slot < CASES; slot++)
	{
		if(!CaseClosed[client][slot])
			continue;
		
		int entity = EntRefToEntIndex(CaseRef[client][slot]);
		if(entity == -1)	// Fell out of the map
		{
			OpenCase(client, slot, false);
			continue;
		}
		
		any = true;
		float pos[3];
		GetEntPropVector(entity, Prop_Data, "m_vecAbsOrigin", pos);
		pos[2] += 5.0;
		TE_SetupBeamRingPoint(pos, 10.0, 120.0, LaserSprite, HaloSprite, 0, 10, 0.5, 5.0, 0.0, {255, 255, 255, 200}, 10, 0);
		TE_SendToClient(client);
	}
	
	if(!any)
		EndPower(client, Power_WeaponCases, true);
}

Action CaseTakeDamage(int entity, int &attacker, int &inflictor, float &damage, int &damagetype)
{
	int ref = EntIndexToEntRef(entity);
	for(int client = 1; client <= MaxClients; client++)
	{
		if(!HasPower(client, Power_WeaponCases))
			continue;
		
		for(int slot; slot < CASES; slot++)
		{
			if(!CaseClosed[client][slot] || CaseRef[client][slot] != ref)
				continue;
			
			if(attacker > 0 && attacker <= MaxClients && GetClientTeam(attacker) == GetClientTeam(client))
			{
				int health = GetEntProp(entity, Prop_Data, "m_iHealth") - RoundToNearest(damage);
				SetEntProp(entity, Prop_Data, "m_iHealth", health < 1 ? 1 : health);
				if(health < 1)
				{
					DataPack pack = new DataPack();
					pack.WriteCell(GetClientUserId(client));
					pack.WriteCell(slot);
					RequestFrame(Frame_OpenCase, pack);
				}
			}
			damage = 0.0;
			return Plugin_Changed;
		}
	}
	
	damage = 0.0;
	return Plugin_Changed;
}

void Frame_OpenCase(DataPack pack)
{
	pack.Reset();
	int client = GetClientOfUserId(pack.ReadCell());
	int slot = pack.ReadCell();
	delete pack;
	
	if(!client || !HasPower(client, Power_WeaponCases) || !CaseClosed[client][slot])
		return;
	
	AbilityData cfg = PowerConfig(client, Power_WeaponCases);
	OpenCase(client, slot, cfg && cfg.GetBool("heal", true));
}

void OpenCase(int client, int slot, bool heal)
{
	int entity = EntRefToEntIndex(CaseRef[client][slot]);
	if(entity > MaxClients)
	{
		float pos[3];
		GetEntPropVector(entity, Prop_Data, "m_vecAbsOrigin", pos);
		ShowEffect("mvm_pow_gold_seq_firework_mid", pos);
		PlaySoundAt(pos, "ui/itemcrate_smash_ultrarare_short.wav");
		RemoveEntity(entity);
	}
	
	CaseRef[client][slot] = INVALID_ENT_REFERENCE;
	GiveWeaponBack(client, slot);
	
	if(heal && IsPlayerAlive(client))
	{
		if(GetClientHealth(client) < GetMaxHealth(client))
			SetEntityHealth(client, GetMaxHealth(client));
		
		GivePlayerAmmo(client, 999, slot + 1, true);
	}
}

// The same weapon as before, so also one from an ability
void GiveWeaponBack(int client, int slot)
{
	CaseClosed[client][slot] = false;
	int weapon = EntRefToEntIndex(CaseWeapon[client][slot]);
	CaseWeapon[client][slot] = INVALID_ENT_REFERENCE;
	if(weapon <= MaxClients)
		return;
	
	SetEntPropEnt(weapon, Prop_Send, "m_hOwner", -1);	// As RemovePlayerItem left it
	
	// They got other weapons in the meantime
	if(!IsPlayerAlive(client) || TF2_GetPlayerClass(client) != CaseClass[client] || GetPlayerWeaponSlot(client, slot) != -1)
	{
		RemoveEntity(weapon);
		return;
	}
	
	ShowEntityAgain(weapon);	// Packed while they were invisible. A power that still hides them does it again
	EquipPlayerWeapon(client, weapon);
}

void EndCases(int client, bool natural)
{
	for(int slot; slot < CASES; slot++)
	{
		RemoveRef(CaseRef[client][slot]);
		CaseRef[client][slot] = INVALID_ENT_REFERENCE;
		if(CaseClosed[client][slot])
			GiveWeaponBack(client, slot);
	}
	
	if(natural && IsPlayerAlive(client))
		PlaySound(client, "items/regenerate.wav");
}

int GetReserve(int client, int weapon, int &type)
{
	type = GetEntProp(weapon, Prop_Send, "m_iPrimaryAmmoType");
	return type < 0 ? -1 : GetEntProp(client, Prop_Data, "m_iAmmo", _, type);
}

void StartEndlessAmmo(int client)
{
	for(int slot; slot < 3; slot++)
	{
		AmmoWeapon[client][slot] = INVALID_ENT_REFERENCE;
	}
}

void RunEndlessAmmo(int client, ConfigData cfg)
{
	bool reload = cfg.GetBool("reload", false);
	for(int slot; slot < 3; slot++)
	{
		int weapon = GetPlayerWeaponSlot(client, slot);
		if(weapon <= MaxClients)
			continue;
		
		int type;
		int clip = GetEntProp(weapon, Prop_Send, "m_iClip1");
		int left = GetReserve(client, weapon, type);
		if(EntRefToEntIndex(AmmoWeapon[client][slot]) != weapon)
		{
			AmmoWeapon[client][slot] = EntIndexToEntRef(weapon);
			
			// With too little left they could never fire, or never airblast
			if(type >= 0)
			{
				GivePlayerAmmo(client, 999, type, true);
				left = GetReserve(client, weapon, type);
			}
			
			AmmoClip[client][slot] = clip;
			AmmoLeft[client][slot] = left;
			if(clip == 0)	// Nothing loaded would stay nothing
			{
				AmmoClip[client][slot] = 1;
			}
		}
		
		// More than before means that it was filled up
		if(clip > AmmoClip[client][slot])
			AmmoClip[client][slot] = clip;
		else if(!reload && clip >= 0 && clip < AmmoClip[client][slot])
			SetEntProp(weapon, Prop_Send, "m_iClip1", AmmoClip[client][slot]);
		
		if(left > AmmoLeft[client][slot])
			AmmoLeft[client][slot] = left;
		else if(left >= 0 && left < AmmoLeft[client][slot])
			SetEntProp(client, Prop_Data, "m_iAmmo", AmmoLeft[client][slot], _, type);
		
		if(!reload && HasEntProp(weapon, Prop_Send, "m_flEnergy") && GetEntPropFloat(weapon, Prop_Send, "m_flEnergy") < 20.0)
			SetEntPropFloat(weapon, Prop_Send, "m_flEnergy", 20.0);
	}
}

void MultiplyAmmo(int client, float clips, float reserve)
{
	bool done[32];
	for(int slot; slot < 3; slot++)
	{
		int weapon = GetPlayerWeaponSlot(client, slot);
		if(weapon <= MaxClients)
			continue;
		
		int clip = GetEntProp(weapon, Prop_Send, "m_iClip1");
		if(clip > 0)
		{
			clip = RoundToNearest(float(clip) * clips);
			SetEntProp(weapon, Prop_Send, "m_iClip1", clip > 255 ? 255 : clip);	// More doesn't reach the player's screen
		}
		
		// Two weapons can use the same ammo
		int type;
		int left = GetReserve(client, weapon, type);
		if(left > 0 && type < sizeof(done) && !done[type])
		{
			done[type] = true;
			SetEntProp(client, Prop_Data, "m_iAmmo", RoundToNearest(float(left) * reserve), _, type);
		}
	}
}

void SetThrowables(int client, int amount)
{
	static const char Kinds[][] = {"tf_weapon_bat_wood", "tf_weapon_bat_giftwrap", "tf_weapon_cleaver", "tf_weapon_jar", "tf_weapon_lunchbox"};
	for(int slot; slot < 3; slot++)
	{
		int weapon = GetPlayerWeaponSlot(client, slot);
		char classname[64];
		if(weapon <= MaxClients || !GetEntityClassname(weapon, classname, sizeof(classname)))
			continue;
		
		for(int i; i < sizeof(Kinds); i++)
		{
			if(StrContains(classname, Kinds[i]) != 0)
				continue;
			
			int type;
			GetReserve(client, weapon, type);
			if(type >= 0)
				SetEntProp(client, Prop_Data, "m_iAmmo", amount, _, type);
			
			break;
		}
	}
}

void FillMeters(int client, ConfigData cfg)
{
	if(cfg.GetBool("uber", true))
	{
		int medigun = GetPlayerWeaponSlot(client, TFWeaponSlot_Secondary);
		if(medigun > MaxClients && HasEntProp(medigun, Prop_Send, "m_flChargeLevel"))
			SetEntPropFloat(medigun, Prop_Send, "m_flChargeLevel", 1.0);
	}
	
	if(cfg.GetBool("cloak", true) && TF2_GetPlayerClass(client) == TFClass_Spy)
		SetEntPropFloat(client, Prop_Send, "m_flCloakMeter", 100.0);
	
	if(cfg.GetBool("charge", true))
	{
		int weapon = GetEntPropEnt(client, Prop_Send, "m_hActiveWeapon");
		if(weapon > MaxClients)
		{
			if(HasEntProp(weapon, Prop_Send, "m_flChargedDamage"))
			{
				if(TF2_IsPlayerInCondition(client, TFCond_Zoomed))
					SetEntPropFloat(weapon, Prop_Send, "m_flChargedDamage", 150.0);
			}
			else
			{
				char classname[64];
				GetEntityClassname(weapon, classname, sizeof(classname));
				if(StrEqual(classname, "tf_weapon_compound_bow") && GetEntPropFloat(weapon, Prop_Send, "m_flChargeBeginTime") > 0.0)
					SetEntPropFloat(weapon, Prop_Send, "m_flChargeBeginTime", GetGameTime() - 1.0);
			}
		}
	}
}

// -------------------- Projectiles --------------------

public void OnEntityCreated(int entity, const char[] classname)
{
	if(entity > MaxClients && !StrContains(classname, "tf_projectile_") && StrContains(classname, "tf_projectile_spell") != 0)
		RequestFrame(Frame_NewShot, EntIndexToEntRef(entity));
}

void Frame_NewShot(int ref)
{
	int entity = EntRefToEntIndex(ref);
	if(entity == -1 || !HasEntProp(entity, Prop_Send, "m_hOwnerEntity") || Shots.FindValue(ref, Shot::Ref) != -1)
		return;
	
	int client = GetEntPropEnt(entity, Prop_Send, "m_hOwnerEntity");
	if(client < 1 || client > MaxClients || !PowerCount[client])
		return;
	
	bool homing = HasPower(client, Power_Homing) || HasPower(client, Power_Traitor);
	char classname[64];
	GetEntityClassname(entity, classname, sizeof(classname));
	bool heavy = HasPower(client, Power_Heavy) && StrEqual(classname, "tf_projectile_rocket");
	if(homing || heavy)
	{
		Shot shot;
		shot.Ref = ref;
		shot.User = GetClientUserId(client);
		shot.At = GetGameTime();
		Shots.PushArray(shot);
	}
	
	if(HasPower(client, Power_Explosive) && (StrEqual(classname, "tf_projectile_arrow") || StrEqual(classname, "tf_projectile_healing_bolt")))
		SDKHook(entity, SDKHook_StartTouch, ExplosiveTouch);
}

void RunShots()
{
	float now = GetGameTime();
	for(int i = Shots.Length - 1; i >= 0; i--)
	{
		Shot shot;
		Shots.GetArray(i, shot);
		int entity = EntRefToEntIndex(shot.Ref);
		int client = GetClientOfUserId(shot.User);
		if(entity == -1 || !client)
		{
			Shots.Erase(i);
			continue;
		}
		
		// A Pyro who airblasts it becomes the owner, and it turns to their enemies from then on
		int owner = GetShotOwner(entity);
		if(!owner)
			owner = client;
		
		if(shot.Turn > 0.0)
		{
			TurnShot(entity, owner, shot.Turn, owner == client ? GetClientOfUserId(shot.Target) : 0);
			continue;
		}
		
		AbilityData cfg;
		if(owner == client && HasPower(client, Power_Traitor) && (cfg = PowerConfig(client, Power_Traitor)) && now - shot.At >= cfg.GetFloat("delay", 1.0))
		{
			Shots.Erase(i);
			TurnAgainst(entity, client, cfg.GetFloat("speed", 600.0), cfg.GetFloat("turn", 360.0));
			continue;
		}
		
		if(HasPower(client, Power_Homing) && (cfg = PowerConfig(client, Power_Homing)) && now - shot.At >= cfg.GetFloat("delay", 0.2))
		{
			if(TurnShot(entity, owner, cfg.GetFloat("turn", 720.0), 0) && !shot.Following)
			{
				shot.Following = true;
				Shots.SetArray(i, shot);
				
				float vel[3];
				GetEntPropVector(entity, Prop_Data, "m_vecAbsVelocity", vel);
				ScaleVector(vel, cfg.GetFloat("speed", 0.5));
				TeleportEntity(entity, NULL_VECTOR, NULL_VECTOR, vel);
			}
		}
		
		if(HasPower(client, Power_Heavy) && (cfg = PowerConfig(client, Power_Heavy)))
		{
			float vel[3], ang[3];
			GetEntPropVector(entity, Prop_Data, "m_vecAbsVelocity", vel);
			vel[2] -= 800.0 * GetTickInterval();
			GetVectorAngles(vel, ang);
			TeleportEntity(entity, NULL_VECTOR, ang, vel);
		}
	}
}

int GetShotOwner(int entity)
{
	int owner = GetEntPropEnt(entity, Prop_Send, HasEntProp(entity, Prop_Send, "m_hThrower") ? "m_hThrower" : "m_hOwnerEntity");
	return (owner > 0 && owner <= MaxClients && IsClientInGame(owner)) ? owner : 0;
}

// Turns a projectile towards one player, or the closest enemy it can see
bool TurnShot(int entity, int client, float turn, int only)
{
	float pos[3], at[3], vel[3], want[3];
	GetEntPropVector(entity, Prop_Data, "m_vecAbsOrigin", pos);
	GetEntPropVector(entity, Prop_Data, "m_vecAbsVelocity", vel);
	float speed = NormalizeVector(vel, vel);
	if(speed < 1.0)
		return false;	// Stuck in something
	
	float nearest = NO_LIMIT;
	int players[MAXTF2PLAYERS];
	int count;
	if(only)
	{
		if(IsPlayerAlive(only))
			players[count++] = only;
	}
	else
	{
		count = GetEnemies(client, pos, NO_LIMIT, players, true);
	}
	
	for(int i; i < count; i++)
	{
		if(!only && TF2_IsPlayerInCondition(players[i], TFCond_Cloaked))
			continue;
		
		GetMiddle(players[i], at);
		float distance = GetVectorDistance(pos, at);
		if(distance < nearest)
		{
			nearest = distance;
			SubtractVectors(at, pos, want);
		}
	}
	
	if(nearest == NO_LIMIT)
		return false;
	
	NormalizeVector(want, want);
	float dot = GetVectorDotProduct(vel, want);
	float angle = RadToDeg(ArcCosine(dot > 1.0 ? 1.0 : (dot < -1.0 ? -1.0 : dot)));
	float most = turn * GetTickInterval();
	if(angle > most)
	{
		// The part of "want" that is at a right angle to where it goes now
		float side[3];
		for(int i; i < 3; i++)
		{
			side[i] = want[i] - vel[i] * dot;
		}
		
		if(NormalizeVector(side, side) < 0.001)
		{
			// Straight behind, so any side is fine
			side[0] = -vel[1];
			side[1] = vel[0];
			side[2] = 0.0;
			if(NormalizeVector(side, side) < 0.001)
				side[0] = 1.0;
		}
		
		float cosine = Cosine(DegToRad(most));
		float sine = Sine(DegToRad(most));
		for(int i; i < 3; i++)
		{
			want[i] = vel[i] * cosine + side[i] * sine;
		}
	}
	
	float ang[3];
	GetVectorAngles(want, ang);
	ScaleVector(want, speed);
	TeleportEntity(entity, NULL_VECTOR, ang, want);
	return true;
}

void TurnAgainst(int entity, int client, float speed, float turn)
{
	float pos[3], vel[3], ang[3];
	GetEntPropVector(entity, Prop_Data, "m_vecAbsOrigin", pos);
	RemoveEntity(entity);
	ShowEffect("halloween_ghost_flash", pos);
	PlaySoundAt(pos, "misc/halloween/merasmus_disappear.wav");
	if(!IsPlayerAlive(client))
		return;
	
	// It has to belong to the other team, or it can't hurt the player
	int players[MAXTF2PLAYERS];
	int count = GetEnemies(client, pos, NO_LIMIT, players);
	int fireball = count ? CreateEntityByName("tf_projectile_spellfireball") : -1;
	if(fireball == -1)
		return;
	
	int owner = players[GetURandomInt() % count];
	int team = GetClientTeam(owner);
	SetEntPropEnt(fireball, Prop_Send, "m_hOwnerEntity", owner);
	SetEntProp(fireball, Prop_Send, "m_iTeamNum", team);
	SetEntProp(fireball, Prop_Send, "m_nSkin", team - 2);
	
	GetMiddle(client, vel);
	SubtractVectors(vel, pos, vel);
	NormalizeVector(vel, vel);
	GetVectorAngles(vel, ang);
	ScaleVector(vel, speed);
	TeleportEntity(fireball, pos, ang);
	DispatchSpawn(fireball);
	TeleportEntity(fireball, NULL_VECTOR, NULL_VECTOR, vel);
	
	Shot shot;
	shot.Ref = EntIndexToEntRef(fireball);
	shot.User = GetClientUserId(owner);
	shot.At = GetGameTime();
	shot.Turn = turn > 0.0 ? turn : 0.01;
	shot.Target = GetClientUserId(client);
	Shots.PushArray(shot);
}

bool IsSolid(int entity)
{
	if(entity <= MaxClients)
		return true;
	
	return !HasEntProp(entity, Prop_Send, "m_usSolidFlags") || !(GetEntProp(entity, Prop_Send, "m_usSolidFlags") & 12);	// Not solid, or a trigger
}

Action ExplosiveTouch(int entity, int other)
{
	int client = GetEntPropEnt(entity, Prop_Send, "m_hOwnerEntity");
	if(client < 1 || client > MaxClients || other == client || !IsSolid(other))
		return Plugin_Continue;
	
	AbilityData cfg = HasPower(client, Power_Explosive) ? PowerConfig(client, Power_Explosive) : null;
	SDKUnhook(entity, SDKHook_StartTouch, ExplosiveTouch);
	if(!cfg)
		return Plugin_Continue;
	
	float pos[3];
	GetEntPropVector(entity, Prop_Data, "m_vecAbsOrigin", pos);
	ShowEffect("ExplosionCore_MidAir", pos);
	PlaySoundAt(pos, "weapons/explode3.wav", SNDLEVEL_TRAFFIC);
	
	float damage = cfg.GetFloat("damage", 100.0);
	float force = cfg.GetFloat("force", 100.0);
	int players[MAXTF2PLAYERS];
	int count = GetEnemies(client, pos, cfg.GetFloat("radius", 80.0) + 45.0, players, true);	// To the middle of the player
	for(int i; i < count; i++)
	{
		Hurt(players[i], client, damage, DMG_BLAST);
		if(force > 0.0 && IsPlayerAlive(players[i]))
		{
			float at[3], vel[3];
			GetMiddle(players[i], at);
			SubtractVectors(at, pos, at);
			NormalizeVector(at, at);
			ScaleVector(at, force);
			GetEntPropVector(players[i], Prop_Data, "m_vecAbsVelocity", vel);
			AddVectors(vel, at, vel);
			TeleportEntity(players[i], NULL_VECTOR, NULL_VECTOR, vel);
		}
	}
	return Plugin_Continue;
}

// -------------------- Attacks at once --------------------

void StartAmbush(int client, ConfigData cfg)
{
	float pos[3];
	GetClientAbsOrigin(client, pos);
	TR_TraceRayFilter(pos, view_as<float>({90.0, 0.0, 0.0}), MASK_PLAYERSOLID_BRUSHONLY, RayType_Infinite, TraceRay_NoPlayers);
	TR_GetEndPosition(pos);
	
	ShowEffect("waterfall_bottomsplash", pos);
	PlaySound(client, "passtime/whistle.wav");
	
	DataPack pack;
	CreateDataTimer(cfg.GetFloat("delay", 1.0), Timer_Ambush, pack, TIMER_FLAG_NO_MAPCHANGE);
	pack.WriteCell(GetClientUserId(client));
	pack.WriteFloatArray(pos, sizeof(pos));
	pack.WriteFloat(cfg.GetFloat("radius", 100.0));
	pack.WriteFloat(cfg.GetFloat("damage", 150.0));
	pack.WriteFloat(cfg.GetFloat("self damage", 150.0));
}

Action Timer_Ambush(Handle timer, DataPack pack)
{
	static const char Growls[][] = {"ambient_mp3/lair/crocs_growl1.mp3", "ambient_mp3/lair/crocs_growl2.mp3", "ambient_mp3/lair/crocs_growl3.mp3", "ambient_mp3/lair/crocs_growl4.mp3", "ambient_mp3/lair/crocs_growl5.mp3"};
	
	pack.Reset();
	int client = GetClientOfUserId(pack.ReadCell());
	if(!client)
		return Plugin_Continue;
	
	float pos[3], at[3];
	pack.ReadFloatArray(pos, sizeof(pos));
	float radius = pack.ReadFloat();
	float damage = pack.ReadFloat();
	float self = pack.ReadFloat();
	
	PrecacheModel(MODEL_CROCODILE);
	int entity = CreateEntityByName("prop_dynamic_override");
	if(entity != -1)
	{
		float ang[3];
		ang[1] = GetRandomFloat(-180.0, 180.0);
		DispatchKeyValue(entity, "model", MODEL_CROCODILE);
		DispatchKeyValue(entity, "solid", "0");
		TeleportEntity(entity, pos, ang);
		DispatchSpawn(entity);
		SetEntPropFloat(entity, Prop_Send, "m_flModelScale", 2.0);
		SetVariantString("attack");
		AcceptEntityInput(entity, "SetAnimation");
		RemoveLater(entity, 1.0);
	}
	ShowEffect("waterfall_bottomsplash", pos);
	PlaySoundAt(pos, Growls[GetURandomInt() % sizeof(Growls)], SNDLEVEL_TRAFFIC);
	
	int players[MAXTF2PLAYERS];
	int count = GetEnemies(client, pos, radius + 45.0, players);
	for(int i; i < count; i++)
	{
		Hurt(players[i], client, damage, DMG_CLUB);
	}
	
	if(IsPlayerAlive(client))
	{
		GetClientAbsOrigin(client, at);
		if(GetVectorDistance(pos, at) <= radius)
			HurtSelf(client, self);
	}
	return Plugin_Continue;
}

void StartPumpkins(int client, ConfigData cfg)
{
	float start[3], ang[3], dir[3], pos[3];
	GetClientAbsOrigin(client, start);
	start[2] += 30.0;
	GetClientEyeAngles(client, ang);
	ang[0] = 0.0;
	ang[2] = 0.0;
	GetAngleVectors(ang, dir, NULL_VECTOR, NULL_VECTOR);
	
	float space = cfg.GetFloat("space", 100.0);
	float interval = cfg.GetFloat("interval", 0.25);
	int count = cfg.GetInt("count", 5);
	for(int i = 1; i <= count; i++)
	{
		for(int a; a < 3; a++)
		{
			pos[a] = start[a] + dir[a] * space;
		}
		if(!CanSee(start, pos))
			break;
		
		start = pos;
		
		TR_TraceRayFilter(pos, view_as<float>({90.0, 0.0, 0.0}), MASK_PLAYERSOLID_BRUSHONLY, RayType_Infinite, TraceRay_NoPlayers);
		TR_GetEndPosition(pos);
		start[2] = pos[2] + 30.0;
		
		DataPack pack;
		CreateDataTimer(Least(interval * float(i)), Timer_Pumpkin, pack, TIMER_FLAG_NO_MAPCHANGE);
		pack.WriteCell(GetClientUserId(client));
		pack.WriteFloatArray(pos, sizeof(pos));
		pack.WriteFloat(cfg.GetFloat("fuse", 1.0));
		pack.WriteFloat(cfg.GetFloat("damage", 80.0));
		pack.WriteFloat(cfg.GetFloat("radius", 150.0));
	}
}

Action Timer_Pumpkin(Handle timer, DataPack pack)
{
	pack.Reset();
	int user = pack.ReadCell();
	if(!GetClientOfUserId(user))
		return Plugin_Continue;
	
	float pos[3];
	pack.ReadFloatArray(pos, sizeof(pos));
	float fuse = pack.ReadFloat();
	float damage = pack.ReadFloat();
	float radius = pack.ReadFloat();
	
	PrecacheModel(MODEL_PUMPKIN);
	int entity = CreateEntityByName("prop_dynamic_override");
	if(entity == -1)
		return Plugin_Continue;
	
	float ang[3];
	ang[1] = GetRandomFloat(-180.0, 180.0);
	DispatchKeyValue(entity, "model", MODEL_PUMPKIN);
	DispatchKeyValue(entity, "solid", "0");
	TeleportEntity(entity, pos, ang);
	DispatchSpawn(entity);
	ShowEffect("ghost_appearation", pos, 1.0);
	PlaySoundAt(pos, "misc/halloween/spell_bat_cast.wav");
	
	DataPack next;
	CreateDataTimer(Least(fuse), Timer_PumpkinBurst, next, TIMER_FLAG_NO_MAPCHANGE);
	next.WriteCell(user);
	next.WriteCell(EntIndexToEntRef(entity));
	next.WriteFloat(damage);
	next.WriteFloat(radius);
	return Plugin_Continue;
}

Action Timer_PumpkinBurst(Handle timer, DataPack pack)
{
	pack.Reset();
	int client = GetClientOfUserId(pack.ReadCell());
	int entity = EntRefToEntIndex(pack.ReadCell());
	if(entity == -1)
		return Plugin_Continue;
	
	float pos[3];
	GetEntPropVector(entity, Prop_Data, "m_vecAbsOrigin", pos);
	RemoveEntity(entity);
	pos[2] += 20.0;
	ShowEffect("pumpkin_explode", pos);
	PlaySoundAt(pos, "items/pumpkin_explode1.wav", SNDLEVEL_TRAFFIC);
	if(!client)
		return Plugin_Continue;
	
	float damage = pack.ReadFloat();
	int players[MAXTF2PLAYERS];
	int count = GetEnemies(client, pos, pack.ReadFloat(), players, true);
	for(int i; i < count; i++)
	{
		Hurt(players[i], client, damage, DMG_BLAST);
	}
	return Plugin_Continue;
}

int CreateShot(int client, const char[] classname, const float pos[3], const float ang[3], float speed)
{
	int entity = CreateEntityByName(classname);
	if(entity == -1)
		return -1;
	
	int team = GetClientTeam(client);
	SetEntPropEnt(entity, Prop_Send, "m_hOwnerEntity", client);
	SetEntProp(entity, Prop_Send, "m_iTeamNum", team);
	SetEntProp(entity, Prop_Send, "m_nSkin", team - 2);
	TeleportEntity(entity, pos, ang);
	DispatchSpawn(entity);
	if(GetEntProp(entity, Prop_Send, "m_CollisionGroup") == 24)
		SetEntProp(entity, Prop_Send, "m_CollisionGroup", 27);	// Rockets that start in the same place don't hit each other
	
	float vel[3];
	GetAngleVectors(ang, vel, NULL_VECTOR, NULL_VECTOR);
	ScaleVector(vel, speed);
	TeleportEntity(entity, NULL_VECTOR, NULL_VECTOR, vel);
	return entity;
}

void ThrowSpear(int boss, int client, const char[] ability, ConfigData cfg)
{
	float pos[3], ang[3];
	GetClientEyePosition(client, pos);
	GetClientEyeAngles(client, ang);
	int entity = CreateShot(client, "tf_projectile_rocket", pos, ang, cfg.GetFloat("speed", 1600.0));
	if(entity == -1)
		return;
	
	PrecacheModel("models/empty.mdl");
	SetEntityModel(entity, "models/empty.mdl");
	
	for(int i = Spears.Length - 1; i >= 0; i--)
	{
		if(EntRefToEntIndex(Spears.Get(i, Spear::Ref)) == -1)
			Spears.Erase(i);
	}
	
	Spear spear;
	spear.Ref = EntIndexToEntRef(entity);
	spear.Boss = GetClientUserId(boss);
	strcopy(spear.Ability, sizeof(spear.Ability), ability);
	Spears.PushArray(spear);
	
	SDKHook(entity, SDKHook_StartTouch, SpearTouch);
	SDKHook(entity, SDKHook_Touch, SpearTouch);
	RequestFrame(Frame_SpearAllies, EntIndexToEntRef(entity));
	AttachParticle(entity, "utaunt_electric_mist", 5.0, 0.0);
	AttachParticle(entity, "spell_lightningball_parent_blue", 5.0, 0.0);
	PlaySound(client, "misc/halloween/spell_lightning_ball_cast.wav", SNDLEVEL_TRAFFIC);
}

// Rockets fly through teammates who are close, so they are looked for here
void Frame_SpearAllies(int ref)
{
	int entity = EntRefToEntIndex(ref);
	int client = entity == -1 ? -1 : GetEntPropEnt(entity, Prop_Send, "m_hOwnerEntity");
	if(client < 1 || client > MaxClients)
		return;
	
	float pos[3], other[3];
	GetEntPropVector(entity, Prop_Data, "m_vecAbsOrigin", pos);
	for(int target = 1; target <= MaxClients; target++)
	{
		if(target == client || !IsClientInGame(target) || !IsPlayerAlive(target) || GetClientTeam(target) != GetClientTeam(client))
			continue;
		
		GetClientAbsOrigin(target, other);
		if(FloatAbs(pos[0] - other[0]) > 32.0 || FloatAbs(pos[1] - other[1]) > 32.0 || pos[2] < other[2] || pos[2] > other[2] + 90.0)
			continue;
		
		SpearTouch(entity, target);
		return;
	}
	RequestFrame(Frame_SpearAllies, ref);
}

Action SpearTouch(int entity, int other)
{
	int client = GetEntPropEnt(entity, Prop_Send, "m_hOwnerEntity");
	if(other == client || !IsSolid(other))
		return Plugin_Handled;
	
	SDKUnhook(entity, SDKHook_StartTouch, SpearTouch);
	SDKUnhook(entity, SDKHook_Touch, SpearTouch);
	
	float pos[3];
	GetEntPropVector(entity, Prop_Data, "m_vecAbsOrigin", pos);
	ShowEffect("utaunt_lightning_impact_electric", pos);
	PlaySoundAt(pos, "ambient/energy/zap7.wav", SNDLEVEL_TRAFFIC);
	RequestFrame(Frame_RemoveShot, EntIndexToEntRef(entity));
	SDKHook(entity, SDKHook_StartTouch, NoTouch);
	SDKHook(entity, SDKHook_Touch, NoTouch);
	
	if(other < 1 || other > MaxClients || client < 1 || client > MaxClients)
		return Plugin_Handled;
	
	int at = Spears.FindValue(EntIndexToEntRef(entity), Spear::Ref);
	if(at == -1)
		return Plugin_Handled;
	
	Spear spear;
	Spears.GetArray(at, spear);
	Spears.Erase(at);
	int boss = GetClientOfUserId(spear.Boss);
	BossData data = boss ? FF2R_GetBossData(boss) : null;
	AbilityData cfg = data ? data.GetAbility(spear.Ability) : null;
	if(!cfg)
		return Plugin_Handled;
	
	if(GetClientTeam(other) == GetClientTeam(client))
	{
		TF2Tools_AddCondition(other, TFCond_SpeedBuffAlly, cfg.GetFloat("boost", 2.0), client);
		return Plugin_Handled;
	}
	
	int ticks = cfg.GetInt("ticks", 5);
	SpearFactor[other] = cfg.GetFloat("slowdown", 0.2);
	SpearUntil[other] = GetGameTime() + 0.1 * float(ticks);
	UpdateSpeed(other);
	
	DataPack pack;
	CreateDataTimer(0.1, Timer_Spear, pack, TIMER_FLAG_NO_MAPCHANGE|TIMER_REPEAT);
	pack.WriteCell(GetClientUserId(client));
	pack.WriteCell(GetClientUserId(other));
	pack.WriteFloat(cfg.GetFloat("damage", 10.0));
	pack.WriteCell(ticks);
	pack.WriteCell(0);
	return Plugin_Handled;
}

Action NoTouch(int entity, int other)
{
	return Plugin_Handled;
}

void Frame_RemoveShot(int ref)
{
	RemoveRef(ref);
}

Action Timer_Spear(Handle timer, DataPack pack)
{
	pack.Reset();
	int client = GetClientOfUserId(pack.ReadCell());
	int target = GetClientOfUserId(pack.ReadCell());
	float damage = pack.ReadFloat();
	int ticks = pack.ReadCell();
	DataPackPos at = pack.Position;
	int tick = pack.ReadCell();
	if(!client || !target || !IsPlayerAlive(target) || tick >= ticks)
		return Plugin_Stop;
	
	pack.Position = at;
	pack.WriteCell(tick + 1);
	Hurt(target, client, tick ? damage : damage * 2.0, DMG_SHOCK);
	return Plugin_Continue;
}

void CastOrb(int client, ConfigData cfg)
{
	RemoveRef(OrbRef[client]);
	OrbRef[client] = INVALID_ENT_REFERENCE;
	
	int entity = CreateEntityByName("prop_dynamic_override");
	if(entity == -1)
		return;
	
	float pos[3], ang[3], vel[3];
	GetClientEyePosition(client, pos);
	GetClientEyeAngles(client, ang);
	GetAngleVectors(ang, vel, NULL_VECTOR, NULL_VECTOR);
	
	PrecacheModel("models/empty.mdl");
	DispatchKeyValue(entity, "model", "models/empty.mdl");
	DispatchKeyValue(entity, "solid", "0");
	TeleportEntity(entity, pos, ang);
	DispatchSpawn(entity);
	
	bool red = GetClientTeam(client) == view_as<int>(TFTeam_Red);
	AttachParticle(entity, red ? "spell_fireball_small_glow_red" : "spell_fireball_small_glow_blue", 30.0, 0.0);
	AttachParticle(entity, "utaunt_twinkling_goldsilver_glow01", 30.0, 0.0);
	AttachParticle(entity, "underworld_skull_eye_glow", 30.0, 0.0);
	PlaySound(entity, "misc/halloween/spell_lightning_ball_cast.wav", SNDLEVEL_TRAFFIC);
	
	float lifetime = cfg.GetFloat("lifetime", 3.5);
	OrbRef[client] = EntIndexToEntRef(entity);
	
	DataPack pack;
	CreateDataTimer(0.1, Timer_Orb, pack, TIMER_FLAG_NO_MAPCHANGE|TIMER_REPEAT);
	pack.WriteCell(GetClientUserId(client));
	pack.WriteCell(OrbRef[client]);
	pack.WriteFloat(GetGameTime() + lifetime);
	pack.WriteFloat(cfg.GetFloat("speed", 200.0));
	pack.WriteFloatArray(vel, sizeof(vel));
	pack.WriteFloat(cfg.GetFloat("interval", 0.25));
	pack.WriteFloat(cfg.GetFloat("damage", 15.0));
	pack.WriteFloat(cfg.GetFloat("star speed", 800.0));
	pack.WriteFloat(cfg.GetFloat("turn", 360.0));
	pack.WriteFloat(GetGameTime() + cfg.GetFloat("delay", 1.0));
}

Action Timer_Orb(Handle timer, DataPack pack)
{
	pack.Reset();
	int client = GetClientOfUserId(pack.ReadCell());
	int entity = EntRefToEntIndex(pack.ReadCell());
	if(entity == -1)
		return Plugin_Stop;
	
	float now = GetGameTime();
	if(!client || pack.ReadFloat() <= now)
	{
		RemoveEntity(entity);
		return Plugin_Stop;
	}
	
	float dir[3], pos[3], next[3];
	float speed = pack.ReadFloat();
	pack.ReadFloatArray(dir, sizeof(dir));
	float interval = pack.ReadFloat();
	float damage = pack.ReadFloat();
	float starSpeed = pack.ReadFloat();
	float turn = pack.ReadFloat();
	DataPackPos at = pack.Position;
	float shootAt = pack.ReadFloat();
	
	// It stops at walls
	GetEntPropVector(entity, Prop_Data, "m_vecAbsOrigin", pos);
	for(int i; i < 3; i++)
	{
		next[i] = pos[i] + dir[i] * (speed * 0.1 + 20.0);
	}
	if(CanSee(pos, next))
	{
		for(int i; i < 3; i++)
		{
			next[i] = pos[i] + dir[i] * speed * 0.1;
		}
		TeleportEntity(entity, next);
		pos = next;
	}
	
	if(shootAt > now)
		return Plugin_Continue;
	
	pack.Position = at;
	pack.WriteFloat(shootAt + Least(interval));
	
	float ang[3];
	ang[0] = GetRandomFloat(-60.0, 10.0);
	ang[1] = GetRandomFloat(-180.0, 180.0);
	int star = CreateShot(client, "tf_projectile_energy_ball", pos, ang, starSpeed);
	if(star == -1)
		return Plugin_Continue;
	
	SetEntDataFloat(star, GetDamageOffset(star), ConfigDamage(client, damage), true);
	RemoveLater(star, 2.0);
	
	Shot shot;
	shot.Ref = EntIndexToEntRef(star);
	shot.User = GetClientUserId(client);
	shot.At = now;
	shot.Turn = turn > 0.0 ? turn : 0.01;
	Shots.PushArray(shot);
	return Plugin_Continue;
}

// -------------------- Bats --------------------

// Count is 0 for normal, 1 while they turn into bats, 2 as bats and 3 while they turn back
void ToggleSwarm(int client, int at, float now)
{
	if((Powers[at].Count != 0 && Powers[at].Count != 2) || Powers[at].Next > now)
		return;
	
	AbilityData cfg = PowerConfig(client, Power_BatSwarm);
	if(!cfg)
		return;
	
	float low = 0.5, high = 2.5;
	GetRange(cfg, "windup", low, high);
	float left = (Powers[at].Until - now) / 20.0;
	Powers[at].Next = now + low + (high - low) * (left > 1.0 ? 1.0 : left);
	Powers[at].Count++;
	Powers[at].Value2 = 0.01;
	SetSpeed(client, Power_BatSwarm, 0.01);
	
	PlaySound(client, "misc/halloween/merasmus_appear.wav");
	AttachParticle(client, "halloween_boss_summon", 2.0, 0.0);
}

void RunSwarm(int client, int at, ConfigData cfg, float now)
{
	if((Powers[at].Count == 1 || Powers[at].Count == 3) && Powers[at].Next <= now)
	{
		if(Powers[at].Count == 3)
		{
			Powers[at].Count = 0;
			EndSwarm(client, true);
			return;
		}
		
		Powers[at].Count = 2;
		Powers[at].Next2 = now;
		SetSpeed(client, Power_BatSwarm, cfg.GetFloat("speed", 0.25));
		TF2_AddCondition(client, TFCond_UberchargedCanteen);
		TF2_AddCondition(client, TFCond_MegaHeal);
		PlaySound(client, "misc/halloween/spell_bat_cast.wav", SNDLEVEL_TRAFFIC);
	}
	
	if(Powers[at].Count < 2)
		return;
	
	if(Powers[at].Next2 > now)
		return;
	
	Powers[at].Next2 = now + Least(cfg.GetFloat("interval", 0.35));
	SetAlpha(client, 0);
	
	float pos[3], ang[3];
	GetMiddle(client, pos);
	int count = cfg.GetInt("count", 2);
	for(int i; i < count; i++)
	{
		ang[0] = GetRandomFloat(-30.0, 10.0);
		ang[1] = GetRandomFloat(-180.0, 180.0);
		int entity = CreateShot(client, "tf_projectile_spellbats", pos, ang, 500.0);
		if(entity != -1)
			RemoveLater(entity, cfg.GetFloat("bat duration", 1.0));
	}
}

void EndSwarm(int client, bool boost)
{
	ShowAgain(client);
	TF2_RemoveCondition(client, TFCond_UberchargedCanteen);
	TF2_RemoveCondition(client, TFCond_MegaHeal);
	
	int at = Slot(client, Power_BatSwarm);
	Powers[at].Value2 = 0.0;
	UpdateSpeed(client);
	if(boost && IsPlayerAlive(client))
		TF2_AddCondition(client, TFCond_SpeedBuffAlly, 3.0);
}
