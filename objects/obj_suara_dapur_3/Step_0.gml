if (global.suara_dapur_pending && !global.game_paused) {
    timer--;
    if (timer <= 0) {
        global.suara_dapur_pending = false;
        global.makanan_habis = true;   // dibaca tahap 6 saat pintu 2 dimasuki lagi
        msg_timer = room_speed * 4;

        // Suara sendok dan piring. Belum ada asetnya, aktifkan setelah dibuat
        audio_play_sound(snd_balok_jatuh, 1, false);
    }
}

if (msg_timer > 0) msg_timer--;