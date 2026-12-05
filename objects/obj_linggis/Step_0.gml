// Setelah diambil: hitung mundur pesan, lalu hapus objek
if (picked) {
    popup_timer--;
    if (popup_timer <= 0) instance_destroy();
    exit;
}

// Klik pada linggis
if (mouse_check_button_pressed(mb_left) && position_meeting(mouse_x, mouse_y, id)) {
    picked = true;
    global.has_linggis = true;
    popup_timer = popup_duration;
    // audio_play_sound(snd_ambil_item, 1, false);   // aktifkan kalau sudah punya sound
}