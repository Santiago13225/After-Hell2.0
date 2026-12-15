///oMainMenu Create Event
/*This object represents the main (title) menu.*/
//This event is responsible for setting the menu pages, the selectable lists (*modes, map features, modifiers) and the input timers.

/*Menu pages (menu_level):
	0 = Title, 2 = Survival Mode (mode and map features), 3 = Modifiers, 6 = Settings, 7 = Extras
	(1, 4 and 5 are unused)*/
	
draw_set_font(global.font_main);//The text widths measured below use this font//??????????????????

//Make sure every perk flag exists and starts off
reset_perks();

//Input repeat timers (*hold a direction to keep scrolling)
kb_stick_delay = 0;
kb_stick_held = false;
dpad_delay = 0;
dpad_held = false;
stick_delay = 0;
stick_held = false;

//Arrow animations (*1 right after a press, fades to 0). The second pair is for the second row.
arrowLeftAnim = 0;
arrowRightAnim = 0;
arrowLeftAnim2 = 0;
arrowRightAnim2 = 0;

op_border = 8;
op_space = 16;

pos = 0;
menu_level = 0;
prev_menu_level = 0;//Used to detect coming back to the title page
op_length = 0;

//Selections: start from the globals if they exist (*so coming back from the carousel keeps them)
preset_index = variable_global_exists("matchPresetIndex") ? global.matchPresetIndex : 0;
gimmick_index = variable_global_exists("gimmickIndex") ? global.gimmickIndex : 0;
perk_index = variable_global_exists("perkIndex") ? global.perkIndex : 0;
perk_index2 = variable_global_exists("perkIndex2") ? global.perkIndex2 : 0;

//Names (*the same lists the match screens and the carousel use)
preset_names = global.PresetNames;
gimmick_names = ["Enabled", "Disabled"];
perk_names = global.PerkNames;

//Descriptions shown under the menu
preset_descriptions = [
	"No adjustments made. All enemies spawn as normal.",//0
	"Weaker enemies removed. No skeletons and zombies will spawn.",//1
	"No skeletons, zombies, and wraiths will spawn.",//2
	"Only elite enemies spawn.",//3
	"Only demons spawn.",//4
	"Only wraiths spawn.",//5
	"Only enemies that deal extra damage spawn.",//6
	"Only projectile-shooting enemies spawn.",//7
	"Only necromancers spawn.",//8
	"Only dogs spawn.",//9
	"Only fast enemies spawn.",//10
	"Only zombies spawn.",//11
	"Only skeletons spawn.",//12
	"Only basic skeletons spawn.",//13
	"No wraiths, demons, and elites will spawn.",//14
	"Stronger enemies removed. No demons and elites will spawn."//15
];

gimmick_descriptions = [
	"Enabled. All maps include their unique features during gameplay.",//0
	"Disabled. All unique map features are removed during gameplay."//1
];

perk_descriptions = [
	"No modifiers applied.",//0
	"Applies a 25% fire rate boost to all weapons.",//1
	"Gives the player a second health bar that can regenerate over time.",//2
	"Doubles player health and boosts medkit healing effects.",//3
	"Increases player movement speed by 25%.",//4
	"Increases player reload speed by 25%.",//5
	"Improves enemy loot drops.",//6
	"Lets the player attract loot drops from a larger radius.",//7
	"Gives the player complete immunity to explosive damage.",//8
	"Gives the player all beneficial modifiers.",//9
	"Gives the player all detrimental modifiers.",//10
	"Player HP set to 1. One hit and it's game over.",//11
	"No loot drops from enemies.",//12
	"Reduces player reload speed by 25%.",//13
	"Reduces player movement speed by 25%.",//14
	"Halves player health and weakens medkit healing effects.",//15
	"Disables medkits. No health regeneration allowed.",//16
	"Applies a 25% fire rate reduction to all weapons."//17
];

//perk incompatibility list (*index corresponds to perk_names)
//each element is an array of perk indices that cannot be selected together with this perk
perk_incompatibility = [
	[],															//0 - None
	[17, 9, 10],												//1 - Rapid Fire, incompatible with Heavy Trigger(*17), Wild Card(*9), Last Stand(*10)
	[9],														//2 - Energy Shield, incompatible with Wild Card(*9)
	[15, 11, 9, 10],											//3 - Toughness, incompatible with Weakness(*15), Sudden Death(*11), Wild Card(*9), Last Stand(*10)
	[14, 9, 10],												//4 - Lightweight, incompatible with Sluggish(*14), Wild Card(*9), Last Stand(*10)
	[13, 9, 10],												//5 - Fast Hands, incompatible with Slow Hands(*13), Wild Card(*9), Last Stand(*10)
	[12, 9, 10],												//6 - Extra Luck, incompatible with Bad Luck(*12), Wild Card(*9), Last Stand(*10)
	[12, 9, 10],												//7 - Magnet, incompatible with Bad Luck(*12), Wild Card(*9), Last Stand(*10)
	[9],														//8 - Flak Jacket, incompatible with Wild Card(*9)
	[1, 2, 3, 4, 5, 6, 7, 8, 10, 11, 12, 13, 14, 15, 16, 17],	//9 - Wild Card, incompatible with Rapid Fire(*1), Energy Shield(*2), Toughness(*3), Lightweight(*4), Fast Hands(*5), Extra Luck(*6), Magnet(*7), Flak Jacket(*8), Last Stand(*10), Sudden Death(*11), Bad Luck(*12), Slow Hands(*13), Sluggish(*14), Weakness(*15), Deprivation(*16), Heavy Trigger(*17)
	[1, 3, 4, 5, 6, 7, 9, 11, 12, 13, 14, 15, 16, 17],			//10 - Last Stand, incompatible with Rapid Fire(*1), Toughness(*3), Lightweight(*4), Fast Hands(*5), Extra Luck(*6), Magnet(*7), Wild Card(*9), Sudden Death(*11), Bad Luck(*12), Slow Hands(*13), Sluggish(*14), Weakness(*15), Deprivation(*16), Heavy Trigger(*17)
	[3, 9, 10, 15, 16],											//11 - Sudden Death, incompatible with Toughness(*3), Wild Card(*9), Last Stand(*10), Weakness(*15), Deprivation(*16)
	[6, 7, 9, 10],												//12 - Bad Luck, incompatible with Extra Luck(*6), Magnet(*7), Wild Card(*9), Last Stand(*10)
	[5, 9, 10],													//13 - Slow Hands, incompatible with Fast Hands(*5), Wild Card(*9), Last Stand(*10)
	[4, 9, 10],													//14 - Sluggish, incompatible with Lightweight(*4), Wild Card(*9), Last Stand(*10)
	[3, 9, 10, 11],												//15 - Weakness, incompatible with Toughness(*3), Wild Card(*9), Last Stand(*10), Sudden Death(*11)
	[9, 10, 11],												//16 - Deprivation, incompatible with Wild Card(*9), Last Stand(*10), Sudden Death(*11)
	[1, 9, 10]													//17 - Heavy Trigger, incompatible with Rapid Fire(*1), Wild Card(*9), Last Stand(*10)
];

