if (!variable_global_exists("dialog_kotak_rusak_done")) global.dialog_kotak_rusak_done = false;
if (global.dialog_kotak_rusak_done) { instance_destroy(); exit; }

depth = -200;
global.game_paused = true;

dialog_speaker = ["Baskara", "Baskara", "Baskara"];
dialog_portrait = [baskara_normal, baskara_normal, baskara_normal];
dialog_mirror = [false, false, false];

dialog_list = [
    "Berhenti...",
    "Kotak musik ini rusak",
    "Sepertinya ada komponen yang hilang di dalamnya"
];

dialog_index = 0;
already_triggered = true;
char_index = 0;
text_speed = 0.5;
draw_set_font(font_dialog);