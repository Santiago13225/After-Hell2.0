///oPlayer Draw Event
/*This object represents the player.*/
//This event is responsible for drawing the player, the weapon and the laser sight, and clearing the alpha channel around the player for the silhouette effect.

//The weapon is drawn behind the player when aiming up and in front when aiming down
if(aimDir >= 0 && aimDir < 180){
	draw_my_weapon();
	draw_my_laser();
}

draw_self();//Draw the player

if(aimDir >= 180 && aimDir < 360){//Draw the weapon
	draw_my_weapon();
	draw_my_laser();
}

//Silhouette effect: clear the alpha channel in a box around the player (*the silhouette is drawn in the Draw End event)
gpu_set_blendenable(false);
gpu_set_colorwriteenable(false, false, false, true);
draw_set_alpha(0);
var x1 = x - sprite_xoffset;
var y1 = y - sprite_yoffset;
draw_rectangle(x1 - 60, y1 - 60, x1 + sprite_width + 60, y1 + sprite_height + 60, false);
draw_set_alpha(1);
gpu_set_colorwriteenable(true, true, true, true);
gpu_set_blendenable(true);