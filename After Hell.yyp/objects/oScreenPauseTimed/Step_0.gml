///oScreenPauseTimed Step Event
/*This object represents a short timed pause of the game.*/
//This event is responsible for counting down the pause and destroying itself when it ends.

timer--;

if(timer <= 0){
	instance_destroy();//Destroy self.
}