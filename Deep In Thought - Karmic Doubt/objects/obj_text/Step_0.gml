// updating progress
linear_interpolation += (1 - linear_interpolation)/40;
text_progress += global.text_speed;

//updating box
x1 = lerp(x1,x1_target,linear_interpolation);
x2 = lerp(x2,x2_target,linear_interpolation);

//Cycle responses
key_up = keyboard_check_pressed(vk_up);
key_down = keyboard_check_pressed(vk_down);
selected_response += (key_down-key_up);

var _max = array_length(responses)-1;
var _min = 0;

if(selected_response > _max)
{
	selected_response = _min;
}
if (selected_response < _min)
{
	selected_response = _max;
}


//eliminating 
if (keyboard_check_pressed(ord("Z")))
{
	var _message_length = string_length(text_message);
	
	if (text_progress >= _message_length)
	{
		if(responses[0] != -1)
		{
			with(origin_instance)
			{
				DisplayDialogue(other.response_script[other.selected_response]);
			}
		}
		
		instance_destroy();
		if (instance_exists(obj_text_queue))
		{
			with (obj_text_queue)
			{
				//might be unnecesary
				ticket--;
			}
		}else
		{
			with (obj_belle)
			{
				player_state = last_state;
			}
		}
	}
	else
	{
		if(text_progress > 2)
		{
			text_progress = _message_length;
		}
	}
}

//