//collision
function EnemyTileCollision()
{
	var _is_colliding = false;
	
	//horizontal tiles
	if(tilemap_get_at_pixel(collision_map,x + horizontal_speed,y))
	{
		x -= x mod TILE_SIZE;
		if (sign(horizontal_speed) == 1)
		{
			x += TILE_SIZE - .1;
		}
		horizontal_speed = 0;
		_is_colliding = true;
	}
	
	x += horizontal_speed;
	
	//vertical tiles
	if(tilemap_get_at_pixel(collision_map,x,y + vertical_speed))
	{
		y -= y mod TILE_SIZE;
		if (sign(vertical_speed) == 1)
		{
			y += TILE_SIZE - .1;
		}
		vertical_speed = 0;
		_is_colliding = true;
	}
	
	y += vertical_speed;
	
	return _is_colliding;
}

//general
function EnemyWait()
{
	if (++enemy_state_wait >= enemy_state_wait_duration)
	{
		enemy_state_wait = 0;
		enemy_state = enemy_state_target;
	}
}

function EnemyDie()
{
	sprite_index = sprite_die;
	image_speed = 1.0;
	
	var _distance_to_go = point_distance(x,y,x_to,y_to);
	
	if (_distance_to_go > enemy_speed)
	{
		enemy_direction = point_direction(x,y,x_to,y_to);
		horizontal_speed = lengthdir_x(enemy_speed,enemy_direction);
		vertical_speed = lengthdir_y(enemy_speed,enemy_direction);
		
		if (horizontal_speed != 0)
		{
			image_xscale = -sign(horizontal_speed);
		}
		
		//collision
		EnemyTileCollision();
	}
	else
	{
		x = x_to;
		y = y_to;
	}
	
	
	if (image_index + (sprite_get_speed(sprite_index)/game_get_speed(gamespeed_fps)) >= image_number)
	{
		instance_destroy();
	}
}

//Mask
function MaskWander()
{
	sprite_index = sprite_move;
	
	//arrived
	if ((x == x_to) && (y == y_to)) || (time_passed > enemy_wander_distance/enemy_speed)
	{
		horizontal_speed = 0;
		vertical_speed = 0;
		
		//end animation
		if (image_index < 1)
		{
			image_speed = 0.0;
			image_index = 0;
		}
		
		if (++wait >= wait_duration)
		{
			wait = 0;
			time_passed = 0;
			enemy_direction = point_direction(x,y,xstart,ystart) + irandom_range(-45,45);
			x_to = x + lengthdir_x(enemy_wander_distance,enemy_direction);
			y_to = y + lengthdir_y(enemy_wander_distance,enemy_direction);
		}
	}	
	else//moving to destination
	{
		time_passed++;
		image_speed = 1.0;
		var _distance_to_go = point_distance(x,y,x_to,y_to);
		var _speed_this_frame = enemy_speed;
		
		if (_distance_to_go < enemy_speed)
		{
			_speed_this_frame = _distance_to_go;
		}
		
		enemy_direction = point_direction(x,y,x_to,y_to);
		horizontal_speed = lengthdir_x(_speed_this_frame,enemy_direction);
		vertical_speed = lengthdir_y(_speed_this_frame,enemy_direction);
		
		if (horizontal_speed != 0)
		{
			image_xscale = sign(horizontal_speed);
		}
		
		//collision
		var _has_enemy_collided = EnemyTileCollision();
	}
	
	//check for aggro
	if (++aggro_check >= aggro_check_duration)
	{
		aggro_check = 0;
		
		if (instance_exists(obj_belle)) && (point_distance(x,y,obj_belle.x,obj_belle.y) <= enemy_aggro_radius)
		{
			enemy_state = ENEMY_STATE.CHASE;
			target = obj_belle;
		}
	}
}

