///oColdCellAmmo Create Event
/*This object represents cold cell ammo.*/
//This event is responsible for setting the ammo amount, depth and lifetime.

depth = -y;//Set depth to its negative y position.

//Floating
//floatDir = 0;
//floatSpd = 6;

ammoAdd = 20;//Amount of reserve ammo it gives.

lifetime = 60 * 25;//25 seconds before it disappears.
timer = 0;//Counts steps since the pickup was created.
fade_start_time = 60 * 5;//The last 5 seconds are spent fading out.
destroy = false;//Set to true when the lifetime ends.