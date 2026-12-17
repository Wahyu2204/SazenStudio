if (click_delay > 0) click_delay--;
if (msg_timer > 0) msg_timer--;

var _gw = display_get_gui_width();
var _gh = display_get_gui_height();

if (!closing) {
    gui_alpha = min(gui_alpha + 0.08, 1);

    if (click_delay <= 0 && close_timer < 0) {

        if (mouse_check_button_pressed(mb_left)) {
            var _mx = device_mouse_x_to_gui(0);
            var _my = device_mouse_y_to_gui(0);

            for (var j = 0; j < 3; j++) {
                var _cx = _gw * (0.25 + j * 0.25);
                var _by = _gh * 0.76;

                // Tombol kurang
                if (point_in_rectangle(_mx, _my, _cx - 110, _by, _cx - 50, _by + 60)) {
                    v[j] = max(0, v[j] - 1);
                }
                // Tombol tambah
                if (point_in_rectangle(_mx, _my, _cx + 50, _by, _cx + 110, _by + 60)) {
                    v[j] = min(vmax, v[j] + 1);
                }
            }
        }

        if (mouse_check_button_pressed(mb_right)) closing = true;
    }

    // Cek apakah semua pipa tepat di target
    var _p = get_p();
    if (!global.kompor_menyala && _p[0] == target[0] && _p[1] == target[1] && _p[2] == target[2]) {
        global.kompor_menyala = true;
        msg = "Tekanan seimbang. Kompor menyala!";
        msg_timer = room_speed * 3;
        close_timer = room_speed * 2;
        audio_play_sound(snd_kompor_nyala, 1, false);
    }

    if (close_timer > 0) {
        close_timer--;
        if (close_timer <= 0) closing = true;
    }
}
else {
    gui_alpha = max(gui_alpha - 0.1, 0);
    if (gui_alpha <= 0) {
        global.game_paused = false;
        instance_destroy();
    }
}