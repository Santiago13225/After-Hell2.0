///oScoreEffect Create Event
/*This object represents the floating score text (like "+ 100") shown where score is gained.*/
//This event is responsible for setting the score effect's speed, lifetime and score value, and for defining ShowEffect.

speedY = -2;//Set the upward speed of the score effect (*pixels per step).
lifetime = 10;//Number of frames the score effect lasts (*10 is about 1/6 of a second).
scoreValue = 0;//Initialize the scoreValue variable. The value shown in the text.

//Custom function to display the score effect
function ShowEffect(_scoreValue, _x, _y){//Called by whatever creates the effect: moves it to (x, y) and sets the value to show.
    //Set the position of the score effect
    x = _x;
    y = _y;

    //Set the score value to display
    scoreValue = _scoreValue;

    //You can add any additional code to customize the appearance of the score effect here.
}