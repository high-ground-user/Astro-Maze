if keyboard_check(vk_space) { 
    x_speed = -(speed_cap); 
	global.edit_mode = 0;
}

if keyboard_check(vk_left) {
	if global.edit_mode = 1{
		x = mouse_x;
		y = mouse_y;
	
		x_speed = 0;
	}
}

if keyboard_check(vk_enter){
	x = mouse_x;
	y = mouse_y;
	
	x_speed = 0;
}

x += x_speed; 
