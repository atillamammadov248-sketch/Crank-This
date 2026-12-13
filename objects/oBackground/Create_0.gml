//depth = 1000;

pattern_type  = "stripes";
use_gradient  = true; 

scroll_offset = 0;
scroll_speed  = 0.8;
cell_size	  = 64;

bg_col1 = make_color_rgb(80, 201, 206);
bg_col2 = make_color_rgb(114, 161, 229);

switch (room) 
{
	case TitleRoom:
		bg_col1 = make_colour_rgb(24, 34, 56);
		bg_col2 = make_colour_rgb(14, 20, 36);
		pattern_type = "checker";
		break;
	
    case Room1: case Room4: case Room7:
        bg_col1 = choose(make_color_rgb(152, 131, 229), make_color_rgb(108, 92, 231), make_color_rgb(114, 161, 229), make_color_rgb(80, 201, 206), make_color_rgb(46, 56, 46));
        bg_col2 = choose(make_color_rgb(152, 131, 229), make_color_rgb(108, 92, 231), make_color_rgb(114, 161, 229), make_color_rgb(80, 201, 206), make_color_rgb(46, 56, 46));
		pattern_type = choose("stripes", "checker");
        break;
        
    case Room2: case Room5: case Room8: case Room10:
        bg_col1 = choose(make_color_rgb(24, 31, 28), make_color_rgb(39, 64, 41), make_color_rgb(49, 92, 43), make_color_rgb(96, 113, 47), make_color_rgb(158, 169, 63));
        bg_col2 = choose(make_color_rgb(24, 31, 28), make_color_rgb(39, 64, 41), make_color_rgb(49, 92, 43), make_color_rgb(96, 113, 47), make_color_rgb(158, 169, 63));
		pattern_type = choose("stripes", "checker");
        break;
        
    case Room3: case Room6: case Room9:
        bg_col1 = choose(make_color_rgb(29, 47, 111), make_color_rgb(131, 144, 250), make_color_rgb(250, 199, 72), make_color_rgb(224, 90, 71), make_color_rgb(248, 141, 173));
        bg_col2 = choose(make_color_rgb(29, 47, 111), make_color_rgb(131, 144, 250), make_color_rgb(250, 199, 72), make_color_rgb(224, 90, 71), make_color_rgb(248, 141, 173));
		pattern_type = choose("stripes", "checker");
        break;
        
    case Room11:
        bg_col1 = make_color_rgb(255, 0, 0);
		bg_col2 = make_color_rgb(255, 0, 0);
		pattern_type = "none";
        break;
		
	case RoomYouWon:
		use_gradient = true;
		pattern_type = "checker";
		scroll_speed = 1.2;
		bg_col1 = make_color_rgb(250, 199, 72);
		bg_col2 = make_color_rgb(212, 118, 28);
		break;
}

//_col = noone;
randomise();
global.randomCounter = irandom_range(0, 5);