// Klik sakelar (hanya saat game tidak di-pause dan lampu belum disentuh)
if (state == 0 && !global.game_paused
    && mouse_check_button_pressed(mb_left)
    && point_in_rectangle(mouse_x, mouse_y, sw_x1, sw_y1, sw_x2, sw_y2)) {

    state = 1;
    flicker_i = 0;
    flicker_timer = flicker_seq[0];
    lamp_on = true;
    global.game_paused = true;      // kunci interaksi selama lampu berkedip
    // audio_play_sound(snd_saklar, 1, false);
}

// Berkedip
if (state == 1) {
    flicker_timer--;
    if (flicker_timer <= 0) {
        flicker_i++;
        if (flicker_i >= array_length(flicker_seq)) {
            // Meledak
            state = 2;
            lamp_on = false;
            flash = 1;
            global.lampu_utama_rusak = true;
            dark_target = dark_after;
            global.dark_target = dark_target;
            explode_wait = room_speed * 1;
            // audio_play_sound(snd_lampu_meledak, 1, false);
        } else {
            lamp_on = !lamp_on;
            flicker_timer = flicker_seq[flicker_i];
        }
    }
}

// Setelah ledakan: buka kunci setelah jeda singkat
if (explode_wait > 0) {
    explode_wait--;
    if (explode_wait <= 0) global.game_paused = false;
}

if (flash > 0) flash = max(0, flash - 0.05);

// Ruangan menggelap pelan-pelan
dark_now = lerp(dark_now, global.dark_target, 0.05);