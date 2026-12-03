///oLostSoulBomb Step Event
/*This object represents the bomb a Lost Soul drops when it dies.*/
//This event is responsible for moving the bomb up and down and making it explode when it lands.

if(screen_pause()){//Pause self.
	exit;
}

//float and gravity
z += zspd;//Move up (or down, once zspd goes negative).
zspd -= grav;//Gravity slows the rise, then speeds the fall.

depth = -y;//Set the depth.

//explode when it lands
if(z <= 0){
	//Create Explosion
	//Code to set explosion size within crate
	var _boomInst = instance_create_depth(x + 8, y + 8, -3000, oExplosion);
	with(_boomInst){//Set explosion scale.
		image_xscale = 1.25;//Set explosion x-scale.
		image_yscale = 1.25;//Set explosion y-scale.
	}
	
	//audio_play_sound(sndExplosion, 8, false);//Play a sound effect.
	oSFX.explosionSnd = true;
	//create_screen_pause();//Screen pause.

	if(global.screenShake){
		screen_shake(8);//Screen shake.
	}
	
	instance_destroy();//Destroy self.
}