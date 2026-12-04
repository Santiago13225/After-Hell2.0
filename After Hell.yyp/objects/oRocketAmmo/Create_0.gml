///oRocketAmmo Create Event
/*This object represents rocket ammo.*/
//This event is responsible for setting the ammo amount and the weapons it fits.

event_inherited();//Inherit the parent event (depth, lifetime and fade variables).

ammoAdd = 1;//Amount of reserve ammo it gives.
ammoWeapons = [global.WeaponList.bazooka, global.WeaponList.hbazooka, global.WeaponList.ubazooka];