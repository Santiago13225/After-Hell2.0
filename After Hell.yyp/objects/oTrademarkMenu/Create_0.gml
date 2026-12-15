///Trademark Menu Create Event
/*This is the trademark and copyright notice shown when the game starts.*/
//This event is responsible for creating the game's fonts, setting the notice text and setting up the match defaults.

//Fonts (*global; the rest of the game uses these, so this object has to run first)
global.fontTM = font_add_sprite(sTMFont, 32, true, 1);
global.fontController = font_add_sprite(sControllerFont, 32, true, 1);

op_border = 8;

noticeText = "Trademark and Copyright Notice\n" +
"All trademarks and trade names mentioned in this game are the property of their respective \n" +
"owners. Red Shift Studios, the Red Shift Studios logo, and all related names, logos, and \n" +
"distinctive brand features are trademarks of Red Shift Studios.\n\n" +
"This game and all of its content, including but not limited to graphics, audio, and gameplay \n" +
"mechanics, are protected by copyright law. Unauthorized reproduction, distribution, or \n" +
"modification of this game is strictly prohibited and may result in legal action.\n\n" +
"Copyright @ 2026 Red Shift Studios. All rights reserved.\n\n";

promptText = "";//The last line, set in Step for keyboard or controller
sfxReady = false;//True once the sound effects audio group has loaded

//Only initialize if not already set
if(!variable_global_exists("matchPresetIndex")){
    global.matchPresetIndex = 0;
}
/*if(!variable_global_exists("matchPresets")){
    global.matchPresets = get_match_presets();//This must match your script name
}*/