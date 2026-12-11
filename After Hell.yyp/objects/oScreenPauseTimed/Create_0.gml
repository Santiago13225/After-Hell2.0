///oScreenPauseTimed Create Event
/*This object represents a short timed pause of the game (like a brief freeze on impact).
It pauses the game for as long as it exists, because it is a child of oScreenPause.*/
//This event is responsible for setting how long the pause lasts.

timer = 3;//Length of the pause in steps (frames), not seconds. At 60 fps, 3 frames is about 0.05 seconds.