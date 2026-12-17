if (click_delay > 0) click_delay--;
if (msg_timer > 0) msg_timer--;

var _gw = display_get_gui_width();
var _gh = display_get_gui_height();
var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);

if (!closing) {
    gui_alpha = min(gui_alpha + 0.08, 1);
    zoom = lerp(zoom, 1, 0.15);

    if (click_delay <= 0 && close_timer < 0) {

	    // Mulai menyeret komponen
	    if (mouse_check_button_pressed(mb_left) && !dragging) {
	        for (var i = 0; i < 3; i++) {
	            // Komponen hanya bisa diseret jika sudah ditemukan
	            if (!global.komponen_ambil[i]) {
	                continue;
	            }

	            var _cx = _gw * (0.3 + i * 0.2);
	            var _cy = _gh * 0.78;

	            if (point_in_rectangle(
	                _mx, _my,
	                _cx - 70, _cy - 70,
	                _cx + 70, _cy + 70
	            )) {
	                dragging = true;
	                drag_idx = i;
	                break;
	            }
	        }
	    }

	    // Lepaskan komponen
	    if (dragging && mouse_check_button_released(mb_left)) {

	        var _w = sprite_get_width(spr_kotak_musik_rusak);
	        var _h = sprite_get_height(spr_kotak_musik_rusak);

	        var _fit = min(
	            _gw * kotak_size / _w,
	            _gh * kotak_size / _h
	        ) * zoom;

	        var _sx = _gw / 2
	            + (slot_fx - 0.5) * _w * _fit;

	        var _sy = _gh * 0.4
	            + (slot_fy - 0.5) * _h * _fit;

	        var _radius = _w * _fit * slot_r;

	        // Cek apakah komponen dilepas di area slot
	        if (point_distance(_mx, _my, _sx, _sy) < _radius) {

	            if (drag_idx == benar) {

	                // Komponen benar
	                global.komponen_terpasang = drag_idx;
	                global.kotak_musik_diperbaiki = true;

	                msg = "Komponen berhasil dipasang!";
	                msg_timer = room_speed * 3;

	                close_timer = room_speed * 2.5;

	                show_debug_message("Kotak musik berhasil diperbaiki!");

	            } else {
	                // Komponen salah
	                msg = "Komponen ini tidak cocok!";
	                msg_timer = room_speed * 2;
	            }
	        }
	        // Selesaikan proses drag
	        dragging = false;
	        drag_idx = -1;
	    }

	    // Tutup halaman pemasangan
	    if (mouse_check_button_pressed(mb_right) && !dragging) {
	        closing = true;
	    }
	}
    if (close_timer > 0) { close_timer--; if (close_timer <= 0) closing = true; }
}
else {
    gui_alpha = max(gui_alpha - 0.1, 0);
    zoom = lerp(zoom, 0.8, 0.15);
    if (gui_alpha <= 0) instance_destroy();
}