///oMinimap Clean Up Event
/*This object represents the minimap.*/
//This event is responsible for freeing the radar surfaces when the minimap is destroyed.

if(surface_exists(radar_surface)){
	surface_free(radar_surface);
}

if(surface_exists(radar_mask_surface)){
	surface_free(radar_mask_surface);
}