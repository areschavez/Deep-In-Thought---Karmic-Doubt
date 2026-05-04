//states
function PlayerStateFree()
{
	//movement
	horizontal_speed = lengthdir_x(input_magnitude * walk_speed,input_direction);
	vertical_speed = lengthdir_y(input_magnitude * walk_speed,input_direction);

	//collision
	PlayerCollision();

	//updating sprite
	var _last_sprite = sprite_index;
	if (input_magnitude != 0)
	{
		direction = input_direction;
		sprite_index = sprite_run;
	}
	else
	{
		sprite_index = sprite_idle;
	}

	if (_last_sprite != sprite_index)
	{
		local_frame = 0;
	}

	//updating image index
	AnimateSprite();
	
	//attack logic
	if (key_attack) && (global.instance_lifted == noone)
	{
		player_state = PlayerStateAttack;
		player_state_attack = AttackSlash;
	}
	
	//interact logic
	if (key_interact)
	{
		
		//check
		var _interact_x = x + lengthdir_x(2,direction);
		var _interact_y = y + lengthdir_y(2,direction);
		var _interact_size = 4;
		var _interact_list = ds_list_create();
		interact = noone;
		var _entities_found = collision_rectangle_list
		(
			_interact_x - _interact_size,
			_interact_y - _interact_size,
			_interact_x + _interact_size,
			_interact_y + _interact_size,
			obj_entity_parent,
			false,
			true,
			_interact_list,
			true
		);
		
		while(_entities_found > 0)
		{
			var _check = _interact_list[| -- _entities_found];
			if (_check != global.instance_lifted) && (_check.entity_interact_script != -1)
			{
				interact = _check;
				break;
			}
		}
		
		
		ds_list_destroy(_interact_list);
		
		//check if theres nothing
		if (interact == noone)
		{
			if (global.instance_lifted != noone)
			{
				PlayerThrow();
			}
			else
			{
				player_state = PlayerStateMist;
				remaining_move_distance = mist_distance;
			}		
		}
		else
		{
			//interact w/ entity
			script_execute_ext(interact.entity_interact_script,interact.entity_interact_arguments);
			//make npc face player
			if (interact.entity_npc)
			{
				with (interact)
				{
					direction = point_direction(x,y,other.x,other.y);
					image_index = CARDINAL_DIRECTION;
				}
			}
		}
	}
	
	if (key_item) && (!key_interact) && (global.does_player_have_items) && (global.player_equiped != ITEM.NONE)
	{
		switch (global.player_equiped)
		{
			case ITEM.BOMB:
				UseItemBomb();
			break;
			case ITEM.BOW:
				UseItemBow();
			break;
			case ITEM.HOOK:
				UseItemHook();
			break;
			
			case ITEM.LIFE_JAR:
				UseItemLifeJar();
			break;
			
			default:
			break;
		}
	}
	
	//cycle items
	if (global.does_player_have_items)
	{
		var _cycle_direction = key_item_right - key_item_left;
		
		if (_cycle_direction != 0)
		{
			do
			{
				global.player_equiped += _cycle_direction;
				if (global.player_equiped < 1)
				{
					global.player_equiped = ITEM.TYPE_COUNT-1;
				}
				if (global.player_equiped >= ITEM.TYPE_COUNT)
				{
					global.player_equiped = 1;
				}
			}
			until(global.player_item_unlocked[global.player_equiped]);
		}
	}
	
}

function PlayerStateMist()
{
	horizontal_speed = lengthdir_x(mist_speed,direction);
	vertical_speed = lengthdir_y(mist_speed,direction);
	
	remaining_move_distance = max(0, remaining_move_distance - mist_speed);
	
	var _is_colliding = PlayerCollision();
	
	//updating sprite
	sprite_index = sprite_mist;
	var _total_frames = sprite_get_number(sprite_index) / 4;
	image_index = (CARDINAL_DIRECTION * _total_frames) + min(((1 - (remaining_move_distance / mist_distance)) * _total_frames) , _total_frames - 1);
	
	//Change State
	if (remaining_move_distance <= 0)
	{
		player_state = PlayerStateFree;
	}
	
	if(_is_colliding)
	{
		player_state = PlayerStateBonk;
		remaining_move_distance = bonk_distance;
		ScreenShake(1,2);
	}
}

function PlayerStateLocked()
{
	
}

