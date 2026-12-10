///oInput Begin Step Event
/*This object reads the player's input (keyboard and mouse, or controller) every step and stores
it in global variables, so other objects read these instead of checking the devices themselves.*/
//This event is responsible for reading the input devices at the start of each step.

//Get inputs
if(global.controllerMode == 0){//If set to keyboard and mouse mode.
	global.rightKey = keyboard_check(ord("D"));// || keyboard_check(vk_right);
	global.leftKey = keyboard_check(ord("A"));// || keyboard_check(vk_left);
	global.upKey = keyboard_check(ord("W"));// || keyboard_check(vk_up);
	global.downKey = keyboard_check(ord("S"));// || keyboard_check(vk_down);

	global.xaxisLeft = global.rightKey - global.leftKey;
	global.yaxisLeft = global.downKey - global.upKey;

	//Mouse buttons and wheel
	global.shootKey = mouse_check_button(mb_left);
	global.swapKeyPressed = mouse_check_button_pressed(mb_right);
	global.upSwapKeyPressed = mouse_wheel_up();
	global.downSwapKeyPressed = mouse_wheel_down();

	global.reloadKeyPressed = keyboard_check_pressed(ord("R"));

	global.startKeyPressed = keyboard_check_pressed(ord("P"));
	global.selectKeyPressed = keyboard_check_pressed(ord("I"));//Toggle scoreboard with I
}

if(global.controllerMode == 1){//Controller Mode
	var _gamePad = 0;
	if(gamepad_is_connected(_gamePad)){//If controller is connected...
		gamepad_set_axis_deadzone(_gamePad, .2);
		
		//D-pad
		global.rightKey = gamepad_button_check(_gamePad, gp_padr);
		global.leftKey = gamepad_button_check(_gamePad, gp_padl);
		global.upKey = gamepad_button_check(_gamePad, gp_padu);
		global.downKey = gamepad_button_check(_gamePad, gp_padd);

		//Left stick plus D-pad, clamped to -1..1
		global.xaxisLeft = gamepad_axis_value(_gamePad, gp_axislh) + (global.rightKey - global.leftKey);
		global.yaxisLeft = gamepad_axis_value(_gamePad, gp_axislv) + (global.downKey - global.upKey);
		global.xaxisLeft = clamp(global.xaxisLeft, -1, 1);
		global.yaxisLeft = clamp(global.yaxisLeft, -1, 1);

		//Right stick (*aiming)
		global.xaxisRight = gamepad_axis_value(_gamePad, gp_axisrh);
		global.yaxisRight = gamepad_axis_value(_gamePad, gp_axisrv);

		//Buttons
		global.shootKey = gamepad_button_check(_gamePad, gp_shoulderrb);
		global.swapKeyPressed = gamepad_button_check_pressed(_gamePad, gp_shoulderlb);
		global.upSwapKeyPressed = gamepad_button_check_pressed(_gamePad, gp_shoulderr);
		global.downSwapKeyPressed = gamepad_button_check_pressed(_gamePad, gp_shoulderl);
		global.reloadKeyPressed = gamepad_button_check_pressed(_gamePad, gp_face3);

		global.startKeyPressed = gamepad_button_check_pressed(_gamePad, gp_start);
		global.selectKeyPressed = gamepad_button_check_pressed(_gamePad, gp_select);
	}
}