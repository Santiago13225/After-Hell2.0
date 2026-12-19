///oMedkitBuyPad Step Event
/*This object represents the medkit buypad object.*/
//This event is responsible for handling medkit buypad behavior.

if(global.instakill || global.nomedkit){
	exit;
}

var _inCircle = player_in_range();

if(!has_been_interacted && _inCircle){//If we have not interacted with anything yet
	if(!instance_exists(oTextbox)){//Only count it as interacted once the textbox actually opens
		has_been_interacted = true;
		//image_blend = c_yellow;
		if(!audio_is_playing(sndMedkit500)){
			audio_play_sound(sndMedkit500, 10, false);
		}
		if(global.controllerMode == 0){
			create_textbox("MedkitWallbuy");
		}else{
			create_textbox("MedkitWallbuyC");
		}
	}
	//popup_id.visible = true;//Make popup visible
}

if(!_inCircle){//if player outside of circle
	has_been_interacted = false;//reset
	//popup_id.visible = false;//Make popup invisible
}