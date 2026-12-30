///oPlayer Step Event
/*This object represents the player.*/
//This event is responsible for the player's input, menus, movement, aiming, weapons, shops and death.

//if(pause_lock_timer > 0) pause_lock_timer--;

//Get inputs
//rightKey = global.rightKey;
//leftKey = global.leftKey;
//upKey = global.upKey;
//downKey = global.downKey;
shootKey = global.shootKey;
swapKeyPressed = global.swapKeyPressed;
upSwapKeyPressed = global.upSwapKeyPressed;
downSwapKeyPressed = global.downSwapKeyPressed;
reloadKeyPressed = global.reloadKeyPressed && !instance_exists(oTextbox);
startKeyPressed = global.startKeyPressed;
selectKeyPressed = global.selectKeyPressed;

//Pause menu (*cannot use while the scoreboard, the victory screen or the full map is open)
if(startKeyPressed && !instance_exists(oScoreboard) && !instance_exists(oVictoryScreen) && !oMinimap.show_full_map){
//if(startKeyPressed && pause_lock_timer <= 0){//if the start key is pressed and pause lock timer is less than or equal to 0.
	oSFX.beepSnd = true;
	
	if(!instance_exists(oPauseMenu)){//if not the case that the pause menu already exists
		instance_create_depth(0, 0, 0, oPauseMenu);//create a pause menu
	}else{
		instance_destroy(oPauseMenu);
	}

	global.dialog_active = instance_exists(oPauseMenu) || instance_exists(oScoreboard) || oMinimap.show_full_map;
}/*else if(startKeyPressed && pause_lock_timer > 0){//else if the start key is pressed and pause lock timer is greater than 0.
	audio_play_sound(sndCancel, 8, false);//play the cancel sound effect
}*/

//Scoreboard (*cannot use while the pause menu, the victory screen or the full map is open)
if(selectKeyPressed && !instance_exists(oPauseMenu) && !instance_exists(oVictoryScreen) && !oMinimap.show_full_map){
	oSFX.beepSnd = true;
	
	if(!instance_exists(oScoreboard)){//if not the case that the scoreboard already exists
		instance_create_depth(0, 0, 0, oScoreboard);//create scoreboard
	}else{//else if the scoreboard does exist
		instance_destroy(oScoreboard);//destroy the scoreboard
	}
	
	global.dialog_active = instance_exists(oPauseMenu) || instance_exists(oScoreboard) || oMinimap.show_full_map;
}

if(instance_exists(oWarp)){//While warping to another room, keep facing the same way
	sprite_index = sprite[face];
	aimDir = face * 90;
	centerY = y + centerYOffset;
}

if(screen_pause()){//Pause self (*also exits while the pause menu is open)
	exit;
}

//Player movement
var _horizKey = global.xaxisLeft;//Get the direction
var _vertKey = global.yaxisLeft;
moveDir = point_direction(0, 0, _horizKey, _vertKey);

var _inputLevel = clamp(point_distance(0, 0, _horizKey, _vertKey), 0, 1);

//Modifiers change the movement speed
var _moveSpd = moveSpd;
if(global.speed){
    _moveSpd *= 1.25;//Boost amount (*adjust if needed)
}else if(global.lowspeed){
	_moveSpd *= 0.75;
}

var _spd = _moveSpd * _inputLevel;

//Cold fog and toxic gas slow the player
if(place_meeting(x, y, oColdFog) || place_meeting(x, y, oToxicGas)){
	_spd *= 0.5;//50% movement speed
}

//Movement state (*full player control)
if(state == movementState){
	movementControl = true;
	//autoSpriteControl = true;
	animate = true;

	//Start sliding when moving on ice
	if(place_meeting(x, y, oIceGround) && (xspd != 0 || yspd != 0)){
		state = slidingState;
	}
}

