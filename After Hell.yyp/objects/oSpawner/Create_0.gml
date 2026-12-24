///oSpawner Create Event
/*This object represents an enemy spawner. Every spawner in a room also runs the shared wave logic,
and any active spawner can be the one that an enemy spawns at.*/
//This event is responsible for initializing the spawner's values and the enemy list for this match.

depth = -bbox_top;
isActive = true;//Inactive spawners are skipped when choosing where an enemy spawns.

//Enemy list defaults (*replaced below by the selected preset)
usesTierSystem = false;//True if the selected preset uses enemy tiers.
maxPresetTier = 0;//Highest tier found in the selected preset.
presetData = [
	{type: oSkeleton, probability: 100}
];

//Spawner timing
timer = 0;//Counts up to the next spawn.
spawnTime = 3 * 60;//Steps between spawns. 60 is equal to 1 second.
//waveDuration = 120;//Steps of intermission between waves.
waveDuration = 20 * 60;//Steps of intermission between waves (*20 seconds)

//Wave variables are global so every spawner shares them. They are only created once.
global.zombiesSpawnedThisWave = 0;//Reset whenever a spawner is created (*new room or restart).
if(!variable_global_exists("waveInProgress")){
	global.waveInProgress = false;//True during the intermission between waves.
	global.activeEnemyMax = 7;//Starting value for the maximum active enemies.
	global.currentWave = 1;//Starting wave number.
	global.timeSinceLastWave = 0;//Time passed since the last wave ended.
	global.zombiesKilledThisWave = 0;
	//global.zombiesSpawnedThisWave = 0;
	global.maxActiveEnemies = 112;//HARD ACTIVE ENEMY CAP
}

maxActiveEnemyMax = 512;//Highest value that activeEnemyMax can grow to.

if(room == rm_Tutorial_Level){
	//Tutorial: one enemy at a time, one enemy total, always skeletons.
	global.activeEnemyMax = 1;
	//global.zombiesSpawnedThisWave = 0;
	global.zombiesKilledThisWave = 0;
	global.waveInProgress = false;
	maxTotalEnemies = 1;
	zombieTypes = [
		{type: oSkeleton, probability: 100}
	];
}else{
	maxTotalEnemies = 1000474;//Effectively no limit.
	//maxTotalEnemies = 7;//Ending the game when a wave normally ends works well for the game over screen. Ending the game in the middle of a wave breaks things.
	//Use the preset selected in the match settings carousel
	if(is_undefined(global.matchPresets)){
		show_debug_message("Warning: global.matchPresets undefined. Defaulting to standard zombieTypes.");
		zombieTypes = [
			{type: oSkeleton, probability: 100}
			// Add more defaults or fallback here if needed...
		];
	}else{
		zombieTypes = global.matchPresets[global.matchPresetIndex];
		//Cache preset reference
		presetData = global.matchPresets[global.matchPresetIndex];

		//Detect whether this preset uses tiers
		usesTierSystem = false;
		for(var i = 0; i < array_length(presetData); i++){
			if(variable_struct_exists(presetData[i], "tier")){
				usesTierSystem = true;
				break;
			}
		}

		//Cache highest tier in this preset
		maxPresetTier = 0;
		if(usesTierSystem){
			for(var i = 0; i < array_length(presetData); i++){
				if(presetData[i].tier > maxPresetTier){
					maxPresetTier = presetData[i].tier;
				}
			}
		}
	}
}

/// @function chooseZombieType()
/// @description Picks an enemy type from zombieTypes using weighted random selection.
function chooseZombieType(){//Returns the chosen zombie type.
	var totalProbability = 0;

	//Add up the probabilities.
	for(var i = 0; i < array_length(zombieTypes); i++){
		totalProbability += zombieTypes[i].probability;
	}

	//Roll a number in that range and find which enemy it lands on.
	var randomNumber = irandom_range(1, totalProbability);
	var currentProbability = 0;
	for(var j = 0; j < array_length(zombieTypes); j++){
		currentProbability += zombieTypes[j].probability;
		if(randomNumber <= currentProbability){
			return zombieTypes[j].type;
		}
	}
	return oSkeleton;//Return a default type in case of any issues.
}

/// @function getMaxTierForWave(_wave)
/// @description Returns the highest enemy tier that can spawn in the given wave.
function getMaxTierForWave(_wave){
    if (_wave <= 2) return 1;
    if (_wave <= 4) return 2;
    if (_wave <= 6) return 3;
    if (_wave <= 8) return 4;
    return 5;
}

//The wave where this preset's highest tier first unlocks. The Step event uses it to phase out weak tiers.
unlockWave = 1;
for(var w = 1; w <= 10; w++){//10 is just a safe upper bound
	if(getMaxTierForWave(w) >= maxPresetTier){
		unlockWave = w;
		break;
	}
}