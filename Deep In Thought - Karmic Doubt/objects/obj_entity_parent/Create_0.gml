//universal settup
z = 0;
flash = 0;
flash_shader = sh_white_flash;
uniform_flash = shader_get_uniform(flash_shader,"flash")
is_lifted = false;
is_thrown = false;
entity_drop_list = -1;
collision_map = layer_tilemap_get_id(layer_get_id("Collision"));

script_execute_ext(SetDrops,[entity_max_drops,entity_drop_type]);