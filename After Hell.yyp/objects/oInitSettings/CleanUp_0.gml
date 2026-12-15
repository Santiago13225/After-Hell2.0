///oInitSettings Clean Up Event
/*This object sets up the game's HUD font and the dialogue flag at the start of the game.*/
//This event is responsible for deleting the HUD font created in the Create event.
//This object needs to stay alive for the whole game, because the HUD and other objects use the font.

font_delete(global.fontHUD);//Delete the HUD font to free up memory.
//This code deletes the HUD font, which was added to the game in the Create Event.
//It's important to clean up resources when they are no longer needed to prevent memory leaks.