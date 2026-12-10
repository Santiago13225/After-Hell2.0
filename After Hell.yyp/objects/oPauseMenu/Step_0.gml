///oPauseMenu Step Event
/*This object represents the pause menu.*/
//This event is responsible for handling pause menu input and behavior.

if(!instance_exists(oPlayer)){//no player means no pause menu
	instance_destroy();
	exit;
}

if(instance_exists(oTextbox)){
	instance_destroy(oTextbox);
}

//Keyboard input
up_key = keyboard_check_pressed(vk_up) || keyboard_check_pressed(ord("W"));
down_key = keyboard_check_pressed(vk_down) || keyboard_check_pressed(ord("S"));
accept_key = keyboard_check_pressed(vk_space) || keyboard_check_pressed(vk_enter);
back_key = keyboard_check_pressed(vk_backspace);

//Left and right (*volume control)
left_key = keyboard_check_pressed(vk_left) || keyboard_check_pressed(ord("A"));
right_key = keyboard_check_pressed(vk_right) || keyboard_check_pressed(ord("D"));

//Hold to scroll for keyboard
var _kb_up = keyboard_check(vk_up) || keyboard_check(ord("W"));
var _kb_down = keyboard_check(vk_down) || keyboard_check(ord("S"));
var _kb_left = keyboard_check(vk_left) || keyboard_check(ord("A"));
var _kb_right = keyboard_check(vk_right) || keyboard_check(ord("D"));
var _kb_moved = false;

if(kb_stick_delay > 0) kb_stick_delay--;

if(kb_stick_delay <= 0){
	if(_kb_up){ up_key = true; _kb_moved = true; }
	else if(_kb_down){ down_key = true; _kb_moved = true; }
	else if(_kb_left){ left_key = true; _kb_moved = true; }
	else if(_kb_right){ right_key = true; _kb_moved = true; }

	if(_kb_moved){
		if(!kb_stick_held){
			kb_stick_delay = 30;//initial delay
			kb_stick_held = true;
		}else{
			kb_stick_delay = 6;//repeat delay
		}
	}else{
		kb_stick_held = false;
	}
}

//Controller input
var _gamePad = 0;

if(gamepad_is_connected(_gamePad)){
	up_key |= gamepad_button_check_pressed(_gamePad, gp_padu);
	down_key |= gamepad_button_check_pressed(_gamePad, gp_padd);
	left_key |= gamepad_button_check_pressed(_gamePad, gp_padl);
	right_key |= gamepad_button_check_pressed(_gamePad, gp_padr);
	accept_key |= gamepad_button_check_pressed(_gamePad, gp_face1);//A / X
	back_key |= gamepad_button_check_pressed(_gamePad, gp_face2);// B / Circle
	
	//Hold to scroll for D-pad
	var _dp_up = gamepad_button_check(_gamePad, gp_padu);
	var _dp_down = gamepad_button_check(_gamePad, gp_padd);
	var _dp_left = gamepad_button_check(_gamePad, gp_padl);
	var _dp_right = gamepad_button_check(_gamePad, gp_padr);
	var _dp_moved = false;

	if(dpad_delay > 0) dpad_delay--;

	if(dpad_delay <= 0){
		if(_dp_up){ up_key = true; _dp_moved = true; }
		else if(_dp_down){ down_key = true; _dp_moved = true; }
		else if(_dp_left){ left_key = true; _dp_moved = true; }
		else if(_dp_right){ right_key = true; _dp_moved = true; }

		if(_dp_moved){
			if(!dpad_held){
				dpad_delay = 30;
				dpad_held = true;
			}else{
				dpad_delay = 6;
			}
		}else{
			dpad_held = false;
		}
	}
	
	////Left stick with hold to scroll settings
	var deadzone = 0.5;//threshold
	var delay_initial = 15;//delay before repeat starts
	var delay_repeat  = 6;//faster repeat after holding

	//Stick input
	var lx = gamepad_axis_value(0, gp_axislh);
	var ly = gamepad_axis_value(0, gp_axislv);
	var moved = false;

	//Countdown
	if(stick_delay > 0) stick_delay--;

	//Check input
	if(stick_delay <= 0){
		if(lx > deadzone){ 
			right_key = true;
			moved = true;
		}else if(lx < -deadzone){
			left_key = true;
			moved = true;
		}else if(ly > deadzone){
			down_key = true;
			moved = true;
		}else if(ly < -deadzone){
			up_key = true;
			moved = true;
		}

		if(moved){
			if(!stick_held){
				stick_delay = delay_initial;//first delay
				stick_held = true;
			}else{
				stick_delay = delay_repeat;//repeat delay
			}
		}else{
			stick_held = false;//reset if neutral
		}
	}
}

