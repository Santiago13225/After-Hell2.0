///oAimCursor Step Event
/*This object is the aiming cursor shown during a match. It is placed in every map.*/
//This event is responsible for showing the cursor only with keyboard and mouse and while no menu or dialog is open.

if(global.controllerMode == 0 && !global.dialog_active){
	//visible = true;
	cursor_sprite = sUICursor;
}else{
	//visible = false;
	cursor_sprite = -1;
}