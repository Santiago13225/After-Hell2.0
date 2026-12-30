///oPlayer Create Event
/*This object represents the player.*/
//This event is responsible for setting the player's health, movement, sprites and weapons, and the tables and helper functions used by the Step event.

//Reloading
reloadTimer = 0;//Steps left in the current reload
reloadDuration = 1;//Steps the current reload takes (*with modifiers), used by the reload bar
isReloading = false;

//pause_lock_timer = room_speed * 5;//5 seconds in frames

//The sandbox room gives the player a huge amount of points to buy things
if(room == rm_Mission0){
	oHUD.playerScore = 10000000;
}

//Health (*some modifiers change the starting health)
if(global.juggernaut){
	get_damage_create(200, true);//Sets player to 200 hp.
}else if(global.instakill){
	get_damage_create(1, true);
}else if(global.weakness){
	get_damage_create(50, true);
}else{
	get_damage_create(100, true);//Sets player to 100 hp.
}

//Health regeneration(*only up to half of the base maximum health)
hpRegenDelay = 3 * 60;//Steps without taking damage before health starts coming back (*3 seconds)
hpRegenTimer = 0;//Counts down after every hit
hpRegenInterval = 1;//Steps between each point of health regained (*1 per step, the same rate as the energy shield)
hpRegenTick = 0;//Counts up to hpRegenInterval
hpRegenLimit = maxHp / 2;//Regeneration stops here. Medkits are needed to go higher.

hitFlashTimer = 0;//Steps left of the brief flash after taking damage
lowHealth = false;

//Movement
moveDir = 0;
moveSpd = 2;
xspd = 0;
yspd = 0;
//windForceX = 0;
//windForceY = 0;

//Sprite control
centerYOffset = -5;
centerY = y + centerYOffset;//The player's center (*updated in step event)

weaponOffsetDist = 4;
aimDir = 0;

face = 3;//0 right, 1 up, 2 left, 3 down
sprite[0] = sPlayerRight;
sprite[1] = sPlayerUp;
sprite[2] = sPlayerLeft;
sprite[3] = sPlayerDown;
mask_index = sprite[3];//The collision mask doesn't change with the direction the player faces

//Weapons
shootTimer = 0;

//The player always starts with the pistol (*unlimited reserve ammo)
if(!array_contains(global.PlayerWeapons, global.WeaponList.pistol)){
	array_push(global.PlayerWeapons, global.WeaponList.pistol);//Add the pistol to global.PlayerWeapons
	array_push(global.PlayerMag, global.WeaponList.pistol.magSize);//full mag
	array_push(global.PlayerReserve, -1);//-1 means unlimited reserve
}

selectedWeapon = 0;
weapon = global.PlayerWeapons[selectedWeapon];

//Weapon types (*the keys in global.WeaponList; the hardcore version is "h" + type and the ultra version is "u" + type)
weaponTypes = ["pistol", "raygun", "shotgun", "sniper", "assault", "smg", "lmg", "bazooka"];

//Weapon wall buys: the weapon type, the pad, the weapon object it creates, the cost, and the reserve ammo a refill or upgrade adds
weaponShop = [
	{type: "shotgun", pad: oShotgunBuyPad, pickup: oShotgun, cost: 500, ammo: 32},
	{type: "raygun", pad: oRaygunBuyPad, pickup: oRaygun, cost: 5000, ammo: 60},
	{type: "sniper", pad: oSniperBuyPad, pickup: oSniper, cost: 1500, ammo: 20},
	{type: "assault", pad: oAssaultBuyPad, pickup: oAssault, cost: 1500, ammo: 120},
	{type: "bazooka", pad: oBazookaBuyPad, pickup: oBazooka, cost: 6000, ammo: 9},
	{type: "smg", pad: oSMGBuyPad, pickup: oSMG, cost: 1300, ammo: 150},
	{type: "lmg", pad: oLMGBuyPad, pickup: oLMG, cost: 2500, ammo: 200}
];

//Radio music blocks: the block and the two songs it switches between
musicBlocks = [
	{block: oMusicBlockHouse, songA: sndHouseTheme1, songB: sndHouseTheme2},
	{block: oMusicBlockFacility, songA: sndFacilityTheme1, songB: sndFacilityTheme2},
	{block: oMusicBlockTemple, songA: sndTempleTheme1, songB: sndTempleTheme2},
	{block: oMusicBlockOverlook, songA: sndOverlookTheme1, songB: sndOverlookTheme2},
	{block: oMusicBlockTestLevel, songA: sndTestLevelTheme1, songB: sndTestLevelTheme2}
];

//Everything the player can interact with (*the prompt closes when the player is away from all of them)
interactObjects = [
	oShotgunBuyPad, oRaygunBuyPad, oSniperBuyPad, oAssaultBuyPad, oBazookaBuyPad, oSMGBuyPad, oLMGBuyPad,
	oMedkitBuyPad, oDebris, oSlotBuyPad, oScratchcardBuyPad, oArmoryAugmentor,
	oMusicBlockHouse, oMusicBlockFacility, oMusicBlockTemple, oMusicBlockOverlook, oMusicBlockTestLevel
];

//Survival time tracking
survivalSteps = 0;//total steps survived

//player state control
state = 0;
movementState = 0;
slidingState = 1;

//state information
movementControl = true;//Get xspd and yspd from the movement input
animate = true;//Control the actual animation
//autoSpriteControl = true;//Control the sprite swapping

//Starts reloading the current weapon (*modifiers change the reload time)
startReload = function(){
	var _time = weapon.reloadTime;
	
	if(global.reload){
		_time = ceil(_time * 0.75);
	}else if(global.slowreload){
		_time = ceil(_time * 1.25);
	}
	
	isReloading = true;
	reloadTimer = _time;
	reloadDuration = _time;
	audio_play_sound(weapon.reloadSound, 8, false);
};

//Upgrades the selected weapon one tier (*normal to hardcore to ultra), adds its reserve ammo and refills the mag.
//Returns false if it is already the top tier.
upgradeWeapon = function(){
	var _new = undefined;
	var _type = "";
	
	for(var i = 0; i < array_length(weaponTypes); i++){
		var _t = weaponTypes[i];
		if(weapon == global.WeaponList[$ _t]){
			_new = global.WeaponList[$ "h" + _t];
		}else if(weapon == global.WeaponList[$ "h" + _t]){
			_new = global.WeaponList[$ "u" + _t];
		}
		if(_new != undefined){
			_type = _t;
			break;
		}
	}
	if(_new == undefined){
		return false;
	}
	global.PlayerWeapons[selectedWeapon] = _new;
	//Add the reserve ammo for this weapon type (*the pistol isn't in the shop table: its reserve is unlimited)
	for(var i = 0; i < array_length(weaponShop); i++){
		if(weaponShop[i].type == _type){
			//global.PlayerReserve[selectedWeapon] += weaponShop[i].ammo;
			add_reserve(selectedWeapon, weaponShop[i].ammo);//Capped at MAX_RESERVE
			break;//Found this weapon type's ammo, no need to keep looking
		}
	}
	//Fill the new weapon's mag unless a reload is running
	if(!isReloading){
		global.PlayerMag[selectedWeapon] = _new.magSize;
	}
	return true;
};