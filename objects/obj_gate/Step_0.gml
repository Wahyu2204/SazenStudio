 // =====================================
 // INTERAKSI PAGAR - CONTROL SETTINGS
 // =====================================

if (instance_exists(obj_player)) {

    // Tombol interaksi mengikuti Settings
    var interaction_key = global.control_keys[5];

    // Cek apakah Baskara berada di area interaksi
    var player_near = point_in_rectangle(
        obj_player.x,
        obj_player.y,
        x - interaction_left,
        y - interaction_top,
        x + interaction_right,
        y + interaction_bottom
    );

    // =====================================
    // INTERAKSI PEMAIN
    // =====================================

    if (player_near && keyboard_check_pressed(interaction_key)) {

        // =====================================
        // DIALOG PAGAR TERKUNCI
        // =====================================

        if (!global.dialog_gate_terkunci_done) {

            if (!global.has_key) {

                var dialog = instance_find(obj_dialog_gate_terkunci, 0);

                if (dialog != noone) {

                    if (!dialog.already_triggered) {

                        dialog.already_triggered = true;
                        global.game_paused = true;
                    }
                }
                else {
                    show_debug_message(
                        "INSTANCE DIALOG TIDAK DITEMUKAN!"
                    );
                }
            }
        }

        // =====================================
        // SETELAH DIALOG SELESAI
        // =====================================

        else {

            // Pagar belum terbuka
            if (!gate_open) {

                // Pemain mempunyai kunci
                if (global.has_key) {

                    gate_open = true;
                    global.has_key = false;

                    show_debug_message(
                        "Pagar berhasil dibuka!"
                    );
                }

                // Pemain belum mempunyai kunci
                else {

                    show_debug_message(
                        "Cari kunci dulu!"
                    );
                }
            }

            // =====================================
            // PAGAR SUDAH TERBUKA
            // =====================================

            else {

                room_goto(ARC_1_Tangga);
            }
        }
    }
}
