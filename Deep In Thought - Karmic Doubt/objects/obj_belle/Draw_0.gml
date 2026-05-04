//shadow
draw_sprite(spr_glow,0,floor(x),floor(y+2));

//
if (player_state == PlayerStateHook) && (image_index != 3)
{
	DrawHookChain();
}

if (invulnerability != 0) && ((invulnerability mod 8 < 2)) && (flash == 0)
{
	//skip draw
}
else
{
	if (flash != 0)
	{
		shader_set(flash_shader);
		uniform_flash = shader_get_uniform(flash_shader,"flash");
		shader_set_uniform_f(uniform_flash,flash);
	}
	
	//draw self
	draw_sprite_ext
	(
		sprite_index,
		image_index,
		floor(x),
		floor(y - z),
		image_xscale,
		image_yscale,
		image_angle,
		image_blend,
		image_alpha
	);
	
	if (shader_current() != -1)
	{
		shader_reset();
	}
}



if (player_state == PlayerStateHook) && (image_index == 3)
{
	DrawHookChain();
}

function DrawHookChain()
{
	var _origin_x = floor(x);
	var _origin_y = floor(y)-3;
	
	var _chains = hook div hook_size;
	var _hook_direction_x = sign(hook_x);
	var _hook_direction_y = sign(hook_y);
	
	for(var i = 0; i < _chains; i++)
	{
		draw_sprite
		(
			spr_chain,
			0,
			_origin_x+hook_x-(i*hook_size*_hook_direction_x),
			_origin_y+hook_y-(i*hook_size*_hook_direction_y)
		);
	}
	draw_sprite(spr_chain_tip,image_index,_origin_x+hook_x,_origin_y+hook_y)
}