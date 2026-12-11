/*Shared match info used by the game over screen, the scoreboard and the victory screen.
The lists below are indexed by the values stored in global.selectedMapSprite, global.matchPresetIndex,
global.perkIndex and global.perkIndex2. Keep them in the same order as the title menu's carousels.*/

//Map names (index = map icon frame)
global.MapNames = [
	"House", "Facility", "Temple", "Overlook", "Island",
	"Casino", "Labyrinth", "Graveyard", "Museum", "Sewers",
	"City Block", "The Yard", "Supermarket", "Subway Station", "Gas Station",
	"Cathedral", "Void", "Cloudwalk", "Inferno", "Arcade"
];

//Map features (same order as the map names)
global.MapFeatureNames = [
	"N/A",//House
	"N/A",//Facility
	"N/A",//Temple
	"N/A",//Overlook
	"Crabs",//Island
	"Slot Machines",//Casino
	"Disc Launcher Turrets",//Labyrinth
	"Cold Fogs",//Graveyard
	"Laser Tripwires",//Museum
	"Bursting Pipes",//Sewers
	"Turrets",//City Block
	"Toxic Gas, Toxic Spills",//The Yard
	"Slippery Floors,\nScratch Cards",//Supermarket
	"Passing Trains",//Subway Station
	"Slippery Floors,\nScratch Cards",//Gas Station
	"Guardian Light",//Cathedral
	"Asteroids",//Void
	"Cold Fogs, Storm",//Cloudwalk
	"Asteroids, Toxic Fogs,\nStorm, Guardian Light",//Inferno
	"N/A"//Arcade
];

//Match preset names (order must match the title menu preset list and match_settings)
global.PresetNames = [
	"Standard", "Elite Invasion", "Deadlier Forces", "Final Hour",
	"Hell Unleashed", "Wailing Shadows", "Bloodthirst", "Arcane Onslaught",
	"Masters of the Dead", "Hounds of Horror", "Rapid Terror", "Plague of the Dead",
	"Rattle and Bone", "Bare Bones", "Dulled Danger", "Beginner's Curse"
];

//Modifier (perk) names
global.PerkNames = [
	"None", "Rapid Fire", "Energy Shield", "Toughness", "Lightweight",
	"Fast Hands", "Extra Luck", "Magnet", "Flak Jacket", "Wild Card",
	"Last Stand", "Sudden Death", "Bad Luck", "Slow Hands", "Sluggish",
	"Weakness", "Deprivation", "Heavy Trigger"
];

/// @function lookup_name(_names, _index)
/// @description Returns _names[_index], or "???" if the index is out of range.
function lookup_name(_names, _index){
	if(_index >= 0 && _index < array_length(_names)){
		return _names[_index];
	}
	return "???";
}

/// @function get_match_info()
/// @description Returns a struct with the text shown on the match summary screens:
/// mapText, matchText, modifierText, modifierText2 and featureText.
/// Also makes sure global.selectedMapSprite is valid (tutorial and sandbox rooms use the Arcade entry).
function get_match_info(){
	//Tutorial and sandbox rooms (and a missing selection) use the Arcade entry (index 19)
	var _special = (room == rm_Tutorial_Level || room == rm_Mission0);
	if(!variable_global_exists("selectedMapSprite") || _special){
		global.selectedMapSprite = 19;
	}

	//Map name (the tutorial and sandbox rooms have their own names)
	var _mapText = lookup_name(global.MapNames, global.selectedMapSprite);
	if(room == rm_Tutorial_Level){
		_mapText = "Tutorial Level";
	}
	if(room == rm_Mission0){
		_mapText = "Test_Level";
	}

	//Map features (none in the tutorial and sandbox rooms, "Disabled" if map features are turned off)
	var _featureText;
	if(global.gimmickIndex == 1){
		_featureText = "Disabled";
	}else{
		_featureText = lookup_name(global.MapFeatureNames, global.selectedMapSprite);
	}
	if(_special){
		_featureText = "N/A";
	}

	return {
		mapText : _mapText,
		matchText : lookup_name(global.PresetNames, global.matchPresetIndex),
		modifierText : lookup_name(global.PerkNames, global.perkIndex),
		modifierText2 : lookup_name(global.PerkNames, global.perkIndex2),
		featureText : _featureText
	};
}

/// @function get_survival_time_text()
/// @description Returns how long the player survived as "hh:mm:ss" (capped at 99:59:59, with a "+" if over).
function get_survival_time_text(){
	var _secondsTotal;
	if(instance_exists(oPlayer)){
		_secondsTotal = floor(oPlayer.survivalSteps / room_speed);
	}else{
		_secondsTotal = global.playerSurvivalTime;//backup if the player is gone
	}

	//Cap at 99:59:59 (in seconds)
	var _maxSeconds = (99 * 3600) + (59 * 60) + 59;
	var _plus = false;
	if(_secondsTotal > _maxSeconds){
		_secondsTotal = _maxSeconds;
		_plus = true;
	}

	var _hours = floor(_secondsTotal / 3600);
	var _minutes = floor((_secondsTotal mod 3600) / 60);
	var _seconds = _secondsTotal mod 60;

	//Add leading zeros manually
	var _timeText = ((_hours < 10) ? "0" : "") + string(_hours) + ":"
		+ ((_minutes < 10) ? "0" : "") + string(_minutes) + ":"
		+ ((_seconds < 10) ? "0" : "") + string(_seconds);

	if(_plus){
		_timeText += "+";
	}
	return _timeText;
}