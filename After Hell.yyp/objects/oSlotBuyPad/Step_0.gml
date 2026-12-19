///oSlotWallbuy Step Event
/*This object represents the slot wallbuy object.*/
//This event is responsible for handling slot wallbuy behavior.

var _inCircle = player_in_range();

if(!has_been_interacted && _inCircle){//If we have not interacted with anything yet
	if(!instance_exists(oTextbox) && !instance_exists(oSlot5)){//If player is inside circle
		has_been_interacted = true;
		//image_blend = c_yellow;
		if(!audio_is_playing(sndSlot)){
			audio_play_sound(sndSlot, 10, false);
		}
		if(global.controllerMode == 0){
			create_textbox("SlotWallbuy");
		}else{
			create_textbox("SlotWallbuyC");
		}
	}
	//popup_id.visible = true;//Make popup visible
}

if(!_inCircle){//if player outside of circle
	has_been_interacted = false;//reset
	//popup_id.visible = false;//Make popup invisible
}