///oHellHoundElite Create Event
/*This object represents a Hellhound Elite.*/
//This event is responsible for creating some variables for the hellhound specified.

event_inherited();//Inherit the parent event.

wasPaused = false;

//Movement Variables
spd = 0;//Hellhound's initial speed.
chaseSpd = 2.0;//Speed used when chasing a target.
dir = 0;//Direction the hellhound is facing.
xspd = 0;//Horizontal speed.
yspd = 0;//Vertical speed.

pathSpeedBase = 2.0;//Speed used when following a path(*each enemy type sets its own)
pathspeed = pathSpeedBase;

face = 1;//Default facing direction (1 for right).

//State Machine
state = 0;//Hellhound's current state. State: -1 = fading in, 0 = chasing.
//Note: State values represent different states like spawning or shooting.
fadeSpd = 1/15;//Speed at which the hellhound fades in.
emergeSpd = .25;//Speed at which the hellhound emerges.

path = path_add();//Initialize a path for the hellhound.

if(instance_exists(oPlayer)){//If the player exists.
	target_x = oPlayer.x;//Set the target x-coordinate to the player's x-coordinate.
	target_y = oPlayer.y;//Set the target y-coordinate to the player's y-coordinate.
}

trapTimer = 0;//Counts steps while on screen until the next fire trap.
cooldownTime = 60 * 5;//Adjust as needed for how frequently traps are dropped

calc_path_delay = 30;//Steps between path recalculations.
alarm[0] = irandom(60);//Stagger the first path calculation so enemies don't all create a path on the same step.
usingPathfinding = false;

dumbChaseTimer = 0;
maxDumbChaseTime = 30;//if in dumb chase for 30 frames, force retry

teleportTimer = 0;
teleportThreshold = 600;//10 seconds
teleportTriggered = false;
teleportIndicator = noone;
teleportTargetX = 0;
teleportTargetY = 0;