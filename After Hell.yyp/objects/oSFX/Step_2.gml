///oSFX End Step Event
/*This object plays all sound effects.*/
//This event is responsible for playing the requested sounds and updating the looping sounds.

//Pickup sound - Call:oSFX.pickupSnd = true;

//One-shot sounds: play every sound whose flag was set this step, then reset the flag
for(var i = 0; i < array_length(sfxList); i++){
	var _sfx = sfxList[i];
	if(variable_instance_get(id, _sfx[0])){
		audio_play_sound(_sfx[1], _sfx[2], false);
		variable_instance_set(id, _sfx[0], false);
	}
}
//audio_sound_gain(_snd, _sfxVol, 1000);//1000 takes 1000 ms (*1 sec) to bring the sound vol from m0 to _sfxVol

//Looping sounds
//House (*example loop)
if(houseSndLoop == true && !audio_is_playing(houseSndLoopInst)){//Turn sound effect on and store the instance of the sound
	houseSndLoopInst = audio_play_sound(sndHouseTheme1, 8, true);
}
if(houseSndLoop == false && audio_is_playing(houseSndLoopInst)){//Turn sound effect off
	audio_stop_sound(houseSndLoopInst);
}
houseSndLoop = false;
//oSFX.houseSndloop = true;

//See 34:36 of sound video on YouTube!

//Island
if(beachSndLoop == true){//Start the loop and turn up the volume
	if(!audio_is_playing(beachSndLoopInst)){//Play the sound
		beachSndLoopInst = audio_play_sound(sndWind, 6, true);
	}
	beachSndLoopVol = min(beachSndLoopVol + beachSndLoopVolSpd, 1);//Raise the volume
}else{//Fade out and turn off
	beachSndLoopVol = max(beachSndLoopVol - beachSndLoopVolSpd, 0);//Lower the volume
	if(beachSndLoopVol <= 0){//Stop the sound if the gain is 0
		audio_stop_sound(beachSndLoopInst);
	}
}
if(audio_is_playing(beachSndLoopInst)){//Set the volume
	audio_sound_gain(beachSndLoopInst, beachSndLoopVol, 0);
}
beachSndLoop = false;//Reset (*must be set again next step to keep playing)

//Temple
if(templeSndLoop == true){//Start the loop and turn up the volume
	if(!audio_is_playing(templeSndLoopInst)){//Play the sound
		templeSndLoopInst = audio_play_sound(sndTempleAmbience, 6, true);
	}
	templeSndLoopVol = min(templeSndLoopVol + templeSndLoopVolSpd, 1);//Raise the volume
}else{//Fade out and turn off
	templeSndLoopVol = max(templeSndLoopVol - templeSndLoopVolSpd, 0);//Lower the volume
	if(templeSndLoopVol <= 0){//Stop the sound if the gain is 0
		audio_stop_sound(templeSndLoopInst);
	}
}
if(audio_is_playing(templeSndLoopInst)){//Set the volume
	audio_sound_gain(templeSndLoopInst, templeSndLoopVol, 0);
}
templeSndLoop = false;//Reset (*must be set again next step to keep playing)

//Casino
if(casinoSndLoop == true){//Start the loop and turn up the volume
	if(!audio_is_playing(casinoSndLoopInst)){//Play the sound
		casinoSndLoopInst = audio_play_sound(sndSlotMachine, 6, true);
	}
	casinoSndLoopVol = min(casinoSndLoopVol + casinoSndLoopVolSpd, 1);//Raise the volume
}else{//Fade out and turn off
	casinoSndLoopVol = max(casinoSndLoopVol - casinoSndLoopVolSpd, 0);//Lower the volume
	if(casinoSndLoopVol <= 0){//Stop the sound if the gain is 0
		audio_stop_sound(casinoSndLoopInst);
	}
}
if(audio_is_playing(casinoSndLoopInst)){//Set the volume
	audio_sound_gain(casinoSndLoopInst, casinoSndLoopVol, 0);
}
casinoSndLoop = false;//Reset (*must be set again next step to keep playing)
	
//Water Burst
if(waterBurstSndLoop == true){//Start the loop and turn up the volume
	if(!audio_is_playing(waterBurstSndLoopInst)){//Play the sound
		waterBurstSndLoopInst = audio_play_sound(sndWaterBurst, 12, true);
	}
	waterBurstSndLoopVol = min(waterBurstSndLoopVol + waterBurstSndLoopVolSpd, 1);//Raise the volume
}else{//Fade out and turn off
	waterBurstSndLoopVol = max(waterBurstSndLoopVol - waterBurstSndLoopVolSpd, 0);//Lower the volume
	if(waterBurstSndLoopVol <= 0){//Stop the sound if the gain is 0
		audio_stop_sound(waterBurstSndLoopInst);
	}
}
if(audio_is_playing(waterBurstSndLoopInst)){//Set the volume
	audio_sound_gain(waterBurstSndLoopInst, waterBurstSndLoopVol, 0);
}
waterBurstSndLoop = false;//Reset (*must be set again next step to keep playing)