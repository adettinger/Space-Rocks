max_speed = 8;

if keyboard_check(vk_up) {
	motion_add(image_angle, 0.1);
	if speed > 5 {
		speed = 5;
	}
}
if keyboard_check(vk_left) {
	image_angle += 4;
}
if keyboard_check(vk_right) {
	image_angle -= 4;
}
if keyboard_check(vk_down) {
	if speed >= 0.1 {
		motion_add(direction, -0.1);
	} else {
		motion_set(direction, 0);
	}
}
if mouse_check_button_pressed(mb_left) or keyboard_check_pressed(vk_space) {
	instance_create_layer(x, y, "Instances", obj_bullet);
}
move_wrap(true, true, 0);