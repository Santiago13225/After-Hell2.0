///oDebris Step Event
/*This object represents debris.*/
//This event is responsible for setting debris behavior.

var _inCircle = player_in_range();

if(!has_been_interacted && _inCircle){//If we have not interacted with anything yet
	if(!instance_exists(oTextbox)){//If player is inside circle
		has_been_interacted = true;
		if(!audio_is_playing(sndDebris500)){
			audio_play_sound(sndDebris500, 10, false);
		}
		if(global.controllerMode == 0){
			create_textbox("Debris");
		}else{
			create_textbox("DebrisC");
		}
	}
}

if(!_inCircle){//if player outside of circle
	has_been_interacted = false;//reset
}