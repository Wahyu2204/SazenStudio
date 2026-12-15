if (click_delay > 0) click_delay--;

if (!closing) {
    gui_alpha = min(gui_alpha + 0.08, 1);
    zoom = lerp(zoom, 1, 0.15);

    if (msg_delay > 0) {
        msg_delay--;
        if (msg_delay <= 0 && !global.lampu_meja_nyala) {
            msg = global.bohlam_diambil ? "" : "Lampu ini tidak punya bohlam.";
            msg_timer = room_speed * 3;
        }
    }
    else if (msg_timer > 0) msg_timer--;

    // Pasang bohlam
    if (click_delay <= 0 && global.bohlam_diambil && !global.bohlam_terpasang
        && close_timer < 0 && mouse_check_button_pressed(mb_left)) {

        var _gw = display_get_gui_width();
        var _gh = display_get_gui_height();
        var _w = sprite_get_width(spr_lampu_meja_mati);
        var _h = sprite_get_height(spr_lampu_meja_mati);
        var _fit = min(_gw * lamp_size / _w, _gh * 0.7 / _h) * zoom;
        var _mx = device_mouse_x_to_gui(0);
        var _my = device_mouse_y_to_gui(0);

        if (point_in_rectangle(_mx, _my, _gw / 2 - _w * _fit / 2, _gh / 2 - _h * _fit / 2,
                                         _gw / 2 + _w * _fit / 2, _gh / 2 + _h * _fit / 2)) {
            global.bohlam_terpasang = true;
            global.lampu_meja_nyala = true;
            if (variable_global_exists("dark_target")) global.dark_target = 0.5;
            msg = "Lampu meja menyala.";
            msg_timer = room_speed * 2;
            close_timer = room_speed * 1.8;      // lalu zoom out otomatis
            // audio_play_sound(snd_lampu_nyala, 1, false);
        }
    }

    if (close_timer > 0) {
        close_timer--;
        if (close_timer <= 0) closing = true;
    }

    if (click_delay <= 0 && close_timer < 0 && mouse_check_button_pressed(mb_right)) closing = true;
}
else {
    gui_alpha = max(gui_alpha - 0.1, 0);
    zoom = lerp(zoom, 0.8, 0.15);
    if (gui_alpha <= 0) instance_destroy();
}