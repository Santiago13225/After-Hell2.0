///oMedkit Step Event
/*This object represents a medkit.*/
//This event is responsible for handling medkit behavior.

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
//var hpVar

if(destroy){
	create_animated_vfx(sPoof, x, y, depth);
	instance_destroy();
	exit;//Don't run the pull and pickup code on a destroyed instance.
}

/*var hpVar;
if(global.juggernaut){
	hpVar = 200;
}else if(global.weakness){
	hpVar = 50;
}else {
	hpVar = 100;
}*/

//Pull towards the player when close (*a much larger radius with the magnet modifier), but only while the player needs health
var _radius = 32;
if(global.magnet){
	_radius = 256;
}

if(instance_exists(oPlayer)){
	//if(oPlayer.hp < hpVar){
	if(oPlayer.hp < healLimit){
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
}

//Pickup: only when the player is below the health limit (a medkit is left alone at full health)
if(place_meeting(x, y, oPlayer)){
	//heal the player
	//if(oPlayer.hp < hpVar){
	if(oPlayer.hp < healLimit){
		oPlayer.hp += heal;//Heal the player (the damage code clamps hp to the maximum).
		instance_create_depth(x, y, -8000, oHealEffect);//Show the heal effect.
		//play a sound effect
		//audio_play_sound(sndPickup, 8, false);
		oSFX.pickupSnd = true;
		instance_destroy();//destroy self
	}
}

//sprite_index = item.sprite;
/*
if place_meeting(x, y, oPlayer){//If it touches the player...
	if item_add(item) == true {//If it can be added to the inventory...
		oSFX.pickupSnd = true;//Play the pickup sound effect.
		//item_add(global.item_list2.medkit);
		//item = global.item_list.medkit;
		instance_destroy();//Destroy the medkit.
	}
}*/