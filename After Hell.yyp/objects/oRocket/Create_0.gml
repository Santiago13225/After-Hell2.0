///oRocket Create Event
/*This object represents the rocket object.*/
//This event is responsible for setting some variables for the rocket object.

event_inherited();//Inherit the parent event.

hitVFX = false;
dirFix = true;
enemyDestroy = true;

explosionObj = oExplosion;//Which explosion object this rocket creates (*variants change it)
explosionScale = 1;//How big that explosion is
exploded = false;//Set once the rocket has blown up, so it can only explode once

/// @function explode()
/// @description Spawns the explosion with its sound and screen shake, then destroys the rocket. Only works once.
explode = function(){
	if(exploded){
		return;
	}
	exploded = true;

	var _scale = explosionScale;
	var _boomInst = instance_create_depth(x + 8, y + 8, -3000, explosionObj);
	with(_boomInst){
		image_xscale = _scale;
		image_yscale = _scale;
	}
	oSFX.explosionSnd = true;

	if(global.screenShake){
		screen_shake(8);
	}

	instance_destroy();
}