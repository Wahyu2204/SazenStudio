if (click_delay > 0) click_delay--;
if (msg_timer > 0) msg_timer--;

var _gw = display_get_gui_width();
var _gh = display_get_gui_height();

if (!closing) {
    gui_alpha = min(gui_alpha + 0.08, 1);
    zoom = lerp(zoom, 1, 0.15);

    if (click_delay <= 0) {
        if (mouse_check_button_pressed(mb_left)) {
            var _mx = device_mouse_x_to_gui(0);
            var _my = device_mouse_y_to_gui(0);

            for (var i = 0; i < array_length(list); i++) {
                var _y1 = _gh * 0.40 + i * 80;
                if (point_in_rectangle(_mx, _my, _gw * 0.55, _y1, _gw * 0.9, _y1 + 64)) {
                    global.resep_dipilih = i;
                    global.resep_benar = list[i].benar;
                    msg = global.resep_benar ? "Resep dipilih: " + list[i].nama
                                             : "Resep dipilih: " + list[i].nama + " (belum tentu benar)";
                    msg_timer = room_speed * 2.5;
                }
            }
        }
        if (mouse_check_button_pressed(mb_right)) closing = true;
    }
}
else {
    gui_alpha = max(gui_alpha - 0.1, 0);
    zoom = lerp(zoom, 0.8, 0.15);
    if (gui_alpha <= 0) {
        global.game_paused = false;
        instance_destroy();
    }
}