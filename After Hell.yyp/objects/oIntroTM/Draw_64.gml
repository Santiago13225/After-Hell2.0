///oIntroTM Draw GUI Event
/*This object represents the intro screen shown before a match.*/
//This event is responsible for drawing the letterbox bars, the typed text, the skip hint, the countdown, the bars and the black overlay.

//Letterbox bars at the top and bottom (*the GUI is 1920 x 1080)
draw_sprite_ext(sPixel, 0, 0, 0, 5000, 240, 0, c_black, 1);
draw_sprite_ext(sPixel, 0, 0, 840, 5000, 240, 0, c_black, 1);

draw_set_color(c_white);
draw_set_halign(fa_center);
draw_set_valign(fa_top);
//draw_set_font(fnt8Bit);
draw_set_font(global.font_main);

//The typed level text
draw_text_transformed(960, 840, print, 2.5, 2.5, 0);

//The skip hint
if(global.controllerMode == 0){
	draw_text_transformed(960, 1040, "Hold [Space] to Skip", 2.5, 2.5, 0);
}else{
	draw_set_font(global.fontController);//Controller
	draw_text_transformed(960, 1040, "Hold [@] to Skip", 2.5, 2.5, 0);
}

//Calculate seconds remaining (using ceil to round up)
var seconds_left = ceil(skipTimer / 60);

//Draw the countdown text near the top of the screen
draw_text_transformed(960, 200, "Match Starts In: " + string(seconds_left) + "s", 2.5, 2.5, 0);

//Loading bar: fills as the countdown runs out
var _barWidth = 1800;
var _barHeight = 20;
var _barX = 960 - _barWidth/2;
var _barY = 1000;
var _progress = 1 - (skipTimer / skipTime);//fills from 0 to 1 as time passes

//Background bar
draw_set_alpha(0.5);
draw_set_color(c_dkgray);
draw_rectangle(_barX, _barY, _barX + _barWidth, _barY + _barHeight, false);

//Fill bar
draw_set_alpha(1);
draw_set_color(c_blue);
draw_rectangle(_barX, _barY, _barX + _barWidth * _progress, _barY + _barHeight, false);

//Skip bar: drawn over the loading bar, fills as the skip button is held
var _skipProgress = min(holdspace / 80, 1);
draw_set_color(c_yellow);
draw_rectangle(_barX, _barY, _barX + _barWidth * _skipProgress, _barY + _barHeight, false);

//Reset the draw settings
draw_set_color(c_white);
draw_set_halign(fa_left);
draw_set_valign(fa_top);

//Black overlay, for the fade in at the start and the fade out at the end
draw_sprite_ext(sPixel, 0, 0, 0, 5000, 5000, 0, c_black, a);