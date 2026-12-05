var _gw = display_get_gui_width();
var _gh = display_get_gui_height();
var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);

var _have = [global.block_kubus, global.block_lingkaran, global.block_segitiga];
var _slot_y = _gh / 2 - 60;
var _tray_y = _gh - 260;

if (input_delay > 0) input_delay--;
if (msg_timer > 0) msg_timer--;

if (state == 0) {
    gui_alpha = min(gui_alpha + 0.08, 1);
    if (gui_alpha >= 1) state = 1;
}
else if (state == 1 && input_delay <= 0) {

    // ===== Ambil balok dari baris bawah =====
    if (drag == -1 && mouse_check_button_pressed(mb_left)) {
        for (var i = 0; i < 3; i++) {
            if (_have[i] && !global.lock_inserted[i]) {
                var _tx = _gw / 2 + (i - 1) * gap;
                if (point_in_rectangle(_mx, _my, _tx - tray_size / 2, _tray_y - tray_size / 2,
                                                 _tx + tray_size / 2, _tray_y + tray_size / 2)) {
                    drag = i;
                    drag_ox = _tx - _mx;
                    drag_oy = _tray_y - _my;
                    msg = "";
                }
            }
        }
    }

    // ===== Lepas balok =====
    if (drag != -1 && mouse_check_button_released(mb_left)) {

        var _target = -1;
        for (var j = 0; j < 3; j++) {
            var _sx = _gw / 2 + (j - 1) * gap;
            if (point_in_rectangle(_mx, _my, _sx - slot_box / 2, _slot_y - slot_box / 2,
                                             _sx + slot_box / 2, _slot_y + slot_box / 2)) {
                _target = j;
            }
        }

        if (_target == drag) {
            global.lock_inserted[drag] = true;
            // audio_play_sound(snd_balok_masuk, 1, false);

            if (global.lock_inserted[0] && global.lock_inserted[1] && global.lock_inserted[2]) {
                msg = "Gembok terbuka...";
                msg_timer = room_speed * 2;
                close_timer = room_speed;
            }
        }
        else if (_target != -1) {
            msg = "Bentuknya tidak cocok.";
            msg_timer = room_speed * 2;
        }

        drag = -1;
    }

    // ===== Tutup: E atau klik kanan (bukan ESC, karena ESC memicu pause menu) =====
    if (drag == -1 && (keyboard_check_pressed(ord("E")) || mouse_check_button_pressed(mb_right))) {
        state = 2;
    }

    // Tutup otomatis setelah semua terpasang
    if (close_timer > 0) {
        close_timer--;
        if (close_timer <= 0) state = 2;
    }
}
else if (state == 2) {
    drag = -1;
    gui_alpha = max(gui_alpha - 0.12, 0);

    if (gui_alpha <= 0) {
        if (global.lock_inserted[0] && global.lock_inserted[1] && global.lock_inserted[2]) {
            audio_play_sound(snd_open_door, 1, false);
            with (obj_gate_2) gate_open = true;
        }

        global.game_paused = false;

        if (instance_exists(obj_player)) {
            obj_player.is_attacking = false;
            obj_player.input_lock = 10;
        }
        instance_destroy();
    }
}