///oSlotBuyPad Create Event
/*This object represents the slot buypad object.*/
//This event is responsible for setting some variables for the slot buypad object.

if(global.gimmickIndex == 1){
	instance_destroy();
	exit;
}

depth = -bbox_top;

//popup_id = instance_create_layer(x, y - 32, layer, oPopup);//Hint
radius = INTERACT_RANGE;
has_been_interacted = false;//We have not interacted with anything yet
//popup_id.visible = false;//Make popup invisible
/*with(popup_id){////make popup invisble by default
	visible = false;
}*/