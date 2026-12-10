// Matikan semua musik/suara game selama cutscene
audio_stop_all();

// Beri tahu controller supaya musik mulai lagi dari awal saat kembali ke ARC_1
if (instance_exists(obj_bgm_controller)) {
    obj_bgm_controller.bgm_handle = -1;
    obj_bgm_controller.current_bgm = -1;
}

// Buka video
video_open("Cutscene_ARC_4_The_Ash_Muncul.mp4");

// Matikan loop
video_enable_loop(false);

// Timer cutscene
cutscene_timer = 0;

// Timer kedipan tulisan
blink_timer = 0;
show_skip_text = true;

// Durasi sebelum skip tersedia (5 detik)
skip_delay = room_speed * 5;