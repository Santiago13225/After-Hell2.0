///oMainMenu Step Event
/*This object represents the main (title) menu.*/
//This event is responsible for the input, the selectors, the volume controls and starting the game.

//Keyboard input
up_key = keyboard_check_pressed(vk_up) || keyboard_check_pressed(ord("W"));
down_key = keyboard_check_pressed(vk_down) || keyboard_check_pressed(ord("S"));
left_key = keyboard_check_pressed(vk_left) || keyboard_check_pressed(ord("A"));
right_key = keyboard_check_pressed(vk_right) || keyboard_check_pressed(ord("D"));
accept_key = keyboard_check_pressed(vk_space) || keyboard_check_pressed(vk_enter);
back_key = keyboard_check_pressed(vk_backspace);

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
	accept_key |= gamepad_button_check_pressed(_gamePad, gp_face1);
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
	
	//Left stick settings with hold to scroll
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

//Decay the arrow animations over time
arrowLeftAnim = max(arrowLeftAnim - 0.05, 0);
arrowRightAnim = max(arrowRightAnim - 0.05, 0);
arrowLeftAnim2 = max(arrowLeftAnim2 - 0.05, 0);
arrowRightAnim2 = max(arrowRightAnim2 - 0.05, 0);

//Settings page: left and right change the volume of the highlighted row by 10%
if(menu_level == 6 && pos <= 1){
	var _old_vol = (pos == 0) ? global.musicvolume : global.sfxvolume;
	var _new_vol = _old_vol;
	
	if(left_key){
		_new_vol = max(0, _old_vol - 0.1);
	}else if(right_key){
		_new_vol = min(1, _old_vol + 0.1);
	}
	
	if(_new_vol != _old_vol){
		if(pos == 0){
			global.musicvolume = _new_vol;
		}else{
			global.sfxvolume = _new_vol;
		}
		oSFX.clickSnd = true;
	}
}

//Coming back to the title page puts the selections back to the defaults
if(menu_level == 0 && prev_menu_level != 0){
	resetSelections();
}
prev_menu_level = menu_level;

//Survival Mode page: mode (first row)
if(menu_level == 2 && pos == 0){
	var old_index = preset_index;
	if(left_key){
		preset_index--;
		arrowLeftAnim = 1;
	}
	if(right_key){
		preset_index++;
		arrowRightAnim = 1;
	}
	preset_index = (preset_index + array_length(preset_names)) mod array_length(preset_names);
	if(preset_index != old_index){//ONLY play sound if something actually changed
		oSFX.clickSnd = true;
	}
}

//Survival Mode page: map features (second row)
if(menu_level == 2 && pos == 1){
	var old_index = gimmick_index;
	if(left_key){
		gimmick_index--;
		arrowLeftAnim2 = 1;
	}
	if(right_key){
		gimmick_index++;
		arrowRightAnim2 = 1;
	}
	gimmick_index = (gimmick_index + array_length(gimmick_names)) mod array_length(gimmick_names);
	
	if(gimmick_index != old_index){//ONLY play sound if something actually changed
		oSFX.clickSnd = true;
	}
}

//Modifier page: Mod 1 (first row)
if(menu_level == 3 && pos == 0){
	var old_index = perk_index;
	if(left_key){
		perk_index--;
		arrowLeftAnim = 1;
	}
	if(right_key){
		perk_index++;
		arrowRightAnim = 1;
	}
	perk_index = (perk_index + array_length(perk_names)) mod array_length(perk_names);
	
	if(perk_index != old_index){//ONLY play sound if something actually changed
		perk_index2 = 0;//Mod 2 goes back to None whenever Mod 1 changes
		oSFX.clickSnd = true;
	}
}

//Modifier page: Mod 2 (second row)
if(menu_level == 3 && pos == 1){
	var old_index = perk_index2;
	if(perk_index != 0 && perk_index != 9){//Only allow changing if Perk 1 is NOT "None" or "Wild Card"
		var dir = 0;
		if(left_key){
			dir = -1;
			arrowLeftAnim2 = 1;
		}
		if(right_key){
			dir = 1;
			arrowRightAnim2 = 1;
		}
		if(dir != 0){
			//Step in that direction until a perk that can go with Mod 1 is found (None always works)
			repeat(array_length(perk_names)){
				perk_index2 = (perk_index2 + dir + array_length(perk_names)) mod array_length(perk_names);

				if(perk_index2 == perk_index){//Skip duplicate
					continue;
				}
				if(array_contains(perk_incompatibility[perk_index], perk_index2)){//Skip incompatible
					continue;
				}
				break;
			}
		}
	}else{
		perk_index2 = 0;//If Perk 1 is "None", Perk 2 must be "None"
	}

	if(perk_index2 != old_index){//ONLY play sound if something actually changed
		oSFX.clickSnd = true;
	}
}

//Store the number of options on current page
op_length = array_length(option[menu_level]);

//Move through the menu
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

//Settings page: the input option is locked to keyboard and mouse when no controller is connected
if(menu_level == 6 && oControllerIndicator.controller_count == 0){
	global.controllerMode = 0;
}

//Go back one page (Modifiers goes back to Survival Mode, the others to the title page)
if(back_key && menu_level != 0){
	oSFX.beepSnd = true;
	menu_level = (menu_level == 3) ? 2 : 0;
	pos = 0;
	op_length = array_length(option[menu_level]);
}

