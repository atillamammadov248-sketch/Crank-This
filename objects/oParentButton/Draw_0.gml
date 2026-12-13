draw_set_font(FontMainMenu);

draw_set_halign(fa_center);
draw_set_valign(fa_middle);

draw_set_color(color);

draw_text_transformed(x, y, text_string, image_xscale, image_yscale, image_angle);

draw_set_color(c_white);

draw_set_halign(fa_left);
draw_set_valign(fa_top);

if (checkbox)
{
	var box_size = 18;
	var box_x    = x + 120;
	var box_y    = y;

	var enabled  = false;

	switch (checkbox_type)
	{
		case 1: enabled = global.fullscreen; break;
		case 2: enabled = global.vsync;		 break;
    }

	draw_set_color(color);

	draw_rectangle(box_x - box_size / 2, box_y - box_size / 2, box_x + box_size / 2, box_y + box_size / 2, !enabled);
	draw_rectangle(box_x - box_size / 2, box_y - box_size / 2, box_x + box_size / 2, box_y + box_size / 2, true);
}