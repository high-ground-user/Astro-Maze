if keyboard_check(vk_space) { 
    y_speed = -(speed_cap); 
	global.edit_mode = 0;
}


y += y_speed; 

if keyboard_check(vk_up) {
	if global.edit_mode = 1{
		x = mouse_x;
		y = mouse_y;
	
		y_speed = 0;
	}
}

if keyboard_check(vk_enter){
	x = mouse_x;
	y = mouse_y;
	
	y_speed = 0;
}