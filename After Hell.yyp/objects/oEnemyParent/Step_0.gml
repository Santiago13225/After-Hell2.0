///oEnemyParent Step Event
/*This object represents an enemy parent.*/
//This event is responsible for handling some enemy behavior.

get_damage(oDamageEnemy);//Receive damage.
//var waveCompletionMessageShown = false;//Set wave completion to false.
//var waveEndShown = false;

if(place_meeting(x, y, oUnstableBullet)){//If touching a bullet.
	image_blend = c_red;//Color red.
}else{//Else...
	image_blend = c_white;//Color white.
}

//Death
if(hp <= 0){//If hp is 0 or less.
	if(instance_exists(oHUD)){//If HUD exists...
		//if(!instance_exists(oScoreEffect)){//If score effect not already displayed...
		var zombieScoreValue = 100;//Set score to 100.
		var _scoreInst = instance_create_depth(x, y, -3000, oScoreEffect);//Create a score effect and store it in a variable.

		//if(_scoreInst){//If score instance exists...
		_scoreInst.scoreValue = zombieScoreValue;//Assign the zombie's score value.
		_scoreInst.ShowEffect(zombieScoreValue, x, y);//Call the ShowEffect function.
		//}
		//}
		oHUD.playerScore += zombieScoreValue;//Add to player score.
		oHUD.playerTotalScore += zombieScoreValue;//Add to player's total score.
	}
	global.enemyKillCount++;//Add to the total amount of enemies killed.
	global.zombiesKilledThisWave++;
	//if(global.zombiesKilledThisWave == global.activeEnemyMax && !waveCompletionMessageShown){//If wave completed...
	if(global.zombiesKilledThisWave == global.activeEnemyMax){//If wave completed...
        //Display the wave completion message if zombiesKilledThisWave == activeEnemyMax
		audio_play_sound(sndRoundEnd1, 10, false);//Play round end sound.
		instance_create_depth(x, y, -8000, oWaveEndScreen);//Show round end notification.
        //waveCompletionMessageShown = true;//Set the complete message shown flag to true.
		/*if waveCompletionMessageShown == true{//If the wave complete message has been shown.
			var _create_end = function(){//Encapsulate the following two lines in a function and store it in a variable.
				audio_play_sound(sndRoundStart1, 10, false);//Play wave start sound.
				instance_create_depth(x, y, -8000, oWaveStartScreen);//Show wave start message.
			}
			call_later(10, time_source_units_seconds, _create_end);//Play wave start message after 15 seconds.
		}*/
	}

	//Determine how many drop attempts to make
	var _dropAttempts;

	if(global.luck){
		_dropAttempts = irandom_range(2, 3);
		var _chance = irandom(100);//Random variable used to determine if we should drop an item.

		for(var i = 0; i < _dropAttempts; i++){
			var dx = random_range(-4, 4);
			var dy = random_range(-4, 4);
		
			if(_chance <= 6){//% chance of drop.
				instance_create_depth(x + dx, y + dy, depth, oGreenbacks);//Create greenbacks.
			}
			if(_chance > 6 && _chance <= 12){//% chance of drop
				instance_create_depth(x + dx, y + dy, depth, oBluebacks);//Create bluebacks.
			}
			if(_chance > 12 && _chance <= 18){//% chance of drop
				instance_create_depth(x + dx, y + dy, depth, oRedbacks);//Create redbacks.
			}
			if(_chance > 18 && _chance <= 24){//% chance of drop
				instance_create_depth(x + dx, y + dy, depth, oBronzebacks);//Create bronzebacks.
			}
			if(_chance > 24 && _chance <= 30){//% chance of drop
				instance_create_depth(x + dx, y + dy , depth, oSilverbacks);//Create silverbacks.
			}
			if(_chance > 30 && _chance <= 36){//% chance of drop
				instance_create_depth(x + dx, y + dy, depth, oGoldbacks);//Create goldbacks.
			}
			if(_chance > 36 && _chance <= 42){//% chance of drop
				instance_create_depth(x + dx, y + dy, depth, oBlackbacks);//Create blackbacks.
			}
			if(_chance > 42 && _chance <= 49){//% chance of drop
				if(array_contains(global.PlayerWeapons, global.WeaponList.smg) || array_contains(global.PlayerWeapons, global.WeaponList.hsmg) || array_contains(global.PlayerWeapons, global.WeaponList.usmg)){
					instance_create_depth(x + dx, y + dy, depth, oLightAmmo);//Create light ammo.
				}
			}
			if(_chance > 49 && _chance <= 56){//% chance of drop
				if(array_contains(global.PlayerWeapons, global.WeaponList.shotgun) || array_contains(global.PlayerWeapons, global.WeaponList.hshotgun) || array_contains(global.PlayerWeapons, global.WeaponList.ushotgun)){
					instance_create_depth(x + dx, y + dy, depth, oShellAmmo);//Create shell ammo.
				}
			}
			if(_chance > 56 && _chance <= 63){//% chance of drop
				if(array_contains(global.PlayerWeapons, global.WeaponList.assault) || array_contains(global.PlayerWeapons, global.WeaponList.hassault) || array_contains(global.PlayerWeapons, global.WeaponList.uassault)){
					instance_create_depth(x + dx, y + dy, depth, oRifleAmmo);//Create rifle ammo.
				}
			}
			if(_chance > 63 && _chance <= 70){//% chance of drop
				if(array_contains(global.PlayerWeapons, global.WeaponList.sniper) || array_contains(global.PlayerWeapons, global.WeaponList.hsniper) || array_contains(global.PlayerWeapons, global.WeaponList.usniper)){
					instance_create_depth(x + dx, y + dy, depth, oSniperAmmo);//Create sniper ammo.
				}
			}
			if(_chance > 70 && _chance <= 77){//% chance of drop
				if(array_contains(global.PlayerWeapons, global.WeaponList.lmg) || array_contains(global.PlayerWeapons, global.WeaponList.hlmg) || array_contains(global.PlayerWeapons, global.WeaponList.ulmg)){
					instance_create_depth(x + dx, y + dy, depth, oHeavyAmmo);//Create heavy ammo.
				}
			}
			if(_chance > 77 && _chance <= 84){//% chance of drop
				if(array_contains(global.PlayerWeapons, global.WeaponList.bazooka) || array_contains(global.PlayerWeapons, global.WeaponList.hbazooka) || array_contains(global.PlayerWeapons, global.WeaponList.ubazooka)){
					instance_create_depth(x + dx, y + dy, depth, oRocketAmmo);//Create rocket ammo.
				}
			}
			if(_chance > 84 && _chance <= 91){//% chance of drop
				if(array_contains(global.PlayerWeapons, global.WeaponList.raygun) || array_contains(global.PlayerWeapons, global.WeaponList.hraygun) || array_contains(global.PlayerWeapons, global.WeaponList.uraygun)){
					instance_create_depth(x + dx, y + dy, depth, oColdCellAmmo);//Create cold cell ammo.
				}
			}
			if(_chance > 91 && _chance <= 100){//% chance of drop
				if(global.instakill || global.nomedkit){
					instance_create_depth(x, y, depth, oGreenbacks);//Create greenbacks.
				}else{
					instance_create_depth(x + dx, y + dy, depth, oMedkit);//Create medkit.
				}
			}
		}
	}else if(global.badluck){
		//Drop nothing.
	}else{
		var _chance = irandom(100);//Random variable used to determine if we should drop an item.

		//if global.enemyKillCount mod 5 == 0//drop every 5 kills 
		if(_chance <= 5){//% chance of drop.
			instance_create_depth(x, y, depth, oGreenbacks);//Create greenbacks.
		}
		if(_chance > 5 && _chance <= 10){//% chance of drop
			instance_create_depth(x, y, depth, oBluebacks);//Create bluebacks.
		}
		if(_chance > 10 && _chance <= 15){//% chance of drop
			instance_create_depth(x, y, depth, oRedbacks);//Create redbacks.
		}
		if(_chance > 15 && _chance <= 20){//% chance of drop
			instance_create_depth(x, y, depth, oBronzebacks);//Create bronzebacks.
		}
		if(_chance > 20 && _chance <= 25){//% chance of drop
			instance_create_depth(x, y, depth, oSilverbacks);//Create silverbacks.
		}
		if(_chance > 25 && _chance <= 30){//% chance of drop
			instance_create_depth(x, y, depth, oGoldbacks);//Create goldbacks.
		}
		if(_chance > 30 && _chance <= 35){//% chance of drop
			instance_create_depth(x, y, depth, oBlackbacks);//Create blackbacks.
		}
		if(_chance > 35 && _chance <= 40){//% chance of drop
			if(array_contains(global.PlayerWeapons, global.WeaponList.smg) || array_contains(global.PlayerWeapons, global.WeaponList.hsmg) || array_contains(global.PlayerWeapons, global.WeaponList.usmg)){
				instance_create_depth(x, y, depth, oLightAmmo);//Create light ammo.
			}
		}
		if(_chance > 40 && _chance <= 45){//% chance of drop
			if(array_contains(global.PlayerWeapons, global.WeaponList.shotgun) || array_contains(global.PlayerWeapons, global.WeaponList.hshotgun) || array_contains(global.PlayerWeapons, global.WeaponList.ushotgun)){
				instance_create_depth(x, y, depth, oShellAmmo);//Create shell ammo.
			}
		}
		if(_chance > 45 && _chance <= 50){//% chance of drop
			if(array_contains(global.PlayerWeapons, global.WeaponList.assault) || array_contains(global.PlayerWeapons, global.WeaponList.hassault) || array_contains(global.PlayerWeapons, global.WeaponList.uassault)){
				instance_create_depth(x, y, depth, oRifleAmmo);//Create rifle ammo.
			}
		}
		if(_chance > 50 && _chance <= 55){//% chance of drop
			if(array_contains(global.PlayerWeapons, global.WeaponList.sniper) || array_contains(global.PlayerWeapons, global.WeaponList.hsniper) || array_contains(global.PlayerWeapons, global.WeaponList.usniper)){
				instance_create_depth(x, y, depth, oSniperAmmo);//Create sniper ammo.
			}
		}
		if(_chance > 55 && _chance <= 60){//% chance of drop
			if(array_contains(global.PlayerWeapons, global.WeaponList.lmg) || array_contains(global.PlayerWeapons, global.WeaponList.hlmg) || array_contains(global.PlayerWeapons, global.WeaponList.ulmg)){
				instance_create_depth(x, y, depth, oHeavyAmmo);//Create heavy ammo.
			}
		}
		if(_chance > 60 && _chance <= 65){//% chance of drop
			if(array_contains(global.PlayerWeapons, global.WeaponList.bazooka) || array_contains(global.PlayerWeapons, global.WeaponList.hbazooka) || array_contains(global.PlayerWeapons, global.WeaponList.ubazooka)){
				instance_create_depth(x, y, depth, oRocketAmmo);//Create rocket ammo.
			}
		}
		if(_chance > 65 && _chance <= 70){//% chance of drop
			if(array_contains(global.PlayerWeapons, global.WeaponList.raygun) || array_contains(global.PlayerWeapons, global.WeaponList.hraygun) || array_contains(global.PlayerWeapons, global.WeaponList.uraygun)){
				instance_create_depth(x, y, depth, oColdCellAmmo);//Create cold cell ammo.
			}
		}
		if(_chance > 70 && _chance <= 75){//% chance of drop
			if(global.instakill || global.nomedkit){
				instance_create_depth(x, y, depth, oGreenbacks);//Create greenbacks.
			}else{
				instance_create_depth(x, y, depth, oMedkit);//Create medkit.
			}
		}
	}
	/*
	if _chance > 70{//% chance of drop
		audio_play_sound(sndExplosion, 8, false);//Play explosion sound effect.
		instance_create_depth(x, y, depth, oExplosion);//Create .
	}*/

	oSFX.splatterSnd = true;
	//Poof vfx
	//instance_create_depth(x, y, depth, oAnimatedVFX);
	create_animated_vfx(sPoof, x, y, depth);//Create visual effect.
	instance_destroy();//Destroy Self.
}

