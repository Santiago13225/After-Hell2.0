/*Room transitions: a fade-out sequence, a room change, then a fade-in sequence.
Start one with TransitionStart(). The sequences call TransitionChangeRoom and TransitionFinished from "moments".*/

//This code outside any function runs once when the game starts
global.midTransition = false;//True while a transition is running (*also blocks starting a second one).
global.roomTarget = -1;//The room the running transition is going to.

//Places the sequences in the room
/// @function TransitionPlaceSequence(_type)
/// @description Puts a sequence on a fresh "transition" layer (*in the current room, or the target room while layer_set_target_room is active).
/// @param {Asset.GMSequence} _type The sequence to play
function TransitionPlaceSequence(_type){
	//Remove the layer from a previous transition, if it is still there
	if(layer_exists("transition")){
		layer_destroy("transition");
	}
	var _lay = layer_create(-9999, "transition");
	layer_sequence_create(_lay, 0, 0, _type);
}

//Called whenever you want to go from one room to another, using any combination of in/out sequences
/// @function TransitionStart(_roomTarget, _typeOut, _typeIn)
/// @description Goes from the current room to another with an "out" sequence here and an "in" sequence in the new room.
/// Returns false (and does nothing) if a transition is already running.
/// @param {Asset.GMRoom} _roomTarget The room to go to
/// @param {Asset.GMSequence} _typeOut The sequence that plays before leaving (e.g. sqFadeOut)
/// @param {Asset.GMSequence} _typeIn The sequence that plays in the new room (e.g. sqFadeIn)
function TransitionStart(_roomTarget, _typeOut, _typeIn){
	if(global.midTransition){
		return false;
	}

	global.midTransition = true;
	global.roomTarget = _roomTarget;

	//Remove the aim cursor and hide the mouse cursor while the screen changes
	if(instance_exists(oAimCursor)){
		cursor_sprite = -1;
		window_set_cursor(cr_none);
		instance_destroy(oAimCursor);
	}

	TransitionPlaceSequence(_typeOut);//The "out" sequence plays in this room
	layer_set_target_room(_roomTarget);
	TransitionPlaceSequence(_typeIn);//The "in" sequence is placed in the target room, ready for when we arrive
	layer_reset_target_room();
	return true;
}

//Called as a moment at the end of an "Out" transition sequence
/// @function TransitionChangeRoom()
/// @description Called from a moment at the end of an "out" sequence. Changes to the target room.
function TransitionChangeRoom(){
	room_goto(global.roomTarget);
}

//Called as a moment at the end of an "In" transition sequence
/// @function TransitionFinished()
/// @description Called from a moment at the end of an "in" sequence. Removes the sequence and allows a new transition.
function TransitionFinished(){
	layer_sequence_destroy(self.elementID);
	global.midTransition = false;
}