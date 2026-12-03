///oRedbacks Create Event
/*This object represents a redback: money worth 5.*/
//This event is responsible for overriding the parent's score value for this variant.

event_inherited();//Inherit the parent event (sets up depth, lifetime, fade and the destroy flag).

moneyScoreValue = 5;//Score (and money) the player gets for picking it up (the greenback's is 1).