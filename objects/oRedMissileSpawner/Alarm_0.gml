if (instance_exists(oMousePlayer) && oMousePlayer.state == "alive") 
{
	var _missile = instance_create_layer(x, y, layer, oRedMissile);
	_missile.dir = point_direction(x, y, oMousePlayer.x, oMousePlayer.y);
	_missile.image_angle = _missile.dir;
}

alarm[0] = fire_rate;
