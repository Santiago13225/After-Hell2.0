///oAmmoParent Step Event
/*This object represents the parent of all ammo pickups.*/
//This event is responsible for the pickup's lifetime and fade, the magnet pull toward the player, and the pickup.

if(screen_pause()){//Pause self.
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

	//Flicker during the last 2 seconds
	if(time_left < 60 * 2){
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

//Find the slot of the player's weapon that this ammo fits: _pos is its slot, or -1 if the player has none
var _pos = -1;
for(var i = 0; i < array_length(global.PlayerWeapons); i++){
	if(array_contains(ammoWeapons, global.PlayerWeapons[i])){
		_pos = i;
		break;//Stop at the first match.
	}
}

//The pickup can be taken only if the player has a matching weapon and its reserve has room (*-1 is unlimited, so it never takes ammo)
var _canTake = false;
if(_pos != -1){
	var _reserve = global.PlayerReserve[_pos];
	_canTake = (_reserve != -1 && _reserve < MAX_RESERVE);
}

//Pull toward the player when close (*a much larger radius with the magnet modifier), but only if the player has a matching weapon
var _radius = 32;
if(global.magnet){
	_radius = 256;
}

if(instance_exists(oPlayer) && _canTake){
	var _dist = point_distance(x, y, oPlayer.x, oPlayer.y);

	if(_dist < _radius){
		var _dir = point_direction(x, y, oPlayer.x, oPlayer.y);//Direction to the player.
		var _spd = lerp(0.5, 3, 1 - (_dist / _radius));//Faster when closer.
		x += lengthdir_x(_spd, _dir);
		y += lengthdir_y(_spd, _dir);
		depth = -y;//Keep the depth in step with the new position.
	}
}

//Pickup: only if the player can take the ammo (*otherwise the ammo is left alone)
if(place_meeting(x, y, oPlayer) && _canTake){
	//audio_play_sound(sndAmmo, 8, false);//Play sound effect.
	oSFX.ammoSnd = true;//Tell the sound object to play the ammo sound.
	//global.PlayerAmmo[_pos] += ammoAdd;
	//global.PlayerReserve[_pos] += ammoAdd;//Add to that weapon's reserve ammo. Old code.
	add_reserve(_pos, ammoAdd);//Add to that weapon's reserve ammo (*capped at MAX_RESERVE).
	instance_destroy();
}