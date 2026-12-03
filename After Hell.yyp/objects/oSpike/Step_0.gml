///oSpike Step Event
/*This object represents a spike that comes up from the ground.*/
//This event is responsible for the spike's delay, damage object, and animation hold.

if(screen_pause()){//Pause self.
	exit;
}

//Train collision
if(place_meeting(x, y, oEnvironmentDamage)){
	if(instance_exists(damageObj)){
		instance_destroy(damageObj);//Remove the damage object too, so it isn't left behind.
	}
	instance_destroy();//The Destroy event removes the damage object too.
	exit;
}

if(delay > 0){//Wait for the delay before starting
	delay--;
	image_index = 0;
	exit;
}

//Create the damage object when the spike comes up
if(floor(image_index) == attackFrame && !instance_exists(damageObj)){
	damageObj = instance_create_depth(x, y, depth, oDamagePlayer);
	with(damageObj){
		mask_index = other.sprite_index;
		damage = other.damage;
		visible = false;
	}
}

//Hold the animation on holdFrame for holdTime steps
if(floor(image_index) == holdFrame){
	holdTime--;
	if(holdTime > 0){
		image_index = holdFrame;
	}
}

//Remove the damage object once the spike starts going back down
if(floor(image_index) > holdFrame && instance_exists(damageObj)){
	instance_destroy(damageObj);
}