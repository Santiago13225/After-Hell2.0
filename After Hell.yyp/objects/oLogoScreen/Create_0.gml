///oLogoScreen Create Event
/*This object is the Red Shift Studios logo splash screen.*/
//This event is responsible for playing the logo theme and timing the screen to its length.

audio_play_sound(sndLogoTheme, 1, false);

//The screen lasts as long as the theme
themeFrames = audio_sound_length(sndLogoTheme) * 60;
alarm[0] = themeFrames;