///oRocket Step Event
/*This object represents the rocket object.*/
//This event is responsible for handling rocket object behavior.

//Pause Self
if(screen_pause()){
	exit;	
}

//Move
xspd = lengthdir_x(spd, dir);
yspd = lengthdir_y(spd, dir);

x += xspd;
y += yspd;

//Depth
depth = -y;

//Hit an enemy
if(hitConfirm == true && enemyDestroy == true){
	//create_animated_vfx(sShootBurst, x, y, depth - 50);
	explode();
}

//Hit a wall
if(place_meeting(x, y, oSolidWall)){
	explode();
}

//Out of range
if(point_distance(xstart, ystart, x, y) > maxDist){
	explode();
}

image_angle = dir;