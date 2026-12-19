///oScratchcardBuyPad Create Event
/*This object represents the scratchcard buypad object.*/
//This event is responsible for setting some variables for the scratchcard buypad object.

if(global.gimmickIndex == 1){
	instance_destroy();
	exit;
}

depth = -bbox_top;
radius = INTERACT_RANGE;
has_been_interacted = false;