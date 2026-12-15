///oInitSettings Create Event
/*This object sets up the game's HUD font and the dialogue flag at the start of the game.*/
//This event is responsible for creating the HUD font from a sprite and setting the starting dialogue state.

//Create the HUD font from a sprite: 32 is the first character in the sprite (the space character),
//true makes it a proportional font, and 1 is the pixel gap between letters
global.fontHUD = font_add_sprite(sHUDFont, 32, true, 1);//Set the global fontHUD to the created sprite.
global.font_main = global.fontHUD;//The menus use the same font as the HUD

//No dialogue is open at the start of the game
global.dialog_active = false;//Init at beginning of game
//The font is used for the heads-up display (HUD) to display scores, messages, etc.
//The font size is set to 32 pixels.
//The font is anti-aliased (true) for smoother text rendering.
//The depth is set to 1 to ensure it's drawn above other objects.

//What screen shake starts on (*changed in the Settings menu)
global.screenShake = true;