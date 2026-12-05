if (click_delay > 0) click_delay--;

var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);

hover = point_in_rectangle(_mx, _my, area[0], area[1], area[2], area[3]);

if (hover && click_delay <= 0 && mouse_check_button_pressed(mb_left)) {
    room_goto(target_room);
}