// Setelah diambil: hitung mundur pesan, lalu hapus objek
if (picked) {
    popup_timer--;
    if (popup_timer <= 0) instance_destroy();
    exit;
}

// Klik pada kapak (abaikan kalau ada overlay terbuka)
if (mouse_check_button_pressed(mb_left)
    && position_meeting(mouse_x, mouse_y, id)
    && !instance_exists(obj_kulkas_detail)) {

    picked = true;
    global.has_kapak = true;
    popup_timer = popup_duration;
    // audio_play_sound(snd_ambil_item, 1, false);
}