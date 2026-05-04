//pausing game
if (keyboard_check_pressed(vk_escape)) && (!instance_exists(obj_transition)) && (obj_ui.visible == true)
{
	global.is_game_paused = !global.is_game_paused;
	
	if (global.is_game_paused)
	{
		with(all)
		{
			game_paused_image_speed = image_speed;
			image_speed = 0;
		}
	}
	else
	{
		with (all)
		{
			image_speed = game_paused_image_speed;
		}
	}
}