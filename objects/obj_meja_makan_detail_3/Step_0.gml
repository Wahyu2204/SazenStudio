if (click_delay > 0) click_delay--;
if (msg_timer > 0) msg_timer--;

var _sub = instance_exists(obj_note_detail_3) || instance_exists(obj_dialog_makan_3)
        || instance_exists(obj_dialog_note_3);

if (!closing) {
    gui_alpha = min(gui_alpha + 0.08, 1);
    zoom = lerp(zoom, 1, 0.15);

    if (!_sub && click_delay <= 0) {
		if (auto_delay > 0) auto_delay--;
		else {
		    if (global.piring_siap && !global.piring_diletakkan) {
		        // Makanan otomatis diletakkan, lalu dialog makan jalan
		        global.piring_diletakkan = true;
		        instance_create_depth(0, 0, -300, obj_dialog_makan_3);
		    }
		}

		var _gw = display_get_gui_width();
        var _gh = display_get_gui_height();
        var _w = sprite_get_width(spr_meja_makan_3);
        var _h = sprite_get_height(spr_meja_makan_3);
        var _fit = min(_gw * meja_size / _w, _gh * meja_size / _h) * zoom;
        var _ix = _gw / 2 - _w * _fit / 2;
        var _iy = _gh / 2 - _h * _fit / 2;
        var _mx = device_mouse_x_to_gui(0);
        var _my = device_mouse_y_to_gui(0);

        if (mouse_check_button_pressed(mb_left)) {

            if (global.makanan_habis) {
                // 3. Note Nada
                var _nb = get_box(note, spr_note_nada, _ix, _iy, _w * _fit, _h * _fit);
				if (point_in_rectangle(_mx, _my, _nb.x1, _nb.y1, _nb.x2, _nb.y2)) {
				    instance_create_depth(0, 0, -300, obj_note_detail_3);
				    // Dialog hanya sekali, saat note pertama kali diklik
				    if (!global.dialog_note_3_done && !instance_exists(obj_dialog_note_3)) {
				        instance_create_depth(0, 0, -400, obj_dialog_note_3);
				    }
				}
                // 2. Gear 2 dan Kunci Pintu 3 (setelah note dilihat)
                if (global.dialog_note_3_done) {
                    if (!global.has_gear_2) {
                        var _gb = get_box(gear, spr_gear_2, _ix, _iy, _w * _fit, _h * _fit);
                        if (point_in_rectangle(_mx, _my, _gb.x1, _gb.y1, _gb.x2, _gb.y2)) {
                            global.has_gear_2 = true;
                            msg = "Mendapatkan Gear 2";
                            msg_timer = room_speed * 2.5;
                        }
                    }
                    if (!global.has_kunci_pintu_3) {
                        var _kb = get_box(kunci, spr_kunci_pintu_3, _ix, _iy, _w * _fit, _h * _fit);
                        if (point_in_rectangle(_mx, _my, _kb.x1, _kb.y1, _kb.x2, _kb.y2)) {
                            global.has_kunci_pintu_3 = true;
                            msg = "Mendapatkan Kunci Pintu 3";
                            msg_timer = room_speed * 2.5;
                        }
                    }
                }
            }
        }
        if (mouse_check_button_pressed(mb_right)) closing = true;
    }
}
else {
    gui_alpha = max(gui_alpha - 0.1, 0);
    zoom = lerp(zoom, 0.8, 0.15);
    if (gui_alpha <= 0) { global.game_paused = false; instance_destroy(); }
}