///oScoreEffect Draw Event
/*This object represents the floating score text.*/
//This event is responsible for drawing the score text.

draw_set_color(c_white);//Set text color to white.
draw_set_font(global.fontHUD);

//Draw the score as text
draw_text(x, y - 10, "+ " + string(scoreValue));