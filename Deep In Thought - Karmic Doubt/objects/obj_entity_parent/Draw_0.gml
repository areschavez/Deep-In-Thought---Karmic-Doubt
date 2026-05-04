draw_sprite
(
	spr_shadow,
	entity_shadow,
	floor(x),
	floor(y+3)
)

if (flash != 0)
{
	shader_set(flash_shader);
	shader_set_uniform_f(uniform_flash,flash);
}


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