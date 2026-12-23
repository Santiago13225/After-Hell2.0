///oNightmare Step Event
/*This object represents a Nightmare.*/
//This event is responsible for handling nightmare behavior.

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

		//Transition to Shooting State
		var _camLeft = camera_get_view_x(view_camera[0]);//Left of camera variable.
		var _camRight = _camLeft + camera_get_view_width(view_camera[0]);//Right of camera variable.
		var _camTop = camera_get_view_y(view_camera[0]);//Top of camera variable.
		var _camBottom = _camTop + camera_get_view_height(view_camera[0]);//Bottom of camera variable.

		if(bbox_right > _camLeft && bbox_left < _camRight && bbox_bottom > _camTop && bbox_top < _camBottom){//If on screen...
			shootTimer++;//Add to timer.
		}
		if(shootTimer > cooldownTime){//If shoot timer is greater than the cooldown time...
			state = 1;//Go to the shoot state.
			shootTimer = 0;//Reset the timer so the shooting state can use it too.
		}
	break;
	//Pause and Shoot State
	case 1:
		if(instance_exists(oPlayer)){//If the player exists...
			dir = point_direction(x, y, oPlayer.x, oPlayer.y);//Get the player's direction.
		}

		//spd = 0;//Set the correct speed.
		image_index = 0;//Stop animating / manually set the image index.
		shootTimer++;//Advance the shoot timer(*windup, then recovery).

		if(shootTimer == 1){//Create the bullet.
			bulletInst = instance_create_depth(x + bulletXoff * face, y + bulletYoff, depth, oApexEnemyBullet);
		}

		if(shootTimer <= windupTime && instance_exists(bulletInst)){//Keep the bullet in the nightmare's hands.
			bulletInst.x = x + bulletXoff * face;
			bulletInst.y = y + bulletYoff;
		}

		if(shootTimer == windupTime && instance_exists(bulletInst)){//Shoot bullet after the windup time is over.
			//audio_play_sound(sndThrow, 8, false);//Play a sound effect.
			//bulletInst.state = 1;//Set our bullet's state to the movement state.
			var base_x = x + bulletXoff * face;
	        var base_y = y + bulletYoff;
	        var count = 20;
	        var step  = 360 / count;
	        for(var i = 0; i < count; i++){
	            var b = instance_create_depth(base_x, base_y, depth, oApexEnemyBullet);
	            b.dir   = i * step;
	            b.state = 1;
	        }
	        //audio_play_sound(sndThrow, 8, false);
			oSFX.throwSnd = true;
			//bulletInst.state = 1;//Set our bullet's state to the movement state.
	        if (instance_exists(bulletInst)) instance_destroy(bulletInst);
		}
	
		if(shootTimer > windupTime + recoverTime){//Recover and return to chasing the player.
			state = 0;//Go back to chasing the player.
			shootTimer = 0;//Reset the timer so that we can use it again.
		}
	break;
}

if(!usingPathfinding){//Dumb chase: walk straight at the player
	xspd = lengthdir_x(spd, dir);
	yspd = lengthdir_y(spd, dir);
}else{//Pathfinding: the path moves the nightmare, so no extra movement
	xspd = 0;
	yspd = 0;
}

if(dir > 90 && dir < 270){//Get the correct face.
	face = -1;
}else{
	face = 1;
}

image_xscale = face;
//Collisions
//Wall Collisions
if(_wallCollisions == true){//If zombie can collide with walls
	if(place_meeting(x + xspd, y, oWall)){//If nightmare meets with wall horizontally.
		xspd = 0;//Set horizontal speed to 0.
	}
	if(place_meeting(x, y + yspd, oWall)){//If nightmare meets with wall vertically.
		yspd = 0;//Set vertical speed to 0.
	}
}
//Enemy Collisions
/*if place_meeting(x + xspd, y, oEnemyParent){//If nightmare meets with other enemies horizontally.
	xspd = 0;//Set horizontal speed to 0.
}
if place_meeting(x, y + yspd, oEnemyParent){//If nightmare meets with other enemies vertically.
	yspd = 0;//Set vertical speed to 0.
}*/

//Movement
x += xspd;//Move by horizontal speed.
y += yspd;//Move by vertical speed.

depth = -y;//Set the depth.

//Inherit the parent event
if(_getDamage == true){//If nightmare can get damaged...
	event_inherited();//Inherit getting damaged and dying behavior.
}