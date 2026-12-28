///oDiscProjectile Create Event
/*This object represents the disc projectile object.*/
//This event is responsible for setting some variables for the disc projectile object.
event_inherited();

//Shoot Burst
//create_animated_vfx(sShootBurst, x, y, depth-50);

hitVFX = false;

dir = 0;
spd = 5;
xspd = 0;
yspd = 0;

//Cleanup
damage = 4;
dirFix = true;
maxDist = 500;
destroy = false;
enemyDestroy = true;
pierce = 5;//how many enemies this bullet can hit before being destroyed
pierceCount = 0;//tracks how many enemies have been hit so far
bounces = 0;
maxBounces = 5;