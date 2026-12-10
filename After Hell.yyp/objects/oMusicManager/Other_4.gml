///oMusicManager Room Start Event
/*This object manages the background music.*/
//This event is responsible for choosing the song for the room that just started.

//Pick the song for this room (*rooms not listed keep whatever is playing)
var _song = noone;
var _ambient = false;

switch(room){
	case rm_Main_Menu: _song = sndMenuTheme; break;
	case rm_Tutorial_Level: _song = sndTutorialTheme; break;
	case rm_Mission0:
	case rm_Level1:
	case rm_Arcade_Level: _song = sndTestLevelTheme1; break;
	case rm_House_Level: _song = sndHouseTheme1; break;
	case rm_Facility_Level: _song = sndFacilityTheme1; break;
	case rm_Temple_Level: _song = sndTempleTheme1; break;
	case rm_Overlook_Level: _song = sndOverlookTheme1; break;
	case rm_Island_Level: _song = sndIslandTheme; break;
	case rm_Casino_Level: _song = sndCasinoTheme; break;
	case rm_Labyrinth_Level: _song = sndLabyrinthTheme; break;
	case rm_Graveyard_Level: _song = sndGraveyardTheme; break;
	case rm_Museum_Level: _song = sndMuseumTheme; break;
	case rm_Sewers_Level: _song = sndWaterStationTheme1; break;
	case rm_CityBlock_Level: _song = sndCityBlockTheme; break;
	case rm_Yard_Level: _song = sndYardTheme; break;
	case rm_Supermarket_Level: _song = sndSupermarketTheme; break;
	case rm_Subway_Station_Level: _song = sndSubwayStationTheme; break;
	case rm_Gas_Station_Level: _song = sndGasStationTheme; break;
	case rm_Cathedral_Level: _song = sndCathedralTheme; break;
	case rm_Void_Level: _song = sndVoidTheme; break;
	case rm_Cloudwalk_Level: _song = sndCloudwalkTheme; break;
	case rm_Inferno_Level: _song = sndInfernoTheme; break;
	
	//Map transition rooms (ambient)
	case rm_TM0:
	case rm_TM1: case rm_TM2: case rm_TM3: case rm_TM4: case rm_TM5:
	case rm_TM6: case rm_TM7: case rm_TM8: case rm_TM9: case rm_TM10:
	case rm_TM11: case rm_TM12: case rm_TM13: case rm_TM14: case rm_TM15:
	case rm_TM16: case rm_TM17: case rm_TM18: case rm_TM19: case rm_TM20:
		_song = sndAmbient;
		_ambient = true;
		break;
}

//Fade the old song out over 2 seconds and the new one in over 10 (*5 for the ambient rooms), overlapping
if(_song != noone){
	if(_ambient){
		set_song_ingame(_song, 2*60, 5*60, true);
	}else{
		set_song_ingame(_song, 2*60, 10*60, true);
	}
}