///oLostSoul Step Event
/*This object represents a Lost Soul.*/
//This event is responsible for handling lost soul behavior.

var _paused = instance_exists(oScreenPause);

if(wasPaused && !_paused){//Detect unpause
	alarm[0] = irandom(60);//Re-randomize timing
}

wasPaused = _paused;//Store state

if(_paused){//Pause self.
	image_speed = 0;
	exit;
}else{
	image_speed = 1;
}

//Code Commands
var _wallCollisions = true;//Set wall collisions to true.
var _getDamage = true;//Set get damage to true.
var _autoSprites = true;//Set to false while attacking so the walking sprite doesn't replace the attack sprite.

//State Machine
switch(state){
	case -1://Spawn in from spawn object.
		//Fade In
		if(image_alpha < 1){
			spd = 0;//don't move while fading in
			image_alpha += fadeSpd;
			_wallCollisions = false;
			_getDamage = false;
		}else{
			//Fully visible, switch to chase state
			state = 0;
		}
	break;
	
	//Chase State
	case 0:
		if(instance_exists(warpSrc)){//Walking to a warp point: head toward it
			dir = point_direction(x, y, warpSrc.x, warpSrc.y);
		}else if(instance_exists(oPlayer)){//If the player exists.
			dir = point_direction(x, y, oPlayer.x, oPlayer.y);//Get the player's direction.
		}
		spd = chaseSpd;//Set the chasing speed.
		if(!usingPathfinding){
			dumbChaseTimer++;
			if(dumbChaseTimer >= maxDumbChaseTime){
				dumbChaseTimer = 0;
				alarm_set(0, 1);//force immediate pathfinding retry
			}
			//Only run teleport behavior outside of tutorial, and not while walking to a warp point
			if(room != rm_Tutorial_Level && !instance_exists(warpSrc)){
				if(!teleportTriggered){//Teleport timer
					teleportTimer++;
					if(teleportTimer >= teleportThreshold){
						teleportTriggered = true;
						//Create indicator at player's position
						if(instance_exists(oPlayer)){
							//Record player's position at this moment
							teleportTargetX = oPlayer.x;
							teleportTargetY = oPlayer.y;
							//Create indicator at that recorded position
							teleportIndicator = instance_create_depth(teleportTargetX, teleportTargetY, -oPlayer.bbox_top, oEnemyTeleportIndicator);
						}
					}
				}else{
					//Teleport when indicator is done
					if(!instance_exists(teleportIndicator)){
						//Poof at current position
						oSFX.smokePuffSnd = true;
						create_animated_vfx(sPoof, x, y, depth);
						//Teleport to player's last position
						x = teleportTargetX;
						y = teleportTargetY;
						//Poof at new position
						create_animated_vfx(sPoof, x, y, depth);
						//Reset everything
						teleportTimer = 0;
						teleportTriggered = false;
						teleportIndicator = noone;
						dumbChaseTimer = 0;
						//Force pathfinding retry
						alarm_set(0, 1);
					}
				}
			}
		}else{
			dumbChaseTimer = 0;
			//Cancel teleport if pathfinding resumes before threshold
			if(!teleportTriggered){
				teleportTimer = 0;
			}
			//If teleport was triggered, let it complete regardless
		}
	
		//transition to shooting state
		var _camLeft = camera_get_view_x(view_camera[0]);
		var _camRight = _camLeft + camera_get_view_width(view_camera[0]);
		var _camTop = camera_get_view_y(view_camera[0]);
		var _camBottom = _camTop + camera_get_view_height(view_camera[0]);
	
		//only add to timer if on screen
		if(bbox_right > _camLeft && bbox_left < _camRight && bbox_bottom > _camTop && bbox_top < _camBottom){
			shootTimer++;
		}
	
		if(shootTimer > cooldownTime){
			//go to shoot state
			state = 1;
			//reset timer so the shooting state can use it too
			shootTimer = 0;
		}
	break;
	//Pause and Shoot State
	case 1:
		//gets player's direction
		if(instance_exists(oPlayer)){
			dir = point_direction(x, y, oPlayer.x, oPlayer.y);
		}
		//set the correct speed
		//spd = 0;
	
		//start the attack animation
		_autoSprites = false;
		if(sprite_index != sLostSoulAttack){
			sprite_index = sLostSoulAttack;
			image_index = 0;
		}
	
		if(sprite_index == sLostSoulAttack && floor(image_index) == attackFrame && !attackTriggered){
			attackTriggered = true;
			//audio_play_sound(sndEarthquake, 8, false);//Play sound effect.
			oSFX.earthquakeSnd = true;
			if(global.screenShake){
				screen_shake(8);//Screen shake.
			}

			var _attackDist = 400;//How far the vines reach.
			var _attackSep = 20;//Distance between vines along a line.
			var _attackNum = round(_attackDist / _attackSep);//Vines per line.
			var _attackDirSep = 10;//Angle between the three lines (-10, 0 and +10 degrees from the player's direction).
		
			for(var ds = 0; ds < 3; ds++){
				var _dir = dir - _attackDirSep + _attackDirSep * ds;
				for(var i = 1; i < _attackNum; i++){
					var _xx = x + lengthdir_x(_attackSep * i, _dir);
					var _yy = y + lengthdir_y(_attackSep * i, _dir);
					if(!position_meeting(_xx, _yy, oWall)){
						var _inst = instance_create_depth(_xx, _yy, depth, oSpike);
						_inst.delay = i * 4;
					}else{
						//i += 99;//Old way of stopping attack if it hits a wall.
						break;//Stop this line at the first wall.
					}
				}
			}
		}
		//holding the animation
		if(sprite_index == sLostSoulAttack && floor(image_index) == holdFrame){
			holdTimer--;
			if(holdTimer > 0){
				image_index = holdFrame;
			}
		}
	break;
}

//reset the attack variables
if(sprite_index != sLostSoulAttack){//Not attacking: reset the attack variables
	attackTriggered = false;
	holdTimer = holdTime;
}

if(!usingPathfinding){//Dumb chase: walk straight at the player
	xspd = lengthdir_x(spd, dir);
	yspd = lengthdir_y(spd, dir);
}else{//Pathfinding: the path moves the lost soul, so no extra movement
	xspd = 0;
	yspd = 0;
}

//Get the correct sprite
if(_autoSprites){
	face = round(dir / 90);
	if(face == 4){face = 0;};
	sprite_index = sprite[face];
	//mask_index = sprite[3];
}

//Collisions
//Wall collisions
if(_wallCollisions == true){//If lost soul can collide with walls
	if(place_meeting(x + xspd, y, oWall)){//If lost soul meets with wall horizontally.
		xspd = 0;//Set horizontal speed to 0.
	}
	if(place_meeting(x, y + yspd, oWall)){//If lost soul meets with wall vertically.
		yspd = 0;//Set vertical speed to 0.
	}
}
//Enemy Collisions
/*if place_meeting(x + xspd, y, oEnemyParent){//If lost soul meets with other enemies horizontally.
	xspd = 0;//Set horizontal speed to 0.
}
if place_meeting(x, y + yspd, oEnemyParent){//If lost soul meets with other enemies vertically.
	yspd = 0;//Set vertical speed to 0.
}*/

//Movement
x += xspd;//Move by horizontal speed.
y += yspd;//Move by vertical speed.

depth = -y;//Set the depth.

//Inherit the parent event
if(_getDamage == true){//If lost soul can get damaged.
	event_inherited();//Inherit getting damaged and dying behavior.
}