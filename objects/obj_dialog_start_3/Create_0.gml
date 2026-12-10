// Cek apakah dialog start Arc 2 sudah pernah diselesaikan
if (variable_global_exists("dialog_arc3_start_done") && global.dialog_arc3_start_done == true) {
    instance_destroy();
    exit;
}

dialog_speaker = [
    "Baskara",
    "Baskara",
    "Baskara",
	"Baskara",
	"Baskara"
];

dialog_portrait = [
    baskara_normal,
    baskara_normal,
    baskara_normal,
	baskara_normal,
	baskara_normal
];

dialog_mirror = [
    false,
    false,
    false,
	false,
	false
];

dialog_list = [
    "Tangganya menghilang lagi",
	"Semakin jauh aku melangkah rasanya semakin aneh",
	"Tempat ini...",
	"Kenapa banyak mekanisme jam ditempat ini..?",
	"Rasanya seperti ruang tempatku bekerja, tapi ini jauh lebih besar"
];

dialog_index = 0;
already_triggered = true;

char_index = 0;
text_speed = 0.5;

// Pause game selama dialog
global.game_paused = true;