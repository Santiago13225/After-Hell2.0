///oCarouselMenu Create Event
/*This object represents the map selection carousel.*/
//This event is responsible for setting the carousel's variables and the map transition rooms.

//Selection
selected = 0;//How far the carousel has been turned (*can be negative)
rot = 0;//Current rotation, eases toward the selection
item = 0;//Index of the highlighted map (*0 to image_number - 1)

//set the position of the menu
menu_x = room_width/2;
menu_y = room_height/2;

//set the size of the menu
menu_width = 500;
menu_height = 50;

//Arrow animation (*1 right after a press, fades to 0)
arrowLeftAnim = 0;
arrowRightAnim = 0;

//Input repeat timer variables (*hold a direction to keep scrolling)
kb_delay = 0;
kb_held = false;
dpad_delay = 0;
dpad_held = false;
stick_delay = 0;
stick_held = false;

//The transition room for each map (*same order as the carousel frames and global.MapNames)
mapRooms = [
	rm_TM1, rm_TM2, rm_TM3, rm_TM4, rm_TM5,
	rm_TM6, rm_TM7, rm_TM8, rm_TM9, rm_TM10,
	rm_TM11, rm_TM12, rm_TM13, rm_TM14, rm_TM15,
	rm_TM16, rm_TM17, rm_TM18, rm_TM19, rm_TM20
];