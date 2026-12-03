/// oFire Create Event
/* This object represents a Fire Trap. It lasts for 5 seconds and damages the player on contact. */
//This event is responsible for setting the trap's damage and lifetime variables.

event_inherited();//Inherit the parent event.

damage = 4;//How much damage it deals
lifetime = 60 * 5;//5 seconds at 60 FPS
timer = 0;//Counts steps since the trap was created.

destroy = false;//Set to true to remove the trap at the end of the Step event.
playerDestroy = true;//If true, the trap disappears when it touches the player.