if (!variable_global_exists("dialog_note_3_done")) global.dialog_note_3_done = false;

// Pengaman: hanya sekali, dan hanya setelah makanan habis
if (global.dialog_note_3_done || !global.makanan_habis) {
    instance_destroy();
    exit;
}

depth = -300;
global.game_paused = true;

dialog_speaker = ["Baskara", "Baskara", "Baskara"];
dialog_portrait = [baskara_normal, baskara_normal, baskara_normal];
dialog_mirror = [false, false, false];

dialog_list = [
    "Terima kasih, Ayah... dengan senyum di ujungnya",
    "Tulisan ini... tulisan tangan Nada",
    "Tidak mungkin salah, aku mengenalinya"
];

dialog_index = 0;
already_triggered = true;
char_index = 0;
text_speed = 0.5;
draw_set_font(font_dialog);