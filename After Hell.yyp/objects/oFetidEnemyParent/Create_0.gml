///oFetidEnemyParent Create Event
/*This object represents an Fetid enemy parent.*/
//This event is responsible for creating the enemy parent.
event_inherited();//Inherit the parent event.
//get_damage_create(15);//Set health to 15.
maxHp = 15;//Used instead of get_damage_create() to fix data structure leak.
hp = 15;//Only the player and enemy parent should call get_damage_create().
damage = 4;//Set damage to 4.