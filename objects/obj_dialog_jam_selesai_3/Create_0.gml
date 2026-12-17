if (!variable_global_exists("dialog_jam_done")) global.dialog_jam_done = false;
if (global.dialog_jam_done) { instance_destroy(); exit; }

depth = -300;
global.game_paused = true;

dialog_speaker = ["Baskara", "Baskara", "Baskara"];
dialog_portrait = [baskara_normal, baskara_normal, baskara_normal];
dialog_mirror = [false, false, false];

dialog_list = [
    "Jam ini bisa kuperbaiki...",
    "Tapi waktu yang sudah berlalu tidak bisa kukembalikan",
    "Teralisnya sudah terbuka. Aku harus terus naik"
];

dialog_index = 0;
already_triggered = true;
char_index = 0;
text_speed = 0.5;
draw_set_font(font_dialog);