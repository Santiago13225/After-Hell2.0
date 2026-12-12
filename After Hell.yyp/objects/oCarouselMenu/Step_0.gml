///oCarouselMenu Step Event
/*This object represents the map selection carousel.*/
//This event is responsible for handling the input, turning the carousel and starting the selected map.

//Keyboard input
back_key = keyboard_check_pressed(vk_backspace);
accept_key = keyboard_check_pressed(vk_space) || keyboard_check_pressed(vk_enter);
left_key = keyboard_check_pressed(vk_left) || keyboard_check_pressed(ord("A"));
right_key = keyboard_check_pressed(vk_right) || keyboard_check_pressed(ord("D"));

//Hold to scroll for keyboard
var _kb_left = keyboard_check(vk_left) || keyboard_check(ord("A"));
var _kb_right = keyboard_check(vk_right) || keyboard_check(ord("D"));
var _kb_moved = false;

if(kb_delay > 0) kb_delay--;

if(kb_delay <= 0){
	if(_kb_left){ left_key = true; _kb_moved = true; }
	else if(_kb_right){ right_key = true; _kb_moved = true; }
	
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

//Fall back to keyboard and mouse only if the controller is gone
if(oControllerIndicator.controller_count == 0){
	global.controllerMode = 0;
}

//Controller input
var _gamePad = 0;

if(gamepad_is_connected(_gamePad)){
	left_key |= gamepad_button_check_pressed(_gamePad, gp_padl);
	right_key |= gamepad_button_check_pressed(_gamePad, gp_padr);
	accept_key |= gamepad_button_check_pressed(_gamePad, gp_face1);
	back_key |= gamepad_button_check_pressed(_gamePad, gp_face2);
	
	//Hold to scroll for D-pad
	var _dp_left = gamepad_button_check(_gamePad, gp_padl);
	var _dp_right = gamepad_button_check(_gamePad, gp_padr);
	var _dp_moved = false;

	if(dpad_delay > 0) dpad_delay--;

	if(dpad_delay <= 0){
		if(_dp_left){ left_key = true; _dp_moved = true; }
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

	//Left stick settings (left/right) with hold to scroll
	var deadzone = 0.5;//threshold
	var delay_initial = 15;//delay before repeat starts
	var delay_repeat  = 6;//faster repeat after holding

	//Stick input
	var lx = gamepad_axis_value(0, gp_axislh);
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

//change the selection based on the left and right arrow keys
if(right_key){
	selected -= 1;
	arrowRightAnim = 1;//set full animation effect when right is pressed
}else if(left_key){
	selected += 1;
	arrowLeftAnim = 1;//set full animation effect when left is pressed
}

if(right_key || left_key){
	oSFX.clickSnd = true;
}

//Decay the arrow animations over time (*adjust the decay rate as needed)
arrowLeftAnim = max(arrowLeftAnim - 0.05, 0);
arrowRightAnim = max(arrowRightAnim - 0.05, 0);

//Rotate towards the selection
rot -= angle_difference(rot, selected * (360/image_number))/13;

//The highlighted map: the selection wrapped into 0 to image_number - 1
item = -selected mod image_number;//setting the item variable to image index
if(item < 0){
	item += image_number;
}

//Start the selected map
if(accept_key){
	oSFX.beepSnd = true;
	global.selectedMapSprite = item;//Store the selected map for the HUD and scoreboard screens
	oHUD.playerTotalScore = 500;//Reset the total score for the new match
	TransitionStart(mapRooms[item], sqFadeOut, sqFadeIn);
}

//Go back to the previous menu page
if(back_key){
	oSFX.beepSnd = true;
	instance_destroy();
	var m = instance_create_layer(0, 0, "Instances", oMainMenu);//Return to perk select menu
	m.menu_level = 3;
	m.pos = 0;
}