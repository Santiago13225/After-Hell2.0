///oHardcoreRocket Create Event
/*This object represents the hardcore rocket object.*/
//This event is responsible for setting some variables for the hardcore rocket object.

event_inherited();//Inherit the parent event.

hitVFX = false;
dirFix = true;
enemyDestroy = true;
spd = 7;
explosionObj = oHardcoreExplosion;//Bigger, harder-hitting explosion than the normal rocket's
explosionScale = 1.25;