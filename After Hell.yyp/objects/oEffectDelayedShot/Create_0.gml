///oEffectDelayedShot Create Event
/*This object represents the delayed lightning strike warning.*/
//This event is responsible for setting the warning time and the cloud animation variables.

//audio_play_sound(sndWarning, 10, false);
//oSFX.warningSnd = true;
depth = -bbox_top;//Set the depth.
cloud_image_index = 0;//Current frame of the cloud animation.
cloud_image_speed = 20 / 90;//20 frames over 90 steps. //Play the whole cloud animation during the warning.
reverse_cloud_image_speed = cloud_image_speed * 3;//3x faster when reversing
strike_created = false;//True once the lightning strike object exists.
strike_done = false;//True once that strike has ended.
alarm[0] = 90;//The strike is created when this alarm ends. Steps between the warning appearing and the strike (1.5 seconds).
my_strike = noone;//The lightning strike this effect created.
savedAlarm = 0;//Holds the alarm's remaining time while the game is paused.