//Sliding state (*no control until stopped or off the ice)
if(state == slidingState){
	movementControl = false;
	//autoSpriteControl = false;
	animate = false;
	
	//state swapping
	if(!place_meeting(x, y, oIceGround) || (xspd == 0 && yspd == 0)){
		state = movementState;
	}
}

//Get xspd and yspd from the button inputs
if(movementControl == true){
	xspd = lengthdir_x(_spd, moveDir);
	yspd = lengthdir_y(_spd, moveDir);
}

//diagonal ice collision
/*if(xspd != 0 && yspd != 0){//If statement used to check diagonal movement.
	if(place_meeting(x + xspd, y, oIceGround)){
		xspd = 0;
	}
	if(place_meeting(x, y + yspd, oIceGround)){
		yspd = 0;
	}
}*/

//Wall collision
if(place_meeting(x + xspd, y, oWall)){
	var _pixelCheck = sign(xspd);
	while(!place_meeting(x + _pixelCheck, y, oWall)){
		x += _pixelCheck;
	}
	xspd = 0;
}

if(place_meeting(x + xspd, y + yspd, oWall)){
	var _pixelCheck = sign(yspd);
	while(!place_meeting(x + xspd, y + _pixelCheck, oWall)){
		y += _pixelCheck;
	}
	yspd = 0;
}

//Move the player
x += xspd;
y += yspd;

//Apply and decay wind force
/*x += windForceX;
y += windForceY;
windForceX *= 0.85;
windForceY *= 0.85;
if(abs(windForceX) < 0.1) windForceX = 0;
if(abs(windForceY) < 0.1) windForceY = 0;*/

//Depth
depth = -bbox_bottom;

//Get damage
//get_damage(oDamagePlayer, true);

//Get damage
if(get_damage(oDamagePlayer, true)){
	hpRegenTimer = hpRegenDelay;//Taking damage restarts the wait
	hpRegenTick = 0;
	hitFlashTimer = 8;//Flash for a moment (*8 steps)
	if(place_meeting(x, y, oEnemyParent) || place_meeting(x, y, oEnemyBullet) || place_meeting(x, y, oCrab) || place_meeting(x, y, oFire) || place_meeting(x, y, oToxicSpill) || place_meeting(x, y, oToxicGas) || place_meeting(x, y, oToxicGas2) || place_meeting(x, y, oAsteroid) || place_meeting(x, y, oSpike) || place_meeting(x, y, oLightningStrike)){
		oSFX.playerhitSnd = true;//Play a sound effect
	}

	instance_create_depth(0, 0, 0, oHitScreen);//Hit screen

	//create_screen_pause(25);//Screen pause

	if(global.screenShake){//Shake the screen
		screen_shake();
	}
}

//Aiming and sprite control
centerY = y + centerYOffset;//Player aiming

//Keyboard and Mouse
if(global.controllerMode == 0){
	aimDir = point_direction(x, centerY, mouse_x, mouse_y);
}

//Controller(*keeps the last direction when the stick is released)
if(global.controllerMode == 1){
	if(global.xaxisRight != 0 || global.yaxisRight != 0){
		aimDir = point_direction(0, 0, global.xaxisRight, global.yaxisRight);
	}
}

//Make sure the player is facing the correct aiming direction
//if(autoSpriteControl == true){
face = round(aimDir / 90);
//}
if(face == 4){
	face = 0;
}

//Animate
if(animate == true){
	image_speed = 1;
	if(xspd == 0 && yspd == 0){
		image_index = 0;
	}
}else{
	image_speed = 0;
}

//Set the player sprite
sprite_index = sprite[face];

//Weapon swapping (*the swap and up-swap keys go forward, the down-swap key goes back)
var _swapDir = 0;
if(swapKeyPressed || upSwapKeyPressed){
	_swapDir++;
}
if(downSwapKeyPressed){
	_swapDir--;
}

var _weaponCount = array_length(global.PlayerWeapons);

