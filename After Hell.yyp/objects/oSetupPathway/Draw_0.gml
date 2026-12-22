///oSetupPathway Draw Event
/*This object represents a pathway.*/
//This event is responsible for drawing the grid.
/*
draw_set_alpha(0.5);//Set visibility to 0.5.
mp_grid_draw(grid);//Draw the grid(*May cause lag).
draw_set_alpha(1);

//Outline each wall's real collision box
draw_set_color(c_yellow);
with(oWall){
	draw_rectangle(bbox_left, bbox_top, bbox_right - 1, bbox_bottom - 1, true);
}
draw_set_color(c_white);*/