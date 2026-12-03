///oLightningStrike Create Event
/*This object represents the lightning strike created by oEffectDelayedShot. It damages the player on contact.*/
//This event is responsible for setting the strike's damage and lifetime, and for the strike's sound and screen shake.

event_inherited();//Inherit the parent event.

depth = -bbox_top;//Set the depth.

//audio_play_sound(sndLightningStrike, 10, false);
oSFX.lightningStrikeSnd = true;
if(global.screenShake){
	screen_shake(2);//Screen shake.
}

damage = 16;//Damage dealt to the player.
alarm[0] = 60;//The strike lasts 1 second (60 steps), then Alarm 0 destroys it.
savedAlarm = 0;//Holds the alarm's remaining time while the game is paused.