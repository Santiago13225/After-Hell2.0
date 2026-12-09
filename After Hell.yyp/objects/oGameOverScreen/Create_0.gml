///oGameOverScreen Create Event
/*This object is the game over screen. It fades in over the game, shows the match
summary (map, preset, modifiers, stats) and offers Restart / Quit.*/

//Menu input repeat timers (hold a direction to keep scrolling)
kb_delay = 0;
kb_held = false;
dpad_delay = 0;
dpad_held = false;
stick_delay = 0;
stick_held = false;

//Fade in
alpha = 0;
alphaSpd = 1/75;

depth = -8500;//Let's you see health and enemy count.
//depth = -9500;//Does not let you see health and enemy count or HUD.

global.dialog_active = true;//Disable silhouette drawing.

//Menu layout
op_border = 8;
op_space = 16;
pos = 0;

//Pause Menu
option[0, 0] = "Restart";
option[0, 1] = "Quit";

//op_length = 0;//old code
menu_level = 0;
op_length = array_length(option[menu_level]);