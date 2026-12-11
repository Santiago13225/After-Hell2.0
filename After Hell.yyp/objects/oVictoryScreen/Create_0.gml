///oVictoryScreen Create Event
/*This object is the victory screen shown when the player wins the match. It fades in over the game,
shows the match summary and offers "Back to menu".*/
//This event is responsible for setting the fade and menu variables.

//Fade in
alpha = 0;
alphaSpd = 1/75;

//depth = -10000;
depth = -8500;//Lets you see the health and enemy count.
//depth = -9500;//Does not let you see the health and enemy count or HUD.
global.dialog_active = true;//Disable silhouette drawing.
//global.screenShake = false;

op_border = 8;
op_space = 16;
pos = 0;

//Return to menu
option[0, 0] = "Back to menu";

menu_level = 0;
op_length = array_length(option[menu_level]);