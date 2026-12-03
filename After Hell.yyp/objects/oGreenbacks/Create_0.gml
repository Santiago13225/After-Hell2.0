///oGreenbacks Create Event
/*This object represents a greenback (*the lowest-value money drop).*/
//This event is responsible for setting the greenback's depth, lifetime, fade and score value.

//Set the depth from the y position (*lower on screen is drawn in front).
depth = -y;//Set depth to whatever to y value is in negative.

//Floating
//floatDir = 0;//Float direction.
//floatSpd = 6;//Float speed.

lifetime = 60 * 25;//25 seconds before it disappears.
timer = 0;//Counts steps since the greenback was created.
fade_start_time = 60 * 5;//The last 5 seconds are spent fading out.
destroy = false;//Set to true when the lifetime ends.
moneyScoreValue = 1;//Score (and money) the player gets for picking it up.