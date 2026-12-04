///oShellAmmo2 Create Event
/*This object represents shell ammo that never expires. It is used in the tutorial.*/
//This event is responsible for making the pickup permanent.

event_inherited();//Inherit the parent event (ammo amount, weapons it fits, depth and lifetime variables).

lifetime = infinity;//Never expires: the lifetime timer in the inherited Step can never reach this, so there is no fade, flicker or poof.