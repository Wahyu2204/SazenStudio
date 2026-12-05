if (click_delay > 0) click_delay--;

var _pie_open = instance_exists(obj_pie_detail);

if (!closing) {
    gui_alpha = min(gui_alpha + 0.1, 1);

    // Selama detail pie terbuka, halaman ini diam
    if (!_pie_open) {

        // Tutup: klik kanan
        if (mouse_check_button_pressed(mb_right)) {
		    closing = true;
		    audio_play_sound(snd_tutup_kulkas, 1, false);
		}

        // Klik pie (selalu bisa, sebelum maupun sesudah segitiga diambil)
if (click_delay <= 0 && mouse_check_button_pressed(mb_left)) {
    var _gw = display_get_gui_width();
    var _gh = display_get_gui_height();
    var _w = sprite_get_width(spr_isi_kulkas);
    var _h = sprite_get_height(spr_isi_kulkas);
    var _fit = min(_gw * 0.8 / _w, _gh * 0.8 / _h);
    var _ix = _gw / 2 - _w * _fit / 2;
    var _iy = _gh / 2 - _h * _fit / 2;

    var _ps = (_w * _fit * pie_w) / sprite_get_width(spr_pie_hancur_segitiga);
    var _pw = sprite_get_width(spr_pie_hancur_segitiga) * _ps;
    var _ph = sprite_get_height(spr_pie_hancur_segitiga) * _ps;
    var _cx = _ix + _w * _fit * pie_fx;
    var _cy = _iy + _h * _fit * pie_fy;

    if (point_in_rectangle(device_mouse_x_to_gui(0), device_mouse_y_to_gui(0),
        _cx - _pw / 2, _cy - _ph / 2, _cx + _pw / 2, _cy + _ph / 2)) {
        instance_create_depth(0, 0, -200, obj_pie_detail);
    }
}
    }
}
else {
    gui_alpha = max(gui_alpha - 0.15, 0);
    if (gui_alpha <= 0) instance_destroy();
}