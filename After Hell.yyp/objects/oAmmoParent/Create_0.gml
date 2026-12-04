///oAmmoParent Create Event
/*This object represents the parent of all ammo pickups.*/
//This event is responsible for setting the lifetime variables shared by every ammo pickup. Each ammo type sets ammoAdd and ammoWeapons.

depth = -y;//Set the depth from the y position.

//Floating
//floatDir = 0;
//floatSpd = 6;

ammoAdd = 0;//Amount of reserve ammo it gives (set by each ammo type).
ammoWeapons = [];//Weapons this ammo fits (set by each ammo type).

lifetime = 60 * 25;//25 seconds before it disappears.
timer = 0;//Counts steps since the pickup was created.
fade_start_time = 60 * 5;//The last 5 seconds are spent fading out.
destroy = false;//Set to true when the lifetime ends.