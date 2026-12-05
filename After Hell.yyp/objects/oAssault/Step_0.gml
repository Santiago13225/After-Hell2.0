///oAssault Step Event
/*This object represents the assault object.*/
//This event is responsible for handling assault object behavior.

if(screen_pause()){//Pause self
	exit;
}

//Float in place
//floatDir += floatSpd;
//y = ystart + lengthdir_y(2, floatDir);
//y = ystart + dsin(floatDir)*2;//Alternative to line above.

var _playerHas = false;
var _weaponPos = 0;

var _size = array_length(global.PlayerWeapons);
for(var i = 0; i < _size; i++){
	//check if the weapon is already in the player's weapon list
	if(global.PlayerWeapons[i] == global.WeaponList.assault){
		_weaponPos = i;
		_playerHas = true;
		i += 99;
		//exit;
	}
}

var _radius = 32;
if(global.magnet){
	_radius = 256;
}

if(instance_exists(oPlayer)){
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

//Add weapon to player's list
if(place_meeting(x, y, oPlayer)){
	if(!_playerHas){
		array_push(global.PlayerWeapons,  global.WeaponList.assault);
		//array_push(global.PlayerAmmo, 0);//old ammo system code
		array_push(global.PlayerMag, global.WeaponList.assault.magSize);//start with full mag
		array_push(global.PlayerReserve, 0);//start with no reserve
		_weaponPos = array_length(global.PlayerWeapons) - 1;//the new weapon is in the last slot
		oPlayer.selectedWeapon = _weaponPos;//only switch to the weapon if it is new
	}

	//Add ammo to this weapon's own reserve
	global.PlayerReserve[_weaponPos] += ammoAdd;
	//global.PlayerReserve[array_length(global.PlayerReserve) - 1] += ammoAdd;
	//global.PlayerAmmo[array_length(global.PlayerAmmo) - 1] += ammoAdd;

	//audio_play_sound(sndReload, 8, false);
	oSFX.reloadSnd = true;
	instance_destroy();//Destroy the object.
}