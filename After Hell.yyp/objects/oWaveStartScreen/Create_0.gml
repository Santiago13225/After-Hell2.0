///oWaveStartScreen Create Event
/*This object represents the wave start message shown when a new wave begins.*/
//This event is responsible for setting the object's depth and fade variables.
depth = -8000;//Draw over almost everything.

//Fade out control
alpha = 1;//Starting opacity of the message.
alphaSpd = alpha/600;//Opacity lost per step (*it fades out over 600 steps, 10 seconds).