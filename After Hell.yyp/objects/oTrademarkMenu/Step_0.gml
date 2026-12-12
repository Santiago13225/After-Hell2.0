///Trademark Menu Step Event
/*This is the trademark and copyright notice shown when the game starts.*/
//This event is responsible for the continue prompt and moving on to the main menu.

//Wait for the sound effects group so the beep always plays
sfxReady = audio_group_is_loaded(agSfx);

accept_key = keyboard_check_pressed(vk_space);

//Controller input (*the prompt changes if a controller is connected)
var _gamePad = 0;
if(gamepad_is_connected(_gamePad)){
	accept_key |= gamepad_button_check_pressed(_gamePad, gp_start);
	promptText = "Press the \"Start\" button to Continue";
}else{
	promptText = "Press [Space] to Continue";
}

//Continue to the splash screen
if(accept_key && sfxReady){
	//start game
	oSFX.beepSnd = true;
	TransitionStart(rm_Main_Menu, sqFadeOut, sqFadeIn);
	//TransitionStart(rm_Logo_Screen, sqFadeOut, sqFadeIn);
}
