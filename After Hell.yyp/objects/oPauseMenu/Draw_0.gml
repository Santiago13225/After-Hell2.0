///oPauseMenu Draw Event
/*This object represents the pause menu.*/
//This event is responsible for drawing the darkened screen, the "Paused" text, the menu and the volume bars.

var _camX = camera_get_view_x(view_camera[0]);
var _camW = camera_get_view_width(view_camera[0]);
var _camY = camera_get_view_y(view_camera[0]);
var _camH = camera_get_view_height(view_camera[0]);

//draw a black rectangle over the screen
draw_set_alpha(0.75);
draw_rectangle_color(_camX, _camY, _camX + _camW, _camY + _camH, c_black, c_black, c_black, c_black, false);

//draw the text
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_alpha(1);
draw_set_font(global.font_main);

//"Paused"
draw_text_transformed(_camX + _camW/2 + 0.25, _camY + _camH/2 - 64, "- Paused -", 1, 1, 0);

//reset draw settings
draw_set_halign(fa_left);
draw_set_valign(fa_top);

//Size the menu to fit its widest option
var _new_w = 0;

for(var i = 0; i < op_length; i++){
	var text_to_measure = option[menu_level, i];

	//Lock the width for the Settings menu (*the input text changes length)
	if(menu_level == 1 && i == 2){
		text_to_measure = settings_longest_text;
	}

	var _op_w = string_width(text_to_measure);
	_new_w = max(_new_w, _op_w);
}
width = _new_w + (op_border * 2);
height = (op_border * 2) + ((string_height(option[0,0]) + (op_space/4)) * (op_length));

//Center the menu
x = _camX + _camW/2 - (width/2);
y = _camY + _camH/2 - (height/2);

//Draw the menu background
draw_sprite_ext(sprite_index, image_index, x, y, width/sprite_width, height/sprite_height, 0, c_white, 1);

//Draw the volume bars behind the music and sfx options
if(menu_level == 1){
	//Define bar dimensions (*adjust these values as needed)
	var barX = x + op_border;//start
	var maxBarWidth = _new_w;
	var barHeight = string_height(option[1,0]) - 1;//height of the bar
	var _volumes = [global.musicvolume, global.sfxvolume];

	draw_set_alpha(0.5);
	for(var i = 0; i < 2; i++){
		var barY = y + op_border + op_space * i;

		//Bar background
		draw_set_color(c_black);
		draw_rectangle(barX, barY, barX + maxBarWidth, barY + barHeight, false);

		//Filled portion
		draw_set_color(c_lime);
		draw_rectangle(barX, barY, barX + _volumes[i] * maxBarWidth, barY + barHeight, false);
	}
	draw_set_color(c_white);//Reset color
}
draw_set_alpha(1);

//Draw the options
draw_set_font(global.font_main);
draw_set_valign(fa_top);
draw_set_halign(fa_left);

for(var i = 0; i < op_length; i++){
	var _c = c_white;
	//Make the input option gray if no controller is connected
	if(menu_level == 1 && i == 2 && oControllerIndicator.controller_count == 0){
		if(pos == i){
			draw_sprite_ext(sPixel, 0, x, y + op_border + op_space * i, width, string_height(option[menu_level, i]), 0, c_red, 0.5);
		}
		_c = c_gray;
	}else if(pos == i){
		draw_sprite_ext(sPixel, 0, x, y + op_border + op_space * i, width, string_height(option[menu_level, i]), 0, c_red, 0.5);
		_c = c_yellow;
	}
	draw_text_color(x + op_border, y + op_border + op_space * i, option[menu_level, i], _c, _c, _c, _c, 1);
}