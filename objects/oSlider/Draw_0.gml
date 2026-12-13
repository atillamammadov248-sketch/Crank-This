if (global.menu_page != "settings")
{
    exit;
}

var bar_width = 180;
var bar_height = 8;

var left = x - bar_width / 2;
var right = x + bar_width / 2;

draw_set_color(c_white);

draw_rectangle(
    left,
    y - bar_height / 2,
    right,
    y + bar_height / 2,
    true
);

draw_rectangle(
    left,
    y - bar_height / 2,
    left + bar_width * slider_value,
    y + bar_height / 2,
    false
);

draw_circle(
    left + bar_width * slider_value,
    y,
    7,
    false
);