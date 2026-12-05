if (msg_timer > 0) msg_timer--;

if (instance_exists(obj_player) && !global.game_paused) {

    var _near = abs(obj_player.x - (x + gate_offset_x)) < interaction_range;

    if (_near && keyboard_check_pressed(ord("E"))) {

        if (gate_open) {
            room_goto(ARC_4_Tangga);   // ganti sesuai room tujuan
        }
        else if (!global.dialog_gate_2_done) {
            var dialog = instance_find(obj_dialog_gate_terkunci_4, 0);
            if (dialog != noone && !dialog.already_triggered) {
                dialog.already_triggered = true;
                global.game_paused = true;
            }
        }
    }
}