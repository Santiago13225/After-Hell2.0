///oFullMedkit Create Event
/*This object represents a full medkit, which restores all of the player's health.*/
event_inherited();//Run the medkit's setup (*sets depth, healLimit, lifetime and so on)
heal = healLimit;//At least the player's whole health bar, so it fills the bar from any health