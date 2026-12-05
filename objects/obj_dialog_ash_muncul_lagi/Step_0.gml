var key_next = keyboard_check_pressed(vk_space);
var current_text = dialog_list[dialog_index];

// Animasi teks mengetik
if (char_index < string_length(current_text)) {
    char_index += text_speed;
}

if (key_next) {
    // Teks belum selesai: langsung tampilkan semua
    if (char_index < string_length(current_text)) {
        char_index = string_length(current_text);
    }
    // Teks selesai: lanjut
    else {
        dialog_index += 1;
        char_index = 0;

        if (dialog_index >= array_length(dialog_list)) {
            global.dialog_ash_respawn_done = true;
            global.ash_encounter_seen = true;
            global.game_paused = false;

            if (instance_exists(obj_player)) {
                obj_player.is_attacking = false;
            }

            instance_destroy();
        }
    }
}