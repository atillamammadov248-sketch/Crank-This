color  = merge_color(color, target_color, 0.15);

active = (menu_page == global.menu_page);

if (menu_page == global.menu_page)
{
    x = lerp(x, target_x, slide_speed);
}
else
{
    x = lerp(x, slide_x, slide_speed);
}

image_xscale = lerp(image_xscale, target_scale, 0.2);
image_yscale = lerp(image_yscale, target_scale, 0.2);
