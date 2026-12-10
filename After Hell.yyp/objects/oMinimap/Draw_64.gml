///oMinimap DrawGUI Event
/*This object represents the minimap.*/
//This event is responsible for drawing the minimap, the full map and handling the map toggle.

//Hide the map behind the pause menu and the victory screen
if(instance_exists(oPauseMenu) || instance_exists(oVictoryScreen)){
	exit;
}

if(!instance_exists(oPlayer)){
	instance_destroy();//no player means no need for map overlay
	exit;
}

//Redeclare variables to be used in local scope so you can use them in the "with" statement below
//Copy instance variables to locals so they can be used inside the "with" statements below
var _guiwidth = guiwidth;
var _guiheight = guiheight;
var _centerx = x;
var _centery = y;
var _radarsize = radarsize;
var _radar_scale = radar_scale;

//1. REBUILD SURFACE (*ONLY WHEN NEEDED)
if(global.radar_dirty || !surface_exists(radar_surface)){
	if(surface_exists(radar_surface)){
		surface_free(radar_surface);
	}

	//Surface covers the whole room in radar space
	var _surf_w = room_width * _radar_scale;
	var _surf_h = room_height * _radar_scale;

	radar_surface = surface_create(_surf_w, _surf_h);
	surface_set_target(radar_surface);
	draw_clear_alpha(c_black, 0);
	draw_set_color(c_white);//Walls are drawn in white

	with(oWall){//MOVE YOUR WALL DRAWING HERE (*ONLY RUNS RARELY)
		var cell = 8;

		var x1 = bbox_left;
		var y1 = bbox_top;
		var x2 = bbox_right;
		var y2 = bbox_bottom;

		for(var wx = x1; wx < x2; wx += cell){
			for(var wy = y1; wy < y2; wy += cell){
				var rx = wx * _radar_scale;
	            var ry = wy * _radar_scale;
	            draw_rectangle(rx, ry, rx + cell * _radar_scale, ry + cell * _radar_scale, false);
			}
		}
	}

	surface_reset_target();
	global.radar_dirty = false;
}

//2. RADAR (the circle around the player)
if(!show_full_map){
	//draw radar outline circle
	draw_set_alpha(0.5);
	draw_circle_color(_centerx, _centery, _radarsize, c_lime, c_lime, 0);
	draw_set_alpha(1);

	//Draw the radar to the mask surface
	if(!surface_exists(radar_mask_surface)){
		radar_mask_surface = surface_create(_radarsize * 2, _radarsize * 2);
	}

	surface_set_target(radar_mask_surface);
	draw_clear_alpha(c_black, 0);

	//Draw solid white circle
	draw_set_color(c_white);
	draw_circle(_radarsize, _radarsize, _radarsize, false);

	//Keep only the pixels inside the circle
	gpu_set_blendmode_ext(bm_dest_color, bm_zero);

	//Player position on radar texture
	var px = oPlayer.x * _radar_scale;
	var py = oPlayer.y * _radar_scale;

	//Draw the part of the map around the player into the circle
	draw_surface_part(
		radar_surface,
		px - _radarsize,
		py - _radarsize,
		_radarsize * 2,
		_radarsize * 2,
		0,
		0
	);
	gpu_set_blendmode(bm_normal);
	surface_reset_target();

	//Draw the finished radar
	draw_surface(
		radar_mask_surface,
		_centerx - _radarsize,
		_centery - _radarsize
	);

	//Draw the icons that are inside the radar circle
	for(var i = 0; i < array_length(mapIcons); i++){
		var _icon = mapIcons[i];
		with(_icon[0]){
			var _ix = _icon[3] ? (bbox_left + bbox_right) * 0.5 : x;
			var _iy = _icon[3] ? (bbox_top + bbox_bottom) * 0.5 : y;
			var xx = _centerx + (_ix - oPlayer.x) * _radar_scale;
			var yy = _centery + (_iy - oPlayer.y) * _radar_scale;

			if(point_in_circle(xx, yy, _centerx, _centery, _radarsize)){
				draw_sprite_ext(_icon[1], _icon[2], xx, yy, 1, 1, 0, c_white, 1);
			}
		}
	}

	//Draw the enemies inside the radar circle
	with(oEnemyParent){
		//Get the enemy position to draw on the radar
		var xx = _centerx + (x - oPlayer.x) * _radar_scale;
		var yy = _centery + (y - oPlayer.y) * _radar_scale;

		//Draw the enemies within the radar circle
		if(point_in_circle(xx, yy, _centerx, _centery, _radarsize)){
			draw_circle_color(xx, yy, 7.5, c_red, c_red, false);
		}
	}

	//draw the player in the center
	draw_circle_color(_centerx, _centery, 7.5, c_blue, c_blue, false);
}

//3. TOGGLE THE FULL MAP (*M on keyboard, Y / Triangle on controller)
var _mapKey = false;
if(global.controllerMode == 0){
	_mapKey = keyboard_check_pressed(ord("M"));
}else if(global.controllerMode == 1){
	_mapKey = gamepad_button_check_pressed(0, gp_face4);
}

if(_mapKey && !instance_exists(oScoreboard)){
	oSFX.beepSnd = true;
	show_full_map = !show_full_map;
	global.dialog_active = show_full_map;//Disable silhouette drawing while the full map is open
}

//4. FULL MAP
if(show_full_map){
	if(instance_exists(oTextbox)){
		instance_destroy(oTextbox);
	}

	//Draw green background
	draw_set_alpha(0.5);
	draw_rectangle_color(0, 0, _guiwidth, _guiheight, c_lime, c_lime, c_lime, c_lime, false);
	draw_set_alpha(1);

	//Scale the room map to fit the screen and center it
	var _scale = min(_guiwidth / (room_width * _radar_scale), _guiheight / (room_height * _radar_scale));
	var _sw = room_width * _radar_scale * _scale;
	var _sh = room_height * _radar_scale * _scale;
	var _sx = _guiwidth / 2 - _sw / 2;
	var _sy = _guiheight / 2 - _sh / 2;
	draw_surface_ext(radar_surface, _sx, _sy, _scale, _scale, 0, c_white, 1);

	//Helper scale combining both scales
	var _fs = _radar_scale * _scale;
	
	//Icons
	for(var i = 0; i < array_length(mapIcons); i++){
		var _icon = mapIcons[i];
		with(_icon[0]){
			var _ix = _icon[3] ? (bbox_left + bbox_right) * 0.5 : x;
			var _iy = _icon[3] ? (bbox_top + bbox_bottom) * 0.5 : y;
			draw_sprite_ext(_icon[1], _icon[2], _sx + _ix * _fs, _sy + _iy * _fs, 1, 1, 0, c_white, 1);
		}
	}
    
	//Enemies
	with(oEnemyParent){
		draw_circle_color(_sx + x * _fs, _sy + y * _fs, 7.5, c_red, c_red, false);
	}

	//Player
	draw_circle_color(_sx + oPlayer.x * _fs, _sy + oPlayer.y * _fs, 7.5, c_blue, c_blue, false);
}