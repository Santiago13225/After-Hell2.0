///oLightAmmo Create Event
/*This object represents light ammo.*/
//This event is responsible for setting the ammo amount and the weapons it fits.

event_inherited();//Inherit the parent event (depth, lifetime and fade variables).

ammoAdd = 30;//Amount of reserve ammo it gives.
ammoWeapons = [global.WeaponList.smg, global.WeaponList.hsmg, global.WeaponList.usmg];