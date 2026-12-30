//How close (in pixels) the player must be to interact with a shop, pad or other interactable.
//Used for opening the textbox, pressing the interact key and closing the textbox.
#macro INTERACT_RANGE 32

#macro MAX_RESERVE 9999

//Steps before a damage source that keeps touching the player can hurt them again (*90 steps = 1.5 seconds)
#macro DAMAGE_REPEAT_DELAY 90

/// @function enemy_warp_to(_dest)
/// @description Moves this enemy to a warp point in the player's area and clears its warp plan.
/// Call it from an enemy's event. It ends any current path so the path doesn't pull the enemy back.
function enemy_warp_to(_dest){
	path_end();
	create_animated_vfx(sPoof, x, y, depth - 50);//Departure poof, at the old position
	x = _dest.x;
	y = _dest.y;
	areaID = global.playerAreaID;
	warpSrc = noone;
	warpDest = noone;
	warpNoPathTimer = 0;
	create_animated_vfx(sPoof, x, y, depth - 50);//Arrival poof
	alarm_set(0, 1);//Path to the player from the new spot(*does nothing for enemies without an Alarm 0)
}

/// @function add_reserve(_slot, _amount)
/// @description Adds ammo to a weapon's reserve, up to the cap. Returns true if any ammo was added, false if the reserve is unlimited or already full.
function add_reserve(_slot, _amount){
	var _reserve = global.PlayerReserve[_slot];
	if(_reserve == -1 || _reserve >= MAX_RESERVE){
		return false;
	}
	global.PlayerReserve[_slot] = min(_reserve + _amount, MAX_RESERVE);
	return true;
}

/// @function player_in_range()
/// @description Returns true while the player's collision box touches this interactable's circle (its x, y and radius).
/// Call it from inside a with() on the interactable, or from the interactable itself.
function player_in_range(){
	return collision_circle(x, y, radius, oPlayer, false, true) != noone;
}

/// @function draw_my_weapon()
/// @description Draws the player's weapon next to the player, rotated to the aim direction and flipped upright.
/// Call it from the player's Draw event: it uses the player's variables (weapon, weaponOffsetDist, aimDir, centerY).
function draw_my_weapon(){
	//Draw the Weapon
	//Get the weapon off the player's body
	var _xOffset = lengthdir_x(weaponOffsetDist, aimDir);
	var _yOffset = lengthdir_y(weaponOffsetDist, aimDir);

	//Flip the weapon upright
	var _weaponYscl = 1;
	if(aimDir > 90 && aimDir < 270){
		_weaponYscl = -1;	
	}
	draw_sprite_ext(weapon.sprite, 0, x + _xOffset, centerY + _yOffset, 1, _weaponYscl, aimDir, c_white, image_alpha);
}

/// @function draw_my_laser()
/// @description Draws the laser line from the tip of the player's weapon along the aim direction.
/// It is green on the Inferno map, since red/blue gets lost against the orange. Call it from the player's Draw event.
function draw_my_laser(){
	//Draw the laser, starting from the tip of the weapon
	var _xOffset = lengthdir_x(weapon.length + weaponOffsetDist, aimDir);
	var _yOffset = lengthdir_y(weapon.length + weaponOffsetDist, aimDir);

	var startX = x + _xOffset;
	var startY = centerY + _yOffset;

	//End the laser 600 pixels further along the aim direction (*parallel to aimDir)
	var endX = startX + lengthdir_x(600, aimDir);
	var endY = startY + lengthdir_y(600, aimDir);

	//Green laser on the Inferno map, since red/blue gets lost against the orange
	var _col1 = c_red;
	var _col2 = c_blue;
	if(room == rm_Inferno_Level){
		_col1 = c_lime;
		_col2 = c_green;
	}

	draw_line_width_color(startX, startY, endX, endY, 1, _col1, _col2);
}

//VFX
/// @function screen_pause()
/// @description Returns true while a screen pause exists (oScreenPause or any child, like the pause menu and oWarp).
/// SIDE EFFECT: it also sets the calling instance's image_speed to 0 while paused and to 1 otherwise, so animations freeze.
/// Use instance_exists(oScreenPause) when you don't want that side effect.
function screen_pause(){//Pause Self
	if(instance_exists(oScreenPause)){
		image_speed = 0;
		return true;
	}else{
		image_speed = 1;
		return false;
	}
}

/// @function create_screen_pause(_time)
/// @description Creates a short timed screen pause (a hit-stop effect). _time is how long it lasts.
function create_screen_pause(_time = 3){//Not used, it would seem.
	//Screen Pause
	with(instance_create_depth(0, 0, 0, oScreenPauseTimed)){//oScreenPauseTimed is not used. 
		timer = _time;
	}
}

/// @function screen_shake(_amount)
/// @description Shakes the camera. _amount is the shake strength in pixels.
/*function screen_shake(_amount = 4){//Old function.
	with(oCamera){
		xShakeAmount = _amount;
		yShakeAmount = _amount;
	}
}*/

