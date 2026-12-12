///Trademark Menu Draw Event
/*This is the trademark and copyright notice shown when the game starts.*/
//This event is responsible for drawing the notice centered on the screen.

draw_set_font(global.fontTM);
draw_set_valign(fa_top);
draw_set_halign(fa_left);

var _text = noticeText + promptText;//Used to size the box, so it doesn't move when the prompt appears

//Size of the text block (*with the border around it)
var _width = string_width(_text) + (op_border * 2);
var _height = string_height(_text) + (op_border * 2) + 4;

//Center it in the camera view
var _x = camera_get_view_x(view_camera[0]) + (camera_get_view_width(view_camera[0]) / 2) - (_width / 2);
var _y = camera_get_view_y(view_camera[0]) + (camera_get_view_height(view_camera[0]) / 2) - (_height / 2);

//The prompt only shows once Space will work
var _shown = sfxReady ? _text : noticeText;
draw_text_color(_x + op_border, _y + op_border, _shown, c_yellow, c_red, c_blue, c_green, 1);