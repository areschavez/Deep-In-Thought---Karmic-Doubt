event_inherited();

flash_shader = sh_pink_flash;
bomb_stage = 0;
bomb_tick_rate = [60,60,60,30,30,30,30,10,10,10,10,10,-1];
bomb_tick = bomb_tick_rate[0];

//Get tilemap //might cause issues, probably not tbh
collision_map = layer_tilemap_get_id(layer_get_id("Collision"));