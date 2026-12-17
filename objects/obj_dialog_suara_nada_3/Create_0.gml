if (!variable_global_exists("dialog_suara_nada_done"))
    global.dialog_suara_nada_done = false;

if (global.dialog_suara_nada_done) {
    instance_destroy();
    exit;
}

depth = -300;

global.game_paused = true;

dialog_speaker = [
    "Baskara",
    "Baskara",
    "Baskara"
];

dialog_portrait = [
    baskara_normal,
    baskara_normal,
    baskara_normal
];

dialog_mirror = [
    false,
    false,
    false
];

dialog_list = [
    "Siapa tadi...?",
    "Suara itu...",
    "Aku mengenalnya. Itu suara Nada..."
];

dialog_index = 0;

already_triggered = true;

char_index = 0;
text_speed = 0.5;

draw_set_font(font_dialog);