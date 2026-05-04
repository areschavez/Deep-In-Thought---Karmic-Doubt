if (instance_exists(obj_belle))
{
	global.player_equiped = ITEM.BOW;
	global.player_item_unlocked[ITEM.BOW] = true;
	global.player_item_unlocked[ITEM.BOMB] = true;
	global.player_item_unlocked[ITEM.HOOK] = true;
	global.player_item_unlocked[ITEM.LIFE_JAR] = true;
	global.does_player_have_items = true;
	global.player_ammo[ITEM.BOMB] = 5;
	global.player_ammo[ITEM.BOW] = 15;
	global.player_ammo[ITEM.LIFE_JAR] = 5;
}