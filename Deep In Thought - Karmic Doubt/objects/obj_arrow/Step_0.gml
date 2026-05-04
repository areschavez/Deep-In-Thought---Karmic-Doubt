// hit

var _entity = instance_place(x,y,obj_entity_parent);
var _break = false;

if (_entity != noone)
{
	with(_entity)
	{
		if (object_is_ancestor(object_index,obj_enemy_parent))
		{
			HurtEnemy(id,global.belle_attack*2,other.id,global.belle_knockback*1.5);
			_break = true;
		} else
		{
			if (entity_hit_script != -1)
			{
				script_execute(entity_hit_script);
				_break = true;
			}
		}
	}
	if (_break)
	{
		instance_destroy();
	}
}

//destroy if we leave camera
var _camera = view_camera[0];
var _camera_x = camera_get_view_x(_camera);
var _camera_y = camera_get_view_y(_camera);

if(!point_in_rectangle(x,y,_camera_x,_camera_y,_camera_x+camera_get_view_width(_camera),_camera_y+camera_get_view_height(_camera)))
{
	instance_destroy();
}