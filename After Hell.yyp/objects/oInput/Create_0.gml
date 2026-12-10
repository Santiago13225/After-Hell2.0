///oInput Create Event
/*This object reads the player's input (keyboard and mouse, or controller) every step and stores
it in global variables, so other objects read these instead of checking the devices themselves.*/
//This event is responsible for creating the input global variables.

//Movement: left stick / D-pad / WASD (*axes range from -1 to 1)
global.rightKey = 0;
global.leftKey = 0;
global.upKey = 0;
global.downKey = 0;

global.xaxisLeft = 0;
global.yaxisLeft = 0;
//Right stick (*controller aiming; unused with mouse aiming)
global.xaxisRight = 0;
global.yaxisRight = 0;

//Actions
global.shootKey = 0;
global.swapKeyPressed = 0;
global.upSwapKeyPressed = 0;
global.downSwapKeyPressed = 0;
global.reloadKeyPressed = 0;

global.startKeyPressed = 0;
global.selectKeyPressed = 0;//For controller handling

//Input mode: 0 = keyboard and mouse, 1 = controller
global.controllerMode = 0;