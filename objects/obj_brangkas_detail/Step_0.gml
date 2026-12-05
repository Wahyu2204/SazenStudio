if (click_delay > 0) click_delay--;
if (msg_timer > 0) msg_timer--;
if (wrong_timer > 0) wrong_timer--;

var _gw = display_get_gui_width();
var _gh = display_get_gui_height();

if (!closing) {
    gui_alpha = min(gui_alpha + 0.1, 1);

    // Tutup: klik kanan (ESC tidak dipakai karena memicu pause menu)
    if (mouse_check_button_pressed(mb_right)) closing = true;

    if (!global.brankas_open) {
	    if (click_delay <= 0 && mouse_check_button_pressed(mb_left)) {
	        
			var _mx = device_mouse_x_to_gui(0);
	        var _my = device_mouse_y_to_gui(0);
	        var _kp_cx  = _gw * 0.8;
	        var _kp_top = (_gh - 120) / 2 - (4 * btn_h + 3 * btn_gap) / 2;

	        for (var i = 0; i < 12; i++) {
	            var _col = i mod 3;
	            var _row = i div 3;
	            var _x1 = _kp_cx - (3 * btn_w + 2 * btn_gap) / 2 + _col * (btn_w + btn_gap);
	            var _y1 = _kp_top + _row * (btn_h + btn_gap);

	            if (point_in_rectangle(_mx, _my, _x1, _y1, _x1 + btn_w, _y1 + btn_h)) {
					
					audio_play_sound(snd_tombol_brangkas, 1, false);
					
	                var _lbl = btn_label[i];

	                if (_lbl == "<") {
	                    if (string_length(input) > 0)
	                        input = string_delete(input, string_length(input), 1);
	                }
	                else if (_lbl == "OK") {
	                    if (string_length(input) == string_length(code)) {
	                        if (input == code) {
	                            global.brankas_open = true;
	                            msg = "Brankas terbuka.";
	                            msg_timer = room_speed * 2;
	                            // audio_play_sound(snd_brankas_buka, 1, false);
	                        } else {
	                            input = "";
	                            wrong_timer = room_speed * 0.6;
	                        }
	                    }
	                }
	                else {
	                    if (string_length(input) < string_length(code)) input += _lbl;
	                }
	            }
	        }
	    }
    }
    else if (!global.has_kunci_puzzle3 && click_delay <= 0 && mouse_check_button_pressed(mb_left)) {
        // ===== Ambil kunci =====
        var _s = spr_brangkas_terbuka;
        var _w = sprite_get_width(_s);
        var _h = sprite_get_height(_s);
        var _fit = min(_gw * 0.6 / _w, _gh * 0.6 / _h);
        var _kx = _gw / 2 - _w * _fit / 2 + _w * _fit * key_fx;
        var _ky = (_gh - 120) / 2 - _h * _fit / 2 + _h * _fit * key_fy;

        if (point_distance(device_mouse_x_to_gui(0), device_mouse_y_to_gui(0), _kx, _ky) < key_size / 2) {
            global.has_kunci_puzzle3 = true;
            msg = "Mendapatkan Kunci";
            msg_timer = room_speed * 2.5;
            // audio_play_sound(snd_ambil_item, 1, false);
        }
    }
}
else {
    gui_alpha = max(gui_alpha - 0.15, 0);
    if (gui_alpha <= 0) instance_destroy();
}