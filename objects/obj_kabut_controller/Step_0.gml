if (!global.fog_cleared && instance_exists(obj_player)) {
    if (abs(obj_player.x - trigger_x) < trigger_range) {
        global.fog_cleared = true;
        // audio_play_sound(snd_kabut_hilang, 1, false);
    }
}