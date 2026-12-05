if (msg_timer > 0) msg_timer--;

if (mouse_check_button_pressed(mb_left) && position_meeting(mouse_x, mouse_y, id)) {

    // Kotak utuh
    if (state == 0) {
        if (global.has_kapak) {
            state = 1;
            global.kotak_kayu_hancur = true;
            set_broken();
            msg = "Kotak kayu hancur.";
            msg_timer = msg_duration;
            audio_play_sound(snd_kotak_kayu_hancur, 1, false);
        } else {
            msg = "Kotak ini terlalu kuat. Aku butuh sesuatu untuk menghancurkannya.";
            msg_timer = msg_duration;
        }
    }
    // Kotak hancur, ambil balok
    else if (state == 1) {
        state = 2;
        global.block_lingkaran = true;
        msg = "Mendapatkan Balok Lingkaran";
        msg_timer = msg_duration;
        // audio_play_sound(snd_ambil_item, 1, false);
    }
}