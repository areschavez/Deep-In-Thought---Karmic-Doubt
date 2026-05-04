//
pause_options = 
[
	"Continue",
	"Go back to title",
	"Quit to Desktop"
];

pause_option_selected = 0;

//
ui_alpha = 1;

//settings
text_offset = 6;

heart_size = sprite_get_width(spr_health);
heart_margin = 1;

ui_box_border = 4;
ui_box_width = (ui_box_border*2) + heart_margin + ((heart_size+heart_margin)*global.belle_max_health);
ui_box_height = heart_size + (heart_margin+ui_box_border)*2;

heart_y = heart_margin + ui_box_border;
//
item_box_border = 2;
item_box_x = ui_box_border;
item_box_y = ui_box_height + item_box_border;

item_size = sprite_get_width(spr_item_ui);
item_box_size = item_size + (item_box_border*2);

item_x = item_box_x + item_box_border; 
item_y = item_box_y + item_box_border;

ammo_text_x = item_x + item_size - 1;
ammo_text_y = item_y + item_size - text_offset;
ammo_text_size = 0.75;

//
coin_width = sprite_get_width(spr_coin_ui);
coin_height = sprite_get_height(spr_coin_ui);
coin_margin = 1;

coin_x = item_box_x+ item_box_size + item_box_border + coin_margin;
coin_y = item_box_y+item_box_border+coin_margin;

coin_text_x = coin_x + coin_width + coin_margin;
coin_text_y = coin_y - text_offset;