if(_swapDir != 0 && _weaponCount > 1){
	audio_stop_sound(weapon.reloadSound);//stop reload sound on switch
	oSFX.cockSnd = true;
	
	//Switching weapons cancels the reload
	isReloading = false;
	reloadTimer = 0;

	selectedWeapon = (selectedWeapon + _swapDir + _weaponCount) mod _weaponCount;
}

weapon = global.PlayerWeapons[selectedWeapon];//Set the new weapon

//Reload timer
if(isReloading){
	reloadTimer--;

	if(reloadTimer <= 0){
		isReloading = false;
		reloadTimer = 0;

		//Calculate how many rounds to load
		var _magSize = weapon.magSize;
		var _reserve = global.PlayerReserve[selectedWeapon];
		var _needed = _magSize - global.PlayerMag[selectedWeapon];//how many rounds needed to fill mag

		if(_reserve == -1){//Unlimited reserve (*pistol) - just fill the mag
			global.PlayerMag[selectedWeapon] = _magSize;
		}else if(_reserve >= _needed){//If there is enough in the reserve to fill mag
			global.PlayerMag[selectedWeapon] = _magSize;
			global.PlayerReserve[selectedWeapon] -= _needed;
		}else{//Not enough to fill mag, use whatever is left
			global.PlayerMag[selectedWeapon] += _reserve;
			global.PlayerReserve[selectedWeapon] = 0;
		}
	}
}

//Auto reload if the mag is empty and reserve has ammo
if(!isReloading && global.PlayerMag[selectedWeapon] <= 0){
	var _autoReserve = global.PlayerReserve[selectedWeapon];

	if(_autoReserve > 0 || _autoReserve == -1){
		startReload();
	}
}

//Shooting
if(shootTimer > 0){
	shootTimer--;
}

if(shootKey && shootTimer <= 0 && !isReloading){
	if(global.PlayerMag[selectedWeapon] > 0){
		//Use a round
		global.PlayerMag[selectedWeapon]--;

		//Fire rate modifiers change the cooldown
		var _cooldown = weapon.cooldown;
		if(global.firerate){
			_cooldown = max(1, round(weapon.cooldown * 0.75));//25% faster shooting
		}else if(global.slowfirerate){
			_cooldown = max(1, round(weapon.cooldown * 1.25));//25% slower shooting
		}
		shootTimer = _cooldown;//Reset the timer

		//Where the bullets come from (*the tip of the weapon)
		var _xOffset = lengthdir_x(weapon.length + weaponOffsetDist, aimDir);
		var _yOffset = lengthdir_y(weapon.length + weaponOffsetDist, aimDir);
		var _spread = weapon.spread;
		var _spreadDiv = _spread / max(weapon.bulletNum - 1, 1);
		var _weaponTipX = x + _xOffset;
		var _weaponTipY = centerY + _yOffset;

		//Create muzzle flash
		create_animated_vfx(sShootFlash, _weaponTipX, _weaponTipY, depth - 10, aimDir);

		//Fire sound: the oSFX flag is the weapon type + "Snd" (*the normal, hardcore and ultra versions share it)
		var _fireSnd = "pistolSnd";
		for(var t = 0; t < array_length(weaponTypes); t++){
			var _type = weaponTypes[t];
			
			if(weapon == global.WeaponList[$ _type] || weapon == global.WeaponList[$ "h" + _type] || weapon == global.WeaponList[$ "u" + _type]){
				_fireSnd = _type + "Snd";
				break;
			}
		}
		variable_instance_set(oSFX.id, _fireSnd, true);

		//Create the correct number of bullets
		for(var i = 0; i < weapon.bulletNum; i++){
			var _bulletInst = instance_create_depth( _weaponTipX,  _weaponTipY, depth - 100, weapon.bulletObj);

			//Change the bullet's direction
			with(_bulletInst){
				dir = other.aimDir - _spread/2 + _spreadDiv * i;

				//Turn the bullet to the correct direction at creation if necessary
				if(dirFix == true){
					image_angle = dir;
				}
			}
		}
		//Screen pause
		//create_screen_pause(2);//use if you want to slow down time when shooting
	}else{
		//Empty mag: click, with a fixed cooldown
		shootTimer = 60;
		oSFX.emptySnd = true;
	}
}

