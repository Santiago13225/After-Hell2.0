///oItemDraw Draw Event
/*This object represents the parent of the drops (money, medkits and ammo).*/
//This event is responsible for drawing the item and writing the alpha mask used by the purple silhouette in Draw End.

draw_self();//Draw the item.

gpu_set_blendenable(false);//Turn off alpha blending, so what we draw is written at its natural opacity.
gpu_set_colorwriteenable(false, false, false, true);//Turn off the 3 RGB channels, but leave the alpha channel on.
draw_set_alpha(0);//Draw the rectangle with an alpha of 0.
var x1 = x - sprite_xoffset;//X-coordinate of the sprite's top-left corner.
var y1 = y - sprite_yoffset;//Y-coordinate of the sprite's top-left corner.
//The rectangle is 60 pixels larger than the sprite on each side.
draw_rectangle(x1 - 60, y1 - 60, x1 + sprite_width + 60, y1 + sprite_height + 60, false);
//Because alpha blending is off, the area covered now has an alpha of 0. Anything drawn on top of it afterward (a wall, for example) sets the alpha back to 1,
//and Draw End only draws the silhouette where the alpha is 1, so the item shows through walls but not where nothing covers it.
draw_set_alpha(1);//Reset the draw alpha.
gpu_set_colorwriteenable(true, true, true, true);//Turn all the channels back on.
gpu_set_blendenable(true);//Allow transparency again.