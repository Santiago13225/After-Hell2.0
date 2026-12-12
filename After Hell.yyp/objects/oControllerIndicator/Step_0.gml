///oControllerIndicator Step Event
/*This object keeps track of connected controllers.*/
//This event is responsible for counting controllers, switching the input mode when one is added or removed and pausing the game if the last one disconnects mid-match.

//Count the connected controllers (*device slots 0 to 3)
var count = 0;

//Check if any controller is connected
for(var i = 0; i < 4; i++){ 
	if(gamepad_is_connected(i)){
		count++;
	}
}

//Detect changes
if(count > prev_controller_count){
	//A controller was added: switch to controller mode
	global.controllerMode = 1;
	audio_play_sound(sndConnect, 10, false);
}else if(count < prev_controller_count){
	//A controller was removed
	audio_play_sound(sndDisconnect, 10, false);
	
	//Only in a match room (*with a player)
	var _inMatch = instance_exists(oPlayer) && (
		room == rm_Tutorial_Level || room == rm_Level1 || room == rm_Mission0 || room == rm_Arcade_Level ||
		room == rm_House_Level || room == rm_Facility_Level || room == rm_Temple_Level || room == rm_Overlook_Level ||
		room == rm_Island_Level || room == rm_Casino_Level || room == rm_Labyrinth_Level || room == rm_Graveyard_Level ||
		room == rm_Museum_Level || room == rm_Sewers_Level || room == rm_CityBlock_Level || room == rm_Yard_Level ||
		room == rm_Supermarket_Level || room == rm_Subway_Station_Level || room == rm_Gas_Station_Level ||
		room == rm_Cathedral_Level || room == rm_Void_Level || room == rm_Cloudwalk_Level || room == rm_Inferno_Level
	);

	//The last controller was unplugged while playing with it: fall back to keyboard and mouse and pause on the Settings page
	if(_inMatch && global.controllerMode == 1 && count == 0){//If control mode set to bluetooth controller and bluetooth controller appears to be disconnected
		global.controllerMode = 0;//Switch back to keyboard/mouse
		instance_destroy(oScoreboard);//Close the scoreboard if it is open
		if(instance_exists(oMinimap)) oMinimap.show_full_map = false;//Close the full map if it is open
		if(!instance_exists(oPauseMenu)){
			global.dialog_active = true;//disable silhouette drawing
			instance_create_depth(0, 0, 0, oPauseMenu);
		}
		with(oPauseMenu){
			menu_level = 1;//Jump directly into Settings
			pos = 0;//Highlight the first option
		}
	}

	//Controller removed on the main menu: fall back to keyboard and mouse once none are left
	if(room == rm_Main_Menu && count == 0){
		global.controllerMode = 0;
	}
}

//Remember the count for the next step
prev_controller_count = count;
controller_count = count;