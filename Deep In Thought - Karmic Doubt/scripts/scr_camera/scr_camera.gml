function ScreenShake(magnitude,frames)
{
	with(global.instance_camera)
	{
		if(magnitude > shake_remain)
		{
			shake_magnitude = magnitude;
			shake_remain = shake_magnitude;
			shake_length = frames;
		}
	}
}