if (timer <= 240)
{
	draw_sprite(sprite_index,image_index,0,0);
}

if (timer >= 240) && (timer <= 360)
{
	draw_sprite_tiled_ext(sprite_index,image_index,0,0,.3,.3,c_white,1);
}

if (timer >= 360)
{
	game_restart();
}