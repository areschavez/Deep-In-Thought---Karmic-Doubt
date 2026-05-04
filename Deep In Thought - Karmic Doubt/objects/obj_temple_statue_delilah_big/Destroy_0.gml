if (entity_fragment_count > 0)
{
	fragment_array = array_create(entity_fragment_count,entity_fragment);
	DropItems(x,y,fragment_array);
}

if (entity_drop_list != -1)
{
	DropItems(x,y,entity_drop_list);
}
global.flags[FLAGS.DELILAH_STATUE] = true;