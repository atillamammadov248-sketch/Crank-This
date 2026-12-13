/*

sorry old code from previous jam I did so I kept it here just in case but I moved it to draw event


draw_set_font(FontCorrect);

draw_set_halign(fa_center);
draw_set_valign(fa_top);

var seconds = ceil(global.countdown / room_speed);
var danger  = 1 - clamp(global.countdown / (10 * room_speed), 0, 1);
var shake   = danger * 8;

//var scale = 1 + sin(current_time / 60) * danger * 0.6;
var scale   = 1 + max(0, sin(current_time / 45)) * danger * 0.8;
draw_set_color(c_white);

if (seconds <= 3)
{
    draw_set_color(c_red);
    shake *= 2;
    scale += 0.3;
}

var xx = display_get_gui_width() / 2 + random_range(-shake, shake);
var yy = 20 + random_range(-shake, shake);

draw_text_transformed(xx, yy, string(seconds), scale, scale, 0);


draw_set_color(c_white);
draw_set_halign(fa_left);
draw_set_valign(fa_top);