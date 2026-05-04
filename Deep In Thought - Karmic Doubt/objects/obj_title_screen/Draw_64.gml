if (title_visible > 0)
{
	draw_sprite(spr_menu_text,0,0,-RESOLUTION_HEIGHT+title_visible*RESOLUTION_HEIGHT);
	
	draw_set_alpha(title_visible*sin(get_timer()* 0.000001*pi));
	
	draw_sprite(spr_menu_text,1,0,0);
	draw_set_alpha(1.0);
}

if (slots_visible > 0) && (title_visible < .5)
{
	//draw saves
	draw_set_alpha(slots_visible);
	
	draw_sprite(spr_menu_text,2,0,0);
	
	for(var _slot = 0; _slot <= 2; _slot++)
	{
		box_y = box_margin + (_slot*(box_margin+box_height));
		text_y = box_y;
		//var _y = (_slot*24);
		//var _x = 32;
		var _image = 3;
		
		if (slot_selected == _slot)
		{
			_image = 4;
			draw_sprite(spr_menu_arrow,0,box_x - box_margin,box_y + box_height/2);
		}
		
		draw_sprite_stretched(spr_text_backgrounds,_image,box_x,box_y,box_width,box_height);
		
		//
		SetUpText();
		
		if (slot_data[_slot] == -1)
		{
			draw_text(text_x,text_y-text_offset,"Start New Game");
		}
		else
		{
			draw_text(text_x,text_y-text_offset,RoomToAreaName(slot_data[_slot][? "room"]));
			
			//draw health
			
			var _player_health = slot_data[_slot][? "belle_health"];
			var _player_max_health = slot_data[_slot][? "belle_max_health"];
			var _player_health_fraction = frac(_player_health);
			
			_player_health -= _player_health_fraction;
			
			for (var i = 1; i <= _player_max_health;i++)
			{
				var _image_index = (i > _player_health);
				if (i == _player_health+1)
				{
					_image_index += (_player_health_fraction>0);
					_image_index += (_player_health_fraction>0.25);
					_image_index += (_player_health_fraction>0.5);
				}
				
				draw_sprite_stretched(spr_health,_image_index,text_x+((i-1)*(heart_size+(heart_margin*2))),box_y+(box_height/2)+heart_margin,heart_size,heart_size);
			}
			
			// draw coins
			//draw_sprite_stretched(spr_coin_ui,0,96,_y+9,4,4);
			//draw_text_transformed(100,_y+9.5,slot_data[_slot][? "belle_coins"],.5,.5,0);
		}
	}
	draw_set_alpha(1.0);
}