///oLightningStrike Step Event
/*This object represents the lightning strike created by oEffectDelayedShot.*/
//This event is responsible for freezing the strike's lifetime while the game is paused.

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