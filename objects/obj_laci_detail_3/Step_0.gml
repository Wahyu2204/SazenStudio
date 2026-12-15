if (click_delay > 0) click_delay--;
if (msg_timer > 0) msg_timer--;

if (!closing) {
    gui_alpha = min(gui_alpha + 0.08, 1);
    zoom = lerp(zoom, 1, 0.15);

    if (click_delay <= 0) {
        var _gw = display_get_gui_width();
        var _gh = display_get_gui_height();
        var _w = sprite_get_width(spr_laci_terbuka);
        var _h = sprite_get_height(spr_laci_terbuka);
        var _fit = min(_gw * laci_size / _w, _gh * laci_size / _h) * zoom;
        var _ix = _gw / 2 - _w * _fit / 2;
        var _iy = _gh / 2 - _h * _fit / 2;

        if (mouse_check_button_pressed(mb_left)) {
            for (var i = 0; i < array_length(items); i++) {
                if (variable_global_get(items[i].flag)) continue;
                var _p = get_pos(i, _ix, _iy, _w * _fit, _h * _fit);
                if (point_in_rectangle(device_mouse_x_to_gui(0), device_mouse_y_to_gui(0), _p.x1, _p.y1, _p.x2, _p.y2)) {
                    variable_global_set(items[i].flag, true);
                    msg = items[i].txt;
                    msg_timer = room_speed * 2.5;
                    // audio_play_sound(snd_ambil_item, 1, false);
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
    if (gui_alpha <= 0) instance_destroy();
}