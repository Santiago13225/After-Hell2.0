///oHeavyAmmo Create Event
/*This object represents heavy ammo.*/
//This event is responsible for setting the ammo amount and the weapons it fits.

event_inherited();//Inherit the parent event (depth, lifetime and fade variables).

ammoAdd = 50;//Amount of reserve ammo it gives.
ammoWeapons = [global.WeaponList.lmg, global.WeaponList.hlmg, global.WeaponList.ulmg];