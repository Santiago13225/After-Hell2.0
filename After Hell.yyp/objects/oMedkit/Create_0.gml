///oMedkit Create Event
/*This object represents a medkit.*/
//This event is responsible for setting the medkit's depth, heal amount, health limit and lifetime.

depth = -y;//Set depth to its negative y position.

//item = global.item_list2.medkit;//Add medkit to inventory.
//The heal amount and the health limit (the player's maximum health) depend on the modifiers.
if(global.juggernaut){
	heal = 80;
	healLimit = 200;
}else if(global.weakness){
	heal = 20;
	healLimit = 50;
}else{
	heal = 40;//Set amount to heal player by.
	healLimit = 100;//The medkit is only picked up (and only pulled toward the player) below this health.
}

//Floating
//floatDir = 0;
//floatSpd = 6;

lifetime = 60 * 25;//25 seconds before it disappears.
timer = 0;//Counts steps since the medkit was created.
destroy = false;//Set to true when the lifetime ends.
fade_start_time = 60 * 5;//The last 5 seconds are spent fading out.