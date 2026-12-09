///oGameOverScreen Step Event
/*Handles the fade in and the menu input.*/

//Close any open textbox so it can't sit over the game over screen
if(instance_exists(oTextbox)){
	instance_destroy(oTextbox);
}

//Fade in
alpha += alphaSpd;
alpha = clamp(alpha, 0, 1);

//Keyboard input
up_key = keyboard_check_pressed(vk_up) || keyboard_check_pressed(ord("W"));
down_key = keyboard_check_pressed(vk_down) || keyboard_check_pressed(ord("S"));
accept_key = keyboard_check_pressed(vk_space) || keyboard_check_pressed(vk_enter);

//Hold to scroll for keyboard
var _kb_up = keyboard_check(vk_up) || keyboard_check(ord("W"));
var _kb_down = keyboard_check(vk_down) || keyboard_check(ord("S"));
var _kb_moved = false;

if(kb_delay > 0) kb_delay--;

if(kb_delay <= 0){
	if(_kb_up){
		up_key = true;
		_kb_moved = true;
	}else if(_kb_down){
		down_key = true;
		_kb_moved = true;
	}
	
	if(_kb_moved){
		if(!kb_held){
			kb_delay = 30;
			kb_held = true;
		}else{
			kb_delay = 6;
		}
	}else{
		kb_held = false;
	}
}

//Store number of options in current menu
op_length = array_length(option[menu_level]);

//Controller input
var _gamePad = 0;
if(gamepad_is_connected(_gamePad)){
	//D-pad
	up_key |= gamepad_button_check_pressed(_gamePad, gp_padu);
	down_key |= gamepad_button_check_pressed(_gamePad, gp_padd);
	accept_key |= gamepad_button_check_pressed(_gamePad, gp_face1);//Confirm button (A on Xbox, Cross on PlayStation)

	//Hold to scroll for D-pad
	var _dp_up = gamepad_button_check(_gamePad, gp_padu);
	var _dp_down = gamepad_button_check(_gamePad, gp_padd);
	var _dp_moved = false;

	if(dpad_delay > 0) dpad_delay--;

	if(dpad_delay <= 0){
		if(_dp_up){
			up_key = true;
			_dp_moved = true;
		}else if(_dp_down){
			down_key = true;
			_dp_moved = true;
		}
		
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

	//Stick settings
	var deadzone = 0.5;//threshold
	var delay_initial = 15;//delay before repeat starts
	var delay_repeat = 6;//faster repeat after holding

	//Stick input
	var ly = gamepad_axis_value(_gamePad, gp_axislv);
	var moved = false;

	//Countdown
	if(stick_delay > 0) stick_delay--;

	//Check input
	if(stick_delay <= 0){
		if(ly > deadzone){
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

//Move through the menu (wraps around)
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

//Use the selected option
if(accept_key){
	var _sml = menu_level;

	switch(menu_level){
		//Game over menu
		case 0:
			switch(pos){
				//Restart
				case 0:
					room_restart();
					oSFX.beepSnd = true;
					reset_wave_variables();
					oHUD.playerTotalScore = 500;//reset the total score for the new match
					global.dialog_active = false;
					instance_destroy(oPauseMenu);
					break;
				//Quit to the main menu
				case 1:
					oSFX.beepSnd = true;
					global.dialog_active = false;
					instance_deactivate_object(oPlayer);
					reset_wave_variables();
					TransitionStart(rm_Main_Menu, sqFadeOut, sqFadeIn);
					break;
			}
			break;
	}
	//Set position back if the menu level changed
	if(_sml != menu_level){
		pos = 0;
	}
	//Correct option length
	op_length = array_length(option[menu_level]);
}