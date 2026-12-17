var key_next = keyboard_check_pressed(vk_space);
var current_text = dialog_list[dialog_index];

if (char_index < string_length(current_text)) {
    char_index += text_speed;
}

if (key_next) {

    if (char_index < string_length(current_text)) {
        char_index = string_length(current_text);
    }
    else {
        dialog_index++;
        char_index = 0;

        if (dialog_index >= array_length(dialog_list)) {
            global.dialog_suara_nada_done = true;
            // Halaman kotak musik tetap terbuka
            // sehingga game_paused tetap true
            instance_destroy();
        }
    }
}