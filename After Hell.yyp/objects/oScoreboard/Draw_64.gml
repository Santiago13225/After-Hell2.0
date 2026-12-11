///oScoreboard Draw GUI Event
/*This object represents the in-game scoreboard.*/
//This event is responsible for drawing the scoreboard: match info, stats and map features (*at 3x scale).

//Draw over the camera
var _wy = display_get_gui_height();
draw_set_font(global.fontHUD);

//Map, preset, modifiers and map features (*also makes sure global.selectedMapSprite is valid)
var _info = get_match_info();

draw_sprite_ext(sScoreboardScreen, 0, 0, 0, 3, 3, 0, c_white, 1);

draw_text_transformed(160 * 3, 90 * 3, _info.mapText + " - " + _info.matchText, 3, 3, 0);
draw_text_transformed(160 * 3, (90 * 3) + 30, "Mod 1: " + _info.modifierText + ", Mod 2: " + _info.modifierText2, 3, 3, 0);

//Draw the selected map icon
draw_sprite_ext(sCarouselMenu, global.selectedMapSprite, 160 * 3 + (32 * 3) + 60, (90 * 3) + (32 * 3) + 78, 3, 3, 0, c_white, 1);

//Map features (*shrink the text if it is too wide for the space)
var _featScale = 3;
var _maxW = 150 * 3;//adjust to the width between your divider line and the right frame edge
if(string_width(_info.featureText) * _featScale > _maxW){
	_featScale = 2;
}

draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_text_transformed(373 * 3, (90 * 3) + (32 * 3) + 78, "Map Features:\n" + _info.featureText, _featScale, _featScale, 0);
draw_set_halign(fa_left);
draw_set_valign(fa_top);

//Waves survived
if(room == rm_Mission0){
	draw_text_transformed(160 * 3, _wy/2 + 3, "Waves Survived: 0", 3, 3, 0);
}else{
	draw_text_transformed(160 * 3, _wy/2 + 3, "Waves Survived: " + string(global.currentWave), 3, 3, 0);
}

//Time survived
draw_text_transformed(160 * 3, _wy/2 + 33, "Time Survived: " + get_survival_time_text(), 3, 3, 0);

//Scoreboard: column headers, then player rows
draw_text_transformed(260 * 3, _wy/2 + 85, "Kills:", 3, 3, 0);
draw_text_transformed(340 * 3, _wy/2 + 85, "Score:", 3, 3, 0);

draw_text_transformed(160 * 3, _wy/2 + 140, "Player 1", 3, 3, 0);
draw_text_transformed(260 * 3, _wy/2 + 140, string(global.enemyKillCount), 3, 3, 0);

if(room == rm_Mission0){
	draw_text_transformed(340 * 3, _wy/2 + 140, "10000000", 3, 3, 0);
}else {
	draw_text_transformed(340 * 3, _wy/2 + 140, string(oHUD.playerTotalScore), 3, 3, 0);
}

//Empty rows (*placeholders for other players)
draw_text_transformed(160 * 3, _wy/2 + 170, "-", 3, 3, 0);
draw_text_transformed(260 * 3, _wy/2 + 170, "-", 3, 3, 0);
draw_text_transformed(340 * 3, _wy/2 + 170, "-", 3, 3, 0);

draw_text_transformed(160 * 3, _wy/2 + 200, "-", 3, 3, 0);
draw_text_transformed(260 * 3, _wy/2 + 200, "-", 3, 3, 0);
draw_text_transformed(340 * 3, _wy/2 + 200, "-", 3, 3, 0);

draw_text_transformed(160 * 3, _wy/2 + 230, "-", 3, 3, 0);
draw_text_transformed(260 * 3, _wy/2 + 230, "-", 3, 3, 0);
draw_text_transformed(340 * 3, _wy/2 + 230, "-", 3, 3, 0);