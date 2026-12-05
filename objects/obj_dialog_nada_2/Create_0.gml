// Cek apakah dialog Nada sudah pernah diselesaikan sebelumnya secara permanen
if (variable_global_exists("dialog_nada_2_done") && global.dialog_nada_2_done == true) {
    instance_destroy();
    exit;
}

// Pemisah Speaker & Teks agar Nameplate berganti otomatis
dialog_speaker = [
    "Baskara",
    "???",
    "Baskara"
];

// masukan foto dan apakah miror atau tidak
dialog_portrait = [baskara_normal, anonim, baskara_normal];
dialog_mirror   = [false, true, false];

dialog_list = [
    "Nada... kamu di sini?",
    "Ayah...",
    "Tunggu, Nada!"
];

dialog_index = 0;
already_triggered = false;

// Efek Ketik (Typewriter)
char_index = 0;
text_speed = 0.5;

draw_set_font(font_dialog);