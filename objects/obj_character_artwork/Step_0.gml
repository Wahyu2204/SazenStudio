// =====================================
// CHARACTER ARTWORK INTERACTION
// =====================================

if (click_delay > 0) click_delay--;

fade = min(fade + 0.08, 1);

var _gw = display_get_gui_width();
var _gh = display_get_gui_height();

var _mx = device_mouse_x_to_gui(0) / _gw;
var _my = device_mouse_y_to_gui(0) / _gh;

// Reset pilihan
var _selected = -1;

// BASKARA
if (_mx >= 0.145 && _mx <= 0.425 &&
    _my >= 0.355 && _my <= 0.440) {

    _selected = 0;
}

// NADA
else if (_mx >= 0.145 && _mx <= 0.425 &&
         _my >= 0.470 && _my <= 0.555) {

    _selected = 1;
}

// THE ASH
else if (_mx >= 0.145 && _mx <= 0.425 &&
         _my >= 0.565 && _my <= 0.620) {

    _selected = 2;
}

// THE GUILT
else if (_mx >= 0.145 && _mx <= 0.425 &&
         _my >= 0.650 && _my <= 0.760) {

    _selected = 3;
}

// =====================================
// PILIH KARAKTER
// =====================================

if (click_delay <= 0 &&
    mouse_check_button_pressed(mb_left)) {

    if (_selected != -1 && _selected != index) {

        index = _selected;
        fade = 0;
    }
}

// =====================================
// KEMBALI KE GALLERY
// =====================================

if (mouse_check_button_pressed(mb_right) ||
    keyboard_check_pressed(vk_escape)) {

    room_goto(Gallery_Menu);
}