if (click_delay > 0) click_delay--;

var _gw = display_get_gui_width();
var _gh = display_get_gui_height();

if (!closing) {
    gui_alpha = min(gui_alpha + 0.15, 1);

    var _mx = device_mouse_x_to_gui(0) / _gw;
    var _my = device_mouse_y_to_gui(0) / _gh;

    hover = -1;
    for (var i = 0; i < array_length(buttons); i++) {
        var b = buttons[i];
        if (_mx >= b[0] && _mx <= b[2] && _my >= b[1] && _my <= b[3]) hover = i;
    }

    if (click_delay <= 0 && mouse_check_button_pressed(mb_left)) {
        if (hover == 0) game_end();
        else if (hover == 1) closing = true;
    }

    // ESC atau klik kanan = Tidak
    if (mouse_check_button_pressed(mb_right) || keyboard_check_pressed(vk_escape)) {
        closing = true;
    }
}
else {
    gui_alpha = max(gui_alpha - 0.2, 0);
    if (gui_alpha <= 0) instance_destroy();
}