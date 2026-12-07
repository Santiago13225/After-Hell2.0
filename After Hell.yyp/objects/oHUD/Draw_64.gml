///oHUD DrawGUI Event
/*This object represents a HUD.*/
//This event is responsible for handling HUD drawing.
var _wx = display_get_gui_width();
var _wy = display_get_gui_height();

draw_set_font(global.fontHUD);
//draw_set_font(fnt8Bit);//Should be 8-bit, see part 10 on the YouTube series?

/*if(global.midTransition){//Add a small delay to the HUD appearing at the start of a match.
	exit;
}*/

if(instance_exists(oVictoryScreen)){
	exit;
}

//Draw the game title
if(instance_exists(oPlayer)){
	draw_sprite_ext(sTitle, 0, (8 * 3), (8 * 3) + _wy - (35 * 3), .3 * 3, .3 * 3, 0, c_white, 1);
}

if(instance_exists(oPauseMenu)){
	exit;
}

if(instance_exists(oPlayer)){
	if(instance_exists(oSpawner)){//If spawner exists...
		draw_set_font(fnt8Bit);//Should be 8-bit, see part 10 on the YouTube series?
		var _enemyCountOffset = 24 * 3;
		var _ecHudX = 8 * 3;
		var _ecHudY = (8 * 3) + _enemyCountOffset;
		//Draw the wave
		draw_sprite_ext(sWaveCountHUD2, 0, 8 * 3, 8 * 3, 3, 3, 0, c_white, 1);
		var _waveString = "Wave " + string(global.currentWave);//Set wave string.
		//draw_text(5 + 18, 5 + 2, _waveString);//Print wave string.
		draw_text_transformed((8 * 3) + (18 * 3), (8 * 3) + (2 * 3), _waveString, 3, 3, 0);
		//Draw the enemy kill count
		draw_sprite_ext(sEnemyCountHUD2, 0, _ecHudX, _ecHudY, 3, 3, 0, c_white, 1);//Draw the background/box.
		//Draw the text
		draw_text_transformed(_ecHudX + (20 * 3), _ecHudY + (2 * 3), string(global.zombiesKilledThisWave), 3, 3, 0);//Draw number of sombies killed.
		draw_text_transformed(_ecHudX + (44 * 3), _ecHudY + (2 * 3), "/" + string(global.activeEnemyMax), 3, 3, 0);//Draw number of active enemies.
		draw_set_font(global.fontHUD);
		/*
		var _waveString = "Next Wave In: " + string(oInvisibleSpawner2.waveDuration - oInvisibleSpawner2.timeSinceLastWave);//Set string.
		//draw_text_transformed((_wx/2) - ((string_width(_waveString) * 3)/2), 8, _waveString, 3, 3, 0);//Draw string.
		if(instance_exists(oPlayer)){
			draw_text_transformed((_wx/2) - ((string_width(_waveString)/2) * 3), 8 * 3, _waveString, 3, 3, 0);//Draw string.
		}*/
		/*var _killString = "Zombies Killed: " + string(global.enemyKillCount);//Set string.
		draw_text_transformed(8 * 3, (8 * 3) + (48 * 3), _killString, 0.75 * 3, 0.75 * 3, 0);//Draw string.
		var _timeString = "Zombie Spawn Clock: " + string(oInvisibleSpawner2.timer);//Set string.
		draw_text_transformed(8 * 3, (8 * 3) + (64 * 3), _timeString, 0.75 * 3, 0.75 * 3, 0);//Draw string.
		var _actString = "Wave Zombie Limit: " + string(oInvisibleSpawner2.activeEnemyMax);//Set string.
		draw_text_transformed(8 * 3, (8 * 3) + (80 * 3), _actString, 0.75 * 3, 0.75 * 3, 0);//Draw string.
		*/
		//var _countString = "Zombies Left: " + string(oInvisibleSpawner2.maxTotalEnemies - global.enemyKillCount);//Set string.
		//draw_text_transformed(8 * 3, (8 * 3) + (96 * 3), _countString, 0.75 * 3, 0.75 * 3, 0);//Draw string.
	}
}

//Ammo count
/*
var _playerAmmo = global.PlayerAmmo;
for(var i = 0; i < array_length(_playerAmmo); i++){
	draw_text_transformed(8 * 3, (8 * 3) + (96 * 3) + ((16* 3) * i), string(_playerAmmo[i]), 0.75 * 3, 0.75 * 3, 0);//Draw string.
}*/

draw_set_font(global.fontHUD);

if(instance_exists(oPlayer)){
	//Draw the score pool
	var _scoreString = "$" + string(playerScore);//Set string.
	draw_text_transformed(0 + (8 * 3), _wy - (35 * 3) - (8 * 3), _scoreString, 3, 3, 0);//Draw string.

	//Draw the current weapon's icon and name (bottom right)
	var _weapon = oPlayer.weapon;
	var _weaponX = _wx - 136;
	var _weaponY = _wy - 56;
	draw_set_halign(fa_center);
	draw_sprite_ext(_weapon.pickupSprite, 0, _weaponX, _weaponY, 3, 3, 0, c_white, 1);//Weapon icon (3x scale)
	draw_text_transformed_color(_weaponX, _weaponY + 15, _weapon.name, 2.5, 2.5, 0, c_white, c_white, c_white, c_white, 1);//Weapon name
	draw_set_halign(fa_left);
}

//Draw selected modifier and match setting icons
var iconSize = 64;//Assuming 64x64 icons
var iconScale = 1;//Scale
var spacing = 8;//Padding between icons

//Draw modifier icon to the left of the 2nd modifier
if(room != rm_Mission0){
	if(instance_exists(oPlayer)){
		if(global.perkIndex != -1){
			var modSprite = sPerksCarouselMenu;
			var modIndex = global.perkIndex;
			draw_sprite_ext(modSprite, modIndex, 56, 64 + 136, iconScale, iconScale, 0, c_white, 1);
		}
	}
}

//Draw 2nd modifier icon
if(room != rm_Mission0){
	if(instance_exists(oPlayer)){
		if(global.perkIndex2 != -1){
			var modSprite = sPerksCarouselMenu;
			var modIndex = global.perkIndex2;
			draw_sprite_ext(modSprite, modIndex, 56 + (iconSize * iconScale) + spacing, 64 + 136, iconScale, iconScale, 0, c_white, 1);
		}
	}
}

/*if(instance_exists(oPlayer)){
	if(oPlayer.pause_lock_timer > 0){
		var seconds_left = ceil(oPlayer.pause_lock_timer / room_speed);
		//draw_set_font(global.fontHUD);
		draw_set_color(c_red);
		draw_text_transformed(24, 24 + _wy - (48 * 3), "Pause Available In: " + string(seconds_left) + "s", 3, 3, 0);
		draw_set_color(c_white);
	}
}*/