//Manual reload with R key
if(reloadKeyPressed && !isReloading){
	var _manualReserve = global.PlayerReserve[selectedWeapon];

	if((_manualReserve > 0 || _manualReserve == -1) && global.PlayerMag[selectedWeapon] < weapon.magSize){
		startReload();
	}
}

//Health regeneration: after a few seconds without damage, regain health up to half of the maximum
if(hpRegenTimer > 0){
	hpRegenTimer--;
}else if(hp < hpRegenLimit){
	hpRegenTick++;
	if(hpRegenTick >= hpRegenInterval){
		hpRegenTick = 0;
		hp = min(hp + 1, hpRegenLimit);
	}
}

//Low health (*some modifiers change the threshold)
var lowHealthThreshold = 30;//Default low health threshold
if(global.juggernaut){
	lowHealthThreshold = 60;
}else if(global.instakill){
	lowHealthThreshold = 0;
}else if(global.weakness){
	lowHealthThreshold = 15;
}

if(hp <= lowHealthThreshold && !lowHealth){
	lowHealth = true;
	audio_play_sound(sndLowHealth, 9, true);//audio_loop_sound
	instance_create_depth(x, y, -8000, oLowHealthScreen);
}

//Check if the player recovered their health and stop the effects
if(hp > lowHealthThreshold && lowHealth){
	lowHealth = false;
	audio_stop_sound(sndLowHealth);//Stop the looped sound
}

//Tint the player red while on low health
//image_blend = lowHealth ? c_red : c_white;

//Tint the player red while on low health. A hit flashes black for a moment
var _hitFlash = hitFlashTimer > 0;
if(_hitFlash){
	hitFlashTimer--;
	image_blend = c_dkgray;//Change this to try another color
}else{
	image_blend = lowHealth ? c_red : c_white;
}

//Shops and interactions
//Interact key (*Space, or the controller's face3 button in controller mode)
var _interactPressed = keyboard_check_pressed(vk_space) xor ((global.controllerMode == 1) && gamepad_button_check_pressed(0, gp_face3));

//Weapon wall buys
for(var i = 0; i < array_length(weaponShop); i++){
	var _shop = weaponShop[i];
	var _shopType = _shop.type;

	with(_shop.pad){
		scr_HandleWallbuy(_shop.cost, _shop.ammo, global.WeaponList[$ _shopType], global.WeaponList[$ "h" + _shopType], global.WeaponList[$ "u" + _shopType], _shop.pickup);
	}
}

//Medkit
with(oMedkitBuyPad){
	if(player_in_range() && instance_exists(oTextbox) && _interactPressed){
		if(oPlayer.hp >= oPlayer.maxHp){
			//Already at full health: no charge, no medkit
			if(!audio_is_playing(sndFullHealth)){
				audio_play_sound(sndFullHealth, 10, false);
			}
			oSFX.wrongSnd = true;
		}else if(spend_points(500)){
			oSFX.buySnd = true;
			instance_create_depth(oPlayer.x, oPlayer.y, -y, oMedkitFull);
		}
		instance_destroy(oTextbox);
		
	}
}

//Slot machine
with(oSlotBuyPad){
	if(player_in_range() && instance_exists(oTextbox) && _interactPressed){
		if(spend_points(50)){
			//Create slot machine if it doesn't exist
			if(!instance_exists(oSlot5)){
				instance_create_depth(0, 0, -7000, oSlot5);
				instance_destroy(oTextbox);
			}
			//Start the reels
			if(!oSlot5.spinning && !oSlot5.result_done){
				oSlot5.spinning = true;
				for(var i = 0; i < 3; i++){
					oSlot5.running[i] = true;
					oSlot5.run_speed[i] = 7 + random(5);
					oSlot5.stop_timers[i] = oSlot5.stop_delays[i];
					oSlot5.results[i] = -1;
				}
			}
		}else{
			instance_destroy(oTextbox);
		}
	}
}

