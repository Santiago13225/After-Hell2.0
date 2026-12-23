///oSkeleton Alarm 0 Event
/*This object represents a Skeleton.*/
//This event is responsible for creating a path for the skeleton to track the player.

if(instance_exists(oPauseMenu)){
    exit;
}

//Reset the current path by deleting the previous one and creating a new path.
if(path_exists(path)){
	path_delete(path);
}
path = path_add();

pathspeed = pathSpeedBase;//Normal path speed for this enemy type (*the old pause check that set it to 0 here could never run, since the event exits above while the pause menu is open)

if(instance_exists(oPlayer)){
	if(instance_exists(warpSrc)){//Walk to the warp point if there is one, otherwise to the player
		target_x = warpSrc.x;
		target_y = warpSrc.y;
	}else{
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
		//pathFailLogged = false;
		alarm_set(0, calc_path_delay);
	}else{
		path_end();//Stop following the old path before falling back to dumb chase
		usingPathfinding = false;
		alarm_set(0, 15);//Retry in 15 steps (~0.25 seconds)
		
		//Debug: report why the path failed, once per failure streak(*remove once the cause is found)
		/*if(!pathFailLogged){
			pathFailLogged = true;
			var _sx = (x div 16) * 16;
			var _sy = (y div 16) * 16;
			var _tx = (target_x div 16) * 16;
			var _ty = (target_y div 16) * 16;
			var _startBlocked = (collision_rectangle(_sx + 2, _sy + 2, _sx + 13, _sy + 13, oWall, false, true) != noone);
			var _targetBlocked = (collision_rectangle(_tx + 2, _ty + 2, _tx + 13, _ty + 13, oWall, false, true) != noone);
			show_debug_message(object_get_name(object_index) + " no path in " + room_get_name(room)
				+ " | start " + string(x) + "," + string(y) + " blocked=" + string(_startBlocked)
				+ " | target " + string(target_x) + "," + string(target_y) + " blocked=" + string(_targetBlocked));
		}*/
	}
}