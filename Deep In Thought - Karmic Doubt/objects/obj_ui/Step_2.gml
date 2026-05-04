if(room == rm_title) || (room == rm_story)
{
	visible = false;
}
else
{
	visible =true;
}

if (global.is_game_paused)
{
	key_up = keyboard_check_pressed(vk_up);
	key_down = keyboard_check_pressed(vk_down);
	
	pause_option_selected += (key_down-key_up);
	
	if (pause_option_selected >= array_length(pause_options))
	{
		pause_option_selected = 0;
	}
	if (pause_option_selected < 0)
	{
		pause_option_selected = array_length(pause_options)-1;
	}
	
	key_interact = keyboard_check_pressed(ord("Z"));
	
	if (key_interact)
	{
		switch(pause_option_selected)
		{
			case 0:
				global.is_game_paused = false;
				with(all)
				{
					image_speed = game_paused_image_speed;
				}
			break;
			case 1:
				with(obj_game)
				{
					instance_destroy();
				}
				game_restart();
			break;
			
			case 2:
				game_end();
			break;
		}
	}
}

