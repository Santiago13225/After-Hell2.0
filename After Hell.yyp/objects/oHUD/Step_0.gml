///oHUD Step Event
/*This object represents the HUD.*/
//This event is responsible for tracking the player's HP and showing the victory screen.

if(screen_pause()){//Pause self
    exit;
}

//Check if the player is still alive
if(instance_exists(oPlayer)){
    playerHp = oPlayer.hp;//Set player HP.
    playerMaxHp = oPlayer.maxHp;//Set max player HP.
}else{//Otherwise...
    playerHp = 0;//Set player HP to 0.
}

//Victory screen: the player is alive and has reached the match's total enemy kills
if(instance_exists(oSpawner)){//If spawner exists...
	if(global.enemyKillCount >= oSpawner.maxTotalEnemies && playerHp != 0){//If the player reaches the total number of enemies to kill or exceeds it.
		audio_pause_all();
		
		//Stop low health sound if playing
		if(audio_is_playing(sndLowHealth)){
			audio_stop_sound(sndLowHealth);
		}
		
		//Close scoreboard if open
		if(instance_exists(oScoreboard)){
			instance_destroy(oScoreboard);
		}

		//Collapse map view if expanded
		if(instance_exists(oMinimap)){
			oMinimap.show_full_map = false;
		}

		//Create the victory screen and play the victory sound (*once, when the screen is created)
		if(!instance_exists(oVictoryScreen)){//If victory screen does not already exist...
			instance_create_depth(0, 0, 0, oVictoryScreen);//Create a victory screen.
			
			//stop sound fixes audio issue with multiple match completions
			audio_stop_sound(sndVictory);//Remove a leftover copy from an earlier win (*a paused copy would still count as playing)
			audio_play_sound(sndVictory, 8, false);//Play the victory sound.
		}
	}
}