///oLostSoulBomb Draw Event
/*This object represents the bomb a Lost Soul drops when it dies.*/
//This event is responsible for drawing the bomb and its shadow.

draw_sprite(sShadow, 0, x, y);//The shadow stays on the ground.
draw_sprite(sprite_index, image_index, x, y - z);//The bomb is drawn higher the larger z is.