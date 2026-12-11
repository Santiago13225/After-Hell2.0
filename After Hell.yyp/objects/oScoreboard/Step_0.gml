///oScoreboard Step Event
/*This object represents the in-game scoreboard.*/
//This event is responsible for closing the scoreboard when the player is gone and clearing textboxes.

//If the player is gone, destroy the scoreboard
if(!instance_exists(oPlayer)){
	instance_destroy();//no player means no need for scoreboard overlay
	exit;
}

//Close any open textbox so it can't sit over the scoreboard
if(instance_exists(oTextbox)){
	instance_destroy(oTextbox);
}