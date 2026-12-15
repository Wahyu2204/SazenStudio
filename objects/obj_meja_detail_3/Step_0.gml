if (click_delay > 0) click_delay--;

if (laci_msg_timer > 0) laci_msg_timer--;

var _lamp_open = instance_exists(obj_lampu_meja_detail_3) && !instance_exists(obj_puzzle_bayangan_3 || instance_exists(obj_panel_kode_3) || instance_exists(obj_laci_detail_3));

if (!closing) {
    gui_alpha = min(gui_alpha + 0.08, 1);
    zoom = lerp(zoom, 1, 0.15);

    if (!_lamp_open && click_delay <= 0) {
        var _gw = display_get_gui_width();
        var _gh = display_get_gui_height();
        var _w = sprite_get_width(spr_meja_kerja_detail);
		var _h = sprite_get_height(spr_meja_kerja_detail);
        var _fit = min(_gw * meja_size / _w, _gh * meja_size / _h) * zoom;
        var _ix = _gw / 2 - _w * _fit / 2;
        var _iy = _gh / 2 - _h * _fit / 2;

        var _lw = sprite_get_width(spr_lampu_meja_mati);
        var _ls = (_w * _fit * lamp_w) / _lw;
        var _lcx = _ix + _w * _fit * lamp_fx;
        var _lcy = _iy + _h * _fit * lamp_fy;
        var _lhw = _lw * _ls / 2;
        var _lhh = sprite_get_height(spr_lampu_meja_mati) * _ls / 2;

        if (mouse_check_button_pressed(mb_left)
            && point_in_rectangle(device_mouse_x_to_gui(0), device_mouse_y_to_gui(0),
                _lcx - _lhw, _lcy - _lhh, _lcx + _lhw, _lcy + _lhh)) {
            instance_create_depth(0, 0, -200, obj_lampu_meja_detail_3);
        }
        var _puz = instance_exists(obj_puzzle_bayangan_3)
				|| instance_exists(obj_laci_detail_3)
				|| instance_exists(obj_panel_kode_3);
		if (_puz) puzzle_was_open = true;

		// Klik kanan menutup meja hanya kalau puzzle tidak sedang/baru saja terbuka
		if (!_puz && !puzzle_was_open && mouse_check_button_pressed(mb_right)) closing = true;
		if (!_puz && puzzle_was_open && !mouse_check_button(mb_right)) puzzle_was_open = false;
		
		if (global.lampu_meja_nyala && keyboard_check_pressed(ord("E")) && !instance_exists(obj_puzzle_bayangan_3)) {
		    instance_create_depth(0, 0, -200, obj_puzzle_bayangan_3);
		}
		
		var _gw2 = display_get_gui_width();
		var _gh2 = display_get_gui_height();
		var _w2 = sprite_get_width(spr_meja_kerja_detail);
		var _h2 = sprite_get_height(spr_meja_kerja_detail);
		var _fit2 = min(_gw2 * meja_size / _w2, _gh2 * meja_size / _h2) * zoom;
		var _ix2 = _gw2 / 2 - _w2 * _fit2 / 2;
		var _iy2 = _gh2 / 2 - _h2 * _fit2 / 2;

		if (mouse_check_button_pressed(mb_left)
		    && point_in_rectangle(device_mouse_x_to_gui(0), device_mouse_y_to_gui(0),
		        _ix2 + _w2 * _fit2 * laci_x1, _iy2 + _h2 * _fit2 * laci_y1,
		        _ix2 + _w2 * _fit2 * laci_x2, _iy2 + _h2 * _fit2 * laci_y2)) {

		    if (global.laci_terbuka) {
			    instance_create_depth(0, 0, -200, obj_laci_detail_3);
			} else {
			    instance_create_depth(0, 0, -200, obj_panel_kode_3);
			}
		}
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