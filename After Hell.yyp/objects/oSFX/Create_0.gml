///oSFX Create Event
/*This object plays all sound effects. Other objects request a sound by setting its flag to true,
for example: oSFX.beepSnd = true;
The sound is played once in the End Step event and the flag is reset, so asking for the same sound
several times in one step only plays it once.*/
//This event is responsible for defining the sound effect list and the looping sound variables.

//One-shot sound effects: [flag name, sound, priority]
sfxList = [
	["pickupSnd", sndPickup, 8],
	["clickSnd", sndClick, 4],
	["beepSnd", sndBeep, 4],
	["pistolSnd", sndShot, 8],
	["raygunSnd", sndRGBlast, 8],
	["sniperSnd", sndSniperBlast, 8],
	["shotgunSnd", sndSGBlast, 8],
	["assaultSnd", sndAssault, 8],
	["smgSnd", sndSMG, 8],
	["lmgSnd", sndLMG, 7],
	["bazookaSnd", sndRocket, 8],
	["enemybulletimpactSnd", snd8BitExplosion2, 6],
	["explosionSnd", sndExplosion, 8],
	["earthquakeSnd", sndEarthquake, 8],
	["cockSnd", sndCock, 8],
	["ammoSnd", sndAmmo, 8],
	["fireSnd", sndFire, 6],
	["enemyhitSnd", sndFleshHit, 6],
	["playerhitSnd", sndHit, 10],
	["emptySnd", sndEmpty, 8],
	["moneySnd", sndMoney, 8],
	["reloadSnd", sndReload, 8],
	["splatterSnd", sndSplatter, 8],
	["throwSnd", sndThrow, 6],
	["wrongSnd", sndWrong, 4],
	["buySnd", sndBuy, 10],
	["brokeSnd", sndNoMoney, 10],
	["cantAffordSnd", sndBroke, 10],
	["stopSnd", sndSlotStop, 6],
	["warningSnd", sndWarning, 6],
	["lightningStrikeSnd", sndLightningStrike, 8],
	["smokePuffSnd", sndSmokePuff, 6],
	["trainWarningSnd", sndTrainWarning, 8],
	["trainSnd", sndTrain, 12],
	["waterBurstWarningSnd", sndWaterBurstWarning, 8],
	["waterBurstSnd", sndWaterBurst, 12]
];

//Create a flag (set to false) for every sound in the list
for(var i = 0; i < array_length(sfxList); i++){
	variable_instance_set(id, sfxList[i][0], false);
}

//Looping sound effects. Set the flag to true EVERY step to keep the loop playing;
//the loop fades out when the flag stops being set.
//(Inst = the playing sound instance, Vol = current fade volume 0-1, VolSpd = fade amount per step)
houseSndLoop = false;//Example loop (delete if unused)
houseSndLoopInst = noone;

beachSndLoop = false;
beachSndLoopInst = noone;
beachSndLoopVol = 0;
beachSndLoopVolSpd = 1 / (60 * 3);

templeSndLoop = false;
templeSndLoopInst = noone;
templeSndLoopVol = 0;
templeSndLoopVolSpd = 1 / (60 * 3);

casinoSndLoop = false;
casinoSndLoopInst = noone;
casinoSndLoopVol = 0;
casinoSndLoopVolSpd = 1 / (60 * 3);

waterBurstSndLoop = false;
waterBurstSndLoopInst = noone;
waterBurstSndLoopVol = 0;
waterBurstSndLoopVolSpd = 1 / (60);