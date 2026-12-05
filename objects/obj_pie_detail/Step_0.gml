if (click_delay > 0) click_delay--;
if (msg_timer > 0) msg_timer--;

if (!closing) {
    gui_alpha = min(gui_alpha + 0.1, 1);

    // Kembali ke isi kulkas: klik kanan
    if (mouse_check_button_pressed(mb_right)) closing = true;

    // Klik balok segitiga
    if (click_delay <= 0 && mouse_check_button_pressed(mb_left)) {
        var _gw = display_get_gui_width();
        var _gh = display_get_gui_height();
        var _w = sprite_get_width(spr_pie_hancur);
        var _h = sprite_get_height(spr_pie_hancur);
        var _fit = min(_gw * 0.75 / _w, _gh * 0.75 / _h);

        var _tx = _gw / 2 - _w * _fit / 2 + _w * _fit * tri_fx;
        var _ty = _gh / 2 - _h * _fit / 2 + _h * _fit * tri_fy;

        if (!global.block_segitiga
            && point_distance(device_mouse_x_to_gui(0), device_mouse_y_to_gui(0), _tx, _ty) < tri_size / 2) {
            global.block_segitiga = true;
            msg = "Mendapatkan Balok Segitiga";
            msg_timer = room_speed * 2.5;
            // audio_play_sound(snd_ambil_item, 1, false);
        }
    }
}
else {
    gui_alpha = max(gui_alpha - 0.15, 0);
    if (gui_alpha <= 0) instance_destroy();
}