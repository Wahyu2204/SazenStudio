var key_next = keyboard_check_pressed(vk_space);

// 1. Pemicu: kabut sudah hilang DAN Baskara dekat objek ini
if (!already_triggered && global.fog_cleared && instance_exists(obj_player)) {
    if (point_distance(x, y, obj_player.x, obj_player.y) < 150) {
        already_triggered = true;
        global.game_paused = true;
		
		 // Simpan posisi Baskara saat dialog dimulai
	    global.arc5_return_x = obj_player.x;
	    global.arc5_return_y = obj_player.y;

        // Hentikan suara langkah supaya tidak terus bunyi saat dialog
        if (audio_is_playing(obj_player.walk_sfx_id)) {
            audio_stop_sound(obj_player.walk_sfx_id);
            obj_player.walk_sfx_id = noone;
        }
    }
}

// 2. Dialog berjalan
if (already_triggered) {

    var current_text = dialog_list[dialog_index];

    // Animasi mengetik
    if (char_index < string_length(current_text)) {
        char_index += text_speed;
    }

    if (key_next) {
        // Teks belum selesai: tampilkan penuh
        if (char_index < string_length(current_text)) {
            char_index = string_length(current_text);
        }
        // Teks selesai: lanjut
        else {
            dialog_index += 1;
            char_index = 0;

            // Semua dialog selesai
            if (dialog_index >= array_length(dialog_list)) {

			    global.dialog_baskara_kebingungan_5_done = true;

			    // Matikan suara dan musik supaya tidak terbawa ke cutscene
			    if (instance_exists(obj_player)) {
			        if (audio_is_playing(obj_player.walk_sfx_id)) {
			            audio_stop_sound(obj_player.walk_sfx_id);
			        }
			        obj_player.walk_sfx_id = noone;
			    }
			    audio_stop_all();
			    if (instance_exists(obj_bgm_controller)) {
			        obj_bgm_controller.bgm_handle = -1;
			        obj_bgm_controller.current_bgm = -1;
			    }
				
				global.target_x = global.arc5_return_x;
				global.target_y = global.arc5_return_y;

			    // game_paused sengaja dibiarkan true, direset di akhir cutscene
			    room_goto(ARC_5_Cutscene_The_Guilt);
			    instance_destroy();
			}
        }
    }
}