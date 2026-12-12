///oCarouselMenu Draw Event
/*This object represents the map selection carousel.*/
//This event is responsible for drawing the carousel, the selected map's info and the arrows.

//Use the font for the current input mode for everything on this screen
if(global.controllerMode == 0){
	draw_set_font(global.font_main);
}else{
	draw_set_font(global.fontController);
}

//Sort the carousel items by depth so the ones at the back are drawn first
var pr = ds_priority_create();

for(var i = 0; i < image_number; i++){
	ds_priority_add(pr, i, lengthdir_y(1, (rot - 90) + i * (360 / image_number)));
}

//Draw the carousel (*the selected item is white, the others are slightly darkened)
repeat(image_number){
	var _i = ds_priority_delete_min(pr);
	var _angle = (rot - 90) + _i * (360 / image_number);
	var _scale = 1 + lengthdir_y(menu_height / 2, _angle) / (menu_height * 2);
	var _color = (_i == item) ? c_white : merge_color(c_black, c_white, 0.05);
	
	draw_sprite_ext(sprite_index, _i,
		menu_x + lengthdir_x(menu_width / 2, _angle),
		menu_y + lengthdir_y(menu_height / 2, _angle),
		_scale, _scale, 0, _color, 1);
}

//remove ds_priority
ds_priority_destroy(pr);

draw_set_valign(fa_middle);
draw_set_halign(fa_center);

//Name of the selected map
draw_text_transformed(menu_x, menu_y + menu_height/2 + 45, lookup_name(global.MapNames, item), 1, 1, 0);

//Instructions for the current input mode
if(global.controllerMode == 0){
	draw_text_transformed(menu_x, menu_y + menu_height/2 + 60, "Press [Space] to Select", 1, 1, 0);
	draw_text_transformed(menu_x, menu_y + menu_height/2 + 75, "Press [Backspace] to Go Back", 1, 1, 0);
}else{
	draw_text_transformed(menu_x, menu_y + menu_height/2 + 60, "Press [@] to Select", 1, 1, 0);
	draw_text_transformed(menu_x, menu_y + menu_height/2 + 75, "Press [#] to Go Back", 1, 1, 0);
}

//Selected modifiers and game mode
var _modifierText = lookup_name(global.PerkNames, global.perkIndex);
var _modifierText2 = lookup_name(global.PerkNames, global.perkIndex2);
draw_text_transformed(menu_x, menu_y + menu_height / 2 + 90, "Modifier 1: " + _modifierText + " | Modifier 2: " + _modifierText2, 1, 1, 0);
draw_text_transformed(menu_x, menu_y + menu_height / 2 + 105, "Game Mode: " + lookup_name(global.PresetNames, global.matchPresetIndex), 1, 1, 0);

//Map features of the highlighted map (*the list has line breaks for the match screens; here it's one line)
var _featureText;
if(global.gimmickIndex == 1){
	_featureText = "Disabled";
}else{
	_featureText = string_replace_all(lookup_name(global.MapFeatureNames, item), "\n", " ");
}
draw_text_transformed(menu_x, menu_y + menu_height / 2 - 50, "Map Features: " + _featureText, 1, 1, 0);

draw_set_valign(fa_top);
draw_set_halign(fa_left);

//Arrows (*110 pixels to the left and right of the menu); they grow and turn yellow when pressed
var leftX = menu_x - 110;//110 pixels to the left of the menu
var leftY = menu_y + (menu_height / 2) + 60;
var rightX = menu_x + 110;//110 pixels to the right of the menu
var rightY = menu_y + (menu_height / 2) + 60;

//Option 1: Animate using scale
var leftScale = 1 + arrowLeftAnim * 0.3;//30% scale bump at full animation
var rightScale = 1 + arrowRightAnim * 0.3;//30% scale bump at full animation

draw_sprite_ext(sLeftArrow, 0, leftX, leftY, leftScale, leftScale, 0, merge_color(c_white, c_yellow, arrowLeftAnim), 1);
draw_sprite_ext(sRightArrow, 0, rightX, rightY, rightScale, rightScale, 0, merge_color(c_white, c_yellow, arrowRightAnim), 1);

//Option 2: Animate using transparency (if you prefer)
//var leftAlpha = 0.5 + arrowLeftAnim * 0.5;//from 0.5 to 1.0
//var rightAlpha = 0.5 + arrowRightAnim * 0.5;//from 0.5 to 1.0
//draw_sprite_ext(sLeftArrow, 0, leftX, leftY, 1, 1, 0, c_white, leftAlpha);
//draw_sprite_ext(sRightArrow, 0, rightX, rightY, 1, 1, 0, c_white, rightAlpha);