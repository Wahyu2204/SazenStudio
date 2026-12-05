var key_next = keyboard_check_pressed(vk_space);
var _cam = view_camera[0];

// 1. Pemicu: The Guilt sudah muncul penuh
if (!already_triggered) {

    if (instance_exists(obj_the_guilt) && obj_the_guilt.image_alpha >= 1 && instance_exists(obj_player)) {
        wait_timer--;

        if (wait_timer <= 0) {
            already_triggered = true;
            global.game_paused = true;
			global.shake_lock = true;

            // Simpan posisi kamera untuk efek goyang
            cam_base_x = camera_get_view_x(_cam);
            cam_base_y = camera_get_view_y(_cam);

            if (audio_is_playing(obj_player.walk_sfx_id)) {
                audio_stop_sound(obj_player.walk_sfx_id);
            }
            obj_player.walk_sfx_id = noone;
        }
    }
    exit;
}

// 2. Dialog berjalan
var current_text = dialog_list[dialog_index];

if (char_index < string_length(current_text)) {
    char_index += text_speed;
}

// 3. Layar goyang pada rentang tertentu
shaking = false;
// Mulai goyang sekali saat masuk baris bentakan
var _in_range = false;
for (var i = 0; i < array_length(shake_lines); i++) {
    if (dialog_index == shake_lines[i]) _in_range = true;
}

if (_in_range && last_shake_index != dialog_index) {
    shake_time = room_speed * 0.8;   // goyang 0,8 detik tiap baris
    last_shake_index = dialog_index;
}

if (shake_time > 0) {
    shake_time--;
    camera_set_view_pos(_cam,
        cam_base_x + random_range(-shake_power, shake_power),
        cam_base_y + random_range(-shake_power, shake_power));
} else {
    camera_set_view_pos(_cam, cam_base_x, cam_base_y);
}

// 4. Lanjut dialog
if (key_next) {
    if (char_index < string_length(current_text)) {
        char_index = string_length(current_text);
    }
    else {
        dialog_index += 1;
        char_index = 0;

        // Dialog selesai
        if (dialog_index >= array_length(dialog_list)) {

            camera_set_view_pos(_cam, cam_base_x, cam_base_y);
			
			// Buka artwork The Guilt di Gallery
		    ini_open("save.ini");
		    ini_write_real("CharacterArtwork", "guilt", 1);
		    ini_close();

            global.dialog_power_5_done = true;
            global.guilt_fight_started = true;   // pertarungan siap dimulai
            global.game_paused = false;
			global.shake_lock = false;

            if (instance_exists(obj_player)) {
                obj_player.is_attacking = false;
                obj_player.input_lock = 10;
            }

            instance_destroy();
        }
    }
}