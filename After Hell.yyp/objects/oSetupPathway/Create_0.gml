///oSetupPathway Create Event
/*This object represents the pathfinding setup for a room. Every room that has enemies needs one.*/
//This event is responsible for creating the grid that enemy pathfinding uses (mp_grid_path) and marking the walls as obstacles.

grid = mp_grid_create(0, 0, ceil(room_width / 16), ceil(room_height / 16), 16, 16);//Create a grid of 16x16 cells covering the whole room.
//grid = mp_grid_create(0, 0, room_width/16, room_height/16, 16, 16);//Create a grid throughout the whole room.
mp_grid_add_instances(grid, oWall, 0);//Add walls as obstacles in the grid system (*false = use the wall's bounding box).
depth = -3000;//Set depth to -3000.