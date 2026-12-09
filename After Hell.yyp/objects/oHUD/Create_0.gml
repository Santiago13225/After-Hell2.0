///oHUD Create Event
/*This object represents the HUD (wave and enemy counters, score, weapon readout, modifier icons)
and checks for the victory condition.*/
//This event is responsible for setting some variables for the HUD.

//Player stats copied from oPlayer each step
playerHp = 0;
playerMaxHp = 0;

//Score
playerScore = 500;//The score pool shown on the HUD (the "$" amount)
playerTotalScore = 500;//The total score shown on the game over screen