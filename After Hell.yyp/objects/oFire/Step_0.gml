/// oFire Step Event
/* Controls trap behavior and lifetime. */
//This event is responsible for the trap's lifetime and for removing it after it touches something.

if(screen_pause()){//Pause self.
	exit;
}

//Lifetime countdown
timer++;
if(timer >= lifetime){
	//instance_destroy();//Remove trap after 5 seconds
	destroy = true;
}

if(hitConfirm == true && playerDestroy == true){//If the trap damaged the player.
	destroy = true;
}

/*if(place_meeting(x, y, oPlayer)){//Damage player on contact
	destroy = true;
}*/

if(place_meeting(x, y, oEnvironmentDamage)){
	destroy = true;
}

if(destroy == true){//Actually destroy self.
	create_animated_vfx(sPoof, x, y, depth);//Create visual effect.
	//audio_play_sound(sndSmokePuff, 8, false);//Play a sound effect.
	instance_destroy();//Destroy.
}