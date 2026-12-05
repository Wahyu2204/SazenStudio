// Matikan semua musik/suara game selama cutscene
audio_stop_all();

if (instance_exists(obj_bgm_controller)) {
    obj_bgm_controller.bgm_handle = -1;
    obj_bgm_controller.current_bgm = -1;
}

// Jangan buka video langsung, tunggu player siap
video_close();
video_opened = false;
open_delay = 5;

cutscene_timer = 0;
blink_timer = 0;
show_skip_text = true;
skip_delay = room_speed * 5;