function PlayerStateBonk()
{
	horizontal_speed = lengthdir_x(bonk_speed,direction-180);
	vertical_speed = lengthdir_y(bonk_speed,direction-180);
	
	remaining_move_distance = max(0, remaining_move_distance - bonk_speed);
	
	var _is_colliding = PlayerCollision();
	
	//updating sprite
	sprite_index = spr_belle_hurt;
	image_index = CARDINAL_DIRECTION -2;
	
	//jump
	z = sin((remaining_move_distance/bonk_distance)*pi) * bonk_height_distance;
	
	//change State
	if (remaining_move_distance <= 0)
	{
		player_state = PlayerStateFree;
	}
}

function PlayerStateAttack()
{
	script_execute(player_state_attack);
}

function PlayerStateTransition()
{
	PlayerCollision();
	
	AnimateSprite();
}

function PlayerStateAct()
{
	AnimateSprite();
	
	if (is_animation_ending)
	{
		player_state = PlayerStateFree;
		is_animation_ending = false;
		
		if (animation_end_script != -1)
		{
			script_execute(animation_end_script);
			animation_end_script = -1;
		}
	}
}

function PlayerStateDead()
{
	horizontal_speed = 0;
	vertical_speed = 0;
	
	//if just getting to the state
	if (sprite_index != spr_belle_dying) && (sprite_index != spr_belle_dead)
	{
		sprite_index = spr_belle_dying;
		image_index = 0;
		image_speed = 0.7;
	}
	
	//animation ending
	if (image_index + image_speed > image_number)
	{
		if (sprite_index == spr_belle_dying)
		{
			image_speed = max(0,image_speed-0.03);
			
			if (image_speed < 0.07)
			{
				image_index = 0;
				sprite_index = spr_belle_dead;
				image_speed = 1.0;
			}
		}
		else
		{
			image_speed = 0;
			image_index = image_number -1;
			global.target_x = -1;
			global.target_y = -1;
			if (!LoadGame(global.game_save_slot))
			{
				game_restart();
			}
		}
	}
}

function PlayerStateHook()
{
	//
	horizontal_speed = 0;
	vertical_speed = 0;
	
	//if just arriving
	if(sprite_index != spr_belle_hook)
	{
		hook = 0;
		hook_x = 0;
		hook_y = 0;
		hook_status = HOOK_STATE.EXTENDING;
		hooked_entity = noone;
		
		//
		sprite_index = spr_belle_hook;
		image_index = CARDINAL_DIRECTION;
		image_speed = 0;
	}
	
	var _hook_speed_temp = hook_speed;
	
	if (hook_status != HOOK_STATE.EXTENDING)
	{
		_hook_speed_temp *= -1;
	}
	
	hook += _hook_speed_temp;
	
	switch(image_index)
	{
		case 0:
			hook_x = hook;
		break;
		case 1:
			hook_y = -hook;
		break;
		case 2:
			hook_x = -hook;
		break;
		case 3:
			hook_y = hook;
		break;
	}
	
	//
	switch(hook_status)
	{
		case HOOK_STATE.EXTENDING:
			//extending
			if (hook >= hook_distance)
			{
				hook_status = HOOK_STATE.MISSED;
			}
			
			//
			var _hook_hit = collision_circle(x+hook_x,y+hook_y,4,obj_entity_parent,false,true);
			
			if (_hook_hit != noone) && (global.instance_lifted != _hook_hit)
			{
				switch(_hook_hit.entity_hookable)
				{
					case 1:
						hook_status = HOOK_STATE.PULL_TO_PLAYER;
						hooked_entity = _hook_hit;
					break;
					
					case 2:
						hook_status = HOOK_STATE.PULL_TO_ENTITY;
						hooked_entity = _hook_hit;
					break;
					
					default:
						if (object_is_ancestor(_hook_hit.object_index,obj_enemy_parent))
						{
							HurtEnemy(_hook_hit,1,id,4);
							hook_status = HOOK_STATE.MISSED;
						}
						else
						{
							if (_hook_hit.entity_hit_script != -1)
							{
								with(_hook_hit)
								{
									script_execute(entity_hit_script);
								}
								hook_status = HOOK_STATE.MISSED;
							}
						}
					break;
				}
			}
		break;
		
		case HOOK_STATE.PULL_TO_PLAYER:
			with(hooked_entity)
			{
				x = other.x + other.hook_x;
				y = other.y + other.hook_y;
			}
		break;
		
		case HOOK_STATE.PULL_TO_ENTITY:
			switch(image_index)
			{
				case 0:
					x += hook_speed;
				break;
				case 1:
					y -= hook_speed;
				break;
				case 2:
					x -= hook_speed;
				break;
				case 3:
					y += hook_speed;
				break;
			}
		break;
	}
	
	if (hook <= 0)
	{	
		hooked_entity = noone;
		player_state = PlayerStateFree;
	}
}

