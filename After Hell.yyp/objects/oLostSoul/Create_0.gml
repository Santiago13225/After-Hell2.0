///oLostSoul Create Event
/*This object represents a Lost Soul.*/
//This event is responsible for creating some variables for the lost soul specified.

event_inherited();//Inherit the parent event.

wasPaused = false;

sprite[0] = sLostSoulRight;
sprite[1] = sLostSoulUp;
sprite[2] = sLostSoulLeft;
sprite[3] = sLostSoulDown;
face = 3;//Default facing direction (3 for down).
mask_index = sprite[3];

attackFrame = 11;//Animation frame where the vines spawn
holdFrame = 12;//Animation frame where the attack pauses
holdTime = 60;//Steps to hold that frame
holdTimer = holdTime;//Counts down during the hold
attackTriggered = false;//Makes sure the vines spawn once per attack

//Movement Variables
spd = 0;//Lost Soul's initial speed.
chaseSpd = .5;//Speed used when chasing a target.
dir = 0;//Direction the lost soul is facing.
xspd = 0;//Horizontal speed.
yspd = 0;//Vertical speed.

pathSpeedBase = 0.5;//Speed used when following a path (*each enemy type sets its own)
pathspeed = pathSpeedBase;

//State Machine
state = 0;//Lost soul's current state.
//^Spawn from mausoleum state(*might be deprecated).
//Note: State values represent different states like spawning or shooting.
fadeSpd = 1/15;//Speed at which the lost soul fades in.
emergeSpd = .25;//Speed at which the lost soul emerges.

//Shooting State
cooldownTime = 4 * 60;//Cooldown time between shots (*in frames).
shootTimer = irandom(cooldownTime);//Initial shoot timer.
//windupTime = 60;//Time taken for weapon windup.
//recoverTime = 45;//Time taken to recover after shooting.
//bulletInst = noone;//Reference to the bullet instance.
//bulletXoff = 5;//Bullet's horizontal offset from the lost soul.
//bulletYoff = -8;//Bullet's vertical offset from the lost soul.

path = path_add();//Initialize a path for the lost soul.

if(instance_exists(oPlayer)){//If the player exists.
	target_x = oPlayer.x;//Set the target x-coordinate to the player's x-coordinate.
	target_y = oPlayer.y;//Set the target y-coordinate to the player's y-coordinate.
}

calc_path_delay = 30;
alarm[0] = irandom(60);
usingPathfinding = false;

dumbChaseTimer = 0;
maxDumbChaseTime = 30;//if in dumb chase for 30 frames, force retry

teleportTimer = 0;
teleportThreshold = 600;//10 seconds
teleportTriggered = false;
teleportIndicator = noone;
teleportTargetX = 0;
teleportTargetY = 0;