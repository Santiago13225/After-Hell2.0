///oColdCellAmmo Create Event
/*This object represents cold cell ammo.*/
//This event is responsible for setting the ammo amount and the weapons it fits.

event_inherited();//Inherit the parent event (depth, lifetime and fade variables).

ammoAdd = 20;//Amount of reserve ammo it gives.
ammoWeapons = [global.WeaponList.raygun, global.WeaponList.hraygun, global.WeaponList.uraygun];