function RoomTransition(_type,_target_room)
{
	if (!instance_exists(obj_transition))
	{
		with(instance_create_depth(x,y,-9999,obj_transition))
		{
			type = _type;
			target = _target_room;
			
		}
	}
	else
	{
		show_debug_message("Trying to transition while transition is happening");
	}
}