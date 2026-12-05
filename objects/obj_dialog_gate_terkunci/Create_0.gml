// Cek apakah dialog Nada sudah pernah diselesaikan sebelumnya secara permanen
if (variable_global_exists("dialog_gate_terkunci_done") && global.dialog_gate_terkunci_done == true) {
    instance_destroy();
    exit;
}

// Pemisah Speaker & Teks
dialog_speaker = [
    "Baskara",
    "Baskara",
    "Baskara",
    "Baskara"
];

// Masukan foto dan apakah mirror atau tidak
dialog_portrait = [
    baskara_normal,
    baskara_normal,
    baskara_normal,
    baskara_normal
];

dialog_mirror = [
    false,
    false,
    false,
    false
];

dialog_list = [
    "Terkunci... sepertinya gerbang ini membutuhkan sebuah kunci.",
    "Tapi, tunggu... selama aku berjalan ke sini, aku tidak menemukan kunci apa pun.",
    "Apa mungkin kuncinya tertinggal di salah satu ruangan?",
    "Aku harus memeriksa ruangan di sekitar sini."
];

dialog_index = 0;
already_triggered = false;

// Efek Ketik (Typewriter)
char_index = 0;
text_speed = 0.5;

draw_set_font(font_dialog);