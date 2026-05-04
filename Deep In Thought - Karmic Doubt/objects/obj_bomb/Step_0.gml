event_inherited();

if (!global.is_game_paused)
{
	bomb_tick --;
	
	if (bomb_tick == 0)
	{
		flash = 0.3;
		bomb_stage++;
		bomb_tick = bomb_tick_rate[bomb_stage];
	}
	
	if (bomb_tick < 0)
	{
		y -= z; //might look weird;
		if (is_lifted)
		{
			PlayerDropItem();
		}
		instance_destroy();
	}
}