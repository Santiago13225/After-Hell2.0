///oScoreEffect Create Event
/*This object represents the floating score text (like "+ 100") shown where score is gained.*/
//This event is responsible for setting the score effect's speed, lifetime and score value, and for defining ShowEffect.

//score = 0;//Initialize the score value.
speedY = -2;//Set the upward speed of the score effect.
lifetime = 10;//Set the number of frames the score effect should last (adjust as needed).
scoreValue = 0;//Initialize the scoreValue variable. The value shown in the text.

//Custom function to display the score effect
function ShowEffect(scoreValue, x, y) {//Called by whatever creates the effect: moves it to (x, y) and sets the value to show.
    //Set the position of the score effect
    self.x = x;
    self.y = y;

    //Set the score value to display
    self.scoreValue = scoreValue;

    //You can add any additional code to customize the appearance of the score effect here.
}