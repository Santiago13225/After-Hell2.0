///oWeaponPickupParent Create Event
/*This object represents the parent of all weapon pickups (oShotgun, oRaygun and so on).*/
//This event is responsible for the depth and the pickup sprite. Each weapon sets weaponData and ammoAdd, then calls event_inherited().

depth = -y;

weaponData = global.WeaponList[$ weaponType];//The base weapon this pickup gives
sprite_index = weaponData.pickupSprite;//weaponData is set by the child before it calls event_inherited()

//Every version of this weapon: the player may already own the MK.II or MK.III one
weaponVariants = [weaponData, global.WeaponList[$ "h" + weaponType], global.WeaponList[$ "u" + weaponType]];

//Floating
//floatDir = 0;
//floatSpd = 6;