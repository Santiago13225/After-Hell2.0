event_inherited();

if(global.gimmickIndex == 1){
	instance_destroy();
	exit;
}

damage = 5;//damage per hit; all toxic spills share one damage timer (damageGroup), so they act as one
damageGroup = "toxicSpill";//Spills with the same group name hurt the player as one source
depth = -bbox_top;