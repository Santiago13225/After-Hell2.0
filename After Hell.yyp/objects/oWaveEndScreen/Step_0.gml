///oWaveEndScreen Step Event
/*This object represents the wave end message shown when all enemies in a wave are dead.*/
//This event is responsible for fading the message out and removing it.

//Screen Pause
if(screen_pause()){
	exit;
}
//Fade out
alpha -= alphaSpd;
if(alpha <= 0){
	instance_destroy();
}