///oWaveEndScreen Create Event
/*This object represents the wave end message shown when all enemies in a wave are dead.*/
//This event is responsible for setting the object's depth and fade variables.

depth = -8000;//Draw over almost everything.

//Fade out control
alpha = 1;//Starting opacity of the message.
alphaSpd = alpha/600;//Opacity lost per step (*it fades out over 600 steps, 10 seconds).