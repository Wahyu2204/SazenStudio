if (click_delay > 0) click_delay--;

if (!closing) {
    gui_alpha = min(gui_alpha + 0.08, 1);
    zoom = lerp(zoom, 1, 0.15);

    var _dlg = instance_find(obj_dialog_gate_terkunci_3, 0);

    if (first_time) {
        if (!dialog_started) {
            start_delay--;
            if (start_delay <= 0) {
                dialog_started = true;
                if (_dlg != noone) _dlg.already_triggered = true;
                else closing = true;   // dialog tidak ada di room, jangan sampai macet
            }
        }
    }
    else if (click_delay <= 0 && keyboard_check_pressed(ord("E"))) {
        closing = true;
    }
}
else {
    gui_alpha = max(gui_alpha - 0.1, 0);
    zoom = lerp(zoom, 0.8, 0.15);   // zoom out

    if (gui_alpha <= 0) {
        global.game_paused = false;
        if (instance_exists(obj_player)) obj_player.input_lock = 10;
        instance_destroy();
    }
}