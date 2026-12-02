///oPurpleEyedDemon Step Event
/*This object represents an Purple Eyed Demon.*/
//This event is responsible for adding shooting behavior on top of the regular demon's behavior.

/*oDemon's Step handles pausing, the spawn fade-in (state -1), chasing/teleporting (state 0),
movement, facing, and (through oEnemyParent) damage and death. It ignores state 1.*/
event_inherited();

//oDemon's pause "exit" only exits its own event, so stop here too while the game is paused.
if(instance_exists(oScreenPause)){
	exit;
}

/*NOTE: this is a second, separate switch. oDemon's switch (states -1 and 0) has already run by this point.
Case 0 below only ADDS the shoot-timer logic; case 1 is a state oDemon doesn't know about.*/
switch(state){
	//Chase State: count up to the next shot while on screen
	case 0:
		var _camLeft = camera_get_view_x(view_camera[0]);//Left of camera variable.
		var _camRight = _camLeft + camera_get_view_width(view_camera[0]);//Right of camera variable.
		var _camTop = camera_get_view_y(view_camera[0]);//Top of camera variable.
		var _camBottom = _camTop + camera_get_view_height(view_camera[0]);//Bottom of camera variable.

		if(bbox_right > _camLeft && bbox_left < _camRight && bbox_bottom > _camTop && bbox_top < _camBottom){//If on screen...
			shootTimer++;//Add to timer.
		}
		if(shootTimer > cooldownTime){//If shoot timer is greater than the cooldown time...
			state = 1;//Go to the shoot state.
			//spd = 0;//Stop chasing now, because oDemon's Step uses spd for movement and runs before this code.
			shootTimer = 0;//Reset the timer so the shooting state can use it too.
		}
	break;

	//Pause and Shoot State
	case 1:
		if(instance_exists(oPlayer)){//If the player exists...
			dir = point_direction(x, y, oPlayer.x, oPlayer.y);//Aim at the player.
		}

		image_index = 0;//Hold the first frame while winding up.
		shootTimer++;//Advance the shoot timer (windup, then recovery).

		if(shootTimer == 1){//Create the bullet.
			bulletInst = instance_create_depth(x + bulletXoff * face, y + bulletYoff, depth, oApexEnemyBullet);
		}
		if(shootTimer <= windupTime && instance_exists(bulletInst)){//Keep the bullet in the demon's hands.
			bulletInst.x = x + bulletXoff * face;
			bulletInst.y = y + bulletYoff;
		}
		if(shootTimer == windupTime && instance_exists(bulletInst)){//Shoot bullet after the windup time is over.
			//Fire three bullets in a -15°, 0°, +15° arc.
			var _spread = 15;
			var _baseX = x + bulletXoff * face;
			var _baseY = y + bulletYoff;
			for(var _i = -1; _i <= 1; _i++){
				var _bullet = instance_create_depth(_baseX, _baseY, depth, oApexEnemyBullet);
				_bullet.dir = dir + _i * _spread;
				_bullet.state = 1;//Set the bullet's state to the movement state.
			}
			oSFX.throwSnd = true;
			instance_destroy(bulletInst);//Remove the held bullet; the three new ones replace it.
			//bulletInst.state = 1;//Set our bullet's state to the movement state.
		}
		if(shootTimer > windupTime + recoverTime){//Recover and return to chasing the player.
			state = 0;//Go back to chasing the player.
			shootTimer = 0;//Reset the timer so that we can use it again.
		}
	break;
}