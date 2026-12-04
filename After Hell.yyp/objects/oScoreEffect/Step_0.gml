///oScoreEffect Step Event
/*This object represents the floating score text.*/
//This event is responsible for moving the text upward and removing it when its lifetime ends.

if(screen_pause()){//Pause self.
	exit;
}

y += speedY;//Move the score effect upwards.
lifetime -= 1;//Reduce the lifetime.

if(lifetime <= 0){
	instance_destroy();//Remove the score effect when its lifetime reaches zero.
}