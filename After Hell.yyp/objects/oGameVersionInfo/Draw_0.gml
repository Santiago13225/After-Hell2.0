///oGameVersionInfo Draw Event
/*This object shows the game's stage and version in the corner of the title screen.*/
//This event is responsible for drawing the version text.

draw_set_font(global.font_main);

//reset draw settings
draw_set_halign(fa_left);
draw_set_valign(fa_top);

//draw the text
draw_text(5, 330, "Alpha\nVersion 1.7.6");