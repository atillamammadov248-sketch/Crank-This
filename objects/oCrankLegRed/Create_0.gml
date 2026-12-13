center_x = room_width / 2;
center_y = room_height / 2;
radius   = 500;
deadzone = 100;

dir			 = 90;
target_dir   = 90;
smooth_speed = 0.02;

diff = 0;

min_spins   = 0;
max_spins   = 11.5;

min_dir     = 90 + (min_spins * 360); 
max_dir     = 90 + (max_spins * 360); 

global.TotalCranks = 0;

crankHandle  = instance_create_depth(x, y, depth-10, oCrankHandleRed);
crankHandleX = center_x + lengthdir_x(radius, dir);
crankHandleY = center_y + lengthdir_y(radius, dir);
