if (position_meeting(obj_belle.x,obj_belle.y,id))
{
	image_alpha = max(image_alpha - 0.04,0.25);
}
else
{
	image_alpha = min(image_alpha + 0.04,1.0);
}
