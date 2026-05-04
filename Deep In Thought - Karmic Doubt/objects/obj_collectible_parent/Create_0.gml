event_inherited();

flash = .5;
fragment_speed = 0;
bounce = 0;

fragment_friction = 0;
collision_map = layer_tilemap_get_id(layer_get_id("Collision"));


if (collect_script == CollectAmmo) && (!global.player_item_unlocked[collect_script_arguments[0]])
{
	instance_destroy();
}