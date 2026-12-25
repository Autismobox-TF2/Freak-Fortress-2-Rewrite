/*
	Parts that hurt players.
	The other parts are in the other ff2r_..._abilities plugins. Together they build an ability, whichever plugin they are from.
	
	The "rage_target_..." abilities pick the boss's target, and other parts work on it.
	Abilities in the same slot activate in no particular order. Use different slots when the order matters.
	
	Parts that affect players have a setting for each group: "boss", "target", "enemies" and "allies".
	Groups that are left out are not affected. The boss is not one of the allies.
	"distance" is how close to the boss enemies and allies have to be. If left blank, there is no limit.
	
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
		
		"plugin_name"	"ff2r_attack_abilities"
	}
	
	"rage_attack"	// The boss attacks by itself
	{
		"slot"			"0"			// Ability slot
		"duration"		"8.0"		// Duration
		"alternate"		"true"		// If every second attack uses the other fist, with fists
		
		"plugin_name"	"ff2r_attack_abilities"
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
		
		"plugin_name"	"ff2r_attack_abilities"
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
		
		"plugin_name"	"ff2r_attack_abilities"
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
		
		"plugin_name"	"ff2r_attack_abilities"
	}

	"sound_touch"
	{
		"weapons/fist_hit_world1.wav"	""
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
		
		"plugin_name"	"ff2r_attack_abilities"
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
		
		"plugin_name"	"ff2r_attack_abilities"
	}
	
	"special_projectile_effect"	// A particle effect follows the boss's projectiles
	{
		"particle"		"superrare_burning1"	// Particle effect
		"count"			"1"						// Amount, for thin effects
		
		"plugin_name"	"ff2r_attack_abilities"
	}
	
	"special_projectile_blast"	// The boss's projectiles blow up when they come close to an enemy
	{
		"projectile"	"tf_projectile_stun_ball"	// Kind of projectile. If left blank, it counts for all of them
		"distance"		"80.0"						// How close they have to come
		"radius"		"80.0"						// Radius of the explosion
		"damage"		"40.0"						// Damage to every enemy in it
		"particle"		"ExplosionCore_MidAir"		// Particle effect of the explosion
		"sound"			"weapons/explode3.wav"		// Sound of the explosion
		
		"plugin_name"	"ff2r_attack_abilities"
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
		
		"plugin_name"	"ff2r_attack_abilities"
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
		
		"plugin_name"	"ff2r_attack_abilities"
	}
	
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
		
		"plugin_name"	"ff2r_attack_abilities"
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
		
		"plugin_name"	"ff2r_attack_abilities"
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
		
		"plugin_name"	"ff2r_attack_abilities"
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
		
		"plugin_name"	"ff2r_attack_abilities"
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
		
		"plugin_name"	"ff2r_attack_abilities"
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
		"duration"		"3.0"		// How long it stays
		"speed"			"0.0"		// Speed at which it flies where the boss looks. 0 to stay on the place of the boss
		"harmless"		"false"		// If it only looks dangerous
		"follow"		"false"		// If it stays on the boss, or flies after the boss with "speed"
		"damage"		""			// Damage of every hit instead of its own
		"pull"			"0.0"		// Speed at which it pulls in enemies next to it, less when further away
		"radius"		"600.0"		// How far away it pulls enemies
		
		"plugin_name"	"ff2r_attack_abilities"
	}
	
	"rage_light_cross"	// Beams of light from the boss to the left, the right and the sky
	{
		"slot"			"0"			// Ability slot
		"duration"		"3.0"		// How long they stay
		"side"			"700.0"		// Longest beam to the sides
		"up"			"1250.0"	// Length of the beam up
		"width"			"100.0"		// Width of the beams
		"color"			"255 ; 186 ; 1 ; 255"	// Color
		
		"plugin_name"	"ff2r_attack_abilities"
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
		
		"plugin_name"	"ff2r_attack_abilities"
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
	
	"rage_pierce"	// Hits of the boss take away what protects enemies, such as an ÜberCharge
	{
		"slot"			"0"			// Ability slot
		"duration"		"8.0"		// How long it lasts
		"conditions"	"5 ; 8 ; 14 ; 26 ; 42 ; 51 ; 52 ; 57 ; 58 ; 59 ; 60 ; 67 ; 68 ; 69 ; 70"	// Conditions to take away
		
		"plugin_name"	"ff2r_attack_abilities"
	}
	
	"special_damage_limit"	// Limits the damage of one hit by the boss, before crits. A Half-Zatoichi kills another one's owner at once otherwise
	{
		"damage"		"65.0"				// Highest damage
		"classname"		"tf_weapon_katana"	// Only for this weapon. All weapons if left blank
		
		"plugin_name"	"ff2r_attack_abilities"
	}
	
	"rage_class_damage"	// Changes how much the boss hurts each class, until it is used again
	{
		"slot"			"0"			// Ability slot
		"duration"		"0.0"		// Duration, 0.0 for the rest of the round
		"scout"			"1.0"		// How many times the damage to Scouts. Leave a class out for the usual damage
		"sniper"		"1.0"		// How many times the damage to Snipers. Leave a class out for the usual damage
		"soldier"		"1.0"		// How many times the damage to Soldiers. Leave a class out for the usual damage
		"demoman"		"1.0"		// How many times the damage to Demomen. Leave a class out for the usual damage
		"medic"			"1.0"		// How many times the damage to Medics. Leave a class out for the usual damage
		"heavy"			"1.0"		// How many times the damage to Heavies. Leave a class out for the usual damage
		"pyro"			"1.0"		// How many times the damage to Pyros. Leave a class out for the usual damage
		"spy"			"1.0"		// How many times the damage to Spies. Leave a class out for the usual damage
		"engineer"		"1.0"		// How many times the damage to Engineers. Leave a class out for the usual damage
		
		"plugin_name"	"ff2r_attack_abilities"
	}
	
	"special_burning_damage"	// Hits of the boss do more damage to players who are on fire
	{
		"multiply"		"1.5"		// How many times the damage
		"melee"			"true"		// If only hits with a melee weapon count
		
		"plugin_name"	"ff2r_attack_abilities"
	}
	
	"rage_spell"	// Casts one of the Halloween spells where the boss looks
	{
		"slot"			"0"			// Ability slot
		"spell"			"fireball"	// Spell (fireball, bats, orb, meteor, monoculus, skeletons, pumpkins, teleport), "random", or the classname of a projectile. More than one is a random one each time, such as "fireball ; bats"
		"speed"			"1100.0"	// Speed
		"crit"			"0.05"		// Chance of a critical hit (0.0 to 1.0)
		"count"			"1"			// Number of spells
		"interval"		"0.2"		// Time between them
		"spread"		"0.0"		// How many degrees they can be off
		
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
#include "freak_fortress_2/parts.sp"
#include "freak_fortress_2/subplugin.sp"
#include "freak_fortress_2/tf2tools.sp"

int BossLife[MAXTF2PLAYERS];	// Changes whenever a boss is removed, so old timers can tell
Handle HoldTimer[MAXTF2PLAYERS];

char TouchAbility[MAXTF2PLAYERS][64];

float Combo[MAXTF2PLAYERS];
float ComboUntil[MAXTF2PLAYERS];

float TouchUntil[MAXTF2PLAYERS];	// 0.0 when it doesn't hurt to touch this boss
float TouchedAt[MAXTF2PLAYERS];

int BeamSprite;

bool HasDrainBeam[MAXTF2PLAYERS];
float DrainAt[MAXTF2PLAYERS];

int LightningSprite;

float AttackUntil[MAXTF2PLAYERS];	// 0.0 when the boss attacks by hand

bool HasDamageLimit[MAXTF2PLAYERS];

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

#define MASK_WALLS		(CONTENTS_SOLID|CONTENTS_WINDOW|CONTENTS_GRATE)
#define ROCKET_LIFE		8.0	// Rockets that fly out of the map would never end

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

public Plugin myinfo =
{
	name		=	"Freak Fortress 2: Rewrite - Attack Abilities",
	author		=	"Autismobox",
	description	=	"Parts that hurt players",
	version		=	PLUGIN_VERSION,
	url			=	"https://github.com/Autismobox-TF2/Freak-Fortress-2-Rewrite"
};

public void OnPluginStart()
{
	RocketList = new ArrayList(sizeof(Rocket));
	BarrageList = new ArrayList(sizeof(Barrage));
	MeteorList = new ArrayList(sizeof(Meteors));
	ParasiteList = new ArrayList(sizeof(Parasite));
	MachineList = new ArrayList(sizeof(Machine));
	HaywireList = new ArrayList(sizeof(Haywire));

	SyncText = CreateHudSynchronizer();
	
	DebrisList = new ArrayList(sizeof(Debris));

	HookEvent("player_death", OnPlayerDeath);
	HookEvent("player_death", OnKillIcon, EventHookMode_Pre);
	HookEvent("object_destroyed", OnKillIcon, EventHookMode_Pre);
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
			ReleaseHold(client);
			EndTouch(client);
		}
	}
}

public void OnMapStart()
{
	BeamSprite = PrecacheModel("materials/sprites/laserbeam.vmt");
	LightningSprite = PrecacheModel("materials/sprites/lgtning.vmt");

	HaloSprite = PrecacheModel("materials/sprites/halo01.vmt");
	ExplosionSprite = PrecacheModel("materials/sprites/zerogxplode.vmt");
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
	HasDamageLimit[client] = cfg.GetAbility("special_damage_limit").IsMyPlugin();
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
	EndTouch(client);
	AttackUntil[client] = 0.0;
	
	BossLife[client]++;
	HasDrainBeam[client] = false;
	HasDamageLimit[client] = false;
	ReleaseHold(client);
	
	BeamAt[client] = 0.0;

	StyleCount[client] = 0;

	PierceUntil[client] = 0.0;
	
	HasBurningDamage[client] = false;
	HasDamageByClass[client] = false;
	DebrisUntil[client] = 0.0;
	RemoveBall(client);
}

public void FF2R_OnAbility(int client, const char[] ability, AbilityData cfg)
{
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
		MeteorList.PushArray(meteors);
	}

	if(!StrContains(ability, "rage_pierce", false))
	{
		PierceUntil[client] = GetGameTime() + cfg.GetFloat("duration", 8.0);
		strcopy(PierceAbility[client], sizeof(PierceAbility[]), ability);
	}

	if(!StrContains(ability, "rage_spell", false))
		Rage_Spell(client, ability, cfg);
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

void OnPlayerDeath(Event event, const char[] name, bool dontBroadcast)
{
	int client = GetClientOfUserId(event.GetInt("userid"));
	if(client && !(event.GetInt("death_flags") & TF_DEATHFLAG_DEADRINGER))
	{
		ReleaseHold(client);
		EndTouch(client);
	}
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

Action LimitTakeDamage(int victim, int &attacker, int &inflictor, float &damage, int &damagetype, int &weapon, float damageForce[3], float damagePosition[3], int damagecustom)
{
	bool player = attacker > 0 && attacker <= MaxClients;
	return PlayerTakeDamageRest(victim, attacker, player, damage, damagetype, weapon);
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
	
	return Plugin_Continue;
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
	if(IsShot(inflictor) && ShotStun[inflictor] > 0.0 && IsPlayerAlive(victim))
		TF2Tools_StunPlayer(victim, ShotStun[inflictor], 0.0, TF_STUNFLAGS_NORMALBONK, attacker);
}

Action OnKillIcon(Event event, const char[] name, bool dontBroadcast)
{
	int attacker = GetClientOfUserId(event.GetInt("attacker"));
	BossData boss;
	if(attacker)
		boss = FF2R_GetBossData(attacker);

	return Plugin_Continue;
}

// For players who are leaving
void ForgetChanges(int client)
{
	TouchedAt[client] = 0.0;
	Combo[client] = 0.0;
	ComboUntil[client] = 0.0;
}

void KillAfter(int entity, float time)
{
	char buffer[64];
	FormatEx(buffer, sizeof(buffer), "OnUser1 !self:Kill::%.1f:1", time);
	SetVariantString(buffer);
	AcceptEntityInput(entity, "AddOutput");
	AcceptEntityInput(entity, "FireUser1");
}

public void OnEntityCreated(int entity, const char[] classname)
{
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
	
	if(cfg.GetInt("hit_high", cfg.GetInt("hit_low", NO_SLOT)) != NO_SLOT)
	{
		SetTarget(client, victim);
		DoSlots(client, cfg, "hit_low", "hit_high");
	}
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

public Action OnPlayerRunCmd(int client, int &buttons, int &impulse, float vel[3])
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
	int count = cfg.GetInt("count", 1);
	float interval = cfg.GetFloat("interval", 0.2);
	if(count > 1 && interval > 0.0)
	{
		DataPack pack;
		CreateDataTimer(interval, Timer_Spell, pack, TIMER_REPEAT|TIMER_FLAG_NO_MAPCHANGE);
		pack.WriteCell(GetClientUserId(client));
		pack.WriteCell(BossLife[client]);
		pack.WriteString(ability);
		pack.WriteCell(count - 1);
		count = 1;
	}
	
	for(int i; i < count; i++)
	{
		CastSpell(client, cfg);
	}
}

Action Timer_Spell(Handle timer, DataPack pack)
{
	pack.Reset();
	int client = GetClientOfUserId(pack.ReadCell());
	if(!client || pack.ReadCell() != BossLife[client] || !IsPlayerAlive(client))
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
	
	CastSpell(client, cfg);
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
