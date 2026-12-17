if (click_delay > 0) click_delay--;
if (msg_timer > 0) msg_timer--;

if (!closing) {
    gui_alpha = min(gui_alpha + 0.08, 1);
    zoom = lerp(zoom, 1, 0.15);

    if (click_delay <= 0) {
        if (mouse_check_button_pressed(mb_left)) {
		    var _mx = device_mouse_x_to_gui(0);
		    var _my = device_mouse_y_to_gui(0);
		    var _gw = display_get_gui_width();
		    var _gh = display_get_gui_height();
		    var _sp = spr_bahan_makanan;
		    var _w = sprite_get_width(_sp);
		    var _h = sprite_get_height(_sp);
		    var _fit = min(_gw * 0.7 / _w, _gh * 0.7 / _h) * zoom;
		    var _ix = _gw / 2 - _w * _fit / 2;
		    var _iy = _gh / 2 - _h * _fit / 2;

		    for (var i = 0; i < 6; i++) {
		        if (global.bahan_ambil[i]) continue;
		        var _b = bahan_box(i);
		        if (point_in_rectangle(_mx, _my, _ix + _w * _fit * _b[0], _iy + _h * _fit * _b[1],
		                                         _ix + _w * _fit * _b[2], _iy + _h * _fit * _b[3])) {
		            global.bahan_ambil[i] = true;
		            msg = "Mendapatkan " + bahan_nama(i);
		            msg_timer = room_speed * 2;
		            break;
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