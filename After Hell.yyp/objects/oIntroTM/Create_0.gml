///oIntroTM Create Event
/*This object represents the intro screen shown before a match: the camera pans over the map while the
level title types out, with a countdown to the match start and a "hold to skip" bar.
The same object is placed in every transition room. It reads which room it is in and uses that room's
entry from global.introSettings (*see the intro_settings script).*/
//This event is responsible for loading this room's settings and setting the variables the intro uses.

//This transition room's settings
var _settings = global.introSettings[$ room_get_name(room)];
if(is_undefined(_settings)){
	show_error("oIntro: there is no entry for " + room_get_name(room) + " in global.introSettings (*intro_settings script).", true);
}

targetRoom = _settings.target;//The room to go to when the intro ends
camY = _settings.camY;//The intro camera's y position

//Camera pan
xpos = _settings.camX;//X position of the intro camera (*view 1). It pans left over time.

//Black overlay
a = 1;//Opacity of the black overlay (*starts black, fades to a dim overlay, then back to black at the end)
fadeout = 0;//Set to 1 when the intro should end (*skip bar full, countdown finished or the pan almost over)

//Typed text
str = _settings.text;//The text that types out
print = "";//The part of it typed so far
l = 0;//How many letters are shown (*grows by 0.5 per step)

//Skipping
holdspace = 0;//Steps the skip button has been held (*fills the yellow bar, the intro ends past 80)
skipTime = 30 * 60;//Steps until the match starts on its own (*30 seconds)
skipTimer = skipTime;//Counts down to 0

global.dialog_active = true;//Disable silhouette drawing.