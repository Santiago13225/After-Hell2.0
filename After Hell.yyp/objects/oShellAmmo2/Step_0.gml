///oShellAmmo Step Event
/*This object represents shell ammo.*/
//This event is responsible for handling shell ammo behavior.

if(screen_pause()){//Pause self
	exit;
}

//Train collision
if(place_meeting(x, y, oEnvironmentDamage)){
	instance_destroy();
	exit;
}

//Float in Place
//floatDir += floatSpd;
//y = ystart + lengthdir_y(2, floatDir);
//y = ystart + dsin(floatDir)*2;//alternative to line above

var _radius = 32;
if(global.magnet){
	_radius = 256;
}

//Only attract if player has a shotgun variant
var _hasWeapon = array_contains(global.PlayerWeapons, global.WeaponList.shotgun) ||
				array_contains(global.PlayerWeapons, global.WeaponList.hshotgun) ||
				array_contains(global.PlayerWeapons, global.WeaponList.ushotgun);

if(instance_exists(oPlayer) && _hasWeapon){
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

if(place_meeting(x, y, oPlayer)){
	//1)Scan the inventory
	var hasShotgun = false;
	var pos = -1;
	var len = array_length(global.PlayerWeapons);//get array length :contentReference[oaicite:0]{index=0}
	for(var i = 0; i < len; i++){
		var w = global.PlayerWeapons[i];
		//Check for normal, hardcore or ultra shotgun
		if(w == global.WeaponList.shotgun || w == global.WeaponList.hshotgun || w == global.WeaponList.ushotgun){
			hasShotgun = true;
			pos = i;
			break;//exit loop early :contentReference[oaicite:1]{index=1}
		}
	}

	//2)If found, give ammo and destroy
	if(hasShotgun){
		//audio_play_sound(sndAmmo, 8, false);//Play sound effect.
		oSFX.ammoSnd = true;
		//global.PlayerAmmo[pos] += ammoAdd;
		global.PlayerReserve[pos] += ammoAdd;
		instance_destroy();
	}
}