//Extras page: [name, link]
extras = [
	["CentillionEons", "https://youtube.com/@centillioneons4223?si=NdM79kEtwOOrm_ma"],
	["Discord", "https://discord.gg/M7KNv2xtGq"],
	["Peyton Burnham", "https://youtube.com/@peytonburnham4316?si=p9hPxJ4nZXdwINIe"],
	["Vorpal Lance Music", "https://youtube.com/@VorpalLanceMusic?si=eE-hTWMeYtK5lDDr"],
	["Chris Jay", "https://soundbetter.com/profiles/386761-chris-jay"]
];

//Title Menu
option[0, 0] = "Tutorial";
option[0, 1] = "Survival Mode";
option[0, 2] = "Extras";
option[0, 3] = "Settings";
option[0, 4] = "Reset Game";

//Story Mode Menu
/*option[1, 0] = "Mission 0: Tutorial";
option[1, 1] = "Test Mission 1: The Outbreak's Origins (*Not Canon)";
option[1, 2] = "Test Mission 2: Unveiling the Truth (*Not Canon)";
option[1, 3] = "Back";*/

//Survival Mode settings page (*the first two rows are filled in by refreshText)
option[2, 0] = "";
option[2, 1] = "";
option[2, 2] = "Next Page";
option[2, 3] = "Back";

//Modifier page (*the first two rows are filled in by refreshText)
option[3, 0] = "";
option[3, 1] = "";
option[3, 2] = "Next Page";
option[3, 3] = "Back";

/*
//Page 3
option[4, 0] = "Museum";
option[4, 1] = "Water Station";
option[4, 2] = "City Block";
option[4, 3] = "The Yard";
option[4, 4] = "Next Page";
option[4, 5] = "Previous Page";
option[4, 6] = "Back";

//Page 4
option[5, 0] = "Test_Level";
option[5, 1] = "Previous Page";
option[5, 2] = "Back";*/

//Settings page (*the first four rows are filled in by refreshText)
option[6, 0] = "";
option[6, 1] = "";
option[6, 2] = "";
option[6, 3] = "";
option[6, 4] = "Back";

//Extras page
for(var i = 0; i < array_length(extras); i++){
	option[7, i] = extras[i][0];
}
option[7, array_length(extras)] = "Back";

//Sets the text of every row that shows a value that can change
refreshText = function(){
	//Survival Mode page
	option[2, 0] = "  Mode: " + preset_names[preset_index] + "  ";
	option[2, 1] = "  Map Features: " + gimmick_names[gimmick_index] + "  ";
	
	//Modifier page
	option[3, 0] = "  Mod 1: " + perk_names[perk_index] + "  ";
	option[3, 1] = "  Mod 2: " + perk_names[perk_index2] + "  ";
	
	//Settings page
	option[6, 0] = "Music Volume: " + string_format(global.musicvolume * 100, 2, 0) + "%";
	option[6, 1] = "Sfx Volume: " + string_format(global.sfxvolume * 100, 2, 0) + "%";
	option[6, 2] = (global.controllerMode == 0) ? "Input: Keyboard and Mouse" : "Input: Controller";
	option[6, 3] = (global.screenShake == true) ? "Screen Shake: On" : "Screen Shake: Off";
};

//Puts the mode, map features and both modifiers back to the defaults
resetSelections = function(){
	global.matchPresetIndex = 0;
	preset_index = 0;
	global.gimmickIndex = 0;
	gimmick_index = 0;
	global.perkIndex = 0;
	perk_index = 0;
	global.perkIndex2 = 0;
	perk_index2 = 0;
};

//Finds the longest version of a row that changes, so the menu doesn't resize as the text changes
find_longest = function(_prefix, _names, _suffix){
	var _longest = "";
	
	for(var i = 0; i < array_length(_names); i++){
		var _text = _prefix + _names[i] + _suffix;
		
		if(string_width(_text) > string_width(_longest)){
			_longest = _text;
		}
	}
	
	return _longest;
};

preset_longest_text = find_longest("   Mode: ", preset_names, "   ");
perk_longest_text = find_longest("  Mod 2: ", perk_names, "  ");
control_longest_text = find_longest("Input: ", ["Keyboard and Mouse", "Controller"], "");

refreshText();