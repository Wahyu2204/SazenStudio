if (click_delay > 0) click_delay--;
if (msg_timer > 0) msg_timer--;
if (global.jam_berputar) gear_ang += 1;

var _gw = display_get_gui_width();
var _gh = display_get_gui_height();
var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);

if (!closing) {
    gui_alpha = min(gui_alpha + 0.08, 1);
    zoom = lerp(zoom, 1, 0.15);

    if (click_delay <= 0 && close_timer < 0) {

        if (drag < 0) {
            // Mulai seret gear dari baris bawah
            if (mouse_check_button_pressed(mb_left)) {
                for (var i = 0; i < 3; i++) {
                    if (!gear_dimiliki(i) || global.gear_terpasang[i]) continue;
                    var _cx = _gw * (0.3 + i * 0.2);
                    if (point_in_rectangle(_mx, _my, _cx - 90, _gh * 0.78 - 90, _cx + 90, _gh * 0.78 + 90)) {
                        drag = i;
                    }
                }
            }
            if (mouse_check_button_pressed(mb_right)) closing = true;
        }
        else {
            // Batal seret
            if (mouse_check_button_pressed(mb_right)) {
                drag = -1;
            }
            // Lepas gear
            else if (mouse_check_button_released(mb_left)) {
                for (var j = 0; j < 3; j++) {
                    if (global.gear_terpasang[j]) continue;
                    var _r = max(60, gsize[j] / 2);
                    if (point_distance(_mx, _my, _gw * slot_fx[j], _gh * slot_fy) < _r) {
                        if (j == drag) {
                            global.gear_terpasang[j] = true;
                            msg = "Roda gigi terpasang.";
                            msg_timer = room_speed * 2;
                            // audio_play_sound(snd_pasang, 1, false);

                            if (gear_semua_terpasang()) {
                                msg = "Seluruh roda gigi saling terhubung.";
                                msg_timer = room_speed * 3;
                                close_timer = room_speed * 2;
                            }
                        } else {
                            msg = "Roda gigi ini tidak pas di sini.";
                            msg_timer = room_speed * 2;
                        }
                        break;
                    }
                }
                drag = -1;
            }
        }
    }

    if (close_timer > 0) {
        close_timer--;
        if (close_timer <= 0) closing = true;
    }
}
else {
    gui_alpha = max(gui_alpha - 0.1, 0);
    zoom = lerp(zoom, 0.8, 0.15);
    if (gui_alpha <= 0) instance_destroy();
}