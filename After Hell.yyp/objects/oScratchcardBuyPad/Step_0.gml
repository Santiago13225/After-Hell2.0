///oScratchcardBuyPad Step Event
/*This object represents the scratchcard buypad object.*/
//This event is responsible for handling scratchcard buypad behavior.

var _inCircle = player_in_range();

if(!has_been_interacted && _inCircle){
	if(!instance_exists(oTextbox) && !instance_exists(oScratchcard)){
		has_been_interacted = true;
		if(!audio_is_playing(sndLottery)){
			audio_play_sound(sndLottery, 10, false);
		}
		if(global.controllerMode == 0){
			create_textbox("ScratchcardWallbuy");
		}else{
			create_textbox("ScratchcardWallbuyC");
		}
	}
}

if(!_inCircle){
	has_been_interacted = false;
}