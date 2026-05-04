//entity loop
if (!global.is_game_paused)
{
	depth = -bbox_bottom;
	
	if (is_lifted) && (instance_exists(obj_belle))
	{
		if (obj_belle.sprite_index != spr_belle_lift)
		{
			entity_collision = false // delete if further issues w collision
			x = obj_belle.x;
			y = obj_belle.y;
			z = OVERHEAD_LENGTH;
			depth = obj_belle.depth - 1;
		}
	}
	
	if (!is_lifted)
	{
		if (is_thrown)
		{
			throw_distance_travelled = min (throw_distance_travelled+1.5,throw_distance);
			x = xstart + lengthdir_x(throw_distance_travelled,direction);
			y = ystart + lengthdir_y(throw_distance_travelled,direction);
			
			if (tilemap_get_at_pixel(collision_map,x,y) > 0)
			{
				is_thrown = false;
				entity_gravity = 0.1;
			}
			
			throw_percent = throw_start_percent + lerp(0, 1 - throw_start_percent, throw_distance_travelled/throw_distance);
			z = throw_peak_height * sin(throw_percent*pi);
			
			if (throw_distance == throw_distance_travelled)
			{
				is_thrown = false;
				if (entity_throw_break)
				{
					instance_destroy();
				}
			}
		}
		else
		{
			if (z > 0)
			{
				z = max(z-entity_gravity,0);
				entity_gravity += 0.1;
				if (z == 0) && (entity_throw_break)
				{
					instance_destroy();
				}
			} 
			else
			{
				entity_gravity = 0.1;
			}
		}
	}
}

flash = max(flash-0.04,0);