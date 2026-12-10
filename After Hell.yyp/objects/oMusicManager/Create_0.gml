///oMusicManager Create Event
/*This object manages the background music: playing the requested song and fading songs in and out.*/
//This event is responsible for setting the volume and song-tracking variables.

//info for the song we are currently playing / trying to play
songInstance = noone;
songAsset = noone;
targetSongAsset = noone;
endFadeOutTime = 0;//how many frames to fade out the song currently playing
startFadeInTime = 0;//how many frames to fade in the new song
fadeInInstVol = 1;//the volume of the songInstance

//for fading music out and stopping songs that are no longer playing
fadeOutInstances = array_create(0);//the audio instances to fade out
fadeOutInstVol = array_create(0);//the volumes of each individual audio instance
fadeOutInstTime = array_create(0);//How many frames each fade out takes

songOverlap = false;//If true, the new song starts immediately instead of waiting for the old one to fade out