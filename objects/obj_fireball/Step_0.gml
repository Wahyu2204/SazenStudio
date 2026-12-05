if (global.game_paused) exit;

if (!landed) {
    // Fase jatuh: frame 0 saja
    y += vspd;

    if (y >= target_y - land_offset) {
    y = target_y - land_offset;
    landed = true;
    image_index = 1;

    // Suara fireball mendarat
    var _sfx = audio_play_sound(snd_fireball, 1, false);
    audio_sound_pitch(_sfx, random_range(0.9, 1.1));

	    // Damage dihitung sekali saat mendarat
	    if (instance_exists(obj_player) && abs(obj_player.x - x) < hit_rx) {
	        obj_player.take_hit(3, x);
	    }
	    if (instance_exists(mark)) instance_destroy(mark);
	}
}
else {
    // Fase mendarat: mainkan frame 1 sampai terakhir, lalu hilang
    image_index += 0.4;           // makin besar makin cepat padam
    if (image_index >= image_number) instance_destroy();
}