//draw box
draw_sprite_stretched(spr_text_backgrounds,background,x1,y1,x2-x1,y2-y1);

//
SetUpText();


var _x,_y;
_x = text_x;
_y = text_y;

//
var _print = string_copy(text_message,1,text_progress);
draw_text(_x,_y,_print);
//
if (responses[0] != -1) && (text_progress >= string_length(text_message))
{
	for (var i = 0; i < array_length(responses);i++)
	{
		_print = responses[i];
		
		response_box_y = y1 - ((array_length(responses)-i)*(response_box_height+response_box_margin));
		response_box_width = (response_box_border*2)+(string_length(responses[i])*5);
		response_box_x = x2_target - response_box_width;
		
		response_background = (background+1)*2;
		
		if (selected_response == i)
		{
			response_background -= 1;
			draw_sprite(spr_response_arrows,background,response_box_x-response_box_margin,response_box_y+(response_box_height/2));
		}
		
		draw_sprite_stretched(spr_response_backgrounds,response_background,response_box_x,response_box_y,response_box_width,response_box_height);
		
		
		
		
		_x = response_box_x+response_box_border+response_box_padding;
		_y = response_box_y-text_offset;
		
		//
		draw_text(_x,_y,_print);
	}
}
