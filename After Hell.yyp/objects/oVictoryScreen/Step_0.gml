///oVictoryScreen Step Event
/*This object is the victory screen shown when the player wins the match.*/
//This event is responsible for the fade in and the "Back to menu" option.

if(instance_exists(oTextbox)){
	instance_destroy(oTextbox);
}

//Fade in
alpha += alphaSpd;
alpha = clamp(alpha, 0, 1);

//Input (*there is only one option, so there is no menu navigation)
var _accept_key = keyboard_check_pressed(vk_space) || keyboard_check_pressed(vk_enter);
var _gamePad = 0;
if(gamepad_is_connected(_gamePad)){
	_accept_key |= gamepad_button_check_pressed(_gamePad, gp_face1);//Confirm button (A on Xbox, X on PlayStation)
}

//Back to menu
if(_accept_key){
	global.dialog_active = false;
	oSFX.beepSnd = true;
	instance_destroy();

	//Stop audio cleanly
	set_song_ingame(noone, 0, 0, false);
	if(audio_is_playing(sndLowHealth)){
		audio_stop_sound(sndLowHealth);
	}

	//Reset the match state
	reset_wave_variables();
	clear_weapons();//Back to just the pistol (also resets the score pool)

	//Reset perk globals. *Quitting from the pause menu or the game over screen doesn't reset the perk globals, and both work. Might want to do a leak check.
	global.firerate = false;
	global.energyshield = false;
	global.juggernaut = false;
	global.speed = false;
	global.reload = false;
	global.luck = false;
	global.magnet = false;
	global.flakjacket = false;
	global.instakill = false;
	global.badluck = false;
	global.slowreload = false;
	global.lowspeed = false;
	global.weakness = false;
	global.nomedkit = false;
	global.slowfirerate = false;

	//Remove the custom cursor sprite and hide the system cursor
	cursor_sprite = -1;
	window_set_cursor(cr_none);

	if(instance_exists(oPlayer)){
		instance_destroy(oPlayer);
	}

	TransitionStart(rm_Main_Menu, sqFadeOut, sqFadeIn);
}