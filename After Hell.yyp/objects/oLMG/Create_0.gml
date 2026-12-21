///oLMG Create Event
/*This object represents the LMG pickup.*/
//This event is responsible for saying which weapon this pickup gives and how much ammo comes with it.

//weaponData = global.WeaponList.lmg;//Which weapon this pickup gives
weaponType = "lmg";//Key in global.WeaponList(*the MK.II and MK.III versions are looked up from it)
ammoAdd = 200;//Reserve ammo it gives
event_inherited();//The parent sets the depth, sprite and weapon variants from weaponType