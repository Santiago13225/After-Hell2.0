///oSniperBullet Create Event
/*This object represents the sniper bullet object.*/
//This event is responsible for setting some variables for the sniper bullet object.

event_inherited();//Inherit the parent event.

hitVFX = false;
dirFix = true;
enemyDestroy = true;
maxDist = 800;
spd = 10;
damage = 25;
pierce = 5;//total enemies it can hit before it is destroyed