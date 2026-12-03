///oApexEnemyParent Create Event
/*This object represents an Evolved enemy parent.*/
//This event is responsible for creating the enemy parent.
event_inherited();//Inherit the parent event.
//get_damage_create(25);//Set health to 25.
maxHp = 25;//Used instead of get_damage_create() to fix data structure leak.
hp = 25;//Only the player and enemy parent should call get_damage_create().
damage = 12;//Set damage to 12.