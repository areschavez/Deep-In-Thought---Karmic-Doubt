draw_sprite_ext(spr_tutorial,0,0,0,1,1,0,c_white,alpha_1);
draw_sprite_ext(spr_tutorial,1,0,0,1,1,0,c_white,alpha_2);
draw_sprite_ext(spr_tutorial,2,0,0,1,1,0,c_white,alpha_3);

if (!global.is_game_paused)
{
	if (keyboard_check_pressed(vk_up))||(keyboard_check_pressed(vk_down))||(keyboard_check_pressed(vk_left))||(keyboard_check_pressed(vk_right))
	{
		key_move = true;
	}

	if (keyboard_check_pressed(ord("Z")))
	{
		key_interact = true;
	}

	if (keyboard_check_pressed(ord("X")))
	{
		key_attack = true;
	}

	if (key_move)
	{
		alpha_1 = max(0,alpha_1-.05);
	}
	if (key_interact)
	{
		alpha_2 = max(0,alpha_2-.05);
	}
	if (key_attack)
	{
		alpha_3 = max(0,alpha_3-.05);
	}
}