///oMouseHider Create Event
/*This object hides the mouse cursor on the screens that don't use it (trademark, logo and main menu).*/
//This event is responsible for hiding the cursor.

visible = false;//The object itself is never drawn
cursor_sprite = -1;//Remove any custom cursor sprite left over from a match
window_set_cursor(cr_none);//Hide the operating system cursor