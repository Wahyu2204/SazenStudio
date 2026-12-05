// Selesai semua: masuk main menu
if (stage >= array_length(stages)) {
    room_goto(Main_Menu);
    exit;
}

var _s = stages[stage];

// Tahap video yang dimatikan dilewati
if (_s.type == "video" && !_s.enabled) {
    next_stage();
    exit;
}

// Skip tahap: tekan Space/Enter/ESC/klik (kecuali video, lihat bawah)
var _skip = keyboard_check_pressed(vk_space)
         || keyboard_check_pressed(vk_enter)
         || keyboard_check_pressed(vk_escape)
         || mouse_check_button_pressed(mb_left);

if (_s.type == "video") {
    // Video: mulai dengan jeda (video player butuh waktu menutup video sebelumnya)
    timer++;
    if (!video_started && timer > 5) {
        video_open(_s.file);
        video_enable_loop(false);
        video_started = true;
        timer = 0;
    }

    if (video_started) {
        if ((timer > room_speed && video_get_status() == video_status_closed)
            || (timer > room_speed * 3 && _skip)) {
            video_close();
            next_stage();
        }
    }
    exit;
}

timer++;

// Logo dan judul: boleh dilewati setelah 1 detik
if (_skip && timer > room_speed) {
    next_stage();
    exit;
}

if (timer >= _s.time * room_speed) {
    next_stage();
}