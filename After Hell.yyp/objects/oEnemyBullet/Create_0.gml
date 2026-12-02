///oEnemyBullet Create Event
/*This object represents a Bullet.*/
//This event is responsible for creating some variables for the bullet object.

event_inherited();//Inherit the parent event.

damage = 4;//Set damage.

dir = 0;//Direction.
spd = 2;//Speed.
xspd = 0;//X-speed.
yspd = 0;//Y-speed.

//State Control
state = 0;//State variable.
//0 = not moving, aim for the player and wait for the enemy to shoot.
//1 = shoot towards the player.

//Cleanup
destroy = false;//Set to true to destroy the bullet at the end of the Step event (plays the burst and sound)
playerDestroy = true;//If true, the bullet is destroyed when it hits the player (hitConfirm is set by the damage system).

//Lifetime control
lifetime = 60 * 15;//15 seconds
timer = 0;//Counts steps since the bullet was created.