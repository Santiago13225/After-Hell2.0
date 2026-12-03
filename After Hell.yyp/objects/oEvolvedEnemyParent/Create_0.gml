///oEvolvedEnemyParent Create Event
/*This object represents an Evolved enemy parent.*/
//This event is responsible for creating the enemy parent.
event_inherited();//Inherit the parent event.
//get_damage_create(20);//Set health to 20.
maxHp = 20;//Used instead of get_damage_create() to fix data structure leak.
hp = 20;//Only the player and enemy parent should call get_damage_create().
damage = 8;//Set damage to 8.