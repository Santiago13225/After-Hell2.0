///oWeaponPickupParent Step Event
/*This object represents the parent of all weapon pickups (oShotgun, oRaygun and so on).*/
//This event is responsible for the magnet pull toward the player and for giving the weapon (or ammo for it).

if(screen_pause()){//Pause Self
	exit;
}

//Float in place
//floatDir += floatSpd;
//y = ystart + lengthdir_y(2, floatDir);
//y = ystart + dsin(floatDir)*2;//alternative to line above

var _playerHas = false;
var _weaponPos = 0;

for(var i = 0; i < array_length(global.PlayerWeapons); i++){
	//if(global.PlayerWeapons[i] == weaponData){//Check if the weapon is already in the player's weapon list
	if(array_contains(weaponVariants, global.PlayerWeapons[i])){
		_weaponPos = i;
		_playerHas = true;
		break;
		//i += 99;
		//exit;
	}
}

//A new weapon can always be taken; one the player already has only if its reserve has room
var _canTake = !_playerHas || (global.PlayerReserve[_weaponPos] != -1 && global.PlayerReserve[_weaponPos] < MAX_RESERVE);

//Pull toward the player when close (a much larger radius with the magnet modifier)
var _radius = 32;
if(global.magnet){
	_radius = 256;
}

if(instance_exists(oPlayer) && _canTake){
	var _dist = point_distance(x, y, oPlayer.x, oPlayer.y);

	if(_dist < _radius){
		var _dir = point_direction(x, y, oPlayer.x, oPlayer.y);//calculate direction to player
		var _spd = lerp(0.5, 3, 1 - (_dist / _radius));//calculate speed (*faster when closer)
		//update x and y positions based on the direction and speed
		x += lengthdir_x(_spd, _dir);
		y += lengthdir_y(_spd, _dir);
		depth = -y;//Keep the depth in step with the new position.
	}
}

//Pickup: add the weapon to the player's list, then add its ammo
if(place_meeting(x, y, oPlayer) && _canTake){
	if(!_playerHas){
		array_push(global.PlayerWeapons, weaponData);
		//array_push(global.PlayerAmmo, 0);
		array_push(global.PlayerMag, weaponData.magSize);//start with full mag
		array_push(global.PlayerReserve, 0);//start with no reserve
		_weaponPos = array_length(global.PlayerWeapons) - 1;//the new weapon is in the last slot
		oPlayer.selectedWeapon = _weaponPos;//only switch to the weapon if it is new
	}

	add_reserve(_weaponPos, ammoAdd);//Add ammo to this weapon's own reserve (*capped at MAX_RESERVE)
	//global.PlayerReserve[_weaponPos] += ammoAdd;
	//global.PlayerReserve[array_length(global.PlayerReserve) - 1] += ammoAdd;
	//global.PlayerAmmo[array_length(global.PlayerAmmo) - 1] += ammoAdd;

	//audio_play_sound(sndReload, 8, false);
	oSFX.reloadSnd = true;
	instance_destroy();//Destroy the object.
}