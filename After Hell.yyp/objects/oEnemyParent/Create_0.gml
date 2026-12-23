///oEnemyParent Create Event
/*This object represents an enemy parent.*/
//This event is responsible for creating the enemy parent.
event_inherited();//Inherit the parent event.
get_damage_create();//Set health to default of 10.

//maxHp = 10;//Enemies have 10 health by default.
//hp = 10;

global.totalEnemiesSpawned++;//Increment the total enemies spawned count.

areaID = -1;

//Walking to a warp point when the player is in another area(*see the area tracking in the Step event)
warpSrc = noone;//The linked warp point in this enemy's own area that it is walking to(*noone = not walking to one)
warpDest = noone;//The linked warp point in the player's area that it will appear at
warpNoPathTimer = 0;//Steps spent unable to form a path to warpSrc
warpGiveUpTime = 10 * 60;//After this long without a path it warps instantly(*10 seconds)
usingPathfinding = false;//Set to true by enemies while they follow a path
warpEnemyArea = -1;//The enemy's area when the plan was made
warpPlayerArea = -1;//The player's area when the plan was made