if (!dragging)
{
	switch (slider_type)
	{
	    case 0: slider_value = global.master_volume; break;
		case 1: slider_value = global.music_volume;  break;
	    case 2: slider_value = global.sfx_volume;	 break;
	    case 3: slider_value = global.sensitivity;	 break;
	}
}

if (global.menu_page == "settings") { target_x = base_x; }
else								{ target_x = base_x + 1920; }

x = lerp(x, target_x, slide_speed);

if (global.menu_page == "settings")
{
    if (mouse_check_button_pressed(mb_left))
    {
		var left  = x - 90;
		var right = x + 90;
		
        if (mouse_x >= left && mouse_x <= right && mouse_y >= y - 15 && mouse_y <= y + 15) { dragging = true; }
    }
}

if (dragging)
{
    var left	 = x - 90;

    slider_value = clamp((mouse_x - left) / 180, 0, 1);

    switch (slider_type)
    {
        case 0: global.master_volume = slider_value; break;
        case 1: global.music_volume  = slider_value; break;
        case 2: global.sfx_volume    = slider_value; break;
		case 3: global.sensitivity   = slider_value; break;
    }

    update_audio_volume();
}

if (dragging && mouse_check_button_released(mb_left)) { dragging = false; }
