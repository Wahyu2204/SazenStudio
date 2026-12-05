// =====================================
// INTERAKSI PINTU - CONTROL SETTINGS
// =====================================

if (
    !global.game_paused
    && global.dialog_gate_terkunci_done
    && instance_exists(obj_player)
) {

    // Tombol interaksi mengikuti Settings
    var interaction_key = global.control_keys[5];

    if (
        point_distance(x, y, obj_player.x, obj_player.y) < 120
        && keyboard_check_pressed(interaction_key)
    ) {

        // =====================================
        // SOUND EFFECT BUKA PINTU
        // =====================================

        audio_play_sound(snd_open_door, 1, false);

        // =====================================
        // SIMPAN POSISI BASKARA
        // =====================================

        global.return_x = obj_player.x;
        global.return_y = obj_player.y;

        // =====================================
        // POSISI BASKARA DI ROOM PUZZLE
        // =====================================

        global.target_x = 120;
        global.target_y = 350;

        // =====================================
        // RESPAWN THE ASH
        // =====================================

        if (global.ash_defeated) {
            global.ash_respawn_ready = true;
        }

        // =====================================
        // MASUK ROOM PUZZLE
        // =====================================

        room_goto(ARC_1_DOOR);
    }
}