function MaskChase()
{
	sprite_index = sprite_move;
	
	if (instance_exists(target))
	{
		x_to = target.x;
		y_to = target.y;
		
		var _distance_to_go = point_distance(x,y,x_to,y_to);
		image_speed = 1.0;
		enemy_direction = point_direction(x,y,x_to,y_to);
		
		if (_distance_to_go > enemy_speed)
		{
			horizontal_speed = lengthdir_x(enemy_speed,enemy_direction);
			vertical_speed = lengthdir_y(enemy_speed,enemy_direction);
		}
		else
		{
			horizontal_speed = lengthdir_x(_distance_to_go,enemy_direction);
			vertical_speed = lengthdir_y(_distance_to_go,enemy_direction);
		}
		
		if (horizontal_speed != 0)
		{
			image_xscale = sign(horizontal_speed);
		}
		
		//collide
		EnemyTileCollision();
	}
	
	if (instance_exists(target)) && (point_distance(x,y,target.x,target.y) <= enemy_attack_radius)
	{
		enemy_state = ENEMY_STATE.ATTACK;
		sprite_index = sprite_attack;
		image_index = 0;
		image_speed = 1.0;
		
		// target 8 px past player
		x_to += lengthdir_x(8,enemy_direction);
		y_to += lengthdir_y(8,enemy_direction);
		
	}
}

function MaskAttack()
{
	//how fast to move
	var _speed = enemy_speed;
	
	//don't move while getting ready to jump
	if (image_index < 2)
	{
		_speed = 0;
	}
	
	//freeze animation while in mid-air and after landing
	if (floor(image_index) == 3) || (floor(image_index) == 5)
	{
		image_speed = 0;
	}
	
	//how far to jump
	var _distance_to_go = point_distance(x,y,x_to,y_to);
	
	//begin landing
	if (_distance_to_go < 4) && (image_index < 5)
	{
		image_speed = 1.0;
	}
	
	//move
	if (_distance_to_go > _speed)
	{
		enemy_direction = point_direction(x,y,x_to,y_to);
		horizontal_speed = lengthdir_x(_speed,enemy_direction);
		vertical_speed = lengthdir_y(_speed,enemy_direction);
		
		if (horizontal_speed != 0)
		{
			image_xscale = sign(horizontal_speed);
		}
		
		//collision
		if (EnemyTileCollision() == true)
		{
			x_to = x;
			y_to = y;
		}
	}
	else
	{
		x = x_to;
		y = y_to;
		
		if (floor(image_index) == 5)
		{
			enemy_state_target = ENEMY_STATE.CHASE;
			enemy_state_wait_duration = 15;
			enemy_state = ENEMY_STATE.WAIT;
		}
	}
}

function MaskHurt()
{
	sprite_index = sprite_hurt;
	var _distance_to_go = point_distance(x,y,x_to,y_to);
	
	if (_distance_to_go > enemy_speed)
	{
		image_speed = 1.0;
		enemy_direction = point_direction(x,y,x_to,y_to);
		horizontal_speed = lengthdir_x(enemy_speed,enemy_direction);
		vertical_speed = lengthdir_y(enemy_speed,enemy_direction);
		
		if (horizontal_speed != 0)
		{
			image_xscale = -sign(horizontal_speed);
		}
		
		//collision
		if (EnemyTileCollision())
		{
			x_to = x;
			y_to = y;
		}
		
		
	}
	else
	{
		x = x_to;
		y = y_to;
		
		if (enemy_state_previous != ENEMY_STATE.ATTACK)
		{
			enemy_state = enemy_state_previous;
		}
		else
		{
			enemy_state = ENEMY_STATE.CHASE;
		}
	}
}

function MaskDie()
{
	sprite_index = sprite_die;
	image_speed = 1.0;
	
	var _distance_to_go = point_distance(x,y,x_to,y_to);
	
	if (_distance_to_go > enemy_speed)
	{
		enemy_direction = point_direction(x,y,x_to,y_to);
		horizontal_speed = lengthdir_x(enemy_speed,enemy_direction);
		vertical_speed = lengthdir_y(enemy_speed,enemy_direction);
		
		if (horizontal_speed != 0)
		{
			image_xscale = -sign(horizontal_speed);
		}
		
		//collision
		EnemyTileCollision();
	}
	else
	{
		x = x_to;
		y = y_to;
	}
	
	
	if (image_index + (sprite_get_speed(sprite_index)/game_get_speed(gamespeed_fps)) >= image_number)
	{
		instance_destroy();
	}
}

