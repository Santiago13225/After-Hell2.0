///oHealEffect Create Event
/*This object represents the screen flash shown when the player is healed.*/
//This event is responsible for setting the effect's depth and fade variables.

depth = -8000;//Draw over almost everything.

//Fade out control
alpha = .65;//Starting opacity of the flash.
alphaSpd = alpha/20;//Opacity lost per step (it fades out in 20 steps).