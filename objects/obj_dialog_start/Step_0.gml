var key_next = keyboard_check_pressed(vk_space);
var current_text = dialog_list[dialog_index];

// 1. Jalankan efek animasi ngetik
if (char_index < string_length(current_text)) {
    char_index += text_speed;
}

// 2. Logika tombol SPACE
if (key_next) {

    // Jika teks belum selesai, tampilkan seluruhnya
    if (char_index < string_length(current_text)) {

        char_index = string_length(current_text);

    } else {

        // Lanjut ke dialog berikutnya
        dialog_index += 1;
        char_index = 0;

        // =====================================
        // JIKA SEMUA DIALOG SUDAH SELESAI
        // =====================================

        if (dialog_index >= array_length(dialog_list)) {

            global.dialog_arc1_done = true;

            // =====================================
            // UNLOCK CHARACTER ARTWORK BASKARA
            // =====================================

            ini_open("save.ini");

            ini_write_real(
                "CharacterArtwork",
                "baskara",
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