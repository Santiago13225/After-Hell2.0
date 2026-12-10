///oLowHealthScreen Create Event
/*This object represents the pulsing red overlay shown while the player's health is low.*/
//This event is responsible for setting the overlay's depth and pulse variables.
depth = -8000;//Draw over almost everything.

//Pulse control
alpha = 0;//Current opacity (*set every step from the sine wave)
pulseSpd = 0.1;//How fast the pulse cycles (*one full pulse is about 63 steps)
pulseAmt = 0.5;//Maximum opacity of the pulse (*0-1)
time = 0;//Position in the sine wave