//Spirit
function SpiritWander()
{
	sprite_index = sprite_move;
	image_speed = 1.0;
	
	//arrived
	if ((x == x_to) && (y == y_to)) || (time_passed > enemy_wander_distance/enemy_speed)
	{
		horizontal_speed = 0;
		vertical_speed = 0;
		
		if (++wait >= wait_duration)
		{
			wait = 0;
			time_passed = 0;
			enemy_direction = point_direction(x,y,xstart,ystart) + irandom_range(-45,45);
			x_to = x + lengthdir_x(enemy_wander_distance,enemy_direction);
			y_to = y + lengthdir_y(enemy_wander_distance,enemy_direction);
		}
	}	
	else//moving to destination
	{
		time_passed++;
		var _distance_to_go = point_distance(x,y,x_to,y_to);
		var _speed_this_frame = enemy_speed;
		
		if (_distance_to_go < enemy_speed)
		{
			_speed_this_frame = _distance_to_go;
		}
		
		enemy_direction = point_direction(x,y,x_to,y_to);
		horizontal_speed = lengthdir_x(_speed_this_frame,enemy_direction);
		vertical_speed = lengthdir_y(_speed_this_frame,enemy_direction);
		
		if (horizontal_speed != 0)
		{
			image_xscale = sign(horizontal_speed);
		}
	}
	
	//check for aggro
	if (++aggro_check >= aggro_check_duration)
	{
		aggro_check = 0;
		
		if (instance_exists(obj_belle)) && (point_distance(x,y,obj_belle.x,obj_belle.y) <= enemy_aggro_radius)
		{
			enemy_state = ENEMY_STATE.CHASE;
			target = obj_belle;
		}
	}
	x += horizontal_speed;
	y += vertical_speed;
}

function SpiritChase()
{
	sprite_index = sprite_move;
	
	if (instance_exists(target))
	{
		x_to = target.x;
		y_to = target.y;
		
		var _distance_to_go = point_distance(x,y,x_to,y_to);
		image_speed = 1.0;
		enemy_direction = point_direction(x,y,x_to,y_to);
		
		if (_distance_to_go > enemy_speed)
		{
			horizontal_speed = lengthdir_x(enemy_speed,enemy_direction);
			vertical_speed = lengthdir_y(enemy_speed,enemy_direction);
		}
		else
		{
			horizontal_speed = lengthdir_x(_distance_to_go,enemy_direction);
			vertical_speed = lengthdir_y(_distance_to_go,enemy_direction);
		}
		
		if (horizontal_speed != 0)
		{
			image_xscale = sign(horizontal_speed);
		}
	}
	
	x += horizontal_speed;
	y += vertical_speed;
}

//Dragon Eye
function DragonEyeIdle()
{
	enemy_health = 10;
	
	sprite_index = sprite_idle;

	if (instance_exists(obj_belle)) && (point_distance(x,y,obj_belle.x,obj_belle.y) <= enemy_aggro_radius)
	{
		enemy_state = ENEMY_STATE.INVULNERABLE;
		target = obj_belle;
	}
}

function DragonEyeInvulnerable()
{
	enemy_health = 9999;
	sprite_index = sprite_invulnerable;
	
	if (instance_exists(obj_belle)) && (point_distance(x,y,obj_belle.x,obj_belle.y) > enemy_aggro_radius)
	{
		enemy_state = ENEMY_STATE.IDLE;
	}
}

function DragonEyeHurt()
{
	sprite_index = sprite_invulnerable;
	
	enemy_health = 9999;
	
	enemy_state = ENEMY_STATE.IDLE;
}

//Demon
function DemonWander()
{
	sprite_index = sprite_move;
	
	//arrived
	if ((x == x_to) && (y == y_to)) || (time_passed > enemy_wander_distance/enemy_speed)
	{
		horizontal_speed = 0;
		vertical_speed = 0;
		
		//end animation
		if (image_index < 1)
		{
			image_speed = 0.0;
			image_index = 0;
		}
		
		if (++wait >= wait_duration)
		{
			wait = 0;
			time_passed = 0;
			enemy_direction = point_direction(x,y,xstart,ystart) + irandom_range(-45,45);
			x_to = x + lengthdir_x(enemy_wander_distance,enemy_direction);
			y_to = y + lengthdir_y(enemy_wander_distance,enemy_direction);
		}
	}	
	else//moving to destination
	{
		time_passed++;
		image_speed = 1.0;
		var _distance_to_go = point_distance(x,y,x_to,y_to);
		var _speed_this_frame = enemy_speed;
		
		if (_distance_to_go < enemy_speed)
		{
			_speed_this_frame = _distance_to_go;
		}
		
		enemy_direction = point_direction(x,y,x_to,y_to);
		horizontal_speed = lengthdir_x(_speed_this_frame,enemy_direction);
		vertical_speed = lengthdir_y(_speed_this_frame,enemy_direction);
		
		if (horizontal_speed != 0)
		{
			image_xscale = sign(horizontal_speed);
		}
		
		//collision
		var _has_enemy_collided = EnemyTileCollision();
	}
	
	//check for aggro
	if (++aggro_check >= aggro_check_duration)
	{
		aggro_check = 0;
		
		if (instance_exists(obj_belle)) && (point_distance(x,y,obj_belle.x,obj_belle.y) <= enemy_aggro_radius)
		{
			enemy_state = ENEMY_STATE.CHASE;
			target = obj_belle;
		}
	}
}

function DemonChase()
{
	sprite_index = sprite_move;
	
	if (instance_exists(target))
	{
		x_to = target.x;
		y_to = target.y;
		
		var _distance_to_go = point_distance(x,y,x_to,y_to);
		image_speed = 1.0;
		enemy_direction = point_direction(x,y,x_to,y_to);
		
		if (_distance_to_go > enemy_speed)
		{
			horizontal_speed = lengthdir_x(enemy_speed,enemy_direction);
			vertical_speed = lengthdir_y(enemy_speed,enemy_direction);
		}
		else
		{
			horizontal_speed = lengthdir_x(_distance_to_go,enemy_direction);
			vertical_speed = lengthdir_y(_distance_to_go,enemy_direction);
		}
		
		if (horizontal_speed != 0)
		{
			image_xscale = sign(horizontal_speed);
		}
		
		//collide
		EnemyTileCollision();
	}
	
	if (instance_exists(target)) && (point_distance(x,y,target.x,target.y) <= enemy_attack_radius)
	{
		enemy_state = ENEMY_STATE.ATTACK;
		sprite_index = sprite_attack;
		image_index = 0;
		image_speed = 1.0;
		
		// target 8 px past player
		x_to += lengthdir_x(8,enemy_direction);
		y_to += lengthdir_y(8,enemy_direction);
		
	}
}

function DemonAttack()
{
	//how fast to move
	var _speed = enemy_speed;
	
	//don't move while getting ready to jump
	if (image_index < 2)
	{
		_speed = 0;
	}
	
	//freeze animation while in mid-air and after landing
	if (floor(image_index) == 3) || (floor(image_index) == 5)
	{
		image_speed = 0;
	}
	
	//how far to jump
	var _distance_to_go = point_distance(x,y,x_to,y_to);
	
	//begin landing
	if (_distance_to_go < 4) && (image_index < 5)
	{
		image_speed = 1.0;
	}
	
	//move
	if (_distance_to_go > _speed)
	{
		enemy_direction = point_direction(x,y,x_to,y_to);
		horizontal_speed = lengthdir_x(_speed,enemy_direction);
		vertical_speed = lengthdir_y(_speed,enemy_direction);
		
		if (horizontal_speed != 0)
		{
			image_xscale = sign(horizontal_speed);
		}
		
		//collision
		if (EnemyTileCollision() == true)
		{
			x_to = x;
			y_to = y;
		}
	}
	else
	{
		x = x_to;
		y = y_to;
		
		if (floor(image_index) == 5)
		{
			enemy_state_target = ENEMY_STATE.CHASE;
			enemy_state_wait_duration = 15;
			enemy_state = ENEMY_STATE.WAIT;
		}
	}
}

function DemonHurt()
{
	sprite_index = sprite_hurt;
	var _distance_to_go = point_distance(x,y,x_to,y_to);
	
	if (_distance_to_go > enemy_speed)
	{
		image_speed = 1.0;
		enemy_direction = point_direction(x,y,x_to,y_to);
		horizontal_speed = lengthdir_x(enemy_speed,enemy_direction);
		vertical_speed = lengthdir_y(enemy_speed,enemy_direction);
		
		if (horizontal_speed != 0)
		{
			image_xscale = -sign(horizontal_speed);
		}
		
		//collision
		if (EnemyTileCollision())
		{
			x_to = x;
			y_to = y;
		}
		
		
	}
	else
	{
		x = x_to;
		y = y_to;
		
		if (enemy_state_previous != ENEMY_STATE.ATTACK)
		{
			enemy_state = enemy_state_previous;
		}
		else
		{
			enemy_state = ENEMY_STATE.CHASE;
		}
	}
}