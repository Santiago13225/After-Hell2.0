///oEffectDelayedShot Alarm 0 Event
//The warning is over: create the lightning strike where the indicator is.

//instance_create_layer(x, y, layer, oLightningStrike);
my_strike = instance_create_depth(x, y, -bbox_top, oLightningStrike);
strike_created = true;
//instance_destroy();