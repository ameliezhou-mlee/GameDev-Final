if(is_shaking)
{
	shake_time -= 1;
	var _xval = choose(-shake_magnitude,shake_magnitude);
	var _yval = choose(-shake_magnitude,shake_magnitude);
	camera_set_view_pos(view_camera[0], og_camera_x + _xval, og_camera_y + _yval);
	
	if(shake_time <= 0)
	{
		shake_magnitude -= shake_fade;
		
		if(shake_magnitude <= 0)
		{
			camera_set_view_pos(view_camera[0], og_camera_x, og_camera_y);
			is_shaking = false;
		}
		
	}
}
