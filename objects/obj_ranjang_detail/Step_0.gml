if (click_delay > 0) click_delay--;
if (msg_timer > 0) msg_timer--;

if (close_timer > 0) {
    close_timer--;
    if (close_timer <= 0) closing = true;
}

if (!closing) {
    gui_alpha = min(gui_alpha + 0.1, 1);

    var _gw = display_get_gui_width();
    var _gh = display_get_gui_height();
    var _w = sprite_get_width(spr_ranjang_detail);
    var _h = sprite_get_height(spr_ranjang_detail);
    var _fit = min(_gw * 0.8 / _w, _gh * 0.8 / _h);
    var _ix = _gw / 2 - _w * _fit / 2;
    var _iy = _gh / 2 - _h * _fit / 2;
    var _mx = device_mouse_x_to_gui(0);
    var _my = device_mouse_y_to_gui(0);

    if (drag_id < 0) {
        // Tutup halaman
        if (mouse_check_button_pressed(mb_right)) closing = true;

        // Mulai seret teddy dari baris bawah
        if (click_delay <= 0 && close_timer < 0 && mouse_check_button_pressed(mb_left)) {
            var _list = [];
            for (var i = 0; i < 7; i++)
                if (global.teddy_found[i] && !global.teddy_placed[i]) array_push(_list, i);
            var _cnt = array_length(_list);

            for (var k = 0; k < _cnt; k++) {
                var _tx = tray_x(k, _cnt, _gw);
                var _ty = _gh - 70;
                if (point_in_rectangle(_mx, _my, _tx - tray_size / 2, _ty - tray_size / 2,
                                                 _tx + tray_size / 2, _ty + tray_size / 2)) {
                    drag_id = _list[k];
                }
            }
        }
    }
    else {
        // Batal seret
        if (mouse_check_button_pressed(mb_right)) drag_id = -1;

        // Lepas teddy
        else if (mouse_check_button_released(mb_left)) {
            var _best = -1;
            var _bestd = _w * _fit * slot_r;
            for (var i = 0; i < 7; i++) {
                if (global.teddy_placed[i]) continue;
                var _d = point_distance(_mx, _my, _ix + _w * _fit * slot_fx[i], _iy + _h * _fit * slot_fy[i]);
                if (_d < _bestd) { _bestd = _d; _best = i; }
            }

            if (_best >= 0) {
                if (_best == drag_id) {
                    global.teddy_placed[_best] = true;
                    // audio_play_sound(snd_ambil_item, 1, false);

                    var _n = 0;
                    for (var j = 0; j < 7; j++) if (global.teddy_placed[j]) _n++;
                    msg = "Teddy terpasang (" + string(_n) + "/7)";
                    msg_timer = room_speed * 2;
                    if (_n >= 7) close_timer = room_speed * 1.5;
                } else {
                    msg = "Bentuknya tidak cocok di sini.";
                    msg_timer = room_speed * 1.5;
                }
            }
            drag_id = -1;
        }
    }
}
else {
    gui_alpha = max(gui_alpha - 0.15, 0);
    if (gui_alpha <= 0) instance_destroy();
}