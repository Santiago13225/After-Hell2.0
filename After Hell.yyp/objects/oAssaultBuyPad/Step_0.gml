///oAssaultWallbuy Step Event
/*This object represents the assault wallbuy object.*/
//This event is responsible for handling assault wallbuy behavior.

var _inCircle = player_in_range();

if(!has_been_interacted && _inCircle){//If we have not interacted with anything yet
	if(!instance_exists(oTextbox)){//If player is inside circle
		has_been_interacted = true;
		//image_blend = c_yellow;
		if(!audio_is_playing(sndAR1800)){
			audio_play_sound(sndAR1800, 10, false);
		}
		if(global.controllerMode == 0){
			create_textbox("AssaultWallbuy");
		}else{
			create_textbox("AssaultWallbuyC");
		}
	}
	//popup_id.visible = true;//Make popup visible
}

if(!_inCircle){//if player outside of circle
	has_been_interacted = false;//reset
	//popup_id.visible = false;//Make popup invisible
}