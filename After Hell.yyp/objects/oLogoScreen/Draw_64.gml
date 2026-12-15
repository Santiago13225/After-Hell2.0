///oLogoScreen Draw GUI Event
/*This object is the Red Shift Studios logo splash screen.*/
//This event is responsible for drawing the progress bar and the pulsing "Loading..." text.

var _gw = display_get_gui_width();
var _gh = display_get_gui_height();

//How far through the theme we are (0 to 1)
var _progress = clamp(1 - (alarm[0] / themeFrames), 0, 1);

//Bar size and position
var _barW = 1280;
var _barH = 12;
var _bx = _gw / 2 - _barW / 2;
var _by = _gh - 40;

//Background (*half-transparent black)
draw_set_alpha(0.5);
draw_rectangle_color(_bx, _by, _bx + _barW, _by + _barH, c_black, c_black, c_black, c_black, false);

//Fill (*also half-transparent; call draw_set_alpha(1) first for a solid fill)
draw_rectangle_color(_bx, _by, _bx + _barW * _progress, _by + _barH, c_white, c_white, c_white, c_white, false);

//"Loading..." text, right-aligned above the bar, pulsing in and out
draw_set_halign(fa_right);
draw_set_valign(fa_bottom);
draw_set_color(c_white);

draw_set_alpha(0.5 + 0.5 * dsin(current_time / 4));
draw_text_transformed(_bx + _barW, _by - 8, "Loading...", 2, 2, 0);

//Reset the draw settings
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_alpha(1);