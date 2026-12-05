if (global.game_paused) exit;

image_index += 0.35;     // 9 frame: naik lalu turun

// Damage sekali, saat spike sedang naik (frame 2 sampai 5)
if (!hit_done && image_index >= 2 && image_index < 6) {
    hit_done = true;

    // Suara ground spike
    var _sfx = audio_play_sound(snd_ground_spike, 1, false);
    audio_sound_pitch(_sfx, random_range(0.9, 1.1));

    if (instance_exists(obj_player) && abs(obj_player.x - x) < hit_rx) {
        obj_player.take_hit(5, x);
    }
    if (instance_exists(mark)) instance_destroy(mark);
}

if (image_index >= image_number) instance_destroy();