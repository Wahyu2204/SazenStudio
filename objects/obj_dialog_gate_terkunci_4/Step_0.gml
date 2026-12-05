var key_next = keyboard_check_pressed(vk_space);

if (already_triggered) {
    var current_text = dialog_list[dialog_index];

    if (char_index < string_length(current_text)) {
        char_index += text_speed;
    }

    if (key_next) {
        if (char_index < string_length(current_text)) {
            char_index = string_length(current_text);
        } else {
            dialog_index += 1;
            char_index = 0;

            if (dialog_index >= array_length(dialog_list)) {
                global.dialog_gate_4_done = true;
                global.game_paused = false;

                if (instance_exists(obj_player)) {
                    obj_player.is_attacking = false;
                    obj_player.input_lock = 10;
                }

                instance_destroy();
            }
        }
    }
}