///oLowHealthScreen Draw Event
/*This object represents the pulsing red overlay shown while the player's health is low.*/
//This event is responsible for drawing the overlay over the whole camera view.

//Draw the sprite at the camera's top-left corner (*the sprite is meant to cover the whole view).
var _camX = camera_get_view_x(view_camera[0]);
var _camY = camera_get_view_y(view_camera[0]);

draw_sprite_ext(sprite_index, 0, _camX, _camY, 1, 1, 0, c_white, alpha);