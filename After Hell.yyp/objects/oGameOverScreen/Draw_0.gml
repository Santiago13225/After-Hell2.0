///oGameOverScreen Draw Event
/*Draws the game over screen: the scoreboard background, match info (map, preset,
modifiers, map features), run stats, the "match has ended" text and the menu.
Everything is positioned relative to the camera view.*/

draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_alpha(alpha);

//Draw over the camera
var _cX = camera_get_view_x(view_camera[0]);
var _wx = camera_get_view_width(view_camera[0]);
var _cY = camera_get_view_y(view_camera[0]);
var _wy = camera_get_view_height(view_camera[0]);
draw_set_font(global.fontHUD);

//Map, preset, modifiers and map features (*also makes sure global.selectedMapSprite is valid)
var _info = get_match_info();

draw_sprite_ext(sScoreboardScreen, 0, _cX, _cY, 1, 1, 0, c_white, alpha);

draw_text_transformed(_cX + 160, _cY + 90, _info.mapText + " - " + _info.matchText, 1, 1, 0);
draw_text_transformed(_cX + 160, _cY + 90 + 10, "Mod 1: " + _info.modifierText + ", Mod 2: " + _info.modifierText2, 1, 1, 0);

//Draw the selected map icon
draw_sprite_ext(sCarouselMenu, global.selectedMapSprite, _cX + 160 + 32 + 20, _cY + 90 + 32 + 26, 1, 1, 0, c_white, alpha);

//Map features (*shrink the text if it is too wide for the space)
var _featScale = 1;
var _maxW = 150;//adjust to the width between your divider line and the right frame edge
if(string_width(_info.featureText) > _maxW){
	_featScale = 0.67;
}

draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_text_transformed(_cX + 373, _cY + 90 + 32 + 26, "Map Features:\n" + _info.featureText, _featScale, _featScale, 0);
draw_set_halign(fa_left);
draw_set_valign(fa_top);

//Draw stats for single player
if(room == rm_Mission0){//Waves survived
	draw_text_transformed(_cX + 160, _cY + _wy/2 + 1, "Waves Survived: 0", 1, 1, 0);
}else{
	draw_text_transformed(_cX + 160, _cY + _wy/2 + 1, "Waves Survived: " + string(global.finalWave), 1, 1, 0);
}

//Time survived
draw_text_transformed(_cX + 160, _cY + _wy/2 + 11, "Time Survived: " + get_survival_time_text(), 1, 1, 0);

//Scoreboard: column headers, then player rows
draw_text_transformed(_cX + 260, _cY + _wy/2 + 85/3, "Kills:", 1, 1, 0);
draw_text_transformed(_cX + 340, _cY + _wy/2 + 85/3, "Score:", 1, 1, 0);

draw_text_transformed(_cX + 160, _cY + _wy/2 + 140/3, "Player 1", 1, 1, 0);
draw_text_transformed(_cX + 260, _cY + _wy/2 + 140/3, string(global.enemyKillCount), 1, 1, 0);
if(room == rm_Mission0){
	draw_text_transformed(_cX + 340, _cY + _wy/2 + 140/3, "10000000", 1, 1, 0);
}else{
	draw_text_transformed(_cX + 340, _cY + _wy/2 + 140/3, string(oHUD.playerTotalScore), 1, 1, 0);
}

//Empty rows (*placeholders for other players)
draw_text_transformed(_cX + 160, _cY + _wy/2 + 170/3, "-", 1, 1, 0);
draw_text_transformed(_cX + 260, _cY + _wy/2 + 170/3, "-", 1, 1, 0);
draw_text_transformed(_cX + 340, _cY + _wy/2 + 170/3, "-", 1, 1, 0);

draw_text_transformed(_cX + 160, _cY + _wy/2 + 200/3, "-", 1, 1, 0);
draw_text_transformed(_cX + 260, _cY + _wy/2 + 200/3, "-", 1, 1, 0);
draw_text_transformed(_cX + 340, _cY + _wy/2 + 200/3, "-", 1, 1, 0);

draw_text_transformed(_cX + 160, _cY + _wy/2 + 230/3, "-", 1, 1, 0);
draw_text_transformed(_cX + 260, _cY + _wy/2 + 230/3, "-", 1, 1, 0);
draw_text_transformed(_cX + 340, _cY + _wy/2 + 230/3, "-", 1, 1, 0);

//Game over text
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_alpha(alpha);
draw_set_font(global.font_main);

var _gameoverOffset = -16;
draw_text_transformed(_cX + _wx/2, _cY + _wy + _gameoverOffset * 20, "The match has ended.", 1, 1, 0);
draw_text_transformed(_cX + _wx/2, _cY + _wy + _gameoverOffset * 19, "You were overwhelmed.", 1, 1, 0);

//reset draw settings
draw_set_alpha(1);
draw_set_halign(fa_left);
draw_set_valign(fa_top);

//Dynamically get width and height of menu
var _new_w = 0;

for(var i = 0; i < op_length; i++){
	var _op_w = string_width(option[menu_level, i]);
	_new_w = max(_new_w, _op_w);
}
width = _new_w + (op_border * 2);
height = (op_border * 2) + ((string_height(option[0,0]) + (op_space/4)) * (op_length));

//Center the menu horizontally, place it below the text
x = _cX + _wx/2 - (width/2);
y = _cY + _wy/2 - (height/2) + 130;

//Draw the menu background
draw_sprite_ext(sprite_index, image_index, x, y, width/sprite_width, height/sprite_height, 0, c_white, alpha);

//Menu options (*the selected one is highlighted)
draw_set_font(global.font_main);
draw_set_valign(fa_top);
draw_set_halign(fa_left);

for(var i = 0; i < op_length; i++){
	var _c = c_white;
	if(pos == i){
		draw_sprite_ext(sPixel, 0, x, y + op_border + op_space * i, width, string_height(option[menu_level, i]), 0, c_red, 0.5 * alpha);
		_c = c_yellow;
	}
	draw_text_color(x + op_border, y + op_border + op_space * i, option[menu_level, i], _c, _c, _c, _c, alpha);
}