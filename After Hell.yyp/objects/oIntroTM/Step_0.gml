///oIntroTM Step Event
/*This object represents the intro screen shown before a match.*/
//This event is responsible for the camera pan, the fades, the typed text, the skip bar and the transition to the match.

if(oControllerIndicator.controller_count == 0){
	global.controllerMode = 0;//force keyboard mode if no controller
}

//Countdown to the automatic start
if(skipTimer > 0){
	skipTimer -= 1;
}else{//If 30 seconds have elapsed, automatically trigger skip.
	fadeout = 1;//Time is up: start the match
}

//Pan the camera to the left
camera_set_view_pos(view_camera[1], xpos, camY);
xpos = max(xpos - 0.3, 0);

//Black overlay: dim while the intro plays, fully black when it ends
if(!fadeout){
	a = max(a - 0.005, 0.25);
}else{
	a = min(a + 0.005, 1);
}

//Type out the text (*0.5 per step is one letter every 2 steps)
l += 0.5;
print = string_copy(str, 1, l);

//Hold the skip button (*Space, or the controller's face1 button) to fill the skip bar. Letting go empties it again.
var _skipHeld = keyboard_check_direct(vk_space) xor ((global.controllerMode == 1) && gamepad_button_check(0, gp_face1));

if(fadeout != 1){
	if(_skipHeld){
		holdspace++;
		/*if(!audio_is_playing(sndClick)){
			audio_play_sound(sndClick, 8, false);
		}*/
		/*if(holdspace == 80){
			audio_play_sound(sndConnect, 8, false);//plays once when bar is full
		}*/
	}else{
		holdspace = max(holdspace - 1, 0);//decline back to 0 when not held
	}
}

//End the intro when the skip bar is full or the camera pan is almost over
if((holdspace > 80) || (xpos < 100)){
	fadeout = 1;
}

//Once the screen is fully black, go to this intro's room (*TransitionStart ignores the repeated calls while it runs)
if((a == 1) && (fadeout == 1)){
	global.dialog_active = false;//Enable silhouette drawing.
	TransitionStart(targetRoom, sqFadeOut, sqFadeIn);
}