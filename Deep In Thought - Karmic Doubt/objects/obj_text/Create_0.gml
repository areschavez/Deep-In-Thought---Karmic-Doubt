//box settings
box_margin = 4;
box_border = 4;
box_padding = 2;
box_height = RESOLUTION_HEIGHT*0.50;
box_width = RESOLUTION_WIDTH-(box_margin*2);

//coordinates
x1 = RESOLUTION_WIDTH/2;
y1 = RESOLUTION_HEIGHT - box_height - box_margin;
x2 = RESOLUTION_WIDTH/2;
y2 = RESOLUTION_HEIGHT-box_margin;
x1_target = box_margin;
x2_target = RESOLUTION_WIDTH-box_margin;

//progress
linear_interpolation = 0;
text_progress = 0;

//
selected_response = 0;

//text settings
text_offset = 4;
text_x = box_margin+box_border+box_padding;
text_y = y1 + box_border + box_padding-text_offset;
text_width = box_width - ((box_padding+box_border)*2);

//response settings
response_box_margin = 1;
response_box_border =2;
response_box_padding = 1;
response_box_height = (response_box_border*2) + 8;
response_box_width = 0;
response_box_x = 0;
response_box_y = 0;

//