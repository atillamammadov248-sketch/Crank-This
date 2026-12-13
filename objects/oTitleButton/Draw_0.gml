draw_set_font(FontMainMenu);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

var _col_top = make_color_rgb(255, 255, 255);
var _col_bot = make_color_rgb(250, 199, 72);

draw_text_transformed_colour(x + 4, y + 6, text_string, image_xscale*2, image_yscale*2, image_angle, c_black, c_black, c_black, c_black, 0.75);

draw_text_transformed_colour(x, y, text_string, image_xscale*2, image_yscale*2, image_angle, _col_top, _col_top, _col_bot, _col_bot, 1);

draw_set_halign(fa_left);
draw_set_valign(fa_top);
