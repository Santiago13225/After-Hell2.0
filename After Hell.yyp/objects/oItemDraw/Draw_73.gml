///oItemDraw Draw End Event
//This event is responsible for drawing a purple silhouette of the item over walls (hidden during dialogs).

if(global.dialog_active == false){
	gpu_set_blendmode_ext(bm_dest_alpha, bm_inv_dest_alpha);//Draw only where the alpha written in Draw is 1.
	gpu_set_alphatestenable(true);//Don't draw fully transparent pixels.

	//Draw Silhouette
	gpu_set_fog(true, c_purple, 0, 1);//Draw the sprite as a flat purple shape (*enemies use dark red).
	draw_self();
	gpu_set_fog(false, c_white, 0, 0);//Turn the fog back off.

	gpu_set_alphatestenable(false);
	gpu_set_blendmode(bm_normal);
}