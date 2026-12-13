wind_dir = 0;	// 0 = right, 90 = up, 180 = left, 270 = down
wind_force = 3;

streak_count = 16;
for (var i = 0; i < streak_count; i++) 
{
	streak_x[i] = random_range(bbox_left, bbox_right);
	streak_y[i] = random_range(bbox_top, bbox_bottom);
    
	streak_is_big[i] = (random(1) < 0.35);
	streak_scale[i]  = streak_is_big[i] ? random_range(1.8, 2.6) : random_range(0.55, 0.9);
    
	streak_spd[i]	 = wind_force * random_range(3.5, 5.5) * (streak_is_big[i] ? 1.2 : 0.9);
	streak_phase[i]  = random(360);
	streak_amp[i]	 = (random_range(4, 7) + (wind_force * 1.5)) * streak_scale[i];
    
	streak_alpha[i]  = streak_is_big[i] ? random_range(0.7, 0.95) : random_range(0.28, 0.45);
    
	streak_max_life[i] = irandom_range(50, 85);
	streak_life[i]	 = irandom(streak_max_life[i]);
}
