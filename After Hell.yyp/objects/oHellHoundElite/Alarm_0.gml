///oHellHoundElite Alarm 0 Event
/*This object represents a Hellhound Elite.*/
//This event is responsible for creating a path for the hellhound to track the player.

if(instance_exists(oPauseMenu)){
    exit;
}

//Reset the current path by deleting the previous one and creating a new path.
if(path_exists(path)){
	path_delete(path);
}
path = path_add();

pathspeed = pathSpeedBase;//Normal path speed for this enemy type (*the old pause check that set it to 0 here could never run, since the event exits above while the pause menu is open)

if(instance_exists(oPlayer)){//Check if the player object exists in the game.
	if(instance_exists(warpSrc)){//Walk to the warp point if there is one, otherwise to the player
		target_x = warpSrc.x;
		target_y = warpSrc.y;
	}else{//Set the target coordinates (x, y) to the player's position.
		target_x = oPlayer.x;//old coordinate target based solely on player
		target_y = oPlayer.y;//old coordinate target based solely on player
	}
	//Attempt to find path using grid
	var _diag = choose(0, 1);//Allow diagonal steps on some attempts for variety
	var _found = mp_grid_path(oSetupPathway.grid, path, x, y, target_x, target_y, _diag);

	if(!_found && _diag == 0){//Diagonal steps can open routes that straight-only paths can't, so try again with them
		_found = mp_grid_path(oSetupPathway.grid, path, x, y, target_x, target_y, 1);
	}

	if(_found){
		path_start(path, pathspeed, path_action_stop, true);
		usingPathfinding = true;
		alarm_set(0, calc_path_delay);
	}else{
		path_end();//Stop following the old path before falling back to dumb chase
		usingPathfinding = false;
		alarm_set(0, 15);//Retry in 15 steps (~0.25 seconds)
	}
}