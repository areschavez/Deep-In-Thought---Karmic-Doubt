if(!key_pressed)
{
	title_visible = min(1,title_visible+0.01);
}
else
{
	title_visible = max(0,title_visible - 0.01);
	slots_visible = min(1,slots_visible+0.01);
}


if (slots_visible > 0) && (title_visible < .5)
{
	key_up = keyboard_check_pressed(vk_up);
	key_down = keyboard_check_pressed(vk_down);
	key_interact = keyboard_check_pressed(ord("Z"));
	
	slot_selected += key_down-key_up;
	
	if (slot_selected < 0)
	{
		slot_selected = 2;
	}
	if (slot_selected > 2)
	{
		slot_selected = 0;
	}
	
	if (key_interact) && (!loading_started)
	{
		global.game_save_slot = slot_selected;
		
		if (!LoadGame(global.game_save_slot))
		{
			RoomTransition(TRANSITION_TYPE.SLIDE,rm_story);
		}
		loading_started = true;
	}
}




if (keyboard_check_pressed(vk_anykey))
{
	key_pressed = true;
}
