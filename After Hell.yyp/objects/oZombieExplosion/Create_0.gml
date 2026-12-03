///oEnemyExplosion Create Event
/*This object represents an explosion caused by an enemy. It damages the player.*/
//This event is responsible for setting the explosion's damage and the variables used to create its damage object.

//Not used. The explosion's size is set by whatever creates it (image_xscale and image_yscale).
//image_xscale = 2;
//image_yscale = 2;

//vars for creating damage objects
if(global.flakjacket){
	damage = 0;//The flak jacket modifier makes the player immune to explosion damage.
}else{
	damage = 16;
}
createdDamageObjects = false;//Makes sure the damage object is only created once.
damageInst = noone;//The invisible damage object.