//acts
function PlayerThrow()
{
	with(global.instance_lifted)
	{
		is_lifted = false;
		persistent = false;
		is_thrown = true;
		z = OVERHEAD_LENGTH;
		throw_peak_height = z + 5;
		throw_distance = entity_throw_distance;
		throw_distance_travelled = 0;
		throw_start_percent = (OVERHEAD_LENGTH/throw_peak_height) * 0.5;
		throw_percent = throw_start_percent;
		direction = other.direction;
		xstart = x;
		ystart = y;
	}
	
	ActOutAnimation(spr_belle_lift);
	global.instance_lifted = noone;
	sprite_idle = spr_belle;
	sprite_run = spr_belle_run;
}

function PlayerDropItem()
{
	with(obj_belle)
	{
		global.instance_lifted = noone;
		sprite_idle = spr_belle;
		sprite_run = spr_belle_run;
	}
}

function PlayerFireArrow()
{
	with(instance_create_depth(floor(x),floor(y)-2,depth,obj_arrow))
	{
		direction = other.direction;
		direction = CARDINAL_DIRECTION*90;
		image_speed = 0;
		image_index = CARDINAL_DIRECTION;
		speed = 2;
	}
}

//functions
function HurtPlayer(_direction,_force,_damage)
{
	if (obj_belle.invulnerability <= 0)
	{
		global.belle_health = max(0,global.belle_health-_damage);
		
		if (global.belle_health > 0)
		{
			with(obj_belle)
			{
				player_state = PlayerStateBonk;
				direction = _direction - 180;
				remaining_move_distance = _force;
				ScreenShake(1,1);
				flash = 0.3;
				invulnerability = 60;
				flash_shader = sh_pink_flash;
			}
		}
		else
		{
			with(obj_belle)
			{
				player_state = PlayerStateDead;
			}
		}
	}
}

//collision
function PlayerCollision()
{
	var _is_colliding = false;
	var _entity_list = ds_list_create();
	
	var _bbox_width = ((bbox_right -bbox_left)/2)*(sign(horizontal_speed));
	var _bbox_height = ((bbox_bottom -bbox_top)/2)*(sign(vertical_speed));
	
	//horizontal tiles
	if(tilemap_get_at_pixel(collision_map,x + _bbox_width +horizontal_speed,y))
	{
		x -= x mod TILE_SIZE;
		if (sign(horizontal_speed) == 1)
		{
			x += TILE_SIZE - .1;
		}
		horizontal_speed = 0;
		_is_colliding = true;
	}
	
	//horizontal entities
	var _entity_count = instance_position_list(x+horizontal_speed+_bbox_width,y,obj_entity_parent,_entity_list,false);
	var _snap_x;
	
	while (_entity_count > 0)
	{
		var _entity_check = _entity_list[| 0];
		
		if (_entity_check.entity_collision == true)
		{
			//move as close as possible
			if (sign(horizontal_speed) == -1)
			{
				_snap_x = _entity_check.bbox_right+.1;
			}
			else
			{
				_snap_x = _entity_check.bbox_left-.1;
			}
			
			x = _snap_x;
			horizontal_speed = 0;
			_is_colliding = true
			_entity_count = 0;
		}
		
		ds_list_delete(_entity_list,0);
		_entity_count --;
	}
	
	//movement
	x += horizontal_speed;
	
	//clear list between axis
	ds_list_clear(_entity_list);
	
	//vertical tiles
	if(tilemap_get_at_pixel(collision_map,x,y +_bbox_height+ vertical_speed))
	{
		y -= y mod TILE_SIZE;
		if (sign(vertical_speed) == 1)
		{
			y += TILE_SIZE - .1;
		}
		vertical_speed = 0;
		_is_colliding = true;
	}
	
	//vertical entities
	_entity_count = instance_position_list(x,y+_bbox_height+vertical_speed,obj_entity_parent,_entity_list,false);
	var _snap_y;
	
	while (_entity_count > 0)
	{
		var _entity_check = _entity_list[| 0];
		
		if (_entity_check.entity_collision == true)
		{
			//move as close as possible
			if (sign(vertical_speed) == -1)
			{
				_snap_y = _entity_check.bbox_bottom+.1;
			}
			else
			{
				_snap_y = _entity_check.bbox_top-.1;
			}
			
			y = _snap_y;
			vertical_speed = 0;
			_is_colliding = true
			_entity_count = 0;
		}
		
		ds_list_delete(_entity_list,0);
		_entity_count --;
	}
	
	//movement
	y += vertical_speed;
	
	//save memory
	ds_list_destroy(_entity_list);
	
	return _is_colliding;
}