/// @function screen_shake(_amount)
/// @description Shakes the camera. _amount is the shake strength in pixels.
/// If a stronger shake is already running, it keeps the stronger one instead of being cut short.
function screen_shake(_amount = 4){
	with(oCamera){
		xShakeAmount = max(xShakeAmount, _amount);
		yShakeAmount = max(yShakeAmount, _amount);
	}
}

/// @function create_animated_vfx(_sprite, _x, _y, _depth, _rot)
/// @description Creates a one-shot animated effect (it destroys itself when the animation ends).
function create_animated_vfx(_sprite, _x, _y, _depth, _rot = 0){
	with(instance_create_depth(_x, _y, _depth, oAnimatedVFX)){
		sprite_index = _sprite;
		image_angle = _rot;
	}
}

/// @function get_damage_create(_hp, _repeatHits)
/// @description Call from the Create event of anything that can take damage. Sets maxHp and hp and creates the damage list.
/// _repeatHits = true (the player): a damage source that keeps touching it hurts it again every DAMAGE_REPEAT_DELAY steps.
/// _repeatHits = false (enemies): a damage source hurts it once while touching, and again only after it stops touching and touches again.
/// Anything created with this must call get_damage_cleanup() in its Clean Up event.
function get_damage_create(_hp = 10, _repeatHits = false){
	maxHp = _hp;
	hp = _hp;

	//The damage objects we are touching
	damageList = ds_list_create();

	//Repeat hits: damageTimers is parallel to damageList. damageTimers[| i] is how many steps are left
	//before damageList[| i] can hurt us again.
	if(_repeatHits == true){
		damageTimers = ds_list_create();
		damageGroups = {};//One entry per damage group we are touching: {timer, touched}
	}

	//Energy shield (*player only)
	if(object_index == oPlayer && global.energyshield){
		shield = 50;
		maxShield = 50;
		shieldRegenRate = 1;
		shieldRegenDelay = 60 * 5;//5 seconds!
		shieldRegenTimer = 0;
	}
}

/// @function get_damage_cleanup()
/// @description Call from the Clean Up event of anything created with get_damage_create().
/// Frees the damage list (and the repeat timers if it has them).
function get_damage_cleanup(){
	ds_list_destroy(damageList);
	if(variable_instance_exists(id, "damageTimers")){
		ds_list_destroy(damageTimers);
	}
}

