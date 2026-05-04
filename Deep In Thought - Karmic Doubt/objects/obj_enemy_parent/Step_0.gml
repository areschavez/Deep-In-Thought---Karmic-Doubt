//states

if (!global.is_game_paused)
{
	if (enemy_script[enemy_state] != -1)
	{
		script_execute(enemy_script[enemy_state]);
	}
	
	depth = -bbox_bottom;
}