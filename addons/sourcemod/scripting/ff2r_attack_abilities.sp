/*
	Parts that hurt players.
	The other parts are in the other ff2r_..._abilities plugins. Together they build an ability, whichever plugin they are from.
	
	The "rage_target_..." abilities pick the boss's target, and other parts work on it.
	Abilities in the same slot activate in no particular order. Use different slots when the order matters.
	
	Parts that affect players have a setting for each group: "boss", "target", "enemies" and "allies".
	Most of these also have "aimed enemy", "nearest enemy" and "random enemy": groups of one enemy, within "distance".
	Groups that are left out are not affected. The boss is not one of the allies.
	"distance" is how close to the boss enemies and allies have to be. If left blank, there is no limit.
	"angle" is how far from the boss's crosshair enemies and allies can be, in degrees. Needs line of sight. No max angle if left blank.
	"targets" chooses players and places in more detail, such as the 2 enemies closest to where the boss looks. See docs/targets.md.
	
	"rage_haywire"	// Sentry guns start spinning around and firing rockets
	{
		"slot"			"0"			// Ability slot
		"duration"		"3.0"		// Duration
		"distance"		""			// Max distance from the boss. No max range if left blank
		"aim"			"0"			// Where the sentry guns aim (0=Random directions, 1=A random enemy of the boss, 2=Anyone)
		"turn interval"	"1.0"		// Time between turns
		"rocket interval"	"0.5"	// Time between rockets
		"rocket damage"	"100.0"		// Rocket damage
		"traitor"		"false"		// If the rockets count as the boss's and hurt the Engineer's team. Hurt the boss and the engineer if false
		"sentry particle"	""		// Particle effect on the sentry guns
		
		"plugin_name"	"ff2r_attack_abilities"
	}
	
	"rage_attack"	// The boss attacks automatically
	{
		"slot"			"0"			// Ability slot
		"duration"		"8.0"		// Duration
		"alternate"		"true"		// If every second attack uses the other fist
		
		"plugin_name"	"ff2r_attack_abilities"
	}
	
	"rage_chain"	// Lightning that chains between enemies near each other
	{
		"slot"			"0"						// Ability slot
		"damage"		"100.0"					// Damage to the first enemy
		"multiply"		"0.66"					// Damage multiplier of consecutive jumps
		"distance"		"1000.0"				// Max distance of each jump, including the first
		"players"		"0"						// Most enemies it can hit. 0 means no limit
		"sight"			"false"					// If walls block the lightning
		"target"		"false"					// If it starts at the boss's target. Does nothing without a target
		"type"			"1024"					// Damage types added together. See "rage_damage"
		"color"			"255 ; 100 ; 255 ; 255"	// Lightning color
		"miss_low"		""						// Lowest slot to activate if nobody was hit. Uses "miss_high" if left blank
		"miss_high"		""						// Highest slot to activate if nobody was hit. Uses "miss_low" if left blank
		
		"plugin_name"	"ff2r_attack_abilities"
	}

	"sound_chain"	// Plays from every player who is hit
	{
		"ambient/energy/zap1.wav"	""
	}
	
	"rage_damage"	// Damages players
	{
		"slot"			"0"			// Ability slot
		"boss"			""			// Damage to the boss
		"target"		""			// Damage to the target
		"enemies"		"25.0"		// Damage to enemies
		"allies"		""			// Damage to allies
		"aimed enemy"	""			// Damage to the enemy under the crosshair
		"nearest enemy"	""			// Damage to the nearest enemy
		"random enemy"	""			// Damage to a random enemy
		"max health"	"0.0"		// Extra damage based on the victim's max health (1.0=All of it)
		"distance"		"500.0"		// Max distance of enemies and allies
		"share"			"1.0"		// Fraction of enemies in range that get hurt, picked at random. 0.5 is half of them. Always at least one
		"angle"			"0.0"		// Max angle from the boss's crosshair, in degrees. Needs line of sight. 0 hits all around the boss
		"targets"		""			// Section that chooses the players instead of these settings, with an "amount" in each part, see docs/targets.md
		"combo"			"0.0"		// Added to the damage multiplier each time this hits anyone
		"combo time"	"2.0"		// Combo duration. Each hit extends it by this much
		"falloff"		"0.0"		// Fraction of the damage lost at max distance
		"minimum"		"0.0"		// Minimum damage after "falloff"
		"type"			"0"			// Damage types added together
		// 8: Fire
		// 64: Explosion
		// 256: Electric
		// 1048576: Critical hit
		"heal"			"0.0"		// Fraction of the damage the boss heals
		
		// Old settings that still work. Use "rage_repeat" instead
		"repeat"		"0"			// Extra times to repeat the damage. Hits everyone in range at that moment
		"interval"		"0.5"		// Time between repeats
		
		"plugin_name"	"ff2r_attack_abilities"
	}
	
	"rage_strike"	// A delayed beam from the sky that damages an area
	{
		"slot"			"0"			// Ability slot
		"where"			"look"		// Where it hits. "look" is where the boss looks. Also "boss", "target", "enemies", "allies", "aimed enemy", "nearest enemy" and "random enemy"
		"where distance"	""		// Max distance of the players from "where". No max range if left blank
		"targets"		""			// Section that chooses the place instead of "where", see docs/targets.md
		"share"			"1.0"		// Fraction of enemies in range that get a beam, picked at random (0.0 to 1.0). Always at least one
		"delay"			"6.0"		// Delay before the hit. Beams close in as a warning
		"damage"		"800.0"		// Damage at the center
		"radius"		"500.0"		// Damage radius
		"falloff"		"1.0"		// Damage falloff at the edge (0.0=None, 1.0=No damage at the edge)
		"push"			"1000.0"	// Knockback away from the center. Below 0 pulls players in
		"color"			"0 ; 255 ; 255 ; 255"	// Red, green, blue and alpha of the beams
		"beams"			"true"		// If to show the beams and the ring
		"particle"		"asplode_hoodoo"		// Particle effect on hit. No effect if left blank
		"particle2"		""			// Second particle effect on hit
		"curve"			"1.0"		// Damage falloff curve. Above 1.0 drops faster near the center
		"buildings"		"0.0"		// Damage multiplier against enemy buildings (0.0=None)
		"airborne"		"true"		// If players in midair get hit
		"shake"			"false"		// If the ground shakes
		"hammer"		"false"		// If a giant Helltower hammer drops on the spot. Looks best with a delay of 1.3
		
		// Old settings that still work. Use "where" and "rage_repeat" instead
		"aim"			"true"		// If it hits where the boss looks. Hits where the boss stands if false
		"target"		"false"		// If it hits the target's position instead
		"enemies"		"false"		// If every enemy gets their own beam
		"distance"		""			// Max distance of enemies
		"count"			"1"			// Number of strikes. Follows players if "target" or "enemies" is on
		"interval"		"0.5"		// Time between repeats
		
		"plugin_name"	"ff2r_attack_abilities"
	}

	"sound_strike_warning"	// Every second until it hits
	{
		"ambient/energy/weld1.wav"	""
	}

	"sound_strike"	// The hit
	{
		"ambient/explosions/citadel_end_explosion1.wav"	""
	}
	
	"rage_hammer"	// A giant Helltower hammer hits where players stand. It hurts everyone there, except for bosses
	{
		"slot"			"0"			// Ability slot
		"damage"		"999999.0"	// Damage to players under the hammer. Nobody gets the kill
		"radius"		"60.0"		// Reach of the damage
		"push"			"500.0"		// Speed at which everyone nearby is thrown away, the boss too
		"push distance"	"500.0"		// Reach of the push
		"wait"			"false"		// If it waits for a player in midair to land. Skips them if false
		"icon"			"necro_smasher"	// Kill feed icon. Uses "necro_smasher" if left blank
		"boss"			"false"		// If to hit the boss
		"target"		"false"		// If to hit the target
		"enemies"		"true"		// If to hit enemies
		"allies"		"false"		// If to hit allies
		"aimed enemy"	"false"		// If to hit the enemy under the crosshair
		"nearest enemy"	"false"		// If to hit the nearest enemy
		"random enemy"	"false"		// If to hit a random enemy
		"distance"		""			// Max distance of enemies and allies
		"targets"		""			// Section that chooses the players instead of these settings, see docs/targets.md
		
		"plugin_name"	"ff2r_attack_abilities"
	}

	"sound_hammer_hit"	// To everyone when a hammer hits somebody
	{
		"vo/halloween_merasmus/sf14_merasmus_necromasher_01.mp3"	""
	}

	"sound_hammer_miss"	// To everyone when a hammer hits nobody
	{
		"vo/halloween_merasmus/sf14_merasmus_necromasher_miss_02.mp3"	""
	}
	
	"rage_touch"	// Hurts players the boss walks into
	{
		"slot"			"0"			// Ability slot
		"duration"		"10.0"		// Duration
		"damage"		"500.0"		// Touch damage
		"type"			"1"			// Damage types added together (1=Crush, 8=Fire, 8192=Always gibs)
		"interval"		"0.5"		// Time before the same player can get hurt again
		"push"			"0.0"		// Knockback
		"reach"			"4.0"		// Reach around the boss
		"buildings"		"0.0"		// Damage to enemy buildings the boss walks into
		"particle"		""			// Particle effect on hurt players
		"front"			"true"		// If it only hurts players in front of the boss
		"through"		"true"		// If the boss can walk through players during this
		
		"plugin_name"	"ff2r_attack_abilities"
	}

	"sound_touch"
	{
		"weapons/fist_hit_world1.wav"	""
	}
	
	"rage_bombs"	// The boss throws bombs in all directions
	{
		"slot"			"0"			// Ability slot
		"duration"		"8.0"		// Duration
		"interval"		"0.32"		// Time between throws
		"minimum"		"3"			// Minimum bombs per throw
		"maximum"		"5"			// Maximum bombs per throw
		"damage"		"55.0"		// Bomb damage. Only the explosion hurts, a direct hit does nothing
		"fuse"			"0.0"		// Time before a bomb explodes. 0 uses TF2's default of about 2.15 seconds
		"speed"			"500.0"		// Max horizontal speed
		"model"			""			// Bomb model, such as "models/props_lakeside_event/bomb_temp.mdl"
		
		"plugin_name"	"ff2r_attack_abilities"
	}
	
	"rage_projectiles"	// Shoots projectiles
	{
		"slot"			"0"							// Ability slot
		"classname"		"tf_projectile_rocket"		// Projectile classname, such as "tf_projectile_energy_ball", "tf_projectile_pipe" or "tf_projectile_spellfireball"
		"count"			"1"							// Amount
		"interval"		"0.0"						// Time between shots. 0 fires all at once
		"turn"			"0.0"						// Degrees to turn between shots. 36 makes a full circle with ten shots
		"pitch"			"0.0"						// Upward angle in degrees with "eyes". Below 0 aims down
		"auto aim"		"0.0"						// Max angle in degrees to auto aim at a visible enemy with "eyes". Doesn't fire without one. 0 shoots straight ahead
		"from"			"eyes"						// Where projectiles come from. "eyes" shoots where the boss looks, "sky" drops them, "ground" throws them up
		"where"			"boss"						// Place for "sky" and "ground". "look" is where the boss looks. Also "boss", "target", "enemies", "allies", "aimed enemy", "nearest enemy" and "random enemy"
		"where distance"	""						// Max distance of the players from "where". No max range if left blank
		"targets"		""							// Section that chooses the place instead of "where", see docs/targets.md
		"radius"		"450.0"						// Radius around the boss with "sky" and "ground"
		"height"		"800.0"						// Height above the boss with "sky"
		"steepness"		"50.0"						// Lowest angle they fall at with "sky", in degrees. 90.0 is straight down
		"homing"		"0.0"						// Turn speed towards the closest enemy in view, in degrees per second. 0 means no homing. Not for pipes
		"hover"			"0.0"						// Time they hang in the air near the shooter before they fly
		"spread"		"0.0"						// Spread in degrees with "eyes"
		"speed"			"1100.0"					// Speed
		"damage"		"60.0"						// Damage. Doesn't change spells. If left blank, rockets and pipes deal 60, energy balls deal none and others use their default
		"fuse"			"0.0"						// Time before pipes explode. 0 uses TF2's default of about 2.15 seconds
		"cannonball"	"false"						// If pipes act like Loose Cannon cannonballs. They push players and only explode after "fuse"
		"crit"			"false"						// If they crit, or the crit chance (0.0 to 1.0)
		"stun"			"0.0"						// Stun duration on hit
		"hit low"		""							// Lowest slot to activate for every enemy a projectile touches, who becomes the target. Uses "hit high" if left blank
		"hit high"		""							// Highest slot to activate for every enemy a projectile touches. Uses "hit low" if left blank
		"blast"			"0.0"						// Damage to enemies near the impact
		"blast radius"	"150.0"						// Blast radius
		"blast buildings"	"0.0"					// Damage to enemy buildings near the impact
		"blast low"		""							// Lowest slot to activate for every enemy in the blast, who becomes the target. Uses "blast high" if left blank
		"blast high"	""							// Highest slot to activate for every enemy in the blast. Uses "blast low" if left blank
		"sound"			""							// Sound for each shot
		"splash"		"true"						// If rockets explode. If false, they only hurt who they hit
		"model"			""							// Projectile model
		"model scale"	"1.0"						// Projectile model scale
		"spin"			"0.0"						// Spin in degrees per second
		"particle"		""							// Particle trail
		"by target"		"false"						// If the target shoots them instead of the boss
		
		// Old settings that still work. Use "rage_hold" instead
		"freeze"		"false"						// If the boss can't move while shooting
		
		"plugin_name"	"ff2r_attack_abilities"
	}
	
	"special_projectile_effect"	// Adds a particle effect to the boss's projectiles
	{
		"particle"		"superrare_burning1"	// Particle effect
		"count"			"1"						// Amount. Raise it for thin effects
		
		"plugin_name"	"ff2r_attack_abilities"
	}
	
	"special_projectile_blast"	// The boss's projectiles explode near enemies
	{
		"projectile"	"tf_projectile_stun_ball"	// Projectile classname. Affects all projectiles if left blank
		"distance"		"80.0"						// Distance from an enemy that sets it off
		"radius"		"80.0"						// Explosion radius
		"damage"		"40.0"						// Explosion damage
		"particle"		"ExplosionCore_MidAir"		// Explosion particle effect. No effect if left blank
		"sound"			"weapons/explode3.wav"		// Explosion sound. No sound if left blank
		
		"plugin_name"	"ff2r_attack_abilities"
	}
	
	"special_black_hole"	// The boss's rockets leave a black hole that pulls enemies in
	{
		"classname"		"tf_projectile_rocket"	// Projectile classname, such as "tf_projectile_pipe" for grenades
		"duration"		"4.0"					// Duration
		"radius"		"300.0"					// Pull radius
		"force"			"200.0"					// Pull strength. Below 0 pushes away
		"damage"		"5.0"					// Damage every 0.1 seconds
		"limit"			"5"						// Max black holes at a time
		"particle"		""						// Particle effect
		
		"plugin_name"	"ff2r_attack_abilities"
	}
	
	"rage_beam"	// A piercing beam from the boss's eyes
	{
		"slot"			"0"						// Ability slot
		"delay"			"1.0"					// Delay before it starts
		"duration"		"0.0"					// Duration. 0 hits once, -1 stops the beam of another slot
		"interval"		"0.1"					// Time between hits
		"damage"		"20.0"					// Damage per hit close to the boss
		"far damage"	""						// Damage per hit at the end of the beam. Same as "damage" if left blank
		"buildings"		"20.0"					// Damage per hit to buildings close to the boss
		"far buildings"	""						// Damage per hit to buildings at the end of the beam. Same as "buildings" if left blank
		"distance"		"2000.0"				// Max distance
		"width"			"20.0"					// Beam width
		"height"		"0.0"					// Height above the eyes. Below 0 goes lower
		"freeze"		"true"					// If the boss can't move during the beam
		"turn"			"true"					// If the beam follows the boss's aim. Keeps its first direction if false
		"uber"			"false"					// If the boss is invulnerable during the beam
		"color"			"255 ; 125 ; 80 ; 255"	// Red ; Green ; Blue ; Alpha
		"particle"		""						// Particle effect before the beam starts
		
		"plugin_name"	"ff2r_attack_abilities"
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
	
	"rage_trap"	// A trap that hurts enemies who touch it, such as a saw blade
	{
		"slot"			"0"			// Ability slot
		"model"			"models/props_forest/sawblade_moving.mdl"	// Model
		"where"			"look"		// Where to place it. "look" is where the boss looks. Also "boss", "target", "enemies", "allies", "aimed enemy", "nearest enemy" and "random enemy"
		"where distance"	""		// Max distance of the players from "where". No max range if left blank
		"targets"		""			// Section that chooses the place instead of "where", see docs/targets.md
		"scale"			"1.0"		// Size
		"animation"		"idle"		// Animation while active
		"height"		"90.0"		// Distance from the wall or ground
		"throw"			"0.0"		// Throw speed. 0 places it where the boss looks
		"minimum speed"	"200.0"		// Minimum speed to deal damage when thrown. Damage scales with speed
		"delay"			"2.0"		// Delay before it works
		"duration"		"30.0"		// Duration
		"health"		"0"			// Health. 0 means it can't be destroyed
		"damage"		"100.0"		// Damage
		"interval"		"0.5"		// Time before the same enemy can get hurt again
		"bleed"			"0.0"		// Bleed duration
		"reach"			"15.0"		// Touch radius
		
		"plugin_name"	"ff2r_attack_abilities"
	}

	"sound_trap"	// When it starts to work, or is thrown
	{
		"ambient/sawblade.wav"	""
	}

	"sound_trap_hit"	// When it hurts someone
	{
		"ambient/sawblade_impact1.wav"	""
	}
	
	"special_drain_beam"	// Hold attack to damage the enemy in front of the boss with a beam. Meant for a Medi Gun
	{
		"weapon"		"tf_weapon_medigun"	// Classname of the weapon the boss has to hold
		"interval"		"0.15"		// Time between hits
		"damage"		"6.0"		// Damage per hit
		"heal"			"0.0"		// Health the boss gets per hit
		"stun"			"0.0"		// Stun duration per hit
		"distance"		"450.0"		// Max distance
		"width"			"40.0"		// Max distance from the crosshair
		"color"			"255 ; 60 ; 60 ; 255"	// Red ; Green ; Blue ; Alpha
		
		"plugin_name"	"ff2r_attack_abilities"
	}
	
	"rage_rockets"	// The boss fires a series of rockets without a weapon
	{
		"slot"			"0"			// Ability slot
		"type"			"0"			// Rocket type (0=Rocket, 1=Sentry rocket, 2=Charged Cow Mangler shot)
		"count"			"8"			// Amount of rockets
		"interval"		"0.5"		// Time between rockets
		"damage"		"80.0"		// Rocket damage
		"speed"			"1100.0"	// Rocket speed
		"attachments"	""			// Attachment points to fire from in turns, such as "left_gun ; right_gun". Fires from above the head if left blank
		"model"			""			// Rocket model. Uses the default model if left blank
		"particle"		""			// Particle effect on the rockets
		"low"			""			// Lowest slot to activate after the last rocket. Uses "high" if left blank
		"high"			""			// Highest slot to activate after the last rocket. Uses "low" if left blank
		"hit_low"		""			// Lowest slot to activate on hit. The hurt enemy becomes the target. Uses "hit_high" if left blank
		"hit_high"		""			// Highest slot to activate on hit. Uses "hit_low" if left blank
		
		"plugin_name"	"ff2r_attack_abilities"
	}

	"sound_rockets"	// Plays for every rocket. The value is the ability slot
	{
		"weapons/sentry_rocket.wav"	"0"
	}
	
	"rage_rocket_ring"	// A ring of rockets that spirals away from the boss
	{
		"slot"			"0"			// Ability slot
		"count"			"20"		// Amount of rockets
		"spin"			"70.0"		// Degrees turned per second
		"damage"		"120.0"		// Rocket damage
		"duration"		"20.0"		// Max duration
		"speed"			"200.0"		// Starting speed
		"end speed"		"3800.0"	// Final speed
		"growth"		"1.0"		// Acceleration. 2.0 reaches the final speed halfway
		"tilt"			"false"		// If the ring tilts with the boss's aim
		"model"			""			// Rocket model. Uses the default model if left blank
		"particle"		""			// Particle effect on the rockets
		"hit_low"		""			// Lowest slot to activate on hit. The hurt enemy becomes the target. Uses "hit_high" if left blank
		"hit_high"		""			// Highest slot to activate on hit. Uses "hit_low" if left blank
		
		"plugin_name"	"ff2r_attack_abilities"
	}
	
	"rage_meteors"	// Rockets rain down around the boss
	{
		"slot"			"0"			// Ability slot
		"where"			"boss"		// Where it rains. "look" is where the boss looks. Also "boss", "target", "enemies", "allies", "aimed enemy", "nearest enemy" and "random enemy"
		"where distance"	""		// Max distance of the players from "where". No max range if left blank
		"targets"		""			// Section that chooses the place instead of "where", see docs/targets.md
		"duration"		"10.0"		// Duration
		"rate"			"13.0"		// Rockets per second
		"distance"		"800.0"		// Max distance from the boss
		"height"		"1500.0"	// Max height above the boss
		"damage"		"50.0"		// Rocket damage
		"speed"			"550.0"		// Rocket speed
		"angle"			"45.0"		// Minimum fall angle. 90.0 is straight down
		"model"			""			// Meteor models, picked at random, such as "a.mdl ; b.mdl". Uses the default rocket if left blank
		"particle"		""			// Particle effect on the meteors
		"hit_low"		""			// Lowest slot to activate on hit. The hurt enemy becomes the target. Uses "hit_high" if left blank
		"hit_high"		""			// Highest slot to activate on hit. Uses "hit_low" if left blank
		
		"plugin_name"	"ff2r_attack_abilities"
	}
	
	"special_rockets"	// Changes the rockets of the boss's weapon. Use other names for more than one, such as "special_rockets_split"
	{
		"index"			"-1"		// Weapon item index. -1 means every weapon
		"turn"			"0.0"		// Homing turn speed in degrees per second. 0 means no homing
		"aim angle"		"60.0"		// Max angle in degrees to find an enemy
		"lose angle"	"75.0"		// Angle in degrees to lose an enemy
		"retarget"		"true"		// If rockets can find a new enemy after losing one
		"drift"			"0.0"		// Random drift in degrees per second
		"extra"			"0"			// Extra rockets per shot
		"spread"		"22.5"		// Angle of the extra rockets
		"split"			"false"		// If the first rocket also goes to the side. Splits two rockets apart
		"explosions"	"0"			// Extra explosions that spread out in four directions
		"explosion interval"	"0.2"	// Time between explosions
		"explosion distance"	"100.0"	// Distance between explosions
		"explosion radius"		"150.0"	// Explosion radius
		"explosion damage"		"1.0"	// Damage multiplier of the explosions
		"model"			""			// Rocket model. Uses the default model if left blank
		"particle"		""			// Particle effect on the rockets
		
		"plugin_name"	"ff2r_attack_abilities"
	}
	
	"rage_parasite"	// A parasite that hurts enemies and spreads when they touch each other
	{
		"slot"			"0"			// Ability slot
		"where"			"boss"		// Where it starts. "look" is where the boss looks. Also "boss", "target", "enemies", "allies", "aimed enemy", "nearest enemy" and "random enemy"
		"where distance"	""		// Max distance of the players from "where". No max range if left blank
		"targets"		""			// Section that chooses the place instead of "where", see docs/targets.md
		"delay"			"1.0"		// Delay before it can stick to someone
		"duration"		"60.0"		// Total duration
		"stay"			"10.0"		// Max time on one enemy
		"immunity"		"3.0"		// Time before it can stick to the same enemy again
		"jump"			"true"		// If it can spread to another enemy
		"reach"			"49.0"		// Distance to catch it
		"damage"		"10.0"		// Damage per hit
		"interval"		"0.5"		// Time between hits
		"radius"		"0.0"		// Radius around the carrier where enemies also get hurt
		"through uber"	"true"		// If it hurts invulnerable players
		"blast off"		"true"		// If self damage removes it, such as a rocket jump
		"model"			""			// Model. Only shows the particle effect if left blank
		"particle"		""			// Particle effect
		"height"		"70.0"		// Height above the carrier's feet
		
		// Old settings that still work. Use "where" instead
		"place"			"1"			// Where it starts (0=Where the boss looks, 1=The boss, 2=A random enemy, 3=The closest enemy)
		
		"plugin_name"	"ff2r_attack_abilities"
	}

	"sound_parasite"	// Plays from every player it sticks to
	{
		"weapons/bottle_impact_hit_flesh1.wav"	""
	}
	
	"rage_quake_machine"	// Drops a machine that shakes the ground and hurts nearby enemies
	{
		"slot"			"0"			// Ability slot
		"model"			""			// Machine model
		"where"			"boss"		// Where to drop it. "look" is where the boss looks. Also "boss", "target", "enemies", "allies", "aimed enemy", "nearest enemy" and "random enemy"
		"where distance"	""		// Max distance of the players from "where". No max range if left blank
		"targets"		""			// Section that chooses the place instead of "where", see docs/targets.md
		"duration"		"10.0"		// Duration
		"radius"		"1000.0"	// Radius
		"height"		"80.0"		// Enemies higher above the ground than this don't get hurt
		"damage"		"60.0"		// Max damage per hit. Lower further away
		"curve"			"1.0"		// Damage falloff curve. Higher drops faster near the machine
		"interval"		"0.5"		// Time between hits
		"buildings"		"1.0"		// Damage multiplier against buildings
		"water"			"true"		// If enemies in water get hurt
		"knock"			"450.0"		// Knockback speed in random directions
		"knock up"		"300.0"		// Upward knockback speed
		"knock chance"	"3.0"		// Knockback chance next to the machine. Lower further away. 1.0 is always
		"knock interval"	"1.5"	// Time between throws
		"gravity"		"3.0"		// Gravity multiplier while it falls
		"hit damage"	"100.0"		// Damage to the first enemy it lands on
		"hit push"		"1000.0"	// Knockback on the first enemy it lands on
		"width"			"80.0"		// Hitbox width while it falls
		"one"			"true"		// If the boss can only have one. Refunds the rage when used again
		"shake"			"false"		// If screens shake
		"color"			""			// Color of the shockwave rings, such as "49 ; 101 ; 203 ; 255". No rings if left blank
		"particle"		""			// Particle effect on the machine
		"land particle"	""			// Particle effect on landing
		
		"plugin_name"	"ff2r_attack_abilities"
	}

	"sound_quake"	// Plays from the machine when it starts to work
	{
		"ambient/machines/thumper_hit.wav"	""
	}

	"sound_quake_land"	// Plays when the machine fell and lands
	{
		"physics/metal/metal_box_break1.wav"	""
	}
	
	"rage_lightning_orb"	// A ball of lightning in front of or on the boss
	{
		"slot"			"0"			// Ability slot
		"where"			"boss"		// Where it starts. "look" is where the boss looks. Also "boss", "target", "enemies", "allies", "aimed enemy", "nearest enemy" and "random enemy"
		"where distance"	""		// Max distance of the players from "where". No max range if left blank
		"targets"		""			// Section that chooses the place instead of "where", see docs/targets.md
		"duration"		"3.0"		// Duration
		"speed"			"0.0"		// Flying speed in the direction the boss looks. 0 stays in place
		"harmless"		"false"		// If it deals no damage
		"follow"		"false"		// If it stays on the boss. Flies after the boss if "speed" is set
		"damage"		""			// Damage per hit. Replaces the default damage
		"pull"			"0.0"		// Pull speed next to the orb. Lower further away
		"radius"		"600.0"		// Pull radius
		
		"plugin_name"	"ff2r_attack_abilities"
	}
	
	"rage_light_cross"	// Beams of light to the left, right and top of the boss
	{
		"slot"			"0"			// Ability slot
		"duration"		"3.0"		// Duration
		"side"			"700.0"		// Max length of the side beams
		"up"			"1250.0"	// Length of the upward beam
		"width"			"100.0"		// Beam width
		"color"			"255 ; 186 ; 1 ; 255"	// Color
		
		"plugin_name"	"ff2r_attack_abilities"
	}
	
	"rage_debris"	// The boss throws up a stream of debris that hurts players
	{
		"slot"			"0"			// Ability slot
		"end"			"false"		// If this only stops the current debris
		"duration"		"5.0"		// Duration. 0.0 lasts until "end" is used
		"interval"		"0.1"		// Time between throws
		"damage"		"40.0"		// Damage of each piece
		"reach"			"30.0"		// Hit radius
		"lifetime"		"3.5"		// Lifetime of each piece
		"minimum speed"	"400.0"		// Minimum speed
		"maximum speed"	"1500.0"	// Maximum speed
		"minimum pitch"	"-75.0"		// Highest angle in degrees. -90.0 is straight up
		"maximum pitch"	"-15.0"		// Lowest angle in degrees
		"spread"		"65.0"		// Horizontal spread in degrees. 180.0 is all around
		"height"		"30.0"		// Height above the boss's feet
		"hold"			"false"		// If the boss can't walk or jump during this
		"colors"		"false"		// If each piece has a random color
		"model"			"models/gibs/hgibs.mdl"	// Model. Needs physics
		
		"plugin_name"	"ff2r_attack_abilities"
	}

	"sound_debris"
	{
		"weapons/shovel_swing.wav"	""
	}
	
	"rage_blink_ball"	// A slow piercing ball the boss can teleport to
	{
		"slot"			"0"			// Ability slot. Teleports if there is already a ball
		"button"		"25"		// Teleport button (11=Alt-fire, 13=Reload, 25=Special attack, -1=None)
		"damage"		"130.0"		// Damage. Hits each enemy once
		"speed"			"850.0"		// Speed
		"radius"		"30.0"		// Size
		"model"			"models/props_halloween/halloween_gift.mdl"	// Model
		"color"			"255 ; 255 ; 255 ; 255"	// Model color
		"particle"		"ghost_smoke"	// Particle effect on arrival
		"low"			""			// Lowest slot to activate after teleporting. Uses "high" if left blank
		"high"			""			// Highest slot to activate after teleporting. Uses "low" if left blank
		"text"			"SPECIAL ATTACK: teleport to the ball"	// Text while a ball is active. Can use "text_en", etc.
		
		"plugin_name"	"ff2r_attack_abilities"
	}

	"sound_blink_ball"
	{
		"misc/halloween/spell_fireball_cast.wav"	""
	}

	"sound_blink"
	{
		"misc/halloween/spell_teleport.wav"	""
	}
	
	"rage_pierce"	// The boss's hits remove protective conditions, such as an ÜberCharge
	{
		"slot"			"0"			// Ability slot
		"duration"		"8.0"		// Duration
		"conditions"	"5 ; 8 ; 14 ; 26 ; 42 ; 51 ; 52 ; 57 ; 58 ; 59 ; 60 ; 67 ; 68 ; 69 ; 70"	// Conditions to remove
		
		"plugin_name"	"ff2r_attack_abilities"
	}
	
	"special_damage_limit"	// Caps the boss's damage per hit before crits. Prevents a Half-Zatoichi from one-shotting another Half-Zatoichi
	{
		"damage"		"65.0"				// Max damage
		"classname"		"tf_weapon_katana"	// Classname of the weapon. Affects all weapons if left blank
		
		"plugin_name"	"ff2r_attack_abilities"
	}
	
	"rage_class_damage"	// Changes the boss's damage against each class until used again
	{
		"slot"			"0"			// Ability slot
		"duration"		"0.0"		// Duration. 0.0 lasts the rest of the round
		"scout"			"1.0"		// Damage multiplier against Scouts. No change if left blank
		"sniper"		"1.0"		// Damage multiplier against Snipers. No change if left blank
		"soldier"		"1.0"		// Damage multiplier against Soldiers. No change if left blank
		"demoman"		"1.0"		// Damage multiplier against Demomen. No change if left blank
		"medic"			"1.0"		// Damage multiplier against Medics. No change if left blank
		"heavy"			"1.0"		// Damage multiplier against Heavies. No change if left blank
		"pyro"			"1.0"		// Damage multiplier against Pyros. No change if left blank
		"spy"			"1.0"		// Damage multiplier against Spies. No change if left blank
		"engineer"		"1.0"		// Damage multiplier against Engineers. No change if left blank
		
		"plugin_name"	"ff2r_attack_abilities"
	}
	
	"special_burning_damage"	// The boss deals more damage to burning players
	{
		"multiply"		"1.5"		// Damage multiplier
		"melee"			"true"		// If only melee hits count
		
		"plugin_name"	"ff2r_attack_abilities"
	}
	
	"rage_spell"	// Casts a Halloween spell
	{
		"slot"			"0"			// Ability slot
		"spell"			"fireball"	// Spell (fireball, bats, orb, meteor, monoculus, skeletons, pumpkins, teleport), "random", or a projectile classname. Picks one at random from a list, such as "fireball ; bats"
		"speed"			"1100.0"	// Speed
		"crit"			"0.05"		// Crit chance (0.0 to 1.0). Doesn't work with "tf_projectile_rocket", use "rage_projectiles" for that
		"spread"		"0.0"		// Spread in degrees
		"by target"		"false"		// If the target casts it instead of the boss
		
		// Old settings that still work. Use "rage_repeat" instead
		"count"			"1"			// Number of spells
		"interval"		"0.2"		// Time between spells
		
		"plugin_name"	"ff2r_attack_abilities"
	}

	"special_airblast_speed"	// Projectiles speed up each time they are airblasted
	{
		"multiplier"	"1.2"		// Speed multiplier per airblast. 1.2 is 20% faster
		"maximum"		"3000.0"	// Max speed. A normal rocket has 1100
		"boss"			"false"		// If it works for airblasts by the boss
		"target"		"false"		// If it works for airblasts by the target
		"enemies"		"true"		// If it works for airblasts by enemies
		"allies"		"false"		// If it works for airblasts by allies
		
		"plugin_name"	"ff2r_attack_abilities"
	}
	
	"special_damage_multi"	// Changes the damage the boss deals. Other names, such as "special_damage_multi_2", multiply on top of each other
	{
		"players"	"2.0"	// Damage against players
		"buildings"	"2.0"	// Damage against buildings
		
		"plugin_name"	"ff2r_attack_abilities"
	}

	"rage_sentry_buster"	// Explodes like a Sentry Buster
	{
		"slot"			"0"	// Ability slot
		
		"death"			"false"	// If the boss also explodes on death. True if left blank
		"thirdperson"	"false"	// If the boss plays in third person
		"magnitude"		"750"	// Explosion magnitude
		"radius"		"300"	// Explosion radius
		"force"			"200.0"	// Explosion push force

		"plugin_name"	"ff2r_attack_abilities"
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
#include "freak_fortress_2/boss_config.sp"
#include "freak_fortress_2/parts.sp"
#include "freak_fortress_2/projectiles.sp"
#include "freak_fortress_2/subplugin.sp"
#include "freak_fortress_2/te_particle.sp"
#include "freak_fortress_2/tf2tools.sp"
#include "freak_fortress_2/abilities/damage_multi.sp"
#include "freak_fortress_2/abilities/sentry_buster.sp"

int BossLife[MAXTF2PLAYERS];	// Changes whenever a boss is removed, so old timers can tell
Handle HoldTimer[MAXTF2PLAYERS];

char TouchAbility[MAXTF2PLAYERS][64];

float Combo[MAXTF2PLAYERS];
float ComboUntil[MAXTF2PLAYERS];

int RepeatStop[MAXTF2PLAYERS];	// Goes up when the repeated parts of a boss have to end

float TouchUntil[MAXTF2PLAYERS];	// 0.0 when it doesn't hurt to touch this boss
float TouchedAt[MAXTF2PLAYERS];

int BeamSprite;

bool HasDrainBeam[MAXTF2PLAYERS];
float DrainAt[MAXTF2PLAYERS];

int LightningSprite;

float AttackUntil[MAXTF2PLAYERS];	// 0.0 when the boss attacks by hand
bool AttackAlternate[MAXTF2PLAYERS];
bool AttackSecond[MAXTF2PLAYERS];
float AttackLast[MAXTF2PLAYERS];

bool HasDamageLimit[MAXTF2PLAYERS];

bool HasAirblastSpeed[MAXTF2PLAYERS];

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
int ShotBoss[2049];	// User id of the boss
int ShotUser[2049];	// User id of who shot it, which can be the boss's target
float ShotDamage[2049];	// 0.0 when the projectile knows its damage by itself
float ShotStun[2049];
int TouchingShot;	// The shot that touches a player right now, and that player
int TouchedPlayer;
float ShotBlast[2049];
float ShotRadius[2049];
float ShotBuildings[2049];
int ShotLow[2049];
int ShotHigh[2049];
int ShotHitLow[2049];	// NO_SLOT for none
int ShotHitHigh[2049];
int ShotLastHit[2049];	// User id of the last enemy it touched, since some projectiles touch them more than once
float ShotTurn[2049];
float ShotTurnAt[2049];	// When it starts to turn
float ShotDirect[2049];	// Damage without an explosion
bool ShotCrit[2049];
ArrayList HomingShots;	// References

char BeamAbility[MAXTF2PLAYERS][64];
float BeamAt[MAXTF2PLAYERS];	// Next hit, 0.0 when there is no beam
float BeamUntil[MAXTF2PLAYERS];
bool BeamStarted[MAXTF2PLAYERS];
float BeamAngles[MAXTF2PLAYERS][3];

#define MASK_WALLS		(CONTENTS_SOLID|CONTENTS_WINDOW|CONTENTS_GRATE)
#define ROCKET_LIFE		8.0	// Rockets that fly out of the map would never end

#define ORB_TIME		4.8		// Time after which a ball of lightning is replaced
#define HARMLESS		"ff2r_harmless"	// Name of entities that only look dangerous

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
	Spot place;	// Where they rain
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

ArrayList BarrageList;
ArrayList BlastList;	// Refs of projectiles that blow up near enemies
ArrayList MeteorList;
ArrayList ParasiteList;
ArrayList MachineList;
ArrayList HaywireList;

int HaloSprite;
int ExplosionSprite;
bool MakingRocket;

#define MAX_ROCKET_STYLES	6
int StyleCount[MAXTF2PLAYERS];
char StyleAbility[MAXTF2PLAYERS][MAX_ROCKET_STYLES][64];

float OrbDamage[MAXTF2PLAYERS];	// Damage of the lightning ball of this boss, 0.0 for its own

// In the order of TFClassType
static const char ClassNames[][] = { "", "scout", "sniper", "soldier", "demoman", "medic", "heavy", "pyro", "spy", "engineer" };

float PierceUntil[MAXTF2PLAYERS];
char PierceAbility[MAXTF2PLAYERS][64];

Handle SyncText;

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

bool HasBurningDamage[MAXTF2PLAYERS];

bool HasDamageByClass[MAXTF2PLAYERS];
float DamageByClassUntil[MAXTF2PLAYERS];
float DamageByClass[MAXTF2PLAYERS][10];

static const char Spells[][][] =
{
	{ "fireball", "tf_projectile_spellfireball" },
	{ "bats", "tf_projectile_spellbats" },
	{ "orb", "tf_projectile_lightningorb" },
	{ "meteor", "tf_projectile_spellmeteorshower" },
	{ "monoculus", "tf_projectile_spellspawnboss" },
	{ "skeletons", "tf_projectile_spellspawnhorde" },
	{ "pumpkins", "tf_projectile_spellmirv" },
	{ "teleport", "tf_projectile_spelltransposeteleport" }
};

enum struct Hammer
{
	int boss;
	int life;
	int target;		// Userid of who it waits for, 0 once it falls
	float at;		// When it hits
	bool whoosh;
	float pos[3];
	float damage;
	float radius;
	float push;
	float reach;
	char icon[32];
}

ArrayList HammerList;
Handle HammerTimer;
char HammerIcon[32];	// Only while a hammer hits

public Plugin myinfo =
{
	name		=	"Freak Fortress 2: Overtime - Attack Abilities",
	author		=	"Batfoxkid, Autismobox",
	description	=	"Parts that hurt players",
	version		=	PLUGIN_VERSION,
	url			=	"https://github.com/Autismobox-TF2/Freak-Fortress-2-Overtime"
};

public void OnPluginStart()
{
	DamageMulti_PluginStart();
	
	RocketList = new ArrayList(sizeof(Rocket));
	BarrageList = new ArrayList(sizeof(Barrage));
	BlastList = new ArrayList();
	MeteorList = new ArrayList(sizeof(Meteors));
	ParasiteList = new ArrayList(sizeof(Parasite));
	MachineList = new ArrayList(sizeof(Machine));
	HaywireList = new ArrayList(sizeof(Haywire));
	HammerList = new ArrayList(sizeof(Hammer));

	SyncText = CreateHudSynchronizer();
	
	DebrisList = new ArrayList(sizeof(Debris));

	HookEvent("player_death", OnPlayerDeath);
	HookEvent("player_death", OnHammerDeath, EventHookMode_Pre);
	HookEvent("teamplay_round_start", OnRoundStart, EventHookMode_PostNoCopy);
	HookEvent("object_deflected", OnAirblast);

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
		{
			ReleaseHold(client);
			EndTouch(client);
		}
	}
}

public void OnMapStart()
{
	SentryBuster_MapStart();
	
	BeamSprite = PrecacheModel("materials/sprites/laserbeam.vmt");
	LightningSprite = PrecacheModel("materials/sprites/lgtning.vmt");

	HaloSprite = PrecacheModel("materials/sprites/halo01.vmt");
	ExplosionSprite = PrecacheModel("materials/sprites/zerogxplode.vmt");
	PrecacheSound("ambient/explosions/explode_1.wav");
	PrecacheSound("misc/halloween/strongman_fast_impact_01.wav");
	PrecacheSound("misc/halloween/strongman_fast_whoosh_01.wav");
	PrecacheSound("weapons/explode1.wav");
	PrecacheSound("weapons/sentry_rocket.wav");
	PrecacheSound("player/pl_scout_dodge_can_drink.wav");
	PrecacheSound("vo/sandwicheat09.mp3");
}

public void OnMapEnd()
{
	delete BlackHoles;
	delete BlackHoleTimer;
	AnyBlackHole = false;
	
	for(int client = 1; client <= MaxClients; client++)
	{
		delete HoldTimer[client];
		ForgetChanges(client);
		TouchUntil[client] = 0.0;
		AttackUntil[client] = 0.0;
	}

	RocketList.Clear();
	BarrageList.Clear();
	MeteorList.Clear();
	ParasiteList.Clear();
	MachineList.Clear();
	HaywireList.Clear();
	HammerList.Clear();
	delete HammerTimer;

	DebrisList.Clear();
	for(int client = 1; client <= MaxClients; client++)
	{
		ForgetClient(client);
	}
}

public void OnClientPutInServer(int client)
{
	SDKHook(client, SDKHook_OnTakeDamage, LimitTakeDamage);
	SDKHook(client, SDKHook_OnTakeDamageAlivePost, PlayerTookDamage);

	SDKHook(client, SDKHook_OnTakeDamage, PlayerTakeDamage);
	SDKHook(client, SDKHook_OnTakeDamagePost, PlayerTakeDamagePost);

	SDKHook(client, SDKHook_OnTakeDamage, PlayerTakeBossDamage);
	DamageMulti_PutInServer(client);
}

public void OnClientDisconnect(int client)
{
	delete HoldTimer[client];
	ForgetChanges(client);
	TouchUntil[client] = 0.0;
	AttackUntil[client] = 0.0;
}

void OnRoundStart(Event event, const char[] name, bool dontBroadcast)
{
	ClearAll();
}

public void FF2R_OnBossCreated(int client, BossData cfg, bool setup)
{
	DamageMulti_BossCreated(client, cfg);
	
	HasDamageLimit[client] = cfg.GetAbility("special_damage_limit").IsMyPlugin();
	HasAirblastSpeed[client] = cfg.GetAbility("special_airblast_speed").IsMyPlugin();
	if(cfg.GetAbility("special_black_hole").IsMyPlugin())
		AnyBlackHole = true;
	
	HasDrainBeam[client] = cfg.GetAbility("special_drain_beam").IsMyPlugin();
	DrainAt[client] = 0.0;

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

	HasBurningDamage[client] = cfg.GetAbility("special_burning_damage").IsMyPlugin();
	
	HasDamageByClass[client] = false;
}

public void FF2R_OnBossRemoved(int client)
{
	DamageMulti_BossRemoved(client);
	
	EndTouch(client);
	AttackUntil[client] = 0.0;
	
	BossLife[client]++;
	SentryBuster_BossRemoved(client);
	HasDrainBeam[client] = false;
	HasDamageLimit[client] = false;
	HasAirblastSpeed[client] = false;
	ReleaseHold(client);
	
	BeamAt[client] = 0.0;

	StyleCount[client] = 0;

	PierceUntil[client] = 0.0;
	
	HasBurningDamage[client] = false;
	HasDamageByClass[client] = false;
	DebrisUntil[client] = 0.0;
	RemoveBall(client);
}

public void FF2R_OnBossEquipped(int client, bool weapons)
{
	SentryBuster_BossEquipped(client, FF2R_GetBossData(client));
}

public void TF2_OnConditionRemoved(int client, TFCond condition)
{
	SentryBuster_ConditionRemoved(client, condition);
}

public void FF2R_OnAbility(int client, const char[] ability, AbilityData cfg)
{
	if(!StrContains(ability, "rage_sentry_buster", false))
	{
		SentryBuster_Rage(client);
		return;
	}
	
	if(!StrContains(ability, "rage_chain", false))
		Rage_Chain(client, cfg);
	else if(!StrContains(ability, "rage_damage", false))
		Rage_Damage(client, ability, cfg);
	else if(!StrContains(ability, "rage_strike", false))
		Rage_Strike(client, ability, cfg);
	else if(!StrContains(ability, "rage_hammer", false))
		Rage_Hammer(client, cfg);
	else if(!StrContains(ability, "rage_touch", false))
		Rage_Touch(client, ability, cfg);
	else if(!StrContains(ability, "rage_attack", false))
	{
		AttackUntil[client] = GetGameTime() + cfg.GetFloat("duration", 8.0);
		AttackAlternate[client] = cfg.GetBool("alternate", true);
		AttackLast[client] = 0.0;
	}
	else if(!StrContains(ability, "rage_bombs", false))
		Rage_Bombs(client, ability, cfg);
	else if(!StrContains(ability, "rage_projectiles", false))
		Rage_Projectiles(client, ability, cfg);
	else if(!StrContains(ability, "rage_beam", false))
		Rage_Beam(client, ability, cfg);
	else if(!StrContains(ability, "rage_trap", false))
		Rage_Trap(client, ability, cfg);

	if(!StrContains(ability, "rage_rocket_ring", false))
		Rage_RocketRing(client, ability, cfg);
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
		
		ArrayList places = GetPlaces(client, cfg);
		if(!places)
		{
			meteors.place.User = meteors.client;
			MeteorList.PushArray(meteors);
			return;
		}
		
		for(int i; i < places.Length; i++)
		{
			places.GetArray(i, meteors.place);
			MeteorList.PushArray(meteors);
		}
		delete places;
	}
	else if(!StrContains(ability, "rage_parasite", false))
		Rage_Parasite(client, ability, cfg);
	else if(!StrContains(ability, "rage_quake_machine", false))
		Rage_QuakeMachine(client, ability, cfg);
	else if(!StrContains(ability, "rage_lightning_orb", false))
		Rage_LightningOrb(client, ability, cfg);
	else if(!StrContains(ability, "rage_haywire", false))
		Rage_Haywire(client, ability, cfg);

	if(!StrContains(ability, "rage_pierce", false))
	{
		PierceUntil[client] = GetGameTime() + cfg.GetFloat("duration", 8.0);
		strcopy(PierceAbility[client], sizeof(PierceAbility[]), ability);
	}
	else if(!StrContains(ability, "rage_light_cross", false))
		Rage_LightCross(client, cfg);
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

	if(!StrContains(ability, "rage_spell", false))
		Rage_Spell(client, ability, cfg);
}

public void OnLibraryAdded(const char[] name)
{
	DamageMulti_LibraryAdded(name);
	Subplugin_LibraryAdded(name);
	TF2Tools_LibraryAdded(name);
}

public void OnLibraryRemoved(const char[] name)
{
	DamageMulti_LibraryRemoved(name);
	Subplugin_LibraryRemoved(name);
	TF2Tools_LibraryRemoved(name);
}

public Action OnPlayerRunCmd(int client, int &buttons, int &impulse, float vel[3], float angles[3])
{
	if(DebrisUntil[client] && HoldForDebris(client, buttons, vel))
		return Plugin_Changed;
	
	return (AttackUntil[client] && AttackAlone(client, buttons)) ? Plugin_Changed : Plugin_Continue;
}

public void OnPlayerRunCmdPost(int client, int buttons)
{
	if(BeamAt[client] && GetGameTime() >= BeamAt[client])
		Beam(client);

	if(TouchUntil[client])
		CheckTouch(client);

	if(HasDrainBeam[client] && (buttons & IN_ATTACK) && GetGameTime() >= DrainAt[client])
		DrainBeam(client);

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

void OnPlayerDeath(Event event, const char[] name, bool dontBroadcast)
{
	int client = GetClientOfUserId(event.GetInt("userid"));
	if(client && !(event.GetInt("death_flags") & TF_DEATHFLAG_DEADRINGER))
	{
		ReleaseHold(client);
		EndTouch(client);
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
	
	DoDamage(client, cfg);
	
	return left > 0 ? Plugin_Continue : Plugin_Stop;
}

void DoDamage(int client, ConfigData cfg)
{
	int type = cfg.GetInt("type");
	float share = cfg.GetFloat("max health");
	float falloff = cfg.GetFloat("falloff");
	float minimum = cfg.GetFloat("minimum");
	float distance = GetMaxDistance(cfg);
	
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
	Targets found;
	for(int group; group < Group_MAX; group++)
	{
		if(!HasAmount(cfg, group))
			continue;
		
		int count = GetAmountGroup(client, group, cfg, players, found);
		if(group == Group_Enemies)
			count = PickShare(players, count, cfg.GetFloat("share", 1.0));
		
		// Before anyone is hurt, as that can end the boss
		float damages[MAXTF2PLAYERS], ranges[MAXTF2PLAYERS];
		for(int i; i < count; i++)
		{
			char buffer[16];
			GetAmount(cfg, group, players[i], found, buffer, sizeof(buffer));
			damages[i] = StringToFloat(buffer);
			ranges[i] = group == Group_Listed ? GetMaxDistance(GetTargetsPart(cfg, found.Part[players[i]])) : distance;
		}
		
		for(int i; i < count; i++)
		{
			if(damages[i] <= 0.0)
				continue;
			
			float amount = damages[i] + share * float(GetEntProp(players[i], Prop_Data, "m_iMaxHealth"));
			if(falloff > 0.0 && ranges[i] > 0.0)
			{
				GetClientAbsOrigin(players[i], pos2);
				float part = (group == Group_Listed ? found.Away[players[i]] : GetVectorDistance(pos1, pos2)) / ranges[i];
				amount *= 1.0 - falloff * (part > 1.0 ? 1.0 : part);
				if(amount < minimum)
					amount = minimum;
			}
			
			if(amount > 0.0)
			{
				hit = true;
				if(group == Group_Boss || group == Group_Allies || (group == Group_Listed && GetClientTeam(players[i]) == GetClientTeam(client)))
				{
					// TF2 stops damage from teammates, so this comes from the map
					SDKHooks_TakeDamage(players[i], 0, 0, amount * multiply, type | DMG_PREVENT_PHYSICS_FORCE);
					continue;
				}
				
				healed += amount * multiply * heal;
				SDKHooks_TakeDamage(players[i], client, client, amount * multiply, type | DMG_PREVENT_PHYSICS_FORCE);
			}
		}
	}
	
	if(healed >= 1.0 && IsPlayerAlive(client))
	{
		int current = GetClientHealth(client);
		int health = current + RoundToFloor(healed);
		BossData boss = FF2R_GetBossData(client);
		int maximum = boss ? boss.MaxHealth : health;	// Of one life
		if(health > maximum)
			health = maximum;
		
		if(health > current)	// Somebody can have more than their maximum
			SetEntityHealth(client, health);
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

Action LimitTakeDamage(int victim, int &attacker, int &inflictor, float &damage, int &damagetype, int &weapon, float damageForce[3], float damagePosition[3], int damagecustom)
{
	bool player = attacker > 0 && attacker <= MaxClients;
	return PlayerTakeDamageRest(victim, attacker, player, damage, weapon);
}

Action PlayerTakeDamageRest(int victim, int attacker, bool player, float &damage, int weapon)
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
	
	return Plugin_Continue;
}

void Rage_Strike(int client, const char[] ability, ConfigData cfg)
{
	int times = cfg.GetInt("count", 1);
	if(HasTargets(cfg))
	{
		ArrayList places = GetPlaces(client, cfg);
		for(int i; i < places.Length; i++)
		{
			Spot place;
			places.GetArray(i, place);
			StrikePlace(client, ability, cfg, place);
			RepeatStrike(client, ability, cfg, place.User, times, place);
		}
		delete places;
		return;
	}
	
	Spot none;
	int players[MAXTF2PLAYERS], count = -1;
	int where = GetWhere(cfg);
	if(where != -1)
	{
		if(where != WHERE_LOOK && where != Group_Boss)
			count = GetGroupWithin(client, where, GetWhereDistance(cfg), 0.0, players);
	}
	else if(cfg.GetBool("target", false) || cfg.GetBool("enemies", false))
	{
		count = GetGroup(client, cfg.GetBool("enemies", false) ? Group_Enemies : Group_Target, cfg, players);
	}
	
	if(count != -1)
	{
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
			RepeatStrike(client, ability, cfg, GetClientUserId(players[i]), times, none);
		}
		return;
	}
	
	StrikeOnce(client, ability, cfg, 0);
	RepeatStrike(client, ability, cfg, 0, times, none);
}

// The same for a place of "targets"
void StrikePlace(int client, const char[] ability, ConfigData cfg, Spot place)
{
	LookAgain(client, cfg, place);
	
	float pos[3];
	place.Get(pos);
	StrikeAt(client, ability, cfg, pos);
	if(cfg.GetBool("hammer"))
	{
		int target = GetClientOfUserId(place.User);
		DropHammer(target ? target : client, pos);
	}
}

void StrikeOnce(int client, const char[] ability, ConfigData cfg, int target)
{
	float pos[3];
	int where = GetWhere(cfg);
	if(target)
	{
		GetClientAbsOrigin(target, pos);
	}
	else if(where == -1 ? cfg.GetBool("aim", true) : where == WHERE_LOOK)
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

void RepeatStrike(int client, const char[] ability, ConfigData cfg, int target, int times, Spot place)
{
	if(times < 2)
		return;
	
	DataPack pack;
	CreateDataTimer(cfg.GetFloat("interval", 0.5), Timer_RepeatStrike, pack, TIMER_FLAG_NO_MAPCHANGE|TIMER_REPEAT);
	pack.WriteCell(GetClientUserId(client));
	pack.WriteCell(BossLife[client]);
	pack.WriteCell(target);
	pack.WriteString(ability);
	pack.WriteFloatArray(place.Pos, sizeof(place.Pos));
	pack.WriteCell(place.Look);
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
	
	Spot place;
	place.User = target ? GetClientUserId(target) : 0;
	pack.ReadFloatArray(place.Pos, sizeof(place.Pos));
	place.Look = pack.ReadCell();
	
	DataPackPos at = pack.Position;
	int left = pack.ReadCell();
	if(HasTargets(cfg))
		StrikePlace(client, ability, cfg, place);
	else
		StrikeOnce(client, ability, cfg, target);
	
	if(left < 2)
		return Plugin_Stop;
	
	pack.Position = at;
	pack.WriteCell(left - 1);
	return Plugin_Continue;
}

// The hammer of Helltower, which comes from behind the player
void DropHammer(int client, const float where[3], int seconds = 3)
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
		char output[32];
		FormatEx(output, sizeof(output), "OnUser1 !self:Kill::%d:1", seconds);
		SetVariantString(output);
		AcceptEntityInput(entity, "AddOutput");
		AcceptEntityInput(entity, "FireUser1");
	}
	
	PrecacheSound(SwingSound);
	EmitSoundToAll(SwingSound, _, _, _, _, 0.25, _, _, where);
}

void Rage_Hammer(int client, ConfigData cfg)
{
	Hammer hammer;
	hammer.boss = GetClientUserId(client);
	hammer.life = BossLife[client];
	hammer.damage = cfg.GetFloat("damage", 999999.0);
	hammer.radius = cfg.GetFloat("radius", 60.0);
	hammer.push = cfg.GetFloat("push", 500.0);
	hammer.reach = cfg.GetFloat("push distance", 500.0);
	if(!cfg.GetString("icon", hammer.icon, sizeof(hammer.icon)))
		strcopy(hammer.icon, sizeof(hammer.icon), "necro_smasher");
	
	bool wait = cfg.GetBool("wait", false);
	
	int players[MAXTF2PLAYERS];
	for(int group; group < Group_MAX; group++)
	{
		if(!IsChosen(cfg, group, Group_Enemies))
			continue;
		
		int count = GetGroup(client, group, cfg, players);
		for(int i; i < count; i++)
		{
			bool ground = view_as<bool>(GetEntityFlags(players[i]) & FL_ONGROUND);
			if(!ground && !wait)
				continue;
			
			hammer.target = GetClientUserId(players[i]);
			if(ground)
				SwingHammer(hammer, players[i]);
			
			HammerList.PushArray(hammer);
		}
	}
	
	if(HammerList.Length && !HammerTimer)
		HammerTimer = CreateTimer(0.1, Timer_Hammers, _, TIMER_REPEAT);
}

void SwingHammer(Hammer hammer, int client)
{
	GetClientAbsOrigin(client, hammer.pos);
	DropHammer(client, hammer.pos, 5);
	hammer.target = 0;
	hammer.at = GetGameTime() + 1.3;	// The animation takes this long
	hammer.whoosh = false;
}

Action Timer_Hammers(Handle timer)
{
	float time = GetGameTime() + 0.01;	// Timers can be a tick early
	for(int i = HammerList.Length - 1; i >= 0; i--)
	{
		Hammer hammer;
		HammerList.GetArray(i, hammer);
		if(hammer.target)
		{
			int target = GetClientOfUserId(hammer.target);
			if(!target || !IsClientInGame(target) || !IsPlayerAlive(target))
			{
				HammerList.Erase(i);
			}
			else if(GetEntityFlags(target) & FL_ONGROUND)
			{
				SwingHammer(hammer, target);
				HammerList.SetArray(i, hammer);
			}
		}
		else if(hammer.at <= time)
		{
			HammerList.Erase(i);
			HitHammer(hammer);
		}
		else if(!hammer.whoosh && hammer.at - 0.3 <= time)
		{
			hammer.whoosh = true;
			HammerList.SetArray(i, hammer);
			EmitSoundToAll("misc/halloween/strongman_fast_whoosh_01.wav", _, _, _, _, _, _, _, hammer.pos);
		}
	}
	
	if(HammerList.Length)
		return Plugin_Continue;
	
	HammerTimer = null;
	return Plugin_Stop;
}

void HitHammer(Hammer hammer)
{
	EmitSoundToAll("ambient/explosions/explode_1.wav", _, _, _, _, _, _, _, hammer.pos);
	EmitSoundToAll("misc/halloween/strongman_fast_impact_01.wav", _, _, _, _, _, _, _, hammer.pos);
	ShakeGround(hammer.pos, 1500.0, 10.0, 1.0, 2.5);
	
	int entity = CreateEntityByName("info_target");
	if(entity != -1)
	{
		DispatchSpawn(entity);
		SetEdictFlags(entity, FL_EDICT_ALWAYS);
		TeleportEntity(entity, hammer.pos);
		AttachParticle(entity, "hammer_impact_button", 5.0, 10.0);
		AttachParticle(entity, "hammer_bones_kickup", 5.0, 10.0);
		KillLater(entity);
	}
	
	bool hit;
	for(int target = 1; target <= MaxClients; target++)
	{
		if(!IsClientInGame(target) || !IsPlayerAlive(target))
			continue;
		
		float vec[3];
		GetClientAbsOrigin(target, vec);
		float distance = GetVectorDistance(hammer.pos, vec);
		if(distance <= hammer.radius)
		{
			hit = true;
			if(hammer.damage > 0.0 && (!FF2R_GetBossData(target) || FF2R_GetClientMinion(target)))
			{
				// They are their own attacker, so nobody gets the kill and teammates get hurt too
				strcopy(HammerIcon, sizeof(HammerIcon), hammer.icon);
				SDKHooks_TakeDamage(target, target, target, hammer.damage, DMG_CLUB|DMG_BLAST|DMG_ALWAYSGIB);
				HammerIcon[0] = 0;
			}
		}
		
		// After the damage, which would throw them too
		if(hammer.push != 0.0 && distance <= hammer.reach && IsPlayerAlive(target))
			ThrowFrom(target, hammer.pos, hammer.push);
	}
	
	int client = GetClientOfUserId(hammer.boss);
	if(client && hammer.life == BossLife[client])
		FF2R_EmitBossSoundToAll(hit ? "sound_hammer_hit" : "sound_hammer_miss", client);
}

// 30 degrees up, and half of the speed up on top of that
void ThrowFrom(int client, const float from[3], float speed)
{
	float vec[3], ang[3];
	GetClientAbsOrigin(client, vec);
	SubtractVectors(vec, from, vec);
	GetVectorAngles(vec, ang);
	ang[0] -= 30.0;
	GetAngleVectors(ang, vec, NULL_VECTOR, NULL_VECTOR);
	ScaleVector(vec, speed);
	vec[2] += FloatAbs(speed) * 0.5;
	TeleportEntity(client, NULL_VECTOR, NULL_VECTOR, vec);
}

Action OnHammerDeath(Event event, const char[] name, bool dontBroadcast)
{
	if(!HammerIcon[0])
		return Plugin_Continue;
	
	event.SetString("weapon", HammerIcon);
	event.SetString("weapon_logclassname", HammerIcon);
	return Plugin_Changed;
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
	if(GetStringOrBlank(cfg, "particle", effect, sizeof(effect), "asplode_hoodoo"))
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

void PlayerTookDamage(int victim, int attacker, int inflictor, float damage, int damagetype, int weapon, const float damageForce[3], const float damagePosition[3], int damagecustom)
{
	int shot = GetShot(victim, attacker, inflictor);
	if(shot && ShotStun[shot] > 0.0 && IsPlayerAlive(victim))
		TF2Tools_StunPlayer(victim, ShotStun[shot], 0.0, TF_STUNFLAGS_NORMALBONK, attacker);
}

// For players who are leaving
void ForgetChanges(int client)
{
	TouchedAt[client] = 0.0;
	Combo[client] = 0.0;
	ComboUntil[client] = 0.0;
}

bool TraceNoEntities(int entity, int contentsMask)
{
	return !entity;
}

void KillAfter(int entity, float time)
{
	char buffer[64];
	FormatEx(buffer, sizeof(buffer), "OnUser1 !self:Kill::%.1f:1", time);
	SetVariantString(buffer);
	AcceptEntityInput(entity, "AddOutput");
	AcceptEntityInput(entity, "FireUser1");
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
		SetFuse(entity, cfg.GetFloat("fuse"));
		if(model[0])
			SetEntityModel(entity, model);
		
		TeleportEntity(entity, pos, vel, vel);
	}
	
	return Plugin_Continue;
}

public void OnEntityCreated(int entity, const char[] classname)
{
	DamageMulti_EntityCreated(entity, classname);
	
	if(!StrContains(classname, "tf_projectile_"))
		SDKHook(entity, SDKHook_SpawnPost, ProjectileSpawnPost);

	if(!MakingRocket && (StrEqual(classname, "tf_projectile_rocket") || StrEqual(classname, "tf_projectile_energy_ball")))
		RequestFrame(Frame_StyleRocket, EntIndexToEntRef(entity));
}

int GetProjectileOwner(int entity)
{
	int owner = GetEntPropEnt(entity, Prop_Send, "m_hOwnerEntity");
	if(owner > MaxClients && HasEntProp(owner, Prop_Send, "m_hBuilder"))
		owner = GetEntPropEnt(owner, Prop_Send, "m_hBuilder");
	
	return (owner > 0 && owner <= MaxClients && IsClientInGame(owner)) ? owner : 0;
}

void OnAirblast(Event event, const char[] name, bool dontBroadcast)
{
	// 0 is a player, others are projectiles
	int entity = event.GetInt("object_entindex");
	int by = GetClientOfUserId(event.GetInt("userid"));
	if(!event.GetInt("weaponid") || !by || entity <= MaxClients || !IsValidEntity(entity))
		return;
	
	float multiplier, maximum;
	for(int client = 1; client <= MaxClients; client++)
	{
		if(!HasAirblastSpeed[client] || !IsClientInGame(client) || !IsPlayerAlive(client))
			continue;
		
		BossData boss = FF2R_GetBossData(client);
		AbilityData cfg;
		if(boss)
			cfg = boss.GetAbility("special_airblast_speed");
		
		if(!cfg || !WorksForAirblast(client, by, cfg))
			continue;
		
		// Two bosses with this don't add up
		float value = cfg.GetFloat("multiplier", 1.2);
		if(value > multiplier)
		{
			multiplier = value;
			maximum = cfg.GetFloat("maximum", 3000.0);
		}
	}
	
	if(multiplier <= 0.0 || multiplier == 1.0)
		return;
	
	DataPack pack = new DataPack();
	pack.WriteCell(EntIndexToEntRef(entity));
	pack.WriteFloat(multiplier);
	pack.WriteFloat(maximum);
	RequestFrame(Frame_Airblasted, pack);	// The game gives it its new direction first
}

bool WorksForAirblast(int client, int by, ConfigData cfg)
{
	if(by == client)
		return IsChosen(cfg, Group_Boss, Group_Enemies);
	
	if(by == GetTarget(client) && IsChosen(cfg, Group_Target, Group_Enemies))
		return true;
	
	return IsChosen(cfg, GetClientTeam(by) == GetClientTeam(client) ? Group_Allies : Group_Enemies, Group_Enemies);
}

void Frame_Airblasted(DataPack pack)
{
	pack.Reset();
	int ref = pack.ReadCell();
	int entity = EntRefToEntIndex(ref);
	if(entity == INVALID_ENT_REFERENCE)
	{
		delete pack;
		return;
	}
	
	float multiplier = pack.ReadFloat();
	float maximum = pack.ReadFloat();
	if(GetEntityMoveType(entity) != MOVETYPE_VPHYSICS)
	{
		float vel[3];
		GetEntPropVector(entity, Prop_Data, "m_vecAbsVelocity", vel);
		SpeedUp(entity, vel, multiplier, maximum);
		delete pack;
		return;
	}
	
	// Only the physics engine knows the speed of pipes and jars, so see how far it goes in a frame
	float pos[3];
	GetEntPropVector(entity, Prop_Data, "m_vecAbsOrigin", pos);
	pack.Reset(true);
	pack.WriteCell(ref);
	pack.WriteFloat(multiplier);
	pack.WriteFloat(maximum);
	pack.WriteFloatArray(pos, sizeof(pos));
	pack.WriteFloat(GetGameTime());
	RequestFrame(Frame_AirblastedPhysics, pack);
}

void Frame_AirblastedPhysics(DataPack pack)
{
	pack.Reset();
	int entity = EntRefToEntIndex(pack.ReadCell());
	float multiplier = pack.ReadFloat();
	float maximum = pack.ReadFloat();
	float before[3], vel[3];
	pack.ReadFloatArray(before, sizeof(before));
	float time = GetGameTime() - pack.ReadFloat();
	delete pack;
	
	if(entity == INVALID_ENT_REFERENCE || time <= 0.0)
		return;
	
	GetEntPropVector(entity, Prop_Data, "m_vecAbsOrigin", vel);
	SubtractVectors(vel, before, vel);
	ScaleVector(vel, 1.0 / time);
	SpeedUp(entity, vel, multiplier, maximum);
}

void SpeedUp(int entity, float vel[3], float multiplier, float maximum)
{
	float speed = GetVectorLength(vel);
	if(speed < 1.0)
		return;
	
	// Never slows down one that was faster already
	float wanted = speed * multiplier;
	if(multiplier > 1.0 && wanted > maximum)
		wanted = maximum > speed ? maximum : speed;
	
	ScaleVector(vel, wanted / speed);
	TeleportEntity(entity, NULL_VECTOR, NULL_VECTOR, vel);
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
				BlastList.Push(EntIndexToEntRef(entity));	// Rockets have no Think to hook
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

void RunBlasts()
{
	for(int i = BlastList.Length - 1; i >= 0; i--)
	{
		int entity = EntRefToEntIndex(BlastList.Get(i));
		if(entity == INVALID_ENT_REFERENCE)
		{
			BlastList.Erase(i);
		}
		else
		{
			ProjectileThink(entity);
		}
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
	
	char buffer[PLATFORM_MAX_PATH];
	if(GetStringOrBlank(cfg, "particle", buffer, sizeof(buffer), "ExplosionCore_MidAir"))
		ShowParticle(pos1, buffer, 1.0);
	
	if(GetStringOrBlank(cfg, "sound", buffer, sizeof(buffer), "weapons/explode3.wav"))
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
	char from[8];
	cfg.GetString("from", from, sizeof(from), "eyes");
	ArrayList places;
	if(!StrEqual(from, "eyes", false))
		places = GetPlaces(client, cfg);
	
	if(!places)
	{
		Spot place;
		place.User = GetClientUserId(client);
		StartProjectiles(client, ability, cfg, place);
		return;
	}
	
	for(int i; i < places.Length; i++)
	{
		Spot place;
		places.GetArray(i, place);
		StartProjectiles(client, ability, cfg, place);
	}
	delete places;
}

void StartProjectiles(int client, const char[] ability, ConfigData cfg, Spot place)
{
	int shooter = GetCaster(client, cfg);
	if(!shooter)
		return;
	
	int count = cfg.GetInt("count", 1);
	float interval = cfg.GetFloat("interval");
	if(interval <= 0.0)
	{
		for(int i; i < count; i++)
		{
			ShootProjectile(client, shooter, cfg, i, place);
		}
		return;
	}
	
	if(interval < 0.01)
		interval = 0.01;
	
	if(cfg.GetBool("freeze", false))
		HoldPlayer(shooter, interval * float(count), true);
	
	DataPack pack;
	
	// Timers are only checked every 0.1 seconds, below that several shots go at once
	int burst = interval < 0.1 ? RoundToNearest(0.1 / interval) : 1;
	CreateDataTimer(interval < 0.1 ? 0.1 : interval, Timer_Projectiles, pack, TIMER_FLAG_NO_MAPCHANGE|TIMER_REPEAT);
	pack.WriteCell(GetClientUserId(client));
	pack.WriteCell(BossLife[client]);
	pack.WriteCell(GetClientUserId(shooter));
	pack.WriteString(ability);
	pack.WriteCell(place.User);
	pack.WriteFloatArray(place.Pos, sizeof(place.Pos));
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
	
	int shooter = GetClientOfUserId(pack.ReadCell());
	if(!shooter || !IsPlayerAlive(shooter))
		return Plugin_Stop;
	
	char ability[64];
	pack.ReadString(ability, sizeof(ability));
	
	BossData boss = FF2R_GetBossData(client);
	AbilityData cfg;
	if(boss)
		cfg = boss.GetAbility(ability);
	
	if(!cfg)
		return Plugin_Stop;
	
	Spot place;
	place.User = pack.ReadCell();
	pack.ReadFloatArray(place.Pos, sizeof(place.Pos));
	int count = pack.ReadCell();
	int burst = pack.ReadCell();
	DataPackPos position = pack.Position;
	int shot = pack.ReadCell();
	
	for(int i; i < burst && shot < count; i++)
	{
		ShootProjectile(client, shooter, cfg, shot, place);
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

float SkyAngle(ConfigData cfg)
{
	float angle = cfg.GetFloat("steepness", 50.0);
	return angle > 89.5 ? 89.5 : angle;
}

void ShootProjectile(int boss, int client, ConfigData cfg, int shot, Spot place)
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
		float start[3];
		place.Get(start);
		pos = start;
		pos[0] += GetRandomFloat(-radius, radius);
		pos[1] += GetRandomFloat(-radius, radius);
		pos[2] += sky ? cfg.GetFloat("height", 800.0) : 10.0;
		ang[0] = sky ? GetRandomFloat(SkyAngle(cfg), 89.5) : -90.0;
		ang[1] = GetRandomFloat(-180.0, 180.0);
		
		// Below a roof they fall from the ceiling
		if(sky)
		{
			if(place.User == GetClientUserId(client))
				GetClientEyePosition(client, start);
			else
				start[2] += 40.0;
			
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
	{
		SetEntPropFloat(entity, Prop_Data, "m_flDamage", damage);
		if(cfg.GetBool("cannonball"))
		{
			SetEntProp(entity, Prop_Send, "m_iType", 3);
		}
		else
		{
			// The game has another damage for a direct hit
			SetEntDataFloat(entity, GetDamageOffset(entity), damage, true);
		}
	}
	
	TeleportEntity(entity, pos, ang, NULL_VECTOR);
	DispatchSpawn(entity);
	
	if(GetEntProp(entity, Prop_Send, "m_CollisionGroup") == 24)
		SetEntProp(entity, Prop_Send, "m_CollisionGroup", 27);	// Rockets that start in the same place don't hit each other
	
	float hit;
	if(pipe)
		SetFuse(entity, cfg.GetFloat("fuse"));
	else if(StrEqual(classname, "tf_projectile_rocket") || StrEqual(classname, "tf_projectile_sentryrocket"))
		SetEntDataFloat(entity, GetDamageOffset(entity), damage, true);
	else if(StrEqual(classname, "tf_projectile_energy_ball"))
		SetEntDataFloat(entity, GetDamageOffset(entity), cfg.GetFloat("damage"), true);
	else if(StrContains(classname, "tf_projectile_spell") != 0)
		hit = cfg.GetFloat("damage");	// Other kinds always do their own damage, so it changes when they hit
	
	if(cfg.GetString("model", buffer, sizeof(buffer)) && PrecacheModel(buffer))
		SetEntityModel(entity, buffer);
	
	float scale = cfg.GetFloat("model scale", 1.0);
	if(scale != 1.0)
		SetEntPropFloat(entity, Prop_Send, "m_flModelScale", scale);
	
	float spin[3];
	spin[1] = cfg.GetFloat("spin");
	if(spin[1] != 0.0)
		SetEntPropVector(entity, Prop_Data, "m_vecAngVelocity", spin);
	
	float hover = cfg.GetFloat("hover");
	if(hover > 0.0)
	{
		HangShot(entity, pos, ang, vel, hover);
	}
	else
	{
		TeleportEntity(entity, pos, ang, vel);
	}
	
	if(cfg.GetString("particle", buffer, sizeof(buffer)))
		AttachParticle(entity, buffer, 30.0, 0.0);
	
	if(entity < sizeof(ShotRef))
	{
		ShotRef[entity] = EntIndexToEntRef(entity);
		ShotBoss[entity] = GetClientUserId(boss);
		ShotUser[entity] = GetClientUserId(client);
		ShotDamage[entity] = hit;
		ShotStun[entity] = cfg.GetFloat("stun");
		ShotBlast[entity] = cfg.GetFloat("blast");
		ShotRadius[entity] = cfg.GetFloat("blast radius", 150.0);
		ShotBuildings[entity] = cfg.GetFloat("blast buildings");
		ShotLow[entity] = GetSlot(cfg, "blast low", GetSlot(cfg, "blast high", 0));
		ShotHigh[entity] = GetSlot(cfg, "blast high", ShotLow[entity]);
		
		ShotHitHigh[entity] = GetSlot(cfg, "hit high", GetSlot(cfg, "hit low"));
		ShotHitLow[entity] = GetSlot(cfg, "hit low", ShotHitHigh[entity]);
		ShotLastHit[entity] = 0;
		ShotTurn[entity] = cfg.GetFloat("homing");
		ShotTurnAt[entity] = GetGameTime() + hover;
		if(ShotTurn[entity] > 0.0 && !pipe)
		{
			if(!HomingShots)
				HomingShots = new ArrayList();
			
			HomingShots.Push(ShotRef[entity]);
		}
		
		if(hit > 0.0 || ShotStun[entity] > 0.0 || ShotHitLow[entity] != NO_SLOT)
		{
			SDKHook(entity, SDKHook_Touch, ShotTouch);
			SDKHook(entity, SDKHook_TouchPost, ShotTouchPost);
		}
		
		if(!cfg.GetBool("splash", true) && (StrEqual(classname, "tf_projectile_rocket") || StrEqual(classname, "tf_projectile_sentryrocket")))
		{
			ShotDirect[entity] = damage;
			ShotCrit[entity] = crit;
			SDKHook(entity, SDKHook_StartTouch, DirectTouch);
			SDKHook(entity, SDKHook_Touch, DirectTouch);
		}
	}
	
	if(cfg.GetString("sound", buffer, sizeof(buffer)))
	{
		PrecacheSound(buffer);
		EmitSoundToAll(buffer, StrEqual(from, "eyes", false) ? client : entity, SNDCHAN_STATIC, SNDLEVEL_TRAFFIC);
	}
}

// Waits a bit away from the shooter, in the direction it will fly
void HangShot(int entity, const float pos[3], const float ang[3], const float vel[3], float time)
{
	float at[3], dir[3];
	GetAngleVectors(ang, dir, NULL_VECTOR, NULL_VECTOR);
	for(int i; i < 3; i++)
	{
		at[i] = pos[i] + dir[i] * 100.0;
	}
	
	TR_TraceRayFilter(pos, at, MASK_SOLID, RayType_EndPoint, TraceRay_World);
	if(TR_DidHit())
	{
		TR_GetEndPosition(at);
		for(int i; i < 3; i++)
		{
			at[i] -= dir[i] * 20.0;
		}
	}
	TeleportEntity(entity, at, ang, view_as<float>({0.0, 0.0, 0.0}));
	
	DataPack pack;
	CreateDataTimer(time, Timer_ReleaseShot, pack, TIMER_FLAG_NO_MAPCHANGE);
	pack.WriteCell(EntIndexToEntRef(entity));
	pack.WriteFloatArray(vel, sizeof(vel));
}

Action Timer_ReleaseShot(Handle timer, DataPack pack)
{
	pack.Reset();
	int entity = EntRefToEntIndex(pack.ReadCell());
	if(entity == INVALID_ENT_REFERENCE)
		return Plugin_Continue;
	
	float vel[3];
	pack.ReadFloatArray(vel, sizeof(vel));
	
	// A Pyro who airblasted it in the meantime sends it where they look
	int client = GetProjectileOwner(entity);
	if(client && GetClientUserId(client) != ShotUser[entity])
	{
		float ang[3], dir[3];
		GetClientEyeAngles(client, ang);
		GetAngleVectors(ang, dir, NULL_VECTOR, NULL_VECTOR);
		ScaleVector(dir, GetVectorLength(vel));
		TeleportEntity(entity, NULL_VECTOR, ang, dir);
		return Plugin_Continue;
	}
	
	TeleportEntity(entity, NULL_VECTOR, NULL_VECTOR, vel);
	return Plugin_Continue;
}

// A rocket that hits without an explosion
Action DirectTouch(int entity, int other)
{
	int client = GetProjectileOwner(entity);
	if((client && other == client) || (other > MaxClients && HasEntProp(other, Prop_Send, "m_usSolidFlags") && GetEntProp(other, Prop_Send, "m_usSolidFlags") & 0x000C))	// Not solid, or a trigger
		return Plugin_Handled;
	
	SDKUnhook(entity, SDKHook_StartTouch, DirectTouch);
	SDKUnhook(entity, SDKHook_Touch, DirectTouch);
	SDKHook(entity, SDKHook_StartTouch, BlockTouch);
	SDKHook(entity, SDKHook_Touch, BlockTouch);
	
	if(client && other && HasEntProp(other, Prop_Send, "m_iTeamNum") && GetEntProp(other, Prop_Send, "m_iTeamNum") != GetClientTeam(client))
		SDKHooks_TakeDamage(other, entity, client, ShotDirect[entity], (ShotCrit[entity] ? DMG_CRIT : DMG_GENERIC)|DMG_PREVENT_PHYSICS_FORCE);
	
	RequestFrame(Frame_RemoveShot, EntIndexToEntRef(entity));
	return Plugin_Handled;
}

Action BlockTouch(int entity, int other)
{
	return Plugin_Handled;
}

void Frame_RemoveShot(int ref)
{
	int entity = EntRefToEntIndex(ref);
	if(entity != INVALID_ENT_REFERENCE)
		RemoveEntity(entity);
}

// If it is a projectile of "rage_projectiles"
bool IsShot(int entity)
{
	return entity > MaxClients && entity < sizeof(ShotRef) && ShotRef[entity] && ShotRef[entity] == EntIndexToEntRef(entity);
}

// The shot of "rage_projectiles" that does this damage, or 0
int GetShot(int victim, int attacker, int inflictor)
{
	// The game doesn't tell what did the damage of syringes and cleavers, but they do it while they touch
	// It gives -1 before the damage and 0 after it
	if(inflictor < 1 && IsShot(TouchingShot) && TouchedPlayer == victim && GetProjectileOwner(TouchingShot) == attacker)
		return TouchingShot;
	
	return IsShot(inflictor) ? inflictor : 0;
}

Action ShotTouch(int entity, int other)
{
	TouchingShot = 0;
	if(other > 0 && other <= MaxClients)
	{
		TouchingShot = entity;
		TouchedPlayer = other;
		
		if(ShotHitLow[entity] != NO_SLOT && ShotLastHit[entity] != GetClientUserId(other))
		{
			int client = GetProjectileOwner(entity);
			if(client && GetClientUserId(client) == ShotUser[entity] && IsPlayerAlive(client) && IsPlayerAlive(other) && GetClientTeam(client) != GetClientTeam(other))	// A Pyro who airblasts it becomes the owner
			{
				ShotLastHit[entity] = GetClientUserId(other);
				
				// After its own damage
				DataPack pack = new DataPack();
				pack.WriteCell(ShotBoss[entity]);
				pack.WriteCell(ShotLastHit[entity]);
				pack.WriteCell(ShotHitLow[entity]);
				pack.WriteCell(ShotHitHigh[entity]);
				RequestFrame(Frame_ShotHit, pack);
			}
		}
	}
	return Plugin_Continue;
}

void Frame_ShotHit(DataPack pack)
{
	pack.Reset();
	int client = GetClientOfUserId(pack.ReadCell());
	int target = GetClientOfUserId(pack.ReadCell());
	int low = pack.ReadCell();
	int high = pack.ReadCell();
	delete pack;
	
	if(client && target && IsPlayerAlive(client) && IsPlayerAlive(target) && FF2R_GetBossData(client))
	{
		SetTarget(client, target);
		DoSlot(client, low, high);
	}
}

void RunHoming()
{
	for(int i = HomingShots.Length - 1; i >= 0; i--)
	{
		int entity = EntRefToEntIndex(HomingShots.Get(i));
		if(entity == INVALID_ENT_REFERENCE)
		{
			HomingShots.Erase(i);
			continue;
		}
		
		int client = GetProjectileOwner(entity);
		if(!client || ShotTurnAt[entity] > GetGameTime())
			continue;
		
		float pos[3], pos2[3], vel[3], want[3];
		GetEntPropVector(entity, Prop_Data, "m_vecAbsOrigin", pos);
		GetEntPropVector(entity, Prop_Data, "m_vecAbsVelocity", vel);
		float speed = NormalizeVector(vel, vel);
		if(speed < 1.0)
			continue;
		
		int players[MAXTF2PLAYERS];
		int count = GetGroup(client, Group_Enemies, null, players);
		float nearest = NO_LIMIT;
		for(int a; a < count; a++)
		{
			if(TF2_IsPlayerInCondition(players[a], TFCond_Cloaked))
				continue;
			
			GetClientAbsOrigin(players[a], pos2);
			pos2[2] += 45.0;
			float distance = GetVectorDistance(pos, pos2);
			if(distance < nearest && CanSee(pos, pos2))
			{
				nearest = distance;
				SubtractVectors(pos2, pos, want);
			}
		}
		
		if(nearest == NO_LIMIT)
			continue;
		
		// Turns by at most this part of the way
		NormalizeVector(want, want);
		float dot = GetVectorDotProduct(vel, want);
		float angle = RadToDeg(ArcCosine(dot > 1.0 ? 1.0 : (dot < -1.0 ? -1.0 : dot)));
		float turn = ShotTurn[entity] * GetTickInterval();
		if(angle > turn)
		{
			// Straight behind there is no way to turn, so it goes around by the side
			if(angle > 179.0)
			{
				want[0] = -vel[1];
				want[1] = vel[0];
				want[2] = 0.0;
			}
			
			float part = Sine(DegToRad(turn)) / Sine(DegToRad(angle > 179.0 ? 90.0 : angle));
			float rest = Sine(DegToRad((angle > 179.0 ? 90.0 : angle) - turn)) / Sine(DegToRad(angle > 179.0 ? 90.0 : angle));
			for(int a; a < 3; a++)
			{
				want[a] = vel[a] * rest + want[a] * part;
			}
			NormalizeVector(want, want);
		}
		
		float ang[3];
		GetVectorAngles(want, ang);
		ScaleVector(want, speed);
		TeleportEntity(entity, NULL_VECTOR, ang, want);
	}
}

void ShotTouchPost(int entity, int other)
{
	TouchingShot = 0;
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
	
	int boss = ShotUser[entity] == GetClientUserId(client) ? GetClientOfUserId(ShotBoss[entity]) : 0;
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
		
		if(low && boss && IsPlayerAlive(players[i]))	// A Pyro who airblasts it becomes the owner
		{
			SetTarget(boss, players[i]);
			DoSlot(boss, low, high);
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
	if(!client && HasEntProp(entity, Prop_Send, "m_hThrower"))	// Grenades have no owner
		client = GetEntPropEnt(entity, Prop_Send, "m_hThrower");
	
	if(client < 1 || client > MaxClients || !IsClientInGame(client) || !IsPlayerAlive(client))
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
	if(!EndEndlessAfter(entity, effect, duration))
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

void Rage_Trap(int client, const char[] ability, ConfigData cfg)
{
	char model[PLATFORM_MAX_PATH];
	if(!cfg.GetString("model", model, sizeof(model)) || !PrecacheModel(model))
	{
		LogError("[Boss] '%s' is missing 'model', or the file can't be used: '%s'", ability, model);
		return;
	}
	
	float throwing = cfg.GetFloat("throw");
	ArrayList places;
	if(throwing <= 0.0)
		places = GetPlaces(client, cfg);
	
	if(!places)
	{
		float pos[3], ang[3];
		GetClientEyePosition(client, pos);
		GetClientEyeAngles(client, ang);
		PlaceTrap(client, ability, cfg, model, throwing, pos, ang);
		return;
	}
	
	for(int i; i < places.Length; i++)
	{
		// Down to the ground
		Spot place;
		places.GetArray(i, place);
		place.Pos[2] += 40.0;
		PlaceTrap(client, ability, cfg, model, throwing, place.Pos, {90.0, 0.0, 0.0});
	}
	delete places;
}

void PlaceTrap(int client, const char[] ability, ConfigData cfg, const char[] model, float throwing, const float from[3], const float look[3])
{
	int entity = CreateEntityByName(throwing > 0.0 ? "prop_physics_multiplayer" : "prop_dynamic_override");
	if(entity == -1)
		return;
	
	float pos[3], ang[3], vec[3];
	pos = from;
	ang = look;
	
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
	{
		// Only what it does after the delay counts for its speed
		pack.Position = position;
		pack.WriteFloatArray(pos, sizeof(pos));
		pack.WriteString(ability);
		pack.WriteCell(false);
		return Plugin_Continue;
	}
	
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

// Ends everything that is going on
void ClearAll()
{
	HammerList.Clear();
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

	for(int i = DebrisList.Length - 1; i >= 0; i--)
	{
		EndDebris(i);
	}
	
	for(int client = 1; client <= MaxClients; client++)
	{
		DebrisUntil[client] = 0.0;
		RemoveBall(client);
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
	if(BlastList.Length)
		RunBlasts();
	
	if(HomingShots && HomingShots.Length)
		RunHoming();
	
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

	float time = GetGameTime();
	for(int client = 1; client <= MaxClients; client++)
	{
		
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
}

// Makes a rocket of the boss. Returns -1 when there are too many entities
int CreateRocket(int client, int type, const float pos[3], const float ang[3], float speed, float damage, ConfigData cfg)
{
	static const char Classes[][] = { "tf_projectile_rocket", "tf_projectile_sentryrocket", "tf_projectile_energy_ball" };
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
	
	SetEntDataFloat(entity, GetDamageOffset(entity), damage, true);
	
	TeleportEntity(entity, pos, ang, vel);
	DispatchSpawn(entity);
	SetEntProp(entity, Prop_Send, "m_CollisionGroup", 27);	// Rockets that start in the same place don't hit each other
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
	
	float pos[3], ang[3], vel[3];
	GetEntPropVector(entity, Prop_Data, "m_vecAbsOrigin", pos);
	GetEntPropVector(entity, Prop_Data, "m_angAbsRotation", ang);
	GetEntPropVector(entity, Prop_Data, "m_vecAbsVelocity", vel);
	float speed = GetVectorLength(vel);
	float damage = GetEntDataFloat(entity, GetDamageOffset(entity));
	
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
			DropMeteor(client, meteors.ability, cfg, meteors.place);
		}
		MeteorList.SetArray(i, meteors);
	}
}

void DropMeteor(int client, const char[] ability, ConfigData cfg, Spot place)
{
	float origin[3], pos[3], ang[3], vec[3];
	place.Get(origin);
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
	
	int shot = GetShot(victim, attacker, inflictor);
	if(shot && ShotDamage[shot] > 0.0 && attacker > 0 && attacker <= MaxClients)
	{
		damage = ShotDamage[shot];
		action = Plugin_Changed;
	}
	
	return action;
}

void PlayerTakeDamagePost(int victim, int attacker, int inflictor, float damage, int damagetype)
{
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
	
	if(GetSlot(cfg, "hit_high", GetSlot(cfg, "hit_low")) != NO_SLOT)
	{
		SetTarget(client, victim);
		DoSlots(client, cfg, "hit_low", "hit_high");
	}
}

void Rage_Parasite(int client, const char[] ability, ConfigData cfg)
{
	float pos[3];
	GetClientAbsOrigin(client, pos);
	
	int start;
	int where = GetWhere(cfg);
	int from = cfg.GetInt("place", 1);
	if(HasTargets(cfg))
	{
		from = -1;
		ArrayList places = GetPlaces(client, cfg);
		bool any = places.Length > 0;
		if(any)
		{
			Spot place;
			places.GetArray(0, place);
			pos = place.Pos;
		}
		delete places;
		if(!any)
			return;
	}
	else if(where == WHERE_LOOK)
	{
		from = 0;
	}
	else if(where != -1)
	{
		from = -1;
		int players[MAXTF2PLAYERS];
		int count = GetGroupWithin(client, where, GetWhereDistance(cfg), 0.0, players);
		if(!count)
			return;
		
		start = players[GetURandomInt() % count];
	}
	
	switch(from)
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
				FollowPlayer(entity, host, cfg.GetFloat("height", 70.0));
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
	// Only hides the condition, so that it still ends at its own time
	int bit = 1 << view_as<int>(TFCond_Ubercharged);
	bool ubered = through && (GetEntProp(target, Prop_Send, "m_nPlayerCond") & bit);
	if(ubered)
		SetEntProp(target, Prop_Send, "m_nPlayerCond", GetEntProp(target, Prop_Send, "m_nPlayerCond") & ~bit);
	
	SDKHooks_TakeDamage(target, client, client, damage, DMG_PREVENT_PHYSICS_FORCE);
	
	if(ubered && IsPlayerAlive(target))
		SetEntProp(target, Prop_Send, "m_nPlayerCond", GetEntProp(target, Prop_Send, "m_nPlayerCond") | bit);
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
	StopFollowing(entity);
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
	
	ArrayList places = GetPlaces(client, cfg);
	if(!places)
	{
		float pos[3];
		GetClientAbsOrigin(client, pos);
		DropMachine(client, ability, cfg, model, pos, (GetEntityFlags(client) & FL_ONGROUND) != 0);
		return;
	}
	
	// With "one", only the first place gets it
	int count = cfg.GetBool("one", true) && places.Length > 1 ? 1 : places.Length;
	for(int i; i < count; i++)
	{
		Spot place;
		places.GetArray(i, place);
		place.Pos[2] += 5.0;
		DropMachine(client, ability, cfg, model, place.Pos, false);
	}
	delete places;
}

void DropMachine(int client, const char[] ability, ConfigData cfg, const char[] model, const float pos[3], bool ground)
{
	int entity = CreateEntityByName("prop_dynamic_override");
	if(entity == -1)
		return;
	
	float ang[3];
	GetClientEyeAngles(client, ang);
	ang[0] = 0.0;
	DispatchKeyValue(entity, "model", model);
	DispatchKeyValue(entity, "solid", "0");
	TeleportEntity(entity, pos, ang);
	DispatchSpawn(entity);
	
	Machine machine;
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
	
	if(ground)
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

void Rage_LightningOrb(int client, const char[] ability, ConfigData cfg)
{
	ArrayList places = GetPlaces(client, cfg);
	if(!places)
	{
		float pos[3];
		GetClientAbsOrigin(client, pos);
		ShootOrb(client, ability, cfg, pos);
		return;
	}
	
	for(int i; i < places.Length; i++)
	{
		Spot place;
		places.GetArray(i, place);
		ShootOrb(client, ability, cfg, place.Pos);
	}
	delete places;
}

void ShootOrb(int client, const char[] ability, ConfigData cfg, const float from[3])
{
	float pos[3], ang[3], vel[3];
	pos = from;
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
			LiftOff(target);
			TeleportEntity(target, NULL_VECTOR, NULL_VECTOR, vel);
		}
	}
	
	RequestFrame(Frame_Orb, pack);
}

void Rage_Haywire(int client, const char[] ability, ConfigData cfg)
{
	float pos1[3], pos2[3];
	GetClientAbsOrigin(client, pos1);
	float distance = GetMaxDistance(cfg);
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

void ForgetClient(int client)
{
	PierceUntil[client] = 0.0;
	HasDamageByClass[client] = false;
	DebrisUntil[client] = 0.0;
	RemoveBall(client);
}

bool HoldForDebris(int client, int &buttons, float vel[3])
{
	if(!DebrisUntil[client])
		return false;
	
	AbilityData cfg = GetSettings(client, DebrisAbility[client]);
	if(!cfg || !cfg.GetBool("hold", false))
		return false;
	
	buttons &= ~IN_JUMP;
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

Action PlayerTakeBossDamage(int victim, int &attacker, int &inflictor, float &damage, int &damagetype, int &weapon, float damageForce[3], float damagePosition[3], int damagecustom)
{
	bool player = attacker > 0 && attacker <= MaxClients;
	if(!player)
		return Plugin_Continue;
	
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
	
	return changed ? Plugin_Changed : Plugin_Continue;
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

// The text in the language of a player
bool GetText(int client, ConfigData cfg, char[] text, int length)
{
	char lang[8], key[16];
	GetLanguageInfo(GetClientLanguage(client), lang, sizeof(lang));
	FormatEx(key, sizeof(key), "text_%s", lang);
	return cfg.GetString(key, text, length) || cfg.GetString("text", text, length) || cfg.GetString("text_en", text, length);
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

void Rage_Spell(int client, const char[] ability, ConfigData cfg)
{
	int caster = GetCaster(client, cfg);
	if(!caster)
		return;
	
	int count = cfg.GetInt("count", 1);
	float interval = cfg.GetFloat("interval", 0.2);
	if(count > 1 && interval > 0.0)
	{
		DataPack pack;
		CreateDataTimer(interval, Timer_Spell, pack, TIMER_REPEAT|TIMER_FLAG_NO_MAPCHANGE);
		pack.WriteCell(GetClientUserId(client));
		pack.WriteCell(BossLife[client]);
		pack.WriteCell(GetClientUserId(caster));
		pack.WriteString(ability);
		pack.WriteCell(count - 1);
		count = 1;
	}
	
	for(int i; i < count; i++)
	{
		CastSpell(caster, cfg);
	}
}

Action Timer_Spell(Handle timer, DataPack pack)
{
	pack.Reset();
	int client = GetClientOfUserId(pack.ReadCell());
	if(!client || pack.ReadCell() != BossLife[client] || !IsPlayerAlive(client))
		return Plugin_Stop;
	
	int caster = GetClientOfUserId(pack.ReadCell());
	if(!caster || !IsPlayerAlive(caster))
		return Plugin_Stop;
	
	char ability[64];
	pack.ReadString(ability, sizeof(ability));
	
	DataPackPos pos = pack.Position;
	int left = pack.ReadCell();
	
	BossData boss = FF2R_GetBossData(client);
	AbilityData cfg;
	if(boss)
		cfg = boss.GetAbility(ability);
	
	if(!cfg || left < 1)
		return Plugin_Stop;
	
	CastSpell(caster, cfg);
	if(left < 2)
		return Plugin_Stop;
	
	pack.Position = pos;
	pack.WriteCell(left - 1);
	return Plugin_Continue;
}

void CastSpell(int client, ConfigData cfg)
{
	char list[256], classname[64];
	cfg.GetString("spell", list, sizeof(list), "fireball");
	
	char spells[10][64];
	int kinds = ExplodeString(list, ";", spells, sizeof(spells), sizeof(spells[]));
	int kind = kinds > 1 ? GetURandomInt() % kinds : 0;
	TrimString(spells[kind]);
	
	char spell[64];
	strcopy(spell, sizeof(spell), spells[kind]);
	GetSpellClassname(spell, classname, sizeof(classname));
	
	if(StrEqual(spell, "random", false))
		strcopy(classname, sizeof(classname), Spells[GetURandomInt() % sizeof(Spells)][1]);
	
	int entity = CreateEntityByName(classname);
	if(entity == -1)
	{
		LogError("[Boss] There is no spell called '%s'", spell);
		return;
	}
	
	float pos[3], ang[3], vel[3];
	float spread = cfg.GetFloat("spread");
	GetClientEyePosition(client, pos);
	GetClientEyeAngles(client, ang);
	ang[0] += GetRandomFloat(-spread, spread);
	ang[1] += GetRandomFloat(-spread, spread);
	
	GetAngleVectors(ang, vel, NULL_VECTOR, NULL_VECTOR);
	ScaleVector(vel, cfg.GetFloat("speed", 1100.0));
	
	int team = GetClientTeam(client);
	SetEntPropEnt(entity, Prop_Send, "m_hOwnerEntity", client);
	SetEntProp(entity, Prop_Send, "m_iTeamNum", team);
	SetEntProp(entity, Prop_Send, "m_nSkin", team - 2);
	if(HasEntProp(entity, Prop_Send, "m_bCritical"))
		SetEntProp(entity, Prop_Send, "m_bCritical", GetURandomFloat() < cfg.GetFloat("crit", 0.05));
	
	TeleportEntity(entity, pos, ang);
	DispatchSpawn(entity);
	TeleportEntity(entity, NULL_VECTOR, NULL_VECTOR, vel);
}

void GetSpellClassname(const char[] spell, char[] classname, int length)
{
	for(int i; i < sizeof(Spells); i++)
	{
		if(StrEqual(spell, Spells[i][0], false))
		{
			strcopy(classname, length, Spells[i][1]);
			return;
		}
	}
	
	strcopy(classname, length, spell);
}
