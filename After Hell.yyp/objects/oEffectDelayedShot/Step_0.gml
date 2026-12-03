///oEffectDelayedShot Step Event
/*This object represents the delayed lightning strike warning.*/
//This event is responsible for pausing, following the player, and animating the cloud.

//Advance cloud animation manually
//cloud_image_index += cloud_image_speed;

if(screen_pause()){
	//Alarms keep counting while paused, so save the remaining time and freeze the alarm.
	if(alarm[0] > 0){
		savedAlarm = alarm[0];
		alarm[0] = -1;//disable the alarm
	}
	exit;
}

//Restore alarm when unpaused
if(savedAlarm > 0 && alarm[0] == -1){
	alarm[0] = savedAlarm;
	savedAlarm = 0;
}

//Follow the player until the last 15 steps before the strike (*then the position locks)
if(!strike_created && alarm[0] > 15 && instance_exists(oPlayer)){
	x = oPlayer.x;
	y = oPlayer.y;
	//x = lerp(x, oPlayer.x, 0.1);
	//y = lerp(y, oPlayer.y, 0.1);
	depth = -bbox_top;
}

//Cloud animation
if(!strike_created){
	//Advance cloud animation, clamp to last frame
	cloud_image_index = min(cloud_image_index + cloud_image_speed, sprite_get_number(sCloudForming) - 1);
}else if(!strike_done){
	//Hold on the last frame while the strike is active
	cloud_image_index = sprite_get_number(sCloudForming) - 1;
}else{
	//Play backwards, then remove the effect.
	cloud_image_index -= reverse_cloud_image_speed;
	if(cloud_image_index <= 0){
		instance_destroy();
	}
}

//Only check for the strike ending after it has been created, and only check for OUR specific strike ending
//if(strike_created && !instance_exists(oLightningStrike)){
if(strike_created && !instance_exists(my_strike)){
	strike_done = true;
}