//draw box
draw_sprite_stretched(spr_response_arrows,background,x1,y1,x2-x1,y2-y1);

//
SetUpText();

//
var _print = string_copy(text_message,1,text_progress);

//
if (responses[0] != -1) && (text_progress >= string_length(text_message))
{
	for (var i = 0; i < array_length(responses);i++)
	{
		
		_print += "\n";
		if (i == selected_response)
		{
			_print += "-> ";
		}
		
		_print += responses[i];
		
		if (i== selected_response)
		{
			_print += " <-";
		}
		
	}
}

//
draw_text(text_x,text_y,_print);