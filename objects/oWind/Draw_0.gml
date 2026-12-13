var _perp_dir	  = wind_dir + 90;
var _base_seg_len = clamp(6 + (wind_force * 2.5), 7, 18);

for (var i = 0; i < streak_count; i++) 
{
	var _life_prog = streak_life[i] / streak_max_life[i];
	var _life_fade = sin(_life_prog * pi);
	var _base_alpha = streak_alpha[i] * _life_fade;
    
	var _segments = streak_is_big[i] ? 24 : 14;
	var _seg_len = _base_seg_len * streak_scale[i];

	var _px, _py;
	_px[0] = streak_x[i];
	_py[0] = streak_y[i];

	for (var s = 1; s <= _segments; s++) 
	{
		var _base_x = streak_x[i]		  - lengthdir_x(s * _seg_len, wind_dir);
		var _base_y = streak_y[i]		  - lengthdir_y(s * _seg_len, wind_dir);
		var _wave   = sin(streak_phase[i] - (s * 0.22)) * streak_amp[i];

		_px[s] = _base_x + lengthdir_x(_wave, _perp_dir);
		_py[s] = _base_y + lengthdir_y(_wave, _perp_dir);
	}

	if (streak_is_big[i]) 
	{
		for (var s = 1; s <= _segments; s++) 
		{
			var _seg_fade = sin((s / _segments) * pi);
			draw_set_alpha(_base_alpha * _seg_fade * 0.8);
			draw_line_width_color(_px[s - 1], _py[s - 1], _px[s], _py[s], 6, c_black, c_black);
		}

		for (var s = 1; s <= _segments; s++) 
		{
			var _seg_fade = sin((s / _segments) * pi);
			draw_set_alpha(_base_alpha * _seg_fade);
			draw_line_width_color(_px[s - 1], _py[s - 1], _px[s], _py[s], 3, c_white, c_white);
		}
	} 
	else 
	{
		for (var s = 1; s <= _segments; s++) 
		{
			var _seg_fade = sin((s / _segments) * pi);
			draw_set_alpha(_base_alpha * _seg_fade);
			draw_line_color(_px[s - 1], _py[s - 1], _px[s], _py[s], c_white, c_white);
		}
	}
}
draw_set_alpha(1);
