if (room == TitleRoom)
{
	visible = false;
	exit;
}
visible = true;

x = room_width  - margin_x;
y = room_height - margin_y;

var _mx = instance_exists(oMousePlayer) ? oMousePlayer.x : mouse_x;
var _my = instance_exists(oMousePlayer) ? oMousePlayer.y : mouse_y;

if (position_meeting(_mx, _my, id)) 
{
	target_scale = 1.15;
	if (mouse_check_button_pressed(mb_left)) 
	{
		window_mouse_set_locked(false);
		room_transition(TitleRoom, tr_pixelate, 120);
	}
} 
else 
{
	target_scale = 1.0;
}

image_xscale = lerp(image_xscale, target_scale, 0.2);
image_yscale = lerp(image_yscale, target_scale, 0.2);
