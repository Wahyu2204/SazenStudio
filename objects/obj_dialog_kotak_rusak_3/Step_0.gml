var key_next = keyboard_check_pressed(vk_space);
var current_text = dialog_list[dialog_index];

if (char_index < string_length(current_text)) char_index += text_speed;

if (key_next) {
    if (char_index < string_length(current_text)) {
        char_index = string_length(current_text);
    } else {
        dialog_index += 1;
        char_index = 0;
        if (dialog_index >= array_length(dialog_list)) {
            global.dialog_kotak_rusak_done = true;
            // game_paused tetap true: halaman kotak musik masih terbuka
            if (instance_exists(obj_kotak_musik_detail_3)) obj_kotak_musik_detail_3.play_state = 0;
            instance_destroy();
        }
    }
}