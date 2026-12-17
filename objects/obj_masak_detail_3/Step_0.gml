if (click_delay > 0) click_delay--;
if (msg_timer > 0) msg_timer--;
if (flash > 0) flash--;

var _gw = display_get_gui_width();
var _gh = display_get_gui_height();
var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);

if (!closing) {
    gui_alpha = min(gui_alpha + 0.08, 1);

    if (click_delay <= 0 && close_timer < 0) {
        if (mouse_check_button_pressed(mb_left)) {

            if (state == 0) {
                // Klik bahan di rak bawah
                for (var k = 0; k < array_length(owned); k++) {
                    var _p = bahan_slot(k, array_length(owned), _gh * 0.82);
                    if (point_in_rectangle(_mx, _my, _p.x - 55, _p.y - 55, _p.x + 55, _p.y + 55)) {
                        var _b = owned[k];
                        var _n = array_length(pan);

                        if (_n < array_length(urut) && urut[_n] == _b) {
                            array_push(pan, _b);
                            if (array_length(pan) >= array_length(urut)) {
                                state = 1;
                                global.makanan_jadi = true;
                                msg = "Masakan jadi! Pindahkan ke piring.";
                                msg_timer = room_speed * 3;
                            }
                        } else {
                            pan = [];
                            flash = room_speed * 0.6;
                            msg = "Salah! Ulangi memasak dari awal.";
                            msg_timer = room_speed * 2.5;
                        }
                        break;
                    }
                }
            }
            else if (state == 1) {
                // Klik masakan di wajan untuk memindahkan ke piring
                if (point_in_rectangle(_mx, _my, _gw * 0.25, _gh * 0.3, _gw * 0.5, _gh * 0.6)) {
                    state = 2;
                    global.piring_siap = true;
                    msg = "Nasi goreng sudah di piring. Letakkan di meja makan.";
                    msg_timer = room_speed * 3;
                    close_timer = room_speed * 2.5;
                }
            }
        }
        if (mouse_check_button_pressed(mb_right)) closing = true;
    }

    if (close_timer > 0) { close_timer--; if (close_timer <= 0) closing = true; }
}
else {
    gui_alpha = max(gui_alpha - 0.1, 0);
    if (gui_alpha <= 0) { global.game_paused = false; instance_destroy(); }
}