// @function scr_HandleWallbuy(_cost, _ammoAdd, _baseWeapon, _hardcoreWeapon, _ultraWeapon, _createObj)
/// @description Handles buying a weapon, or ammo for it if the player already owns it, while the player is at a wall buy.
/// @param {Real} _cost Points to buy the weapon (*an ammo refill costs half)
/// @param {Real} _ammoAdd Reserve ammo added by a refill
/// @param {Struct} _baseWeapon The normal weapon (global.WeaponList.<weapon>)
/// @param {Struct} _hardcoreWeapon The MK.II weapon (global.WeaponList.h<weapon>)
/// @param {Struct} _ultraWeapon The MK.III weapon (global.WeaponList.u<weapon>)
/// @param {Asset.GMObject} _createObj The weapon object created for the player (oShotgun, oRaygun, etc.)
function scr_HandleWallbuy(_cost, _ammoAdd, _baseWeapon,  _hardcoreWeapon, _ultraWeapon, _createObj){
	//Only interact when in range and the textbox exists
	if(distance_to_object(oPlayer) < 32 && instance_exists(oTextbox)){
		if(keyboard_check_pressed(vk_space) xor ((global.controllerMode == 1) && gamepad_button_check_pressed(0, gp_face3))){
			//Find the slot of any variant of this weapon the player already owns (-1 if none)
			var _slot = -1;

			for(var i = 0; i < array_length(global.PlayerWeapons); i++){
				var _w = global.PlayerWeapons[i];
				
				if(_w == _baseWeapon || _w == _hardcoreWeapon || _w == _ultraWeapon){
					_slot = i;
					break;
				}
			}
			
			//A new weapon costs the full price, an ammo refill costs half
			var _price = (_slot == -1) ? _cost : ceil(_cost * 0.5);

			if(oHUD.playerScore >= _price){
				oHUD.playerScore -= _price;
				oSFX.buySnd = true;
				
				if(_slot == -1){
					instance_create_depth(oPlayer.x, oPlayer.y, -y, _createObj);//Give the weapon
				}else{
					global.PlayerReserve[_slot] += _ammoAdd;//Top up the reserve ammo
				}
			}else{
				oSFX.brokeSnd = true;
			}
			//Close the prompt
			instance_destroy(oTextbox);
		}
	}
}