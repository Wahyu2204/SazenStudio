if (click_delay > 0) click_delay--;

var _gw = display_get_gui_width();
var _gh = display_get_gui_height();

var _mx = device_mouse_x_to_gui(0) / _gw;
var _my = device_mouse_y_to_gui(0) / _gh;

hover = -1;
for (var i = 0; i < array_length(buttons); i++) {
    var b = buttons[i];
    if (_mx >= b[0] && _mx <= b[2] && _my >= b[1] && _my <= b[3]) hover = i;
}

if (click_delay <= 0 && mouse_check_button_pressed(mb_left)) {
    switch (hover) {
        case 0: room_goto(Character_Artwork_Menu); break;   // Character Artwork (ganti nanti)
        case 1: room_goto(Memory_Artwork_Menu); break;   // Memory Artwork (ganti nanti)
        case 2: room_goto(Coming_Soon); break;   // Special Artwork (ganti nanti)
    }
}

// Kembali ke main menu
if (mouse_check_button_pressed(mb_right) || keyboard_check_pressed(vk_escape)) {
    room_goto(Main_Menu);
}