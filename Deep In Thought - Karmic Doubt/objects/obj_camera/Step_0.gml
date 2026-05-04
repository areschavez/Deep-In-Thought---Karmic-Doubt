//update camera

//update destination
if (instance_exists(camera_follow))
{
	x_to = camera_follow.x;
	y_to = camera_follow.y;
}

//update object position
x += (x_to - x)/15;
y += (y_to - y)/15;

//keep camera centered

x = clamp(x,view_width_center,room_width - view_width_center);
y = clamp(y,view_height_center,room_height - view_height_center);

//screen shake
x += random_range(-shake_remain, shake_remain);
y += random_range(-shake_remain,shake_remain);

shake_remain = max(0,shake_remain - (shake_magnitude/shake_length)); //redo later if there is an issue


//set position
camera_set_view_pos(main_camera,x - view_width_center,y - view_height_center);