// Cek apakah dialog start Arc 2 sudah pernah diselesaikan
if (variable_global_exists("dialog_arc2_start_done") && global.dialog_arc2_start_done == true) {
    instance_destroy();
    exit;
}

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
    "Tempat apa ini...?",
    "Mainan anak-anak...",
    "Nada punya yang seperti ini..."
];

dialog_index = 0;
already_triggered = true;

char_index = 0;
text_speed = 0.5;

// Pause game selama dialog
global.game_paused = true;