//Using the options
if(accept_key){
	var _sml = menu_level;
	
	switch(menu_level){
		//Main Menu
		case 0:
			switch(pos){
				//Tutorial
				case 0:
					oSFX.beepSnd = true;
					resetSelections();
					reset_perks();
					oHUD.playerTotalScore = 500;
					//TransitionStart(rm_Mission0, sqFadeOut, sqFadeIn);
					TransitionStart(rm_TM0, sqFadeOut, sqFadeIn);
					//menu_level = 1;
					break;
				//Survival Mode
				case 1:
					resetSelections();
					menu_level = 2;			
					break;
				//Extras
				case 2:
					menu_level = 7;
					break;
				//Settings
				case 3:
					menu_level = 6;
					break;
				//Reset Game	
				case 4:
					oSFX.beepSnd = true;
					game_restart();
					break;
			}
			break;

		//Story - Unused
		/*case 1:
			switch(pos){
				//Tutorial
				case 0:
					TransitionStart(rm_Mission0, sqFadeOut, sqFadeIn);
					break;
				//Test Mission 1
				case 1:
					TransitionStart(rm_TM1, sqFadeOut, sqFadeIn);
					break;
				//Test Mission 2
				case 2:
					TransitionStart(rm_TM2, sqFadeOut, sqFadeIn);
					break;
				//Back
				case 3:
					menu_level = 0;
					break;
			}
			break;*/

		//Presets
		case 2:
			switch(pos){
				//Preset option
				case 0:
					oSFX.beepSnd = true;
					pos = 1;//Space moves down to the next row
					break;
				//Gimmick option
				case 1:
					oSFX.beepSnd = true;
					pos = 2;//Space moves down to the next row
					break;
				//Next page: store the mode and map features and go to perk page
				case 2:
					global.matchPresetIndex = preset_index;//Store selected preset
					global.gimmickIndex = gimmick_index;
					menu_level = 3;
					break;
				//Go Back to Main Menu
				case 3:
					menu_level = 0;
					break;
			}
			break;

		//Perks
		case 3:
			switch(pos){
				//Perk option 1
				case 0:
					oSFX.beepSnd = true;
					pos = 1;
					break;
				//Perk option 2
				case 1:
					oSFX.beepSnd = true;
					pos = 2;
					break;
				//Next page: store the modifiers, turn them on and go to the map carousel
				case 2:
					oSFX.beepSnd = true;
					//Store selected perks
					global.perkIndex = perk_index;
					global.perkIndex2 = perk_index2;
					apply_perk(global.perkIndex);
					apply_perk(global.perkIndex2);

					instance_destroy();
					instance_create_layer(0, 0, "Instances", oCarouselMenu);
					break;
				//Go Back to Preset Page
				case 3:
					menu_level = 2;
					break;
			}
			break;
		//Saved for multiplayer - Unused
		/*case 4:
			switch(pos){
				//Museum
				case 0:
					TransitionStart(rm_TM9, sqFadeOut, sqFadeIn);
					break;
				//Water Station
				case 1:
					TransitionStart(rm_TM10, sqFadeOut, sqFadeIn);
					break;
				//City Block
				case 2:
					TransitionStart(rm_TM11, sqFadeOut, sqFadeIn);
					break;
				//Yard
				case 3:
					TransitionStart(rm_TM12, sqFadeOut, sqFadeIn);
					break;
				//Next Page
				case 4:
					menu_level = 5;
					break;
				//Previous Page
				case 5:
					menu_level = 3;
					break;
				//Main Menu
				case 6:
					menu_level = 0;
					break;
			}
			break;*/
		//Saved for multiplayer - Unused
		/*case 5:
			switch(pos){
				//Test Level
				case 0:
					TransitionStart(rm_TM20, sqFadeOut, sqFadeIn);
					break;
				//Previous Page
				case 1:
					menu_level = 4;
					break;
				//Main Menu
				case 2:
					menu_level = 0;
					break;
			}
			break;*/
		//Settings
		case 6:
			switch(pos){
				//Music
				case 0:
					//Update the displayed volume percentage
					//option[6, 0] = "Music Volume: " + string_format(global.musicvolume * 100, 2, 0) + "%";
					break;
				//Sound Effects
				case 1:
					//Update the displayed volume percentage
					//option[6, 1] = "Sfx Volume: " + string_format(global.sfxvolume * 100, 2, 0) + "%";
					break;
				//Controls
				case 2:
					//Controller option
					if(oControllerIndicator.controller_count != 0){//only allow toggle if unlocked
						oSFX.beepSnd = true;
						global.controllerMode = (global.controllerMode == 0) ? 1 : 0;
					}else{
						audio_play_sound(sndCancel, 10, false);
					}
					break;
				//Screen Shake
				case 3:
					oSFX.beepSnd = true;
					global.screenShake = !global.screenShake;
					break;
				//Back
				case 4:
					menu_level = 0;
					break;
			}
			break;

		//Extras
		case 7:
			if(pos < array_length(extras)){
				oSFX.beepSnd = true;
				url_open(extras[pos][1]);
			}else{
				menu_level = 0;//Back
			}
			break;
	}

	//A new page was opened: beep and put the cursor back at the top
	if(_sml != menu_level){
		oSFX.beepSnd = true;
		pos = 0;
	}
	//Correct option length
	op_length = array_length(option[menu_level]);
}

//Update the text of the rows that show a value
refreshText();