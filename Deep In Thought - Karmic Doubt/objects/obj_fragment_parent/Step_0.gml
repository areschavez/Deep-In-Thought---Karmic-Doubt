if (!global.is_game_paused)
{
	//bounce
	if (bounce_count != 0)
	{
		bounce += (pi*bounce_speed);
		
		if (bounce > pi)
		{
			bounce -= pi;
			bounce_height *= 0.6;
			bounce_count --;
		}
		
		z = sin(bounce) * bounce_height;
		
		
	}
	else
	{
		z = 0;
	}
	
	//deteriorate
	deteriorate++;
	if (deteriorate >= deteriorate_after)
	{
		image_alpha -= 1/deteriorate_time;
		
		if (image_alpha <= 0)
		{
			instance_destroy();
		}
	}
	
	
	//friction
	fragment_friction = 0.05;
	
	if (z == 0)
	{
		fragment_friction = 0.10;
	}
	
	//move
	x += lengthdir_x(fragment_speed,direction);
	y += lengthdir_y(fragment_speed,direction);
	if (tilemap_get_at_pixel(collision_map,x,y) > 0)
	{
		fragment_speed = 0;
	}
	
	fragment_speed = max(fragment_speed - fragment_friction,0);
}