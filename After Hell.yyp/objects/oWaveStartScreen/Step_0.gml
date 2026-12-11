///oWaveStartScreen Step Event
/*This object represents the wave start message shown when a new wave begins.*/
//This event is responsible for fading the message out and removing it.

if(screen_pause()){//Pause self
	exit;
}

//Fade out
alpha -= alphaSpd;
if(alpha <= 0){
	instance_destroy();
}