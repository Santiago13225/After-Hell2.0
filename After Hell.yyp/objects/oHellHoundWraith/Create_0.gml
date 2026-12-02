///oHellHound Create Event
/*This object represents a Hell Hound.*/
//This event is responsible for creating some variables for the hellhound specified.

event_inherited();//Inherit the parent event.

pathspeed = 1.8;//Speed used when following a path (*faster than the Blue-Eyed Wraith).

//Movement Variables
chaseSpd = 1.8;//Speed used when chasing a target without pathfinding.

trapTimer = 0;//Counts steps while on screen; a fire trap is dropped when it reaches cooldownTime.
cooldownTime = 60 * 5;//Adjust as needed for how frequently traps are dropped