///oControllerIndicator Draw GUI Event
/*This object keeps track of connected controllers.*/
//This event is responsible for drawing the controller icon, the count and the current input device on the title screen.

if(controller_count > 0 && room == rm_Main_Menu){//if there is more than one controller and we are in the title screen
	var xPos = display_get_gui_width() - (28 * 3);
	var yPos = display_get_gui_height() - (26 * 3);

	//Draw controller icon
	draw_sprite_ext(sController, 0, xPos, yPos, 3, 3, 0, c_white, 1);

	//Draw count number
	draw_set_halign(fa_center);
	draw_set_valign(fa_middle);
	draw_set_color(c_white);
	draw_text_transformed(xPos, yPos, string(controller_count), 3, 3, 0);

	//Current input device
	draw_set_valign(fa_top);
	var _device = (global.controllerMode == 0) ? "Keyboard and Mouse" : "Controller";
	draw_text_transformed_color(display_get_gui_width()/2, yPos - (4 * 3), "Controller Detected\nCurrent Input Device: " + _device, 3, 3, 0, c_yellow, c_yellow, c_yellow, c_yellow, 1);
}

draw_set_halign(fa_left);
draw_set_valign(fa_top);