// Cek apakah dialog start Arc 2 sudah pernah diselesaikan
if (variable_global_exists("dialog_arc4_start_done") && global.dialog_arc4_start_done == true) {
    instance_destroy();
    exit;
}

dialog_speaker = [
    "Baskara",
    "Baskara",
    "Baskara",
	"Baskara"
];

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
    "ASTAGA!!",
    "LANTAI INI SEPERTI BEKAS KEBAKARAN HEBAT",
    "Panas sekali... dadaku terasa sesak",
	"Apa yang sebenarnya terjadi ditempat ini?"
];

dialog_index = 0;
already_triggered = true;

char_index = 0;
text_speed = 0.5;

// Pause game selama dialog
global.game_paused = true;