//collision with player
if (instance_exists(obj_belle)) && (position_meeting(obj_belle.x,obj_belle.y,id))
{
	if (!instance_exists(obj_transition)) && (obj_belle.player_state != PlayerStateDead)
	{
		global.target_room = target_room;
		global.target_x = target_x;
		global.target_y = target_y;
		global.target_direction = obj_belle.direction;
	
		with(obj_belle)
		{
			player_state = PlayerStateTransition;
		}
	
		RoomTransition(TRANSITION_TYPE.SLIDE,target_room);
		instance_destroy();
	}	
}