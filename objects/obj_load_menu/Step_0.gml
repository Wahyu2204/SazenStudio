if (click_delay > 0) click_delay--;
if (msg_timer > 0) msg_timer--;

var _gw = display_get_gui_width();
var _gh = display_get_gui_height();

var _mx = device_mouse_x_to_gui(0) / _gw;
var _my = device_mouse_y_to_gui(0) / _gh;

hover = -1;
for (var i = 0; i < array_length(buttons); i++) {
    var b = buttons[i];
    if (_mx >= b[0] && _mx <= b[2] && _my >= b[1] && _my <= b[3]) hover = i;
}

if (click_delay <= 0 && mouse_check_button_pressed(mb_left) && hover != -1) {
    if (unlocked[hover]) {
        load_arc(hover + 1);
    } else {
        msg = "Arc ini belum pernah dimainkan.";
        msg_timer = room_speed * 2;
    }
}

// Kembali ke main menu
if (mouse_check_button_pressed(mb_right) || keyboard_check_pressed(vk_escape)) {
    room_goto(Main_Menu);
}