show_debug_message("flashback: trig=" + string(already_triggered)
    + " paused=" + string(global.game_paused)
    + " player=" + string(instance_exists(obj_player)));

var key_next = keyboard_check_pressed(vk_space);

// Pemicu otomatis setelah pemain masuk ruangan
if (!already_triggered) {
    start_delay--;
    if (start_delay <= 0) {
        already_triggered = true;
        if (instance_exists(obj_player)) {
            if (audio_is_playing(obj_player.walk_sfx_id)) audio_stop_sound(obj_player.walk_sfx_id);
            obj_player.walk_sfx_id = noone;
        }
    }
    exit;
}

var current_text = dialog_list[dialog_index];

if (char_index < string_length(current_text)) {
    char_index += text_speed;
}

if (key_next) {
    if (char_index < string_length(current_text)) {
        char_index = string_length(current_text);
    }
    else {
        dialog_index += 1;
        char_index = 0;

        if (dialog_index >= array_length(dialog_list)) {
            global.dialog_flashback_3_done = true;
            global.game_paused = false;

            if (instance_exists(obj_player)) {
                obj_player.is_attacking = false;
                obj_player.input_lock = 10;
            }

            instance_destroy();
        }
    }
}