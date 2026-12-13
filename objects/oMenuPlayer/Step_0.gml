x = lerp(x, mouse_x, 0.35);
y = lerp(y, mouse_y, 0.35);

if (room == RoomYouWon)
{
	sprite_index = MainMenuCursorSprite;
	image_xscale = lerp(image_xscale, 1.0, 0.2);
	image_yscale = lerp(image_yscale, 1.0, 0.2);
}
else 
{
	var _t = clamp((x - (room_width * 0.45)) / (room_width * 0.20), 0, 1);
	var _blend = _t * _t * (3 - 2 * _t);

	if (_blend > 0.5) 
	{
		sprite_index   = MainMenuCursorSprite;
		var _big_scale = lerp(0.5, 1.0, (_blend - 0.5) * 2);
		image_xscale   = lerp(image_xscale, _big_scale, 0.2);
		image_yscale   = lerp(image_yscale, _big_scale, 0.2);
	} 
	else 
	{
		sprite_index	 = MouseNorm_1_2;
		var _small_scale = lerp(1.0, 1.8, _blend * 2);
		image_xscale	 = lerp(image_xscale, _small_scale, 0.2);
		image_yscale	 = lerp(image_yscale, _small_scale, 0.2);
	}
}