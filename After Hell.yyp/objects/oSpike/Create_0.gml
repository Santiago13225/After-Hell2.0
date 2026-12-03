///oSpike Create Event
/*This object represents a spike that comes up from the ground.*/
//This event is responsible for setting the spike's animation and damage variables.

depth = -y;//Set the depth.
damageObj = noone;//The invisible damage object, created while the spike is up.
attackFrame = 6;//Animation frame where the spike starts hurting the player.
holdFrame = 7;//Animation frame where the animation pauses.
holdTime = 10;//Steps to hold that frame (counts down).
delay = 0;//Steps to wait before starting (set by the Lost Soul so the spikes appear one after another).
damage = 16;//Damage dealt to the player.