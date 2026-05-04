title_visible = 0.0;

key_pressed = false;
slots_visible = 0.0;
slot_selected = 0;
loading_started = false;

for (var _slot = 0; _slot <= 2; _slot++ )
{
	var _file_name = "save" + string(_slot) + ".sav";
	
	if (file_exists(_file_name))
	{
		slot_data[_slot] = LoadStringFromFile(_file_name);
	}
	else
	{
		slot_data[_slot] = -1;
	}
}


//settings
box_margin = 2;
box_border = 4;
box_padding = 2;
box_height = (RESOLUTION_HEIGHT/3)-(box_margin*2);
box_width = (RESOLUTION_WIDTH*0.65)-(box_margin*2);
box_x = (RESOLUTION_WIDTH*0.35)+box_margin;
box_y = box_margin;


//text settings
text_x = box_x+box_border+box_padding;
text_y = box_y + box_border + box_padding;
text_width = box_width - ((box_padding+box_border)*2);
text_offset = 2;

//
heart_size = 4;
heart_margin =1;