/// @function get_damage(_damageObj, _repeatHits)
/// @description Call every step from the Step event of anything that can take damage.
/// Applies damage from every _damageObj (and oDamageAll) instance this one is touching, sets hitConfirm on
/// the damage instance, and returns true if this instance took damage this step.
/// _repeatHits must match what was passed to get_damage_create.
/// Every damage instance has its own delay: it hurts us the moment it touches us, and if it keeps touching us
/// it hurts us again every DAMAGE_REPEAT_DELAY steps (*only when _repeatHits is true).
/// Damage instances that have a damageGroup variable act as one source: all instances with the same group name
/// share a single delay (*only when _repeatHits is true), so standing on several of them hurts once, not once each.
function get_damage(_damageObj, _repeatHits = false){
	//Receive Damage
	var _hitConfirm = false;
	if(place_meeting(x, y, _damageObj) || (_damageObj != oDamageParent && place_meeting(x, y, oDamageAll))){
		//Getting a list of the damage instances we are touching.
		var _instList = ds_list_create();
		instance_place_list(x, y, _damageObj, _instList, false);
		if(_damageObj != oDamageParent){
			instance_place_list(x, y, oDamageAll, _instList, false);
		}

		var _listSize = ds_list_size(_instList);

		for(var i = 0; i < _listSize; i++){
			var _inst = ds_list_find_value(_instList, i);

			//Pierce check - skip if bullet has used all its pierce
			if(variable_instance_exists(_inst, "pierce")){
				if(_inst.pierceCount >= _inst.pierce){
					continue;
				}
			}

			//Can this damage instance hurt us right now?
			var _canHit = false;

			if(_repeatHits && variable_instance_exists(_inst, "damageGroup")){
				//A damage group acts as one source: all its instances share a single entry and timer
				var _group = _inst.damageGroup;

				if(!variable_struct_exists(damageGroups, _group)){//First touch of this group: it hurts us right away
					damageGroups[$ _group] = {timer: DAMAGE_REPEAT_DELAY, touched: true};
					_canHit = true;
				}else{
					var _entry = damageGroups[$ _group];
					_entry.touched = true;//Still touching the group this step
					if(_entry.timer <= 0){//Touched it for the whole delay: it hurts us again
						_entry.timer = DAMAGE_REPEAT_DELAY;
						_canHit = true;
					}
				}
			}else{
				var _index = ds_list_find_index(damageList, _inst);

				if(_index == -1){//It wasn't touching us before: it hurts us right away
					_canHit = true;
					ds_list_add(damageList, _inst);
					if(_repeatHits){
						ds_list_add(damageTimers, DAMAGE_REPEAT_DELAY);
					}
				}else if(_repeatHits && damageTimers[| _index] <= 0){//It has kept touching us for the whole delay: it hurts us again
					_canHit = true;
					damageTimers[| _index] = DAMAGE_REPEAT_DELAY;
				}
			}

			if(_canHit){
				//Count this enemy toward the bullet's pierce
				if(variable_instance_exists(_inst, "pierce")){
					_inst.pierceCount++;
				}

				if(object_index == oPlayer && global.energyshield){
					if(shield > 0){
						var dmgLeft = _inst.damage;
						//Subtract from shield first
						shield -= dmgLeft;
						if(shield < 0){
							dmgLeft = -shield;//Remainder damage goes to HP
							shield = 0;
							hp -= dmgLeft;
						}
					}else{
						hp -= _inst.damage;
					}
					//Any hit restarts the shield regen delay, even if the shield is already empty
					shieldRegenTimer = shieldRegenDelay;
				}else{
					//Enemies or non-shield users take damage normally
					hp -= _inst.damage;
				}

				_hitConfirm = true;
				_inst.hitConfirm = true;//Tell the damage instance it has impacted.
				//Create an impact visual
				if(_inst.hitVFX == true){
					create_animated_vfx(sShootBurst, _inst.x, _inst.y, _inst.depth - 50);
				}
			}
		}
		ds_list_destroy(_instList);//Free memory by destroying the ds list.
	}

	//Forget damage instances that don't exist anymore or aren't touching us anymore(*they can hurt us right
	//away next time), and count down the delay of the ones that are still touching us
	var _damageListSize = ds_list_size(damageList);
	for(var i = 0; i < _damageListSize; i++){
		var _inst = ds_list_find_value(damageList, i);
		if(!instance_exists(_inst) || !place_meeting(x, y, _inst)){
			ds_list_delete(damageList, i);
			if(_repeatHits){
				ds_list_delete(damageTimers, i);
			}
			i--;
			_damageListSize--;
		}else if(_repeatHits){
			damageTimers[| i] -= 1;
		}
	}

	//Damage groups: forget the ones we aren't touching anymore (*they hurt us right away next time),
	//and count down the delay of the ones we still are
	if(_repeatHits){
		var _groupNames = variable_struct_get_names(damageGroups);
		for(var i = 0; i < array_length(_groupNames); i++){
			var _groupEntry = damageGroups[$ _groupNames[i]];
			if(!_groupEntry.touched){
				variable_struct_remove(damageGroups, _groupNames[i]);
			}else{
				_groupEntry.touched = false;//Set again next step if we are still touching it
				_groupEntry.timer -= 1;
			}
		}
	}

	hp = clamp(hp, 0, maxHp);//Clamp HP.

	if(object_index == oPlayer && global.energyshield){
		shield = clamp(shield, 0, maxShield);
	}

	return _hitConfirm;//Return hit control variable value.
}

/// @function clear_weapons()
/// @description Removes every weapon except the pistol, resets the pistol's ammo, and resets the score to 500.
/// Needs oHUD to exist.
function clear_weapons(){
	//Slot 0 is always a pistol of some tier, so keep only that slot and make it the base pistol.
	array_resize(global.PlayerWeapons, 1);
	global.PlayerWeapons[0] = global.WeaponList.pistol;
	array_resize(global.PlayerMag, 1);
	array_resize(global.PlayerReserve, 1);
	global.PlayerMag[0] = global.WeaponList.pistol.magSize;
	global.PlayerReserve[0] = -1;//unlimited
	oHUD.playerScore = 500;
}

/// @function reset_wave_variables()
/// @description Resets all global wave-related variables to starting values
function reset_wave_variables(){
    //Wave number
    global.currentWave = 1;

    //Enemy limit for the first wave
    global.activeEnemyMax = 7;//<-- change if you want wave 1 to start at a different number
    //global.maxActiveEnemyMax = 100;//<-- only if you use this cap

    //Wave tracking
    global.zombiesKilledThisWave = 0;
    global.zombiesSpawnedThisWave = 0;
    global.totalEnemiesSpawned = 0;//Incremented in oEnemyParent's Create event.

    //Wave state
    global.waveInProgress = false;
    global.timeSinceLastWave = 0;
}

/// @function spend_points(_cost)
/// @description Takes _cost points from the player's score and returns true if they can afford it.
/// If they can't, plays the "broke" sounds and returns false. The caller plays the buy sound and closes the textbox.
function spend_points(_cost){
	if(oHUD.playerScore >= _cost){
		oHUD.playerScore -= _cost;
		return true;
	}

	oSFX.brokeSnd = true;
	oSFX.cantAffordSnd = true;
	return false;
}