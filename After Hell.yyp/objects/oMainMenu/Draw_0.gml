///oMainMenu Draw Event
/*This object represents the main (title) menu.*/
//This event is responsible for drawing the menu, the volume bars, the selector arrows and the descriptions.

draw_set_alpha(1);
draw_set_font(global.font_main);
//reset draw settings
draw_set_halign(fa_left);
draw_set_valign(fa_top);

var _camX = camera_get_view_x(view_camera[0]);
var _camW = camera_get_view_width(view_camera[0]);
var _camY = camera_get_view_y(view_camera[0]);
var _camH = camera_get_view_height(view_camera[0]);

//Menu width: the widest option (rows with changing text use their longest version, so the menu doesn't resize)
var _new_w = 0;

for(var i = 0; i < op_length; i++){//new code loop
	var text_to_measure = option[menu_level, i];

	if(menu_level == 2 && i == 0){//Lock width for Survival Mode preset option
		text_to_measure = preset_longest_text;
	}else if(menu_level == 3 && i == 0){//Lock width for Survival Mode perk option
		text_to_measure = perk_longest_text;
	}else if(menu_level == 6 && i == 2){//Lock width for Settings menu Controls option
		text_to_measure = control_longest_text;
	}

	_new_w = max(_new_w, string_width(text_to_measure));
}

//dynamically get width and height of menu
width = _new_w + (op_border * 2);
height = (op_border * 2) + ((string_height(option[0, 0]) + (op_space / 4)) * op_length);

//Center menu
x = _camX + _camW/2 - (width/2);
y = _camY + _camH/2 - (height/2);

//Draw the menu background
draw_sprite_ext(sprite_index, image_index, x, y, width/sprite_width, height/sprite_height, 0, c_white, 1);

//Settings page: volume bars behind the first two rows
if(menu_level == 6){
	var _volumes = [global.musicvolume, global.sfxvolume];
	var _barH = string_height(option[6, 0]) - 1;

	draw_set_alpha(0.5);
    
    for(var i = 0; i < 2; i++){
		var _barY = y + op_border + op_space * i;
		
		//Bar background
		draw_set_color(c_black);
		draw_rectangle(x + op_border, _barY, x + op_border + _new_w, _barY + _barH, false);
		
		//Filled part
		draw_set_color(c_lime);
		draw_rectangle(x + op_border, _barY, x + op_border + _volumes[i] * _new_w, _barY + _barH, false);
	}
	draw_set_color(c_white);
	draw_set_alpha(1);
}

//Options
for(var i = 0; i < op_length; i++){
	var _c = c_white;

	//Locked rows: Mod 2 when Mod 1 is None or Wild Card, and Input when no controller is connected
	var _locked = (menu_level == 3 && i == 1 && (perk_index == 0 || perk_index == 9))
		|| (menu_level == 6 && i == 2 && oControllerIndicator.controller_count == 0);
	
	if(_locked){
		_c = c_gray;
	}else if(pos == i){
		_c = c_yellow;
	}
	
	//Highlight bar behind the selected row
	if(pos == i){
		draw_sprite_ext(sPixel, 0, x, y + op_border + op_space * i, width, string_height(option[menu_level, i]), 0, c_red, 0.5);
	}
	
	draw_text_color(x + op_border, y + op_border + op_space * i, option[menu_level, i], _c, _c, _c, _c, 1);
}

//Selector arrows on the Survival Mode and Modifier pages (first row, then second row)
if(menu_level == 2 || menu_level == 3){
	var leftX = x + 12;
	var rightX = x + width - 12;
	
	for(var i = 0; i < 2; i++){
		var _arrowY = y + op_border + (op_space * i) + 6;
		var _leftAnim = (i == 0) ? arrowLeftAnim : arrowLeftAnim2;
		var _rightAnim = (i == 0) ? arrowRightAnim : arrowRightAnim2;
		var _leftScale = 0.5 + _leftAnim * 0.3;
		var _rightScale = 0.5 + _rightAnim * 0.3;
		
		draw_sprite_ext(sLeftArrow, 0, leftX, _arrowY, _leftScale, _leftScale, 0, merge_color(c_white, c_yellow, _leftAnim), 1);
		draw_sprite_ext(sRightArrow, 0, rightX, _arrowY, _rightScale, _rightScale, 0, merge_color(c_white, c_yellow, _rightAnim), 1);
	}
}

//Description of the highlighted selector, drawn below the menu
var _descTitle = "";
var _desc = "";

if(menu_level == 2 && pos == 0){
	_descTitle = "Game Mode Description:";
	_desc = preset_descriptions[preset_index];
}else if(menu_level == 2 && pos == 1){
	_descTitle = "Map Features Description:";
	_desc = gimmick_descriptions[gimmick_index];
}else if(menu_level == 3 && pos == 0){
	_descTitle = "Modifier Description:";
	_desc = perk_descriptions[perk_index];
}else if(menu_level == 3 && pos == 1){
	_descTitle = "Modifier Description:";
	_desc = perk_descriptions[perk_index2];
}

if(_desc != ""){
	draw_set_halign(fa_center);
	draw_text(x + width/2, y + height + 20, _descTitle + "\n" + _desc);
	draw_set_halign(fa_left);
}