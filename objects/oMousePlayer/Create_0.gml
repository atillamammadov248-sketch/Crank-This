window_set_cursor(cr_none);


x = mouse_x;
y = mouse_y;
xdraw = x;
ydraw = y;

prev_mouse_x = mouse_x;
prev_mouse_y = mouse_y;

state = "alive";
vsp   = 0;
grav  = 0.5;
rot_speed = 0;
vx = 0;
vy = 0;

restart_timer = 120;
dead		  = false;

mouse_sens    = 1.6; 

fire_frame = 0;

window_mouse_set(x, y);