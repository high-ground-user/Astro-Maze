if (global.edit_mode) = 1{
		y_speed = 0;
		x_speed = 0;
}

keyboard_check(vk_space) {
	edit_mode = 0;
}

if (place_meeting(x-1, y, oSolid)) {
	x_speed = 0;
	show_debug_message("collision");
} else if (place_meeting(x, y, oRocketLeft)) {
	x_speed= -5;
	if global.edit_mode = 1{
		x_speed = 0
	}
}

if (place_meeting(x+1, y, oSolid)) {
	x_speed = 0;
	show_debug_message("collision");
} else if (place_meeting(x, y, oRocketRight)) {
	x_speed= 5;
	if global.edit_mode = 1{
		x_speed = 0
	}
}

if (place_meeting(x, y-1, oSolid)) {
	y_speed = 0;
	show_debug_message("collision");
} else if (place_meeting(x, y-1, oRocketUp)) {
	y_speed= -5;
	if global.edit_mode = 1{
		y_speed = 0;
	}
}

if (place_meeting(x, y+1, oSolid)) {
	y_speed = 0;
	show_debug_message("collision");
} else if (place_meeting(x, y-1, oRocketDown)) {
	y_speed= 5;
	if global.edit_mode = 1{
		y_speed = 0;
	}
}





if x_speed>0 {
	image_xscale = -1;
} else if x_speed<0 {
	image_xscale = 1;
}

if (place_meeting(x, y, oPortal_in1)){
	x = 61;
	y = 233;
	x_speed = 0;
	y_speed = 0;
	level = 2;
} 

if (place_meeting(x, y, oPortal_in2)){
	x = 1504;
	y = 320;
	x_speed = 0;
	y_speed = 0;
	level = 3;
}

if (place_meeting(x, y, oPortal_in3)){
	x = 832;
	y = 480;
	x_speed = 0;
	y_speed = 0;
	level = 4;
}

if (place_meeting(x, y, oPortal_in4)){
	room_goto(Level2);
	
	x_speed = 1;
	y_speed = 0;
	x = 8;
	y=56;
}

x += x_speed; 

y += y_speed;

if (y > room_height or y < 0 or x > room_width or x < 0) { // if the player is outside of the room
	if level = 1{
		x=level_x1;
		y=level_y1;
		x_speed = 0;
		y_speed = 0;
	}else if level = 2{
		x = oPortal_out1;
		y = oPortal_out1;
		x_speed = 0;
		y_speed = 0;
		
	}else if level = 3{
		x = 1504;
		y = 320;
		x_speed = 0;
		y_speed = 0;
	}else if level = 4{
		x = 832;
		y = 430;
		x_speed = 0;
		y_speed = 0;
	}	
}

if keyboard_check(vk_enter) { // if the player presses enter
	if level = 1{
		x=level_x1;
		y=level_y1;
		x_speed = 0;
		y_speed = 0;
		edit_mode = 1
	}else if level = 2{
		x = 64;
		y = 256;
		x_speed = 0;
		y_speed = 0;
	}else if level = 3{
		x = 1504;
		y = 320;
		x_speed = 0;
		y_speed = 0;
	}else if level = 4{
		x = 832;
		y = 480;
		x_speed = 0;
		y_speed = 0;
	}
	global.edit_mode = 1;
}

