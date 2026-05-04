if (!global.is_game_paused)
{
	image_speed = game_get_speed(gamespeed_fps)/30;
	
	if (image_index < 4)
	{
		image_speed = game_get_speed(gamespeed_fps)/60;
		var _entity_list = ds_list_create();
		var _entity_count = instance_place_list(x,y,obj_entity_parent,_entity_list,false);
		var _entity = noone;
		
		while(_entity_count > 0)
		{
			_entity = _entity_list[| 0];
			
			if (ds_list_find_index(collision_history,_entity) == -1)
			{
				with (_entity)
				{
					if (object_is_ancestor(object_index,obj_enemy_parent))
					{
						HurtEnemy(id,other.impact_damage, other.id,other.impact_knockback);
					}
					else
					{
						if (entity_hit_script != -1)
						{
							script_execute(entity_hit_script);
						}
					}
				}
				
				ds_list_add(collision_history,_entity);
			}
			
			ds_list_delete(_entity_list,0);
			_entity_count--;
		}
		ds_list_destroy(_entity_list);
	}
}
else
{
	image_speed = 0.0;
}