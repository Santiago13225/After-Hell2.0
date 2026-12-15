///oBackground Draw Event
/*This object draws a background sprite behind the map (used in the maps and the match intro transition).*/
//This event is responsible for drawing the background sprite fixed to the top left of the camera view (it does not scroll).

var _camX = camera_get_view_x(view_camera[view_current]);
var _camY = camera_get_view_y(view_camera[view_current]);
draw_sprite_ext(backgroundSprite, 0, _camX, _camY, 1, 1, 0, c_white, 1);