if (!variable_global_exists("dialog_makan_3_done")) global.dialog_makan_3_done = false;

// Pengaman: hanya boleh jalan setelah piring diletakkan, dan hanya sekali
if (global.dialog_makan_3_done || !variable_global_exists("piring_diletakkan") || !global.piring_diletakkan) {
    instance_destroy();
    exit;
}

depth = -200;
global.game_paused = true;

dialog_speaker = ["Baskara", "Baskara", "Baskara"];
dialog_portrait = [baskara_normal, baskara_normal, baskara_normal];
dialog_mirror = [false, false, false];

dialog_list = [
    "Nasi goreng telur...",
    "Dulu aku sering membuatkan ini untuk Nada",
    "Dia selalu minta tambah"
];

dialog_index = 0;
already_triggered = true;
char_index = 0;
text_speed = 0.5;
draw_set_font(font_dialog);