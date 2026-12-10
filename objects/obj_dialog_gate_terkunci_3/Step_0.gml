var key_next = keyboard_check_pressed(vk_space);

// Dialog hanya berjalan jika sudah dipicu oleh obj_gate
if (already_triggered) {

    var current_text = dialog_list[dialog_index];

    // Animasi teks mengetik
    if (char_index < string_length(current_text)) {
        char_index += text_speed;
    }

    // Tombol Space untuk melanjutkan dialog
    if (key_next) {

        // Jika teks belum selesai, tampilkan seluruh teks
        if (char_index < string_length(current_text)) {
            char_index = string_length(current_text);
        }
        // Jika teks sudah selesai, lanjut ke dialog berikutnya
        else {
            dialog_index += 1;
            char_index = 0;

            // Semua dialog selesai
			if (dialog_index >= array_length(dialog_list)) {
			    global.dialog_gate_3_done = true;

			    // Tutup halaman gembok (zoom out). game_paused dibuka oleh halaman itu
			    if (instance_exists(obj_lock_3_detail)) obj_lock_3_detail.closing = true;

			    if (instance_exists(obj_player)) {
			        obj_player.is_attacking = false;
			        obj_player.input_lock = 10;
			    }

			    instance_destroy();
			}
        }
    }
}