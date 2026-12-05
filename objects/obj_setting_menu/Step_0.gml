// =====================================
// SETTINGS MENU - STEP
// =====================================

if (click_delay > 0) click_delay--;

var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);

var _left_click =
    click_delay <= 0 &&
    mouse_check_button_pressed(mb_left);

var _right_click =
    click_delay <= 0 &&
    mouse_check_button_pressed(mb_right);

// =====================================
// 1. TUNGGU INPUT KEYBOARD BARU
// =====================================

if (waiting_key != -1) {

    if (keyboard_check_pressed(vk_escape)) {

        waiting_key = -1;

    } else if (keyboard_check_pressed(vk_anykey)) {

        var _key = keyboard_key;

        if (_key != vk_nokey &&
            _key != vk_escape) {

            global.control_keys[waiting_key] = _key;

            waiting_key = -1;

            settings_save();
        }
    }

    exit;
}

// =====================================
// 2. DELAY RESIZE WINDOW
// =====================================

if (resize_wait >= 0) {

    resize_wait--;

    if (resize_wait == 0) {

        if (!global.display_fullscreen) {

            var _res =
                resolutions[global.resolution_index];

            window_set_size(
                _res[0],
                _res[1]
            );

            center_wait = 12;
        }

        resize_wait = -1;
    }
}

if (center_wait >= 0) {

    center_wait--;

    if (center_wait == 0) {
        window_center();
        center_wait = -1;
    }
}

// =====================================
// 3. HOVER MENU
// =====================================

hover_index = -1;

for (var i = 0; i < array_length(menu_rects); i++) {

    var _r = menu_rects[i];

    if (_mx >= _r[0] && _mx <= _r[2] &&
        _my >= _r[1] && _my <= _r[3]) {

        hover_index = i;
        break;
    }
}

// =====================================
// 4. KLIK MENU SEBELAH KIRI
// =====================================

if (_left_click && hover_index != -1) {

    if (hover_index <= 2) {

        tab = hover_index;

    } else {

        // RESET SETTINGS

        global.master_volume = 1;
        global.music_volume = 1;
        global.sfx_volume = 1;

        global.resolution_index = 4;
        global.display_fullscreen = true;

        global.control_keys = [
            ord("A"),
            ord("D"),
            vk_left,
            vk_right,
            vk_space,
            ord("E")
        ];

        settings_apply_audio();

        window_set_fullscreen(true);

        resize_wait = -1;
        center_wait = -1;

        settings_save();

        tab = 0;
    }

    exit;
}

// =====================================
// 5. AUDIO
// =====================================

if (tab == 0) {

    // Klik kanan pada slider
    if (_right_click) {

        for (var i = 0; i < 3; i++) {

            if (_mx >= slider_x - 15 &&
                _mx <= slider_x + slider_w + 15 &&
                abs(_my - slider_y[i]) <= 25) {

                slider_drag = i;
                break;
            }
        }
    }

    // Selama klik kanan ditahan
    if (slider_drag != -1 &&
        mouse_check_button(mb_right)) {

        var _value = clamp(
            (_mx - slider_x) / slider_w,
            0,
            1
        );

        switch (slider_drag) {

            case 0:
                global.master_volume = _value;
                break;

            case 1:
                global.music_volume = _value;
                break;

            case 2:
                global.sfx_volume = _value;
                break;
        }

        settings_apply_audio();
    }

    // Simpan setelah slider dilepas
    if (slider_drag != -1 &&
        mouse_check_button_released(mb_right)) {

        slider_drag = -1;
        settings_save();
    }
}

// =====================================
// 6. DISPLAY
// =====================================

if (tab == 1 && _left_click) {

    // Resolusi (-)
    if (point_in_rectangle(_mx, _my, 910, 410, 980, 470)) {
        global.resolution_index = max(0, global.resolution_index - 1);
        resize_wait = 12;
        settings_save();
    }
    // Resolusi (+)
    else if (point_in_rectangle(_mx, _my, 1440, 410, 1510, 470)) {
        global.resolution_index = min(4, global.resolution_index + 1);
        resize_wait = 12;
        settings_save();
    }
    // Fullscreen
    else if (point_in_rectangle(_mx, _my, 900, 575, 1160, 625)) {
        global.display_fullscreen = true;
        window_set_fullscreen(true);
        resize_wait = -1;
        center_wait = -1;
        settings_save();
    }
    // Windowed
    else if (point_in_rectangle(_mx, _my, 1200, 575, 1480, 625)) {
        global.display_fullscreen = false;
        window_set_fullscreen(false);
        resize_wait = 12;
        settings_save();
    }
}

// =====================================
// 7. CONTROL
// =====================================

if (tab == 2 && _left_click) {

    for (var i = 0; i < 6; i++) {

        var _y = 375 + i * 62;

        if (point_in_rectangle(_mx, _my, 1230, _y - 22, 1480, _y + 22)) {
            waiting_key = i;
            break;
        }
    }
}

// =====================================
// 8. KEMBALI KE MAIN MENU
// =====================================

// Klik kanan di luar slider untuk kembali,
// atau ESC.

if (keyboard_check_pressed(vk_escape) ||
    (_right_click && slider_drag == -1)) {

    if (overlay) {
        // Beri tahu pause menu supaya ESC ini tidak ikut membuatnya resume
        if (instance_exists(obj_pause_menu)) obj_pause_menu.skip_input = 2;
        instance_destroy();
    } else {
        room_goto(Main_Menu);
    }
}