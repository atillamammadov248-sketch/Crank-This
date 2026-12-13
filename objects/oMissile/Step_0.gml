if (alarm[0] > 0 && instance_exists(oMousePlayer) && oMousePlayer.state == "alive")
{
	var _diff = angle_difference(point_direction(x, y, oMousePlayer.x, oMousePlayer.y), dir);
	dir		 += _diff * 0.1;
	image_angle = dir;

	var _dis = min(point_distance(x, y, oMousePlayer.x, oMousePlayer.y), 5);
	spd		 = _dis;

	var _move_x = lengthdir_x(spd, dir);
	var _move_y = lengthdir_y(spd, dir);

	x += _move_x;
	y += _move_y;
	
}
else 
{
	spd = lerp(spd, 10, 0.05);
	x  += lengthdir_x(spd, dir);
	y  += lengthdir_y(spd, dir);
}