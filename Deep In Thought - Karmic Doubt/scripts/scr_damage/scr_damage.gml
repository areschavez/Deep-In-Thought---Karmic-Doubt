function CalculateAttack(_hitbox)
{
	mask_index = _hitbox;
	
	var _hit_by_attack_now = ds_list_create();
	var _hits = instance_place_list(x,y,obj_entity_parent,_hit_by_attack_now,false);
	
	if (_hits > 0)
	{
		for (var i = 0;i < _hits; i++)
		{
			//
			var _hit_id = _hit_by_attack_now[| i];
			
			if (ds_list_find_index(hit_by_attack,_hit_id) == -1)
			{
				ds_list_add(hit_by_attack,_hit_id);
				with(_hit_id)
				{
					if (object_is_ancestor(object_index,obj_enemy_parent))
					{
						HurtEnemy(id,global.belle_attack,other.id,global.belle_knockback);
					}
					else
					{
						if (entity_hit_script != -1)
						{
							script_execute(entity_hit_script);
						}
					}
					
				}
			}
		}
	}
	
	ds_list_destroy(_hit_by_attack_now);
	
	mask_index = spr_belle;
}

function HurtEnemy(_enemy,_damage,_damage_source,_knockback)
{
	with(_enemy)
	{
		if (enemy_state != ENEMY_STATE.DIE)
		{
			enemy_health -= _damage;
			flash = 1;
			
			//hurt or dead
			if (enemy_health <= 0)
			{
				enemy_state = ENEMY_STATE.DIE;
			}
			else
			{
				if (enemy_state != ENEMY_STATE.HURT)
				{
					enemy_state_previous = enemy_state;	
				}
				
				enemy_state = ENEMY_STATE.HURT;
			}
			
			image_index = 0;
			if (_knockback != 0)
			{
				var _knockback_direction = point_direction(x,y,(_damage_source).x,(_damage_source).y);
				
				x_to = x - lengthdir_x(_knockback,_knockback_direction);
				y_to = y - lengthdir_y(_knockback,_knockback_direction);
			}
		}
	}
}

function AttackSlash()
{
	//starting attack
	if (sprite_index != spr_belle_slash)
	{
		//set animation
		sprite_index = spr_belle_slash;
		local_frame = 0;
		image_index = 0;
		
		//clear hit list
		if (!ds_exists(hit_by_attack,ds_type_list))
		{
			hit_by_attack = ds_list_create();
		}
		ds_list_clear(hit_by_attack);
	}
	
	//
	CalculateAttack(spr_slash_hitbox);
	
	//update sprite
	AnimateSprite();
	
	if (is_animation_ending)
	{
		player_state = PlayerStateFree;
		is_animation_ending = false;
	}
}