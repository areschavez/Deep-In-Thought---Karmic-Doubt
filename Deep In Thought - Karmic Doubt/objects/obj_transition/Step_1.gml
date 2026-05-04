//progress transition
with(obj_belle)
{
	if (player_state != PlayerStateDead)
	{
		player_state = PlayerStateTransition;
	}
}

if (leading == OUT)
{
	percent = min(1,percent + TRANSITION_SPEED);
	
	if (percent >= 1)
	{
		room_goto(target);
		leading = IN;
	}
}
else
{
	percent = max(0, percent - TRANSITION_SPEED);
	if (percent <= 0)
	{
		with(obj_belle)
		{
			player_state = PlayerStateFree;
		}
		instance_destroy();
	}
}