///oSetupPathway Create Event
/*This object represents the pathfinding setup for a room. Every room that has enemies needs one.*/
//This event is responsible for creating the grid that enemy pathfinding uses (mp_grid_path) and marking the walls as obstacles.

var _cols = ceil(room_width / 16);
var _rows = ceil(room_height / 16);
grid = mp_grid_create(0, 0, _cols, _rows, 16, 16);//Create a grid of 16x16 cells covering the whole room.

//grid = mp_grid_create(0, 0, ceil(room_width / 16), ceil(room_height / 16), 16, 16);//Create a grid of 16x16 cells covering the whole room.
//grid = mp_grid_create(0, 0, room_width/16, room_height/16, 16, 16);//Create a grid throughout the whole room.
//mp_grid_add_instances(grid, oWall, 0);//Add walls as obstacles in the grid system (*false = use the wall's bounding box).

//Block a cell when a wall touches the inside of it.
//(*A wall's bounding box edge is one pixel past its last pixel, so mp_grid_add_instances marked an extra row and column
//on the right and bottom of every wall. Testing 2 pixels inside each cell avoids that.)
for(var gx = 0; gx < _cols; gx++){
	for(var gy = 0; gy < _rows; gy++){
		var _cx = gx * 16;
		var _cy = gy * 16;
		if(collision_rectangle(_cx + 2, _cy + 2, _cx + 13, _cy + 13, oWall, false, true)){
			mp_grid_add_cell(grid, gx, gy);
		}
	}
}

depth = -9000;//Set depth to -9000.