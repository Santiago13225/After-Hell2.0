///oWarp Animation End Event
/*This object represents a warp object.*/
//This event is responsible for handling the end of warp animation.
if(image_speed == 1){
	//The screen is fully covered now: move the player to the target while nobody can see it
	oPlayer.x = targetObj.x;//Get player to the right x-coordinate.
	oPlayer.y = targetObj.y;//Get player to the right y-coordinate.
	oPlayer.face = targetObj.image_index;//Set the correct facing direction.
	
	image_index = image_number - 1;//Animation End wrapped image_index to 0, so return to the last (covered) frame
	image_speed = -1;//Reverse the animation.
}