///oSpawner Step Event
/*This object represents an enemy spawner.*/
//This event is responsible for spawning enemies and running the wave logic.

if(screen_pause()){//Pause self
	exit;
}

timer++;//Count up to next spawn.

//Spawn an enemy if the timer is up, this wave still has enemies to spawn, and the hard enemy cap isn't reached.
if(timer >= spawnTime && global.zombiesSpawnedThisWave < global.activeEnemyMax && instance_number(oEnemyParent) < global.maxActiveEnemies){
	//Find all active oSpawn objects and add them to the activeSpawns list.
	//Collect every active spawner. The enemy spawns at a random one of them, not necessarily this one.
	var activeSpawns = ds_list_create();
	with(oSpawner){
		if(isActive){
			ds_list_add(activeSpawns, id);
		}
	}

	var numActiveSpawns = ds_list_size(activeSpawns);
	if(numActiveSpawns > 0){
		var chosenSpawn = activeSpawns[|irandom(numActiveSpawns - 1)];

		//Build the list of enemy types that are allowed right now.
		var filteredTypes = [];

		if(usesTierSystem){
			var maxTier = getMaxTierForWave(global.currentWave);

			for(var i = 0; i < array_length(presetData); i++){
				var enemyTier = presetData[i].tier;
				var allow = (enemyTier <= maxTier);

				//Only phase out weak tiers if the preset goes up to tier 4 or 5
				if(maxPresetTier >= 4){
					//One wave AFTER highest tier unlock → remove tier 1
					if(global.currentWave > unlockWave && enemyTier == 1){
						allow = false;
					}

					//Two waves AFTER highest tier unlock → remove tier 2
					if(global.currentWave > unlockWave + 1 && enemyTier == 2){
						allow = false;
					}
				}

				if(allow){
					array_push(filteredTypes, presetData[i]);
				}
			}
		}else{
			filteredTypes = presetData;
		}

		zombieTypes = filteredTypes;
		var chosenZombieType = chooseZombieType();

		instance_create_depth(chosenSpawn.x, chosenSpawn.y, chosenSpawn.depth - 1, chosenZombieType);
		global.zombiesSpawnedThisWave++;
		timer = 0;//Reset the timer.
	}
	ds_list_destroy(activeSpawns);
}

//Only one spawner runs the wave logic. Otherwise the intermission would count down once per spawner.
if(id == instance_find(oSpawner, 0)){
	//The wave is over when every enemy of this wave has spawned and been killed. Start the intermission.
	if(!global.waveInProgress && global.zombiesKilledThisWave >= global.activeEnemyMax && global.zombiesSpawnedThisWave >= global.activeEnemyMax){
		global.waveInProgress = true;//Make sure waveInProgress is set to true to prevent spawning multiple waves at once.
		global.timeSinceLastWave = 0;//Set the time for the next wave change.
	
		//Intermission length: starts at 20 seconds, drops 1 second per wave, and never goes below 10 seconds
		var _duration = max(10, 20 - ((global.currentWave - 1) * 2)) * 60;
		with(oSpawner){
			waveDuration = _duration;
		}
	}

	//During the intermission, count up and start the next wave when it is over.
	if(global.waveInProgress){
		global.timeSinceLastWave++;

		if(global.timeSinceLastWave >= waveDuration){
			global.waveInProgress = false;
			global.currentWave++;//Increment the current wave.
			//Allow more enemies in the new wave, up to the cap.
			global.activeEnemyMax += 5 + (global.currentWave * 2);
			if(global.activeEnemyMax > maxActiveEnemyMax){
				global.activeEnemyMax = maxActiveEnemyMax;
			}

			global.timeSinceLastWave = 0;//Reset the timer for the next wave.
			global.zombiesKilledThisWave = 0;//Reset zombiesKilledThisWave to 0 for the next wave.
			global.zombiesSpawnedThisWave = 0;
			timer = 0;
			//Announce the new wave
			audio_play_sound(sndRoundStart2, 10, false);//Play wave start sound.
			instance_create_depth(0, 0, -8000, oWaveStartScreen);//Show wave start message.
		}
	}
}

//Copy the wave number so the game over screen can show it.
global.finalWave = global.currentWave;