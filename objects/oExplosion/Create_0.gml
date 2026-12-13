audio_play_sound(lumora_studios_pixel_explosion_319166, 10, false, 1, 0, random_range(0.9, 1.1));

if (instance_exists(oCamera)) { oCamera.shake_power = 12; }

ps = part_system_create();
part_system_depth(ps, depth - 1);

pt_fire = part_type_create();
part_type_shape(pt_fire, pt_shape_circle);
part_type_size(pt_fire, 0.4, 0.9, -0.02, 0);
part_type_color3(pt_fire, c_yellow, c_orange, c_dkgray);
part_type_alpha3(pt_fire, 1, 0.8, 0);
part_type_life(pt_fire, 20, 35);
part_type_speed(pt_fire, 2, 7, -0.15, 0);
part_type_direction(pt_fire, 0, 360, 0, 0);

pt_spark = part_type_create();
part_type_shape(pt_spark, pt_shape_pixel);
part_type_size(pt_spark, 2, 4, 0, 0);
part_type_color2(pt_spark, c_white, c_yellow);
part_type_alpha2(pt_spark, 1, 0);
part_type_life(pt_spark, 15, 25);
part_type_speed(pt_spark, 6, 14, -0.2, 0);
part_type_direction(pt_spark, 0, 360, 0, 0);
part_type_gravity(pt_spark, 0.3, 270);

part_particles_create(ps, x, y, pt_fire, 22);
part_particles_create(ps, x, y, pt_spark, 18);

alarm[0] = 40;