//Scratch card
with(oScratchcardBuyPad){
	if(player_in_range() && instance_exists(oTextbox) && _interactPressed && !instance_exists(oScratchcard)){
		if(spend_points(50)){
			instance_create_depth(0, 0, -7000, oScratchcard);
		}
		instance_destroy(oTextbox);
	}
}

//Debris (*pay to clear it)
with(oDebris){
	if(player_in_range() && instance_exists(oTextbox) && _interactPressed){
		if(spend_points(500)){
			oSFX.buySnd = true;
			instance_destroy();
		}
		instance_destroy(oTextbox);
	}
}

//Radio music blocks (*switch between the map's two songs)
for(var i = 0; i < array_length(musicBlocks); i++){
	var _radio = musicBlocks[i];

	with(_radio.block){
		if(player_in_range() && instance_exists(oTextbox) && _interactPressed){
			audio_play_sound(sndRadio, 10, false);
			if(audio_is_playing(_radio.songA)){
				set_song_ingame(_radio.songB, 2 * 60, 2 * 60, true);
			}else{
				set_song_ingame(_radio.songA, 2 * 60, 2 * 60, true);
			}
			instance_destroy(oTextbox);
		}
	}
}

//Armory augmentor(*upgrades the selected weapon one tier)
with(oArmoryAugmentor){
	if(player_in_range() && instance_exists(oTextbox) && _interactPressed){
		if(spend_points(5000)){
			if(oPlayer.upgradeWeapon()){
				oSFX.buySnd = true;
			}else{
				//Already the top tier: refund the points
				oHUD.playerScore += 5000;
				if(!audio_is_playing(sndMax)){
					audio_play_sound(sndMax, 10, false);
				}
			}
		}
		instance_destroy(oTextbox);
	}
}

//Close the prompt when the player isn't near any of them
if(instance_exists(oTextbox)){
	var _nearShop = false;

	for(var i = 0; i < array_length(interactObjects); i++){
		with(interactObjects[i]){
			if(player_in_range()){
				_nearShop = true;
			}
		}
	}

	if(!_nearShop){
		instance_destroy(oTextbox);
	}
}

//Death / Game Over
if(hp <= 0){
	//Stop the sounds that shouldn't carry over to the game over screen
	var _stopSounds = [sndLaugh2, sndLowHealth, sndTrainWarning, sndTrain, sndRoundEnd2, sndRoundStart2];
	for(var i = 0; i < array_length(_stopSounds); i++){
		audio_stop_sound(_stopSounds[i]);
	}
	if(instance_exists(oWaveEndScreen)){
		instance_destroy(oWaveEndScreen);
	}
	if(instance_exists(oWaveStartScreen)){
		instance_destroy(oWaveStartScreen);
	}
	set_song_ingame(noone, 0, 0, false);//Fade out music cleanly
	audio_play_sound(sndGameOver, 8, false);

	instance_create_depth(0, 0, -10000, oGameOverScreen);
	create_animated_vfx(sPoof, x, y, depth);//Poof

	clear_weapons();//Back to just the pistol, and set the score back to 500
	instance_destroy();//Destroy ourself.
}

//Check which area the player is in
var _area = instance_place(x, y, oAreaMarker);
if(_area != noone){
	global.playerAreaID = _area.areaID;
}

//Energy shield regeneration
if(global.energyshield && shield < maxShield){
	if(shieldRegenTimer > 0){
		shieldRegenTimer--;
	}else{
		shield = min(shield + shieldRegenRate, maxShield);
	}
}

//Survival time (*this code doesn't run while paused)
survivalSteps++;
global.playerSurvivalTime = survivalSteps div room_speed;//Convert to seconds