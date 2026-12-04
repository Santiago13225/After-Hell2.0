///oShellAmmo Create Event
/*This object represents shell ammo.*/
//This event is responsible for setting the ammo amount and the weapons it fits.

event_inherited();//Inherit the parent event (depth, lifetime and fade variables).

ammoAdd = 8;//Amount of reserve ammo it gives.
ammoWeapons = [global.WeaponList.shotgun, global.WeaponList.hshotgun, global.WeaponList.ushotgun];