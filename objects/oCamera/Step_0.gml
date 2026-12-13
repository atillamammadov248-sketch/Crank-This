if (shake_power > 0) 
{
    var _shake_x = random_range(-shake_power, shake_power);
    var _shake_y = random_range(-shake_power, shake_power);
    
    camera_set_view_pos(view_camera[0], _shake_x, _shake_y);
    
    shake_power = max(0, shake_power - shake_fade);
} 
else 
{
    camera_set_view_pos(view_camera[0], 0, 0);
}