//Adjust music volume (*Settings menu, first option)
if(menu_level == 1 && pos == 0){//Check if in the Settings menu and the first option (music)
	var old_volume = global.musicvolume;

	if(left_key){
		global.musicvolume = max(0, global.musicvolume - 0.1);//Reduce volume by 10%
	}else if(right_key){
		global.musicvolume = min(1, global.musicvolume + 0.1);//Increase volume by 10%
	}
	if(global.musicvolume != old_volume){
		option[1, 0] = "Music Volume: " + string_format(global.musicvolume * 100, 2, 0) + "%";
		oSFX.clickSnd = true;
	}
}

//Adjust sound effects volume (*Settings menu, second option)
if(menu_level == 1 && pos == 1){//Check if in the Settings menu and the second option (sfx)
	var old_sfx = global.sfxvolume;

	if(left_key){
		global.sfxvolume = max(0, global.sfxvolume - 0.1);//Reduce volume by 10%
	}else if(right_key){
		global.sfxvolume = min(1, global.sfxvolume + 0.1);//Increase volume by 10%
	}
	if(global.sfxvolume != old_sfx){
		option[1, 1] = "Sfx Volume: " + string_format(global.sfxvolume * 100, 2, 0) + "%";
		oSFX.clickSnd = true;
	}
}

//Store number of options in current menu
op_length = array_length(option[menu_level]);

//Move through the menu (*wraps around)
var old_pos = pos;
pos += down_key - up_key;

if(pos != old_pos){
	oSFX.clickSnd = true;
}
if(pos >= op_length){
	pos = 0;
}
if(pos < 0){
	pos = op_length - 1;
}

//Input option: lock to keyboard when no controller is connected
if(menu_level == 1){
	if(oControllerIndicator.controller_count == 0){
		global.controllerMode = 0;//Lock to Keyboard
		option[1, 2] = "Input: Keyboard and Mouse";
	}else{
		//Unlocked: keep the toggleable text
		if(global.controllerMode == 0){
			option[1, 2] = "Input: Keyboard and Mouse";
		}else{
			option[1, 2] = "Input: Controller";
		}
	}
}

//Back out of the Settings menu
if(back_key && menu_level != 0){
	menu_level = 0;//Settings is the only sub-menu
	oSFX.beepSnd = true;
	pos = 0;//reset cursor position
	op_length = array_length(option[menu_level]);
}

//Use the selected option
if(accept_key){
	var _sml = menu_level;
	
	switch(menu_level){
		//Pause Menu
		case 0:
			switch(pos){
				//Resume
				case 0:
					global.dialog_active = false;
					oSFX.beepSnd = true;
					instance_destroy();
					break;
				//Settings
				case 1:
					menu_level = 1;
					break;
				//Quit Game
				case 2:
					global.dialog_active = false;
					if(instance_exists(oHUD)){//Reset HUD safely (*only if it exists)
						oHUD.playerTotalScore = 500;//Reset the total score for the next match
					}

					instance_deactivate_object(oPlayer);
					clear_weapons();//Back to just the pistol (*also resets the score pool)

					audio_stop_all();//Stop all background music
					oSFX.beepSnd = true;
					reset_wave_variables();
					TransitionStart(rm_Main_Menu, sqFadeOut, sqFadeIn);//Transition safely back to the title screen
					break;
			}
			break;
		//Settings (*the volume options are changed with left/right above)
		case 1:
			switch(pos){
				//Music
				case 0:
					//option[1, 0] = "Music Volume: " + string_format(global.musicvolume * 100, 2, 0) + "%";
					//Currently does nothing. Perhaps we can find a use for this later.
					break;
				//Sound
				case 1:
					//option[1, 1] = "Sfx Volume: " + string_format(global.sfxvolume * 100, 2, 0) + "%";
					//Currently does nothing. Perhaps we can find a use for this later.
					break;
				//Input mode
				case 2:
					//Controller option
					if(oControllerIndicator.controller_count != 0){//only allow toggle if a controller is connected
						oSFX.beepSnd = true;
						if(global.controllerMode == 0){
							option[1, 2] = "Input: Controller";
							global.controllerMode = 1;
						}else{
							option[1, 2] = "Input: Keyboard and Mouse";
							global.controllerMode = 0;
						}
					}else{
						audio_play_sound(sndCancel, 10, false);
					}
					break;
				//Screen shake
				case 3:
					oSFX.beepSnd = true;
					global.screenShake = !global.screenShake;
					if(global.screenShake){
						option[1, 3] = "Screen Shake: On";
					}else{
						option[1, 3] = "Screen Shake: Off";
					}
					break;
				//Back
				case 4:
					menu_level = 0;
					break;
			}
			break;
	}
	//Set position back and play the confirm sound ONLY if the page changed
	if(_sml != menu_level){
		oSFX.beepSnd = true;
		pos = 0;
	}
	//Correct option length
	op_length = array_length(option[menu_level]);
}