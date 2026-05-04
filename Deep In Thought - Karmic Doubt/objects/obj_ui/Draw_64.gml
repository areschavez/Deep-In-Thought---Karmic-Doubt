//draw ui
//draw box
ui_box_width = (ui_box_border*2) + heart_margin + ((heart_size+heart_margin)*global.belle_max_health);
draw_sprite_stretched_ext(spr_text_backgrounds,5,0,0,ui_box_width,ui_box_height,c_white,ui_alpha);

//draw health
var _belle_health = global.belle_health;
var _belle_max_health = global.belle_max_health;
var _belle_health_fraction = frac(_belle_health);

_belle_health -= _belle_health_fraction;

for (var i = 1; i <= _belle_max_health; i++)
{
	var _image_index = (i > _belle_health);
	if (i == _belle_health+1)
	{
		_image_index += (_belle_health_fraction > 0);
		_image_index += (_belle_health_fraction > 0.25);
		_image_index += (_belle_health_fraction > 0.5);
	}
	
	draw_sprite_ext(spr_health,_image_index,ui_box_border+heart_margin+((i-1)*((heart_size+heart_margin))),heart_y,1,1,0,c_white,ui_alpha);
}

//draw coins

draw_sprite_ext(spr_coin_ui,0,coin_x,coin_y,1,1,0,c_white,ui_alpha);

//coin text
SetUpText(,,,COLOR_PINK_LIGHT);

var _string = string(global.belle_coins);

draw_text_colour(coin_text_x,coin_text_y,_string,c_white,c_white,c_white,c_white,ui_alpha);

//item box
draw_sprite_stretched_ext(spr_ui_box,0,item_box_x,item_box_y,item_box_size,item_box_size,c_white,ui_alpha);

if (global.does_player_have_items)
{
	draw_sprite_ext(spr_item_ui,global.player_equiped,item_x,item_y,1,1,0,c_white,ui_alpha);
	
	if (global.player_ammo[global.player_equiped] != -1)
	{
		if (global.player_ammo[global.player_equiped] == global.player_ammo_max[global.player_equiped])
		{
			SetUpText(,,,COLOR_PINK,ui_alpha);
		}
		else
		{		
			SetUpText(,,,COLOR_PINK_LIGHT,ui_alpha);
		}
		
		draw_text_transformed
		(
			ammo_text_x,
			ammo_text_y,
			string(global.player_ammo[global.player_equiped]),
			ammo_text_size,
			ammo_text_size,
			0
		);
	}
}

//pause
if (global.is_game_paused)
{
	draw_set_colour(COLOR_PINK);
	draw_set_alpha(0.75);
	draw_rectangle(0,0,RESOLUTION_WIDTH,RESOLUTION_HEIGHT,false);
	draw_set_alpha(1.0);
	
	SetUpText(,fa_middle,,COLOR_PURPLE_DARK);
	
	draw_text(RESOLUTION_WIDTH*0.5,RESOLUTION_HEIGHT*0.5,"...Game Paused...");
	
	for (var i = 0; i < array_length(pause_options); i++)
	{
		var _print = "";
		if (i == pause_option_selected)
		{
			_print += "> " + pause_options[i] + " <"
		}
		else
		{
			_print += pause_options[i];
			draw_set_alpha(0.7);
		}
		
		draw_text(RESOLUTION_WIDTH*0.5,RESOLUTION_HEIGHT*0.5+9+(i*6),_print);
		draw_set_alpha(1.0);
	}
}

SetUpText();