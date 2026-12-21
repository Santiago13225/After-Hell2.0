///oAssault Create Event
/*This object represents the assault pickup.*/
//This event is responsible for saying which weapon this pickup gives and how much ammo comes with it.

//weaponData = global.WeaponList.assault;//Which weapon this pickup gives
weaponType = "assault";//Key in global.WeaponList(*the MK.II and MK.III versions are looked up from it)
ammoAdd = 120;//Reserve ammo it gives
event_inherited();//The parent sets the depth, sprite and weapon variants from weaponType