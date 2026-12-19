///oBazookaWallbuy Step Event
/*This object represents the bazooka wallbuy object.*/
//This event is responsible for handling bazooka wallbuy behavior.

var _inCircle = player_in_range();

if(!has_been_interacted && _inCircle){//If we have not interacted with anything yet
	if(!instance_exists(oTextbox)){//If player is inside circle
		has_been_interacted = true;
		//image_blend = c_yellow;
		if(!audio_is_playing(sndBazooka18000)){
			audio_play_sound(sndBazooka18000, 10, false);
		}
		if(global.controllerMode == 0){
			create_textbox("BazookaWallbuy");
		}else{
			create_textbox("BazookaWallbuyC");
		}
	}
	//popup_id.visible = true;//Make popup visible
}

if(!_inCircle){//if player outside of circle
	has_been_interacted = false;//reset
	//popup_id.visible = false;//Make popup invisible
}