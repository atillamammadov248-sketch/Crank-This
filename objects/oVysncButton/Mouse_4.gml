event_inherited();

global.vsync = !global.vsync;

if (global.vsync) { display_set_timing_method(tm_countvsyncs); }
else			  { display_set_timing_method(tm_sleep); }

