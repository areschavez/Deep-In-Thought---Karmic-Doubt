flash = max(0,flash-0.05);
fragment_friction = 0.05;

if (z == 0)
{
	fragment_friction = 0.10;
}

//magnetize
if (instance_exists(obj_belle)) && (z==0)
{
	var _belle_x = obj_belle.x;
	var _belle_y = obj_belle.y;
	var _distance = point_distance(x,y,_belle_x,_belle_y);
	if (_distance < 8)
	{
		fragment_speed += 0.25;
		direction = point_direction(x,y,_belle_x,_belle_y);
		fragment_speed = min(fragment_speed,3);
		fragment_friction = 0;
		
		if (_distance < 4)
		{
			if (collect_script_arguments != -1)
			{
				script_execute(collect_script,collect_script_arguments);
			}
			else
			{
				if (collect_script != -1)
				{
					script_execute(collect_script);
				}
			}
			instance_destroy();
		}
	}
}


x += lengthdir_x(fragment_speed,direction);
y += lengthdir_y(fragment_speed,direction);

fragment_speed = max(fragment_speed - fragment_friction,0);
depth = -bbox_bottom;