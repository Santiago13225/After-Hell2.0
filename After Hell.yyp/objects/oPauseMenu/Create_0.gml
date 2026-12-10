///oPauseMenu Create Event
/*This object represents the pause menu (Resume / Settings / Quit). Settings has the music and
sound effect volume, the input mode and screen shake.*/
//This event is responsible for pausing looping sounds and enemy pathfinding and setting up the menu.

//Menu input repeat timers (hold a direction to keep scrolling)
kb_stick_delay = 0;
kb_stick_held = false;
dpad_delay = 0;
dpad_held = false;
stick_delay = 0;
stick_held = false;

//Pause the looping sounds (*they are resumed when the game is resumed)
if(audio_is_playing(sndLowHealth)){
	audio_pause_sound(sndLowHealth);
}
if(audio_is_playing(sndTrainWarning)){
	audio_pause_sound(sndTrainWarning);
}
if(audio_is_playing(sndTrain)){
	audio_pause_sound(sndTrain);
}

depth = -8500;//Let's you see the health and enemy count.
//depth = -9500;//Does not let you see the health and enemy count or HUD.

global.dialog_active = true;//Disable silhouette drawing.

with(oEnemyParent){//Force all zombies to stop pathfinding and switch to dumb chase mode
    if(path != -1){
        path_end();
        path_delete(path);
        path = -1;
    }
    usingPathfinding = false;//Switch to dumb chase mode
}

op_border = 8;
op_space = 16;

pos = 0;

//Pause Menu
option[0, 0] = "Resume";
option[0, 1] = "Settings";
option[0, 2] = "Quit";

//Settings Menu
option[1, 0] = "Music Volume: " + string_format(global.musicvolume * 100, 2, 0) + "%";
option[1, 1] = "Sfx Volume: " + string_format(global.sfxvolume * 100, 2, 0) + "%";

//Input mode text follows the current control mode
if(global.controllerMode == 0){
    option[1, 2] = "Input: Keyboard and Mouse";
}else{
    option[1, 2] = "Input: Controller";
}
if(global.screenShake == true){
    option[1, 3] = "Screen Shake: On";
}else{
    option[1, 3] = "Screen Shake: Off";
}
option[1, 4] = "Back";

menu_level = 0;
op_length = array_length(option[menu_level]);

settings_longest_text = "Input: Keyboard and Mouse";//Keeps the settings menu width fixed