///oEnemyExplosion Step Event
/*This object represents an explosion caused by an enemy.*/
//This event is responsible for creating the explosion's damage object and removing it early in the animation.

if(screen_pause()){//pause self
	exit;
}

//Create the damage object (in Step, so it can copy the scale the creator set after our Create event ran).
if(createdDamageObjects == false){
	//create an object to damage enemies
	damageInst = instance_create_depth(x, y, 0, oDamagePlayer);//An object that damages the player.
	with(damageInst){
		damage = other.damage;
		mask_index = other.sprite_index;//Use the explosion's collision mask.
		image_xscale = other.image_xscale;
		image_yscale = other.image_yscale;
	}
	
	//set created variable to true so we don't make a million damage objects as the steps proceed
	createdDamageObjects = true;
}

//Remove the damage object after the first frames of the animation, so the explosion only hurts while it is at full size.
if(image_index >= 2){
	//destroy
	if(instance_exists(damageInst)){
		instance_destroy(damageInst);
	}
}