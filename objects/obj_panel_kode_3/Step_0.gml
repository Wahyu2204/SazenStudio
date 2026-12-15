if (click_delay > 0) click_delay--;
if (msg_timer > 0) msg_timer--;
if (wrong_timer > 0) wrong_timer--;

var _gw = display_get_gui_width();
var _gh = display_get_gui_height();

if (!closing) {
    gui_alpha = min(gui_alpha + 0.08, 1);
    zoom = lerp(zoom, 1, 0.15);

    if (open_timer < 0 && click_delay <= 0) {
        if (mouse_check_button_pressed(mb_left)) {
            var _mx = device_mouse_x_to_gui(0);
            var _my = device_mouse_y_to_gui(0);
            var _top = _gh * 0.5 - (4 * btn_h + 3 * btn_gap) / 2;

            for (var i = 0; i < 12; i++) {
                var _x1 = _gw * keypad_cx - (3 * btn_w + 2 * btn_gap) / 2 + (i mod 3) * (btn_w + btn_gap);
                var _y1 = _top + (i div 3) * (btn_h + btn_gap);
                if (point_in_rectangle(_mx, _my, _x1, _y1, _x1 + btn_w, _y1 + btn_h)) {
                    // audio_play_sound(snd_tombol_brangkas, 1, false);
                    var _l = btn_label[i];
                    if (_l == "<") {
                        if (string_length(input) > 0) input = string_delete(input, string_length(input), 1);
                    } else if (_l == "OK") {
                        if (string_length(input) == string_length(code)) {
                            if (input == code) {
                                global.laci_terbuka = true;
                                msg = "Laci terbuka.";
                                msg_timer = room_speed * 2;
                                open_timer = room_speed * 1.2;
                            } else {
                                input = "";
                                wrong_timer = room_speed * 0.6;
                            }
                        }
                    } else if (string_length(input) < string_length(code)) input += _l;
                }
            }
        }
        if (mouse_check_button_pressed(mb_right)) closing = true;
    }

    if (open_timer > 0) {
        open_timer--;
        if (open_timer <= 0) {
            closing = true;
            open_laci_after = true;
        }
    }
}
else {
    gui_alpha = max(gui_alpha - 0.1, 0);
    zoom = lerp(zoom, 0.8, 0.15);
    if (gui_alpha <= 0) {
        if (variable_instance_exists(id, "open_laci_after") && open_laci_after) {
            instance_create_depth(0, 0, -200, obj_laci_detail_3);
        }
        instance_destroy();
    }
}