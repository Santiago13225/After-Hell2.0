///oHealEffect Step Event
/*This object represents the screen flash shown when the player is healed.*/
//This event is responsible for fading the flash out and destroying it.

if(screen_pause()){//Screen Pause
	exit;
}

//Fade out
alpha -= alphaSpd;
if(alpha <= 0){
	instance_destroy();
}