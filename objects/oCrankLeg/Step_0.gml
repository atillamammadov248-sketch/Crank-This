if (instance_exists(oMousePlayer))
{
	var _dist = point_distance(x, y, mouse_x, mouse_y);
	
	if (place_meeting(x, y, oMousePlayer) && mouse_check_button(mb_left) && _dist > deadzone && oMousePlayer.dead != true) 
	{
		var _target_dir = point_direction(x, y, oMousePlayer.x, oMousePlayer.y);
		diff			= angle_difference(_target_dir, target_dir);
		
		target_dir		= clamp(target_dir + diff, min_dir, max_dir);
	}
}

//dir = lerp(dir, target_dir, smooth_speed); Old rotation smoothing thing = feel bad inc (gorillaz ref)

dir			= target_dir;
image_angle = dir + 90;

total_spins = floor((dir - 90) / 360);

var _net_angle = dir - 90;
if (_net_angle >= 0) { global.TotalCranks = floor(_net_angle / 360); } 
else				 { global.TotalCranks = ceil(_net_angle  / 360); }

if (instance_exists(oCrankHandle)) 
{
	crankHandle.x = x + lengthdir_x(radius, dir);
	crankHandle.y = y + lengthdir_y(radius, dir);
	
	crankHandle.image_xscale = 1.25;
	crankHandle.image_yscale = 1.25;
}

if (global.TotalCranks != last_crank && global.TotalCranks >= 1 && global.TotalCranks <= 11)
{
    audio_play_sound(crankEffect, 1, false);
    last_crank = global.TotalCranks;
}
