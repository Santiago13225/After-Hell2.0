///oWaveEndScreen DrawGUI Event
/*This object represents the wave end message shown when all enemies in a wave are dead.*/
//This event is responsible for drawing the message over the screen.

//Don't draw over the victory screen or during a room transition
if(instance_exists(oVictoryScreen) || global.midTransition){
	exit;
}

//var _camX = camera_get_view_x(view_camera[0]);
//var _camY = camera_get_view_y(view_camera[0]);

//Draw the message at the top-left of the GUI, scaled 3x to fit the screen
draw_sprite_ext(sprite_index, 0, 0, 0, 3, 3, 0, c_white, alpha);