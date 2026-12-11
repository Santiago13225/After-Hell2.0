///oWaveEndScreen DrawGUI Event
/*This object represents the wave end message shown when all enemies in a wave are dead.*/
//This event is responsible for drawing the message over the screen.

//Hide the message behind the victory screen, pause menu, scoreboard and expanded map, and during room transitions
var _mapOpen = instance_exists(oMinimap) && oMinimap.show_full_map;
if(instance_exists(oVictoryScreen) || instance_exists(oPauseMenu) || instance_exists(oScoreboard) || _mapOpen || global.midTransition){
	exit;
}

//Draw the message at the top-left of the GUI, scaled 3x to fit the screen
draw_sprite_ext(sprite_index, 0, 0, 0, 3, 3, 0, c_white, alpha);