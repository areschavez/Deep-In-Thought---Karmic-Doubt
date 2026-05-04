var _camera_x = camera_get_view_x(view_camera[0]);
var _camera_y = camera_get_view_y(view_camera[0]);

var _parallax_1 = .5;
var _parallax_2 = .25;

draw_sprite_tiled(background,0,_camera_x*_parallax_1,_camera_y*_parallax_1);

draw_sprite_tiled(background,1,_camera_x*_parallax_2,_camera_y*_parallax_2);