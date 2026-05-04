//set up camera
main_camera = view_camera[0];
camera_follow = obj_belle;
view_width_center = (camera_get_view_width(main_camera) * 0.5);
view_height_center = (camera_get_view_height(main_camera) * 0.5);
x_to = xstart;
y_to = ystart;


//shake
shake_length = 0;
shake_magnitude = 0;
shake_remain = 0;