//lower alpha if player on ui
var _x1 = camera_get_view_x(view_camera[0]);
var _y1 = camera_get_view_y(view_camera[0]);
var _x2 = _x1 + camera_get_view_width(view_camera[0])*.3;
var _y2 = _y1 + camera_get_view_height(view_camera[0]*.3);

if (instance_exists(obj_belle))
{
	if (point_in_rectangle(obj_belle.x,obj_belle.y,_x1,_y1,_x2,_y2))
	{
		ui_alpha = .25;
	}
	else
	{
		ui_alpha = 1;
	}
}
