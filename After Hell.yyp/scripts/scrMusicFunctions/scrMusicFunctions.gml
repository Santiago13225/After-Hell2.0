/// @function set_song_ingame(_song, [_fadeOutCurrentSong], [_fadeIn], [_songOverlap])
/// @description Tells the music manager which song to play. Pass noone to fade the current song out and stop.
/// @param {Asset.GMSound} _song The song to play (*or noone to stop or fade the track out)
/// @param {Real} [_fadeOutCurrentSong=0] Frames the current song takes to fade out
/// @param {Real} [_fadeIn=0] Frames the new song (*if not "noone") takes to fade in
/// @param {Bool} [_songOverlap=false] If true, the new song starts right away instead of waiting for the old one to fade out. Should the new song overlap with any old songs playing?
function set_song_ingame(_song, _fadeOutCurrentSong = 0, _fadeIn = 0, _songOverlap = false){
	with(oMusicManager){
		targetSongAsset = _song;
		endFadeOutTime = _fadeOutCurrentSong;
		startFadeInTime = _fadeIn;
		songOverlap = _songOverlap;
	}
}