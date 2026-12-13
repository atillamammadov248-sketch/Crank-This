switch (state)
{
	case "alive":
		var _sens = variable_global_exists("sensitivity") ? lerp(0.5, 3.0, global.sensitivity) : 1.75;
		
		var _dx = 0;
		var _dy = 0;
		
		if (window_mouse_get_locked()) 
		{
			_dx = window_mouse_get_delta_x() * _sens;
			_dy = window_mouse_get_delta_y() * _sens;
		}
		else
		{
			_dx = (mouse_x - prev_mouse_x) * _sens;
			_dy = (mouse_y - prev_mouse_y) * _sens;
		}
		
		prev_mouse_x = mouse_x;
		prev_mouse_y = mouse_y;

		var _wind = instance_place(x, y, oWind);

		if (_wind != noone) 
		{
			var _wx = lengthdir_x(1, _wind.wind_dir);
			var _wy = lengthdir_y(1, _wind.wind_dir);

			var _align = dot_product(_dx, _dy, _wx, _wy);
			
			var _move_mult = (_align < 0) ? 0.65 : 1.45;

			x += (_dx * _move_mult) + (_wx * _wind.wind_force);
			y += (_dy * _move_mult) + (_wy * _wind.wind_force);
		}
		else 
		{
			x += _dx;
			y += _dy;
		}
		
		x = clamp(x, 16, room_width  - 16);
		y = clamp(y, 16, room_height - 16);
		
		xdraw = lerp(xdraw, x, 0.9);
		ydraw = lerp(ydraw, y, 0.9);
		
		var _knife   = place_meeting(x, y, oKnife);
		var _missile = instance_place(x, y, oMissile);
		var _redKnife   = place_meeting(x, y, oRedKnife);
		var _redMissile = instance_place(x, y, oRedMissile);
		
		if (_knife || _missile != noone || _redKnife || _redMissile != noone) 
		{
			if (_knife)  { audio_play_sound(snd_knife_hit, 10, false); }
			if (_missile != noone) 
			{
				instance_create_depth(_missile.x, _missile.y, depth - 1, oExplosion);
				instance_destroy(_missile);
			}
			if (_redKnife)  { audio_play_sound(snd_knife_hit, 10, false); }
			if (_redMissile != noone) 
			{
				instance_create_depth(_redMissile.x, _redMissile.y, depth - 1, oExplosion);
				instance_destroy(_redMissile);
			}
			
			state = "falling";
			vsp = -6; 
			rot_speed = choose(-5, 5);

			switch (room) 
			{
				case Room1: case Room2:   sprite_index = MouseDead_1_2;  break;
				case Room3: case Room4:   sprite_index = MouseDead_3_4;  break;
				case Room5: case Room6:   sprite_index = MouseDead_5_6;  break;
				case Room7: case Room8:   sprite_index = MouseDead_7_8;  break;
				case Room9: case Room10:  sprite_index = MouseDead_9_10; break;
				case Room11:			  sprite_index = MouseDead_11;	 break;
			}
		}
		dead = false;
		break;
		
	case "falling":
		vsp += grav;
		y += vsp;
		image_angle += rot_speed;

		xdraw = x;
		ydraw = y;

        if (y > room_height + 64) 
		{
			state = "ghost";
			sprite_index = MouseGhost; 
			image_angle  = 0;                
			image_alpha  = 0.7;              

			x = room_width / 2;
			y = room_height + 32;
			xdraw = x;
			ydraw = y;
		}
		dead = false;
		break;

	case "ghost":
		dead = true;
		var _target_y = room_height / 2;
		y = lerp(y, _target_y, 0.05);
        
		x = (room_width / 2) + sin(current_time * 0.005) * 20;

		xdraw = lerp(xdraw, x, 0.7);
		ydraw = lerp(ydraw, y, 0.7);
		
		if (abs(y - _target_y) < 15) 
		{
			restart_timer -= 1;
			
			if (restart_timer <= 0) 
			{
				room_transition(room, tr_fade, 120);
			}
		}
		
		break;
}

