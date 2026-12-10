///oLowHealthScreen Step Event
/*This object represents the pulsing red overlay shown while the player's health is low.*/
//This event is responsible for pulsing the overlay and removing it when it's no longer needed.

//If the player is gone, destroy the overlay
if(!instance_exists(oPlayer)){
	instance_destroy();//no player means no need for low health overlay
	exit;
}

if(screen_pause()){//Pause self
	exit;
}

//If the player recovered, remove the overlay
if(!oPlayer.lowHealth){
	instance_destroy();
	exit;
}

//Advance our pulse
time += pulseSpd;

//Alpha swings between 0 and pulseAmt as the sine wave moves
alpha = ((sin(time) + 1) / 2) * pulseAmt;