///oMusic Create Event
/*This object controls the music and sound effect volumes.*/
//This event is responsible for setting the default volumes and loading the audio groups.

//Default volumes (*0-1)
global.musicvolume = 1;
global.sfxvolume = 0.5;

//Load the audio groups (*loading is asynchronous)
audio_group_load(agMusic);
audio_group_load(agSfx);