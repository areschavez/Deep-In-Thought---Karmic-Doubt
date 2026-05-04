//settup
image_speed = 0;
player_state = PlayerStateFree;
player_state_attack = AttackSlash;
hit_by_attack = -1;
z = 0;

animation_end_script = -1;

//invulnerability
invulnerability = 0;
flash = 0;
flash_shader = sh_white_flash;

//movement speed
horizontal_speed = 0;
vertical_speed = 0;
walk_speed = 0.5;
mist_speed = 1.0;
mist_distance = 36;
bonk_distance = 6;
bonk_height_distance = 6;
bonk_speed = 1.5;
hook_speed = 2;
hook_distance = 48;

//sprites
sprite_run = spr_belle_run;
sprite_idle = spr_belle;
sprite_mist = spr_belle_mist;
local_frame = 0;

//collision
collision_map = layer_tilemap_get_id(layer_get_id("Collision"));

//
hook = 0;
hook_x = 0;
hook_y = 0;
hook_size = sprite_get_width(spr_chain);

//
if (global.target_x != -1)
{
	x = global.target_x;
	y = global.target_y;
	direction = global.target_direction;
}

if (global.instance_lifted != noone)
{
	sprite_idle = spr_belle_carry;
	sprite_run = spr_belle_carry_run;
	sprite_index = sprite_idle;
}

//player is persistent, if we find any errors in future, make it non persistent
//and just put an instance in every room 