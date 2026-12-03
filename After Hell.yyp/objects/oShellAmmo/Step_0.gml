///oShellAmmo Step Event
/*This object represents shell ammo.*/
//This event is responsible for the pickup's lifetime and fade, the magnet pull toward the player, and the pickup.

if(screen_pause()){//Pause self
	exit;
}

//Train collision
if(place_meeting(x, y, oEnvironmentDamage)){
	instance_destroy();
	exit;
}

//Lifetime countdown
timer++;
if(timer >= lifetime){
	destroy = true;
}

//Fade out during the last seconds of its lifetime
var time_left = lifetime - timer;

if(time_left <= fade_start_time){
	image_alpha = time_left / fade_start_time;

	//Optional flicker
	if(time_left < 60 * 2){//last 2 seconds
		image_alpha *= 0.5 + random(0.5);
	}
}else{
	image_alpha = 1;
}

//Float in Place
//floatDir += floatSpd;
//y = ystart + lengthdir_y(2, floatDir);
//y = ystart + dsin(floatDir)*2;//alternative to line above

if(destroy){
	create_animated_vfx(sPoof, x, y, depth);
	instance_destroy();
	exit;//Don't run the pull and pickup code on a destroyed instance.
}

//Find the player's weapon this ammo fits: _pos is its slot, or -1 if the player has none
var _pos = -1;
for(var i = 0; i < array_length(global.PlayerWeapons); i++){
	var _w = global.PlayerWeapons[i];
	if(_w == global.WeaponList.shotgun || _w == global.WeaponList.hshotgun || _w == global.WeaponList.ushotgun){
		_pos = i;
		break;//Stop at the first match.
	}
}
var _hasWeapon = (_pos != -1);

//Pull toward the player when close (a much larger radius with the magnet modifier), but only if the player has a matching weapon
var _radius = 32;
if(global.magnet){
	_radius = 256;
}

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

//Pickup: only if the player has a matching weapon (otherwise the ammo is left alone)
if(place_meeting(x, y, oPlayer) && _hasWeapon){
	//audio_play_sound(sndAmmo, 8, false);//Play sound effect.
	oSFX.ammoSnd = true;
	//global.PlayerAmmo[_pos] += ammoAdd;//old ammo system code
	global.PlayerReserve[_pos] += ammoAdd;//changed from PlayerAmmo to PlayerReserve
	instance_destroy();
}