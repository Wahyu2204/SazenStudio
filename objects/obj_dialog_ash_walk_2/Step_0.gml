var key_next = keyboard_check_pressed(vk_space);
var current_text = dialog_list[dialog_index];

if (char_index < string_length(current_text)) {
    char_index += text_speed;
}

// Dialog "........" (indeks 3), tunggu minimal 2 detik
var can_skip = true;
if (dialog_index == 3) {
    can_skip = (current_time - dialog_start_time >= 2000);
}

if (key_next && can_skip) {
    if (char_index < string_length(current_text)) {
        char_index = string_length(current_text);
    }
    else {
        dialog_index += 1;
        char_index = 0;
        dialog_start_time = current_time;

        if (dialog_index >= array_length(dialog_list)) {
            global.dialog_ash_walk_2_done = true;
            global.game_paused = false;

            if (instance_exists(obj_player)) {
				obj_player.is_attacking = false;
				obj_player.input_lock = 10; // ~1/6 detik tidak bisa menyerang
			}
            instance_destroy();
        }
    }
}