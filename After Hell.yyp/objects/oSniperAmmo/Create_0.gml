///oSniperAmmo Create Event
/*This object represents sniper ammo.*/
//This event is responsible for setting the ammo amount and the weapons it fits.

event_inherited();//Inherit the parent event (depth, lifetime and fade variables).

ammoAdd = 5;//Amount of reserve ammo it gives.
ammoWeapons = [global.WeaponList.sniper, global.WeaponList.hsniper, global.WeaponList.usniper];