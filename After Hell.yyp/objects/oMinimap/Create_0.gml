///oMinimap Create Event
/*This object represents the minimap. It draws a circular minimap of the walls, buypads and enemies
around the player (top-right of the screen) and a full-screen map that can be toggled on and off.*/
//This event is responsible for setting the radar's position, size, surfaces and icon list.

depth = -7500;

//Get GUI dimensions
guiwidth = display_get_gui_width();
guiheight = display_get_gui_height();

//Position radar on GUI (*top-right corner)
x = (guiwidth) - 175;
y = (guiheight) - 905;

//Radar size - the size of the radar being displayed
radarsize = 150;

radar_surface = -1;//Whole-room map of the walls (*rebuilt only when global.radar_dirty is true)
radar_mask_surface = -1;//Circular cut-out of the map around the player (*redrawn every frame)
global.radar_dirty = true;
radar_scale = 0.75;//Adjust this single value to zoom in/out on all maps
show_full_map = false;

//Icons drawn on both the radar and the full map, in draw order:
//[object, sprite, sprite frame, position by bounding box center instead of x/y]
mapIcons = [
	[oMusicBlockHouse, sMusicBlockTile, 5, false],
	[oMusicBlockFacility, sMusicBlockTile, 5, false],
	[oMusicBlockTemple, sMusicBlockTile, 5, false],
	[oMusicBlockOverlook, sMusicBlockTile, 5, false],
	[oMusicBlockTestLevel, sMusicBlockTile, 5, false],
	[oSlotBuyPad, sSlotBuyPad, 1, false],
	[oScratchcardBuyPad, sScratchcardBuyPad, 1, false],
	//Wallbuys
	[oAssaultBuyPad, sAssaultBuyPad2, 0, false],
	[oBazookaBuyPad, sBazookaBuyPad2, 0, false],
	[oLMGBuyPad, sLMGBuyPad2, 0, false],
	[oRaygunBuyPad, sRaygunBuyPad2, 0, false],
	[oShotgunBuyPad, sShotgunBuyPad2, 0, false],
	[oSMGBuyPad, sSMGBuyPad2, 0, false],
	[oSniperBuyPad, sSniperBuyPad2, 0, false],
	[oMedkitBuyPad, sMedkitBuyPad, 1, false],
	[oArmoryAugmentor, sArmoryAugmentor, 1, false],
	//Warp blocks and debris
	[oWarpBlock, sDoorSign2, 0, true],
	[oDebris, sLock, 0, true]
];