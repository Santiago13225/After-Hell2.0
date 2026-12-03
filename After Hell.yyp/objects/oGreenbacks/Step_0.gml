///oGreenbacks Step Event
/*This object represents a greenback.*/
//This event is responsible for the greenback's lifetime and fade, the magnet pull toward the player, and the pickup.

//fade_start_time = 60 * 5;//last 5 seconds

if(screen_pause()){//Pause self
	exit;
}

//Train collision
if(place_meeting(x, y, oEnvironmentDamage)){
	instance_destroy();
	exit;
}

//Lifetime countdown
timer++;
if(timer >= lifetime){
	destroy = true;
}

//Fade out during the last few seconds of its lifetime
var time_left = lifetime - timer;

if(time_left <= fade_start_time){
	image_alpha = time_left / fade_start_time;

	//Optional flicker
	if(time_left < 60 * 2){//last 2 seconds
		image_alpha *= 0.5 + random(0.5);
	}
}else{
	image_alpha = 1;
}

//Float in Place
//floatDir += floatSpd;
//y = ystart + lengthdir_y(2, floatDir);
//y = ystart + dsin(floatDir)*2;//alternative to line above

if(destroy){
	create_animated_vfx(sPoof, x, y, depth);
	instance_destroy();
	exit;//Don't run the pull and pickup code on a destroyed instance.
}

//Pull toward the player when close (*a much larger radius with the magnet modifier)
var _radius = 32;
if(global.magnet){
	_radius = 256;
}

if(instance_exists(oPlayer)){
	var _dist = point_distance(x, y, oPlayer.x, oPlayer.y);

	if(_dist < _radius){
		var _dir = point_direction(x, y, oPlayer.x, oPlayer.y);//direction to player
		var _spd = lerp(0.5, 3, 1 - (_dist / _radius));//calculate speed (*faster when closer)
		//update x and y positions based on the direction and speed
		x += lengthdir_x(_spd, _dir);
		y += lengthdir_y(_spd, _dir);
		depth = -y;//Keep the depth in step with the new position.
	}
}

//Pickup
//sprite_index = item.sprite;
if(place_meeting(x, y, oPlayer)){//If money touches player...
	//audio_play_sound(sndMoney, 8, false);//Play money sound.
	oSFX.moneySnd = true;
	if(instance_exists(oHUD)){//If HUD exists...
		//if(!instance_exists(oScoreEffect)){//If score effect not shown...
		//moneyScoreValue = 1;//Money value is 1.//??????????????????????????
		var _scoreInst = instance_create_depth(x, y, -3000, oScoreEffect);//Create instance of score effect.
		_scoreInst.scoreValue = moneyScoreValue;//Assign the score value.
		_scoreInst.ShowEffect(moneyScoreValue, x, y);//Call the ShowEffect function.
		//}
		oHUD.playerScore += moneyScoreValue;//Add to the player's score.
		oHUD.playerTotalScore += moneyScoreValue;//Add to the player's total score.
	}
	instance_destroy();//Destroy instance.
}