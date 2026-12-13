draw_set_font(FontThing);

draw_set_halign(fa_center);
draw_set_valign(fa_top);

var seconds = ceil(global.countdown		 / room_speed); //Says something about decrepraiton or whatever, not gonna care TOO hard, fix later if time.
var danger  = 1 - clamp(global.countdown / (10 * room_speed), 0, 1);
var shake   = danger * 8;

//var scale = 1 + sin(current_time / 60) * danger * 0.6;
var scale   = 1 + max(0, sin(current_time / 45)) * danger * 0.8;
draw_set_color(c_red);

if (seconds <= 3)
{
    draw_set_color(c_black);
    shake *= 2;
    scale += 0.3;
}

var xx = x + random_range(-shake, shake);
var yy = y + random_range(-shake, shake);

draw_text_transformed(xx, yy, string(seconds), scale, scale, 0);


draw_set_color(c_white);
draw_set_halign(fa_left);
draw_set_valign(fa_top);