#region
//Track zombie’s current area
/*if(instance_exists(oAreaMarker)){
	if(place_meeting(x, y, oAreaMarker)) {
	    var inst = instance_place(x, y, oAreaMarker);
	    if(instance_exists(inst)) {
	        areaID = inst.areaID;
	    }
	}

	if(areaID != global.playerAreaID) {
	    var closestSpawn = noone;
	    var shortestDist = 999999;

	    //Loop through all spawn points
	    with(oAreaSpawner) {
	        if(areaID == global.playerAreaID) {
	            var distToPlayer = point_distance(x, y, oPlayer.x, oPlayer.y);
	            if(distToPlayer < shortestDist) {
	                closestSpawn = id;
	                shortestDist = distToPlayer;
	            }
	        }
	    }

	    //Warp zombie to the closest spawn
	    if(instance_exists(closestSpawn)) {
	        x = closestSpawn.x;
	        y = closestSpawn.y;
	        areaID = global.playerAreaID;
	    }
	}
}*/
#endregion

//Track zombie’s current area
if(instance_exists(oAreaMarker)){
	/*if(place_meeting(x, y, oAreaMarker)){
		var inst = instance_place(x, y, oAreaMarker);
		if(instance_exists(inst)){
			areaID = inst.areaID;
		}
	}*/
	
	//Which area marker is the zombie standing on? (noone if it isn't touching one)
	var _marker = instance_place(x, y, oAreaMarker);
	if(_marker != noone){
		areaID = _marker.areaID;
	}

	//If zombie is in a different area than the player
	/*if(areaID != global.playerAreaID){
		var spawnList = [];

		//Collect all spawn points in the player's area
		with(oAreaSpawner){
			if(areaID == global.playerAreaID){
				array_push(spawnList, id);
			}
		}

		//Pick a random one and teleport the zombie
		if(array_length(spawnList) > 0){
			var randomSpawn = spawnList[irandom(array_length(spawnList) - 1)];

			//Warp to the new location
			x = randomSpawn.x;
			y = randomSpawn.y;
			areaID = global.playerAreaID;
			create_animated_vfx(sPoof, x, y, depth - 50);
		}
	}*/

/*if(areaID != global.playerAreaID){
		//1. Closest warp point in my current area (the stairs I'd walk to)
		var _source = noone;
		var _bestDist = 999999;
		with(oAreaSpawner){
			if(areaID == other.areaID){
				var _d = point_distance(x, y, other.x, other.y);
					if(_d < _bestDist){
						_bestDist = _d;
						_source = id;
					}
			}
		}
		//2. Its partner in the player's area
		var _dest = noone;
		if(_source != noone && _source.linkID != -1){
			var _link = _source.linkID;
			with(oAreaSpawner){
				if(areaID == global.playerAreaID && linkID == _link){
					_dest = id;
				}
			}
		}
		//3. No partner found: fall back to a random warp point in the player's area
		if(_dest == noone){
			var spawnList = [];
			with(oAreaSpawner){
				if(areaID == global.playerAreaID){
					array_push(spawnList, id);
				}
			}
			if(array_length(spawnList) > 0){
				_dest = spawnList[irandom(array_length(spawnList) - 1)];
			}
		}
		//4. Warp
		if(_dest != noone){
			x = _dest.x;
			y = _dest.y;
			areaID = global.playerAreaID;
			create_animated_vfx(sPoof, x, y, depth - 50);
		}
	}*/
	
	/*if(areaID != global.playerAreaID){
		//1+2. Of the warp points that connect to the player's area, find the one closest to me
		var _enemy = id;
		var _dest = noone;
		var _bestDist = 999999;
		
		with(oAreaSpawner){
			//Candidate destinations: linked warp points in the player's area
			if(areaID == global.playerAreaID && linkID != -1){
				var _destInst = id;
				var _link = linkID;

				//Look for this destination's partner in the enemy's area
				with(oAreaSpawner){
					if(areaID == _enemy.areaID && linkID == _link){
						var _d = point_distance(x, y, _enemy.x, _enemy.y);
						if(_d < _bestDist){
							_bestDist = _d;
							_dest = _destInst;
						}
					}
				}
			}
		}

		//3. No partner found: fall back to a random warp point in the player's area
		if(_dest == noone){
			var spawnList = [];
			with(oAreaSpawner){
				if(areaID == global.playerAreaID){
					array_push(spawnList, id);
				}
			}
			if(array_length(spawnList) > 0){
				_dest = spawnList[irandom(array_length(spawnList) - 1)];
			}
		}
		//4. Warp
		if(_dest != noone){
			x = _dest.x;
			y = _dest.y;
			areaID = global.playerAreaID;
			create_animated_vfx(sPoof, x, y, depth - 50);
		}
	}*/
	
	if(areaID != global.playerAreaID){
		//1+2. Of the warp points that connect to the player's area, find the one closest to me
		var _enemy = id;
		var _dest = noone;
		var _bestDist = 999999;
		
		with(oAreaSpawner){
			//Candidate destinations: linked warp points in the player's area
			if(areaID == global.playerAreaID && linkID != -1){
				var _destInst = id;
				var _link = linkID;

				//Look for this destination's partner in the enemy's area
				with(oAreaSpawner){
					if(areaID == _enemy.areaID && linkID == _link){
						var _d = point_distance(x, y, _enemy.x, _enemy.y);
						if(_d < _bestDist){
							_bestDist = _d;
							_dest = _destInst;
						}
					}
				}
			}
		}
		
		//3. No linked route between these areas: use a random unlinked warp point in the player's area
		if(_dest == noone){
			var spawnList = [];
			with(oAreaSpawner){
				if(areaID == global.playerAreaID && linkID == -1){
					array_push(spawnList, id);
				}
			}

			//If the player's area has no unlinked warp points, use any warp point there (the old behavior)
			if(array_length(spawnList) == 0){
				with(oAreaSpawner){
					if(areaID == global.playerAreaID){
						array_push(spawnList, id);
					}
				}
			}

			if(array_length(spawnList) > 0){
				_dest = spawnList[irandom(array_length(spawnList) - 1)];
			}
		}

		//4. Warp
		if(_dest != noone){
			x = _dest.x;
			y = _dest.y;
			areaID = global.playerAreaID;
			create_animated_vfx(sPoof, x, y, depth - 50);
		}
	}
}