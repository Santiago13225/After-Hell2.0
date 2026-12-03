///oBlackbacks2 Create Event
/*This object represents a blackback: money worth 100.*/
//This event is responsible for overriding the parent's score value for this variant.

event_inherited();//Inherit the parent event (sets up depth, lifetime, fade and the destroy flag).

moneyScoreValue = 100;//Score (and money) the player gets for picking it up (the greenback's is 1).
lifetime = infinity;//Never expires: the lifetime timer in the inherited Step can never reach this, so there is no fade, flicker or poof.