if (use_gradient) 
{
	draw_rectangle_colour(-32, -32, room_width + 32, room_height + 32, bg_col1, bg_col1, bg_col2, bg_col2, false);
} 
else 
{
    draw_rectangle_colour(-32, -32, room_width + 32, room_height + 32, bg_col1, bg_col1, bg_col1, bg_col1, false);
}

if (pattern_type == "stripes") 
{
	draw_set_alpha(0.1);
	draw_set_color(c_black);
    
	var _stripe_w = cell_size * 0.5;
	var _step = cell_size * 2;
    
	for (var _i = -room_height - _step; _i < room_width + room_height + _step; _i += _step) 
	{
		var _x1 = _i + scroll_offset;
		var _y1 = 0;
		var _x2 = _x1 - room_height;
		var _y2 = room_height;
        
		draw_primitive_begin(pr_trianglestrip);
		draw_vertex(_x1, _y1);
		draw_vertex(_x1 + _stripe_w, _y1);
		draw_vertex(_x2, _y2);
		draw_vertex(_x2 + _stripe_w, _y2);
		draw_primitive_end();
	}
	draw_set_alpha(1);
} 
else if (pattern_type == "checker") 
{
	draw_set_alpha(0.1);
	draw_set_color(c_black);
    
	var _cols = ceil(room_width / cell_size) + 4;
	var _rows = ceil(room_height / cell_size) + 4;
    
	for (var _c = -2; _c < _cols; _c++) 
	{
		for (var _r = -2; _r < _rows; _r++) 
		{
			if ((_c + _r) mod 2 == 0) 
			{
				var _x1 = (_c * cell_size) + scroll_offset;
				var _y1 = (_r * cell_size) + scroll_offset;
				draw_rectangle(_x1, _y1, _x1 + cell_size, _y1 + cell_size, false);
			}
		}
	}
	draw_set_alpha(1);
}
