///oBlueEyedWraith Create Event
/*This object represents a Blue-Eyed Wraith.*/
//This event is responsible for creating some variables for the wraith specified.

event_inherited();//Inherit the parent event.

pathSpeedBase = 1.4;//Speed used when following a path
pathspeed = pathSpeedBase;

//Movement Variables
chaseSpd = 1.4;//Speed used when chasing a target.

trapTimer = 0;
cooldownTime = 60 * 5;//Adjust as needed for how frequently traps are dropped