var key_next = keyboard_check_pressed(vk_space);
var current_text = dialog_list[dialog_index];

// =====================================
// 1. CEK JIKA BASKARA MENDEKAT
// =====================================

if (!already_triggered && instance_exists(obj_player)) {

    if (point_distance(x, y, obj_player.x, obj_player.y) < 100) {

        // Cutscene dulu, dialog menyusul setelah balik ke ARC_1
        if (!global.ash_cutscene_done) {

            global.ash_cs_x = obj_player.x;
            global.ash_cs_y = obj_player.y;

            // Matikan suara jalan/lari Baskara
            if (audio_is_playing(obj_player.walk_sfx_id)) {
                audio_stop_sound(obj_player.walk_sfx_id);
            }

            obj_player.walk_sfx_id = noone;

            // Matikan musik BGM
            if (instance_exists(obj_bgm_controller)) {

                if (obj_bgm_controller.bgm_handle != -1) {
                    audio_stop_sound(obj_bgm_controller.bgm_handle);
                }

                obj_bgm_controller.bgm_handle = -1;
                obj_bgm_controller.current_bgm = -1;
            }

            room_goto(ARC_1_Ash_Cutscene);
            exit;
        }

        already_triggered = true;
        global.game_paused = true;
        dialog_start_time = current_time;
    }
}

// =====================================
// 2. JIKA DIALOG SUDAH TERPICU
// =====================================

if (already_triggered) {

    // Animasi teks mengetik
    if (char_index < string_length(current_text)) {
        char_index += text_speed;
    }

    // Khusus dialog "........", tunggu minimal 2 detik
    var can_skip = true;

    if (dialog_index == 4) {
        can_skip = (current_time - dialog_start_time >= 2000);
    }

    // Logika tombol SPACE
    if (key_next && can_skip) {

        // Jika teks belum selesai diketik
        if (char_index < string_length(current_text)) {

            char_index = string_length(current_text);

        } else {

            // Lanjut dialog berikutnya
            dialog_index += 1;
            char_index = 0;

            // Catat waktu mulai dialog berikutnya
            dialog_start_time = current_time;

            // =====================================
            // 3. JIKA SEMUA DIALOG SELESAI
            // =====================================

            if (dialog_index >= array_length(dialog_list)) {

                global.dialog_ash_done = true;
                global.ash_encounter_seen = true;

                // =====================================
                // UNLOCK CHARACTER ARTWORK THE ASH
                // =====================================

                ini_open("save.ini");

                ini_write_real(
                    "CharacterArtwork",
                    "ash",
                    1
                );

                ini_close();

                // =====================================
                // LANJUTKAN GAME
                // =====================================

                global.game_paused = false;

                if (instance_exists(obj_player)) {
                    obj_player.is_attacking = false;
                }

                instance_destroy();
            }
        }
    }
}