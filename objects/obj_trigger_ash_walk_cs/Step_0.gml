if (global.ash_walk_cs_done || global.game_paused) exit;
if (!global.dialog_arc2_start_done) exit;   // tunggu dialog start selesai
if (!instance_exists(obj_player)) exit;

if (point_distance(x, y, obj_player.x, obj_player.y) < trigger_range) {

    // Simpan posisi supaya Baskara kembali di titik yang sama
    global.target_x = obj_player.x;
    global.target_y = obj_player.y;

    // Matikan suara langkah dan musik
    if (audio_is_playing(obj_player.walk_sfx_id)) {
        audio_stop_sound(obj_player.walk_sfx_id);
    }
    obj_player.walk_sfx_id = noone;
    audio_stop_all();
    if (instance_exists(obj_bgm_controller)) {
        obj_bgm_controller.bgm_handle = -1;
        obj_bgm_controller.current_bgm = -1;
    }

    global.game_paused = true;
    room_goto(ARC_2_Ash_Walk_Cutscene);
}