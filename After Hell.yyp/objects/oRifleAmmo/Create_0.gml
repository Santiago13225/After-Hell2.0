///oRifleAmmo Create Event
/*This object represents rifle ammo.*/
//This event is responsible for setting the ammo amount and the weapons it fits.

event_inherited();//Inherit the parent event (depth, lifetime and fade variables).

ammoAdd = 30;//Amount of reserve ammo it gives.
ammoWeapons = [global.WeaponList.assault, global.WeaponList.hassault, global.WeaponList.uassault];