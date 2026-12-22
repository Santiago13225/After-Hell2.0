///oHellHound Create Event
/*This object represents a Hell Hound.*/
//This event is responsible for creating some variables for the hellhound specified.

event_inherited();//Inherit the parent event.

pathSpeedBase = 1.5;//Speed used when following a path (*faster than the Blue-Eyed Skeleton's 1.0)
pathspeed = pathSpeedBase;

//Movement Variables
chaseSpd = 1.5;//Speed used when chasing a target without pathfinding.

trapTimer = 0;//Counts steps while on screen; a fire trap is dropped when it reaches cooldownTime.
cooldownTime = 60 * 5;//Adjust as needed for how frequently traps are dropped