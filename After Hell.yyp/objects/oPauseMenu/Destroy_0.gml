///oPauseMenu Destroy Event
/*This object represents the pause menu.*/
//This event is responsible for restoring enemy pathfinding when the pause menu closes and handling sound effects.

//Resume the paused looping sounds (*runs no matter how the pause menu is closed)
if(instance_exists(oPlayer)){
	//Low health sound only if the player is still in low health
	if(oPlayer.lowHealth){
		if(audio_is_paused(sndLowHealth)){
			audio_resume_sound(sndLowHealth);
		}
	}
}
if(audio_is_paused(sndTrainWarning)){
	audio_resume_sound(sndTrainWarning);
}
if(audio_is_paused(sndTrain)){
	audio_resume_sound(sndTrain);
}

with(oEnemyParent){
    //Only start pathfinding if the player exists
    if(instance_exists(oPlayer)){
        if(path_exists(path)) path_delete(path);//Clean up
        path = path_add();

        target_x = oPlayer.x;
        target_y = oPlayer.y;

        if(mp_grid_path(oSetupPathway.grid, path, x, y, target_x, target_y, true)){
            path_start(path, pathspeed, path_action_stop, true);
            //path_start(path, pathspeed * 0.5, path_action_stop, true);//Resume at half speed for a moment so the player can re-orient; the next path refresh restores full speed
			usingPathfinding = true;
            alarm[0] = 120;//Resume regular path refresh
        }else{
            usingPathfinding = false;
            alarm[0] = 15;//Retry soon
        }
    }
}