///oMusic Step Event
/*This object controls the music and sound effect volumes.*/
//This event is responsible for applying the current volume settings to the audio groups.

audio_group_set_gain(agMusic, global.musicvolume, 0);
audio_group_set_gain(agSfx, global.sfxvolume, 0);