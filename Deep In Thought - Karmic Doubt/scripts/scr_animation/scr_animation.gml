function AnimateSprite()
{
	//dividing frames per direction
	var _total_frames = sprite_get_number(sprite_index)/4;

	image_index = local_frame + (CARDINAL_DIRECTION * _total_frames);
	local_frame += sprite_get_speed(sprite_index) / FRAME_RATE;

	//if animation would loop on next step
	if (local_frame >= _total_frames)
	{
		is_animation_ending = true;
		local_frame -= _total_frames;
	}
	else 
	{
		is_animation_ending = false;
	}
}

function ActOutAnimation(_sprite,_end_script = -1)
{
	player_state = PlayerStateAct;
	sprite_index = _sprite;	
	animation_end_script = _end_script;	
	local_frame = 0;
	image_index = 0;
	AnimateSprite();
}