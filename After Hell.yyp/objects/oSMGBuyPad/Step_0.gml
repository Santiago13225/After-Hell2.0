///oSMGWallbuy Step Event
/*This object represents the smg wallbuy object.*/
//This event is responsible for handling smg wallbuy behavior.

var _inCircle = player_in_range();

if(!has_been_interacted && _inCircle){//If we have not interacted with anything yet and are in the circle
	if(!instance_exists(oTextbox)){
		has_been_interacted = true;
		if(!audio_is_playing(sndSMG1500)){
			audio_play_sound(sndSMG1500, 10, false);
		}
		if(global.controllerMode == 0){
			create_textbox("SMGWallbuy");
		}else{
			create_textbox("SMGWallbuyC");
		}
	}
	//popup_id.visible = true;//Make popup visible
}

if(!_inCircle){//if player outside of circle
	has_been_interacted = false;//reset
	//popup_id.visible = false;//Make popup invisible
}