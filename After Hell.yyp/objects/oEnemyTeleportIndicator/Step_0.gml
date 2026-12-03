///oEnemyTeleportIndicator Step Event
/*This object represents the marker shown where an enemy is about to teleport to.*/
//This event is responsible for removing the marker after its lifetime. The enemy teleports once it is gone.

if(screen_pause()){
	exit;
}

timer++;
if(timer >= lifetime){
	instance_destroy();
}