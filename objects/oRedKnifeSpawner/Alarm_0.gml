var _knife = instance_create_layer(x, y, layer, oRedKnife);

_knife.speed = _speed;
if (_flipped == false)
{
	_knife.image_xscale = 1;
} 
else 
{
	_knife.image_xscale = -1;
}

if (instance_exists(oMousePlayer)) 
{
	_knife.direction   = point_direction(x, y, oMousePlayer.x, oMousePlayer.y);
	_knife.image_angle = point_direction(x, y, oMousePlayer.x, oMousePlayer.y);
}

alarm[0] = fire_rate;
