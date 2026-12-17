///oPlayer Draw GUI Event
/*This object represents the player.*/
//This event is responsible for drawing the health bar, shield bar and ammo around the player (at 3x scale).

//Hide it while a menu or end screen is open
if(instance_exists(oPauseMenu) || instance_exists(oVictoryScreen) || instance_exists(oGameOverScreen)){
	exit;
}

//The player's position on the GUI layer (the GUI is 3x the room, centered on the camera)
var _camCenterX = camera_get_view_x(view_camera[0]) + (camera_get_view_width(view_camera[0]) * 0.5);
var _camCenterY = camera_get_view_y(view_camera[0]) + (camera_get_view_height(view_camera[0]) * 0.5);
var _guiX = (display_get_gui_width() / 2) + ((x - _camCenterX) * 3);
var _guiY = (display_get_gui_height() / 2) + ((y - _camCenterY) * 3);

draw_set_font(fnt8Bit);//Should be 8-bit, see part 10 on YouTube series.
draw_set_halign(fa_center);

//Health bar and number above the player
var _hpImage = (hp / maxHp) * (sprite_get_number(sPlayerHealth2) - 1);
draw_sprite_ext(sPlayerHealth2, _hpImage, _guiX, _guiY - (sprite_height * 3) - 3, image_xscale * 3, image_yscale * 3, image_angle, image_blend, image_alpha);
draw_text_transformed(_guiX, _guiY - (sprite_height * 3) - (12 * 3), string(hp), (.6 * 3), (.6 * 3), 0);

//Shield bar and number below the player
if(global.energyshield && maxShield > 0){
	var _shImage = (shield / maxShield) * (sprite_get_number(sPlayerShield2) - 1);
	draw_sprite_ext(sPlayerShield2, _shImage, _guiX, _guiY + sprite_height - (5 * 3), image_xscale * 3, image_yscale * 3, image_angle, image_blend, image_alpha);//48 = below HP bar
	draw_text_transformed(_guiX, _guiY + sprite_height - (3 * 3), string(shield), (.6 * 3), (.6 * 3), 0);
}

//Ammo for the current weapon
draw_set_font(global.fontHUD);
var _ammoX = _guiX;
var _ammoY = _guiY + (12 * 3);
var _color = c_white;
var _ammoText;

if(isReloading){
	_ammoText = "Reloading";

	//Draw reload progress bar
	var _barWidth = 130;
	var _barHeight = 24;
	var _progress = 1 - (reloadTimer / reloadDuration);

	draw_set_color(c_dkgray);
	draw_roundrect(_ammoX - _barWidth/2, _ammoY + 3, _ammoX + _barWidth/2, _ammoY + 3 + _barHeight, false);
	draw_set_color(c_yellow);
	draw_roundrect(_ammoX - _barWidth/2, _ammoY + 3, _ammoX - _barWidth/2 + _barWidth * _progress, _ammoY + 3 + _barHeight, false);
	draw_set_color(c_white);
}else{
	//Mag | reserve (*-1 reserve means unlimited)
	var _mag = global.PlayerMag[selectedWeapon];
	var _reserve = global.PlayerReserve[selectedWeapon];
	_ammoText = string(_mag) + " | " + ((_reserve == -1) ? "Unlimited" : string(_reserve));

	if(_mag == 0){
		_color = c_red;
	}
}

draw_text_transformed_color(_ammoX, _ammoY, _ammoText, 2, 2, 0, _color, _color, _color, _color, 1);

draw_set_halign(fa_left);