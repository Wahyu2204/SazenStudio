// Cek apakah dialog Ash sudah pernah diselesaikan sebelumnya secara permanen
if (variable_global_exists("dialog_ash_walk_2_done") && global.dialog_ash_walk_2_done == true) {
    instance_destroy();
    exit;
}

dialog_speaker = [
    "Baskara",
    "Baskara",
	"Baskara",
	"Baskara",
	"Baskara",
	"Baskara",
	"Baskara",
	"Baskara",
	"Baskara"
];

// Masukkan foto dan apakah mirror atau tidak
dialog_portrait = [
    baskara_normal,
    baskara_normal,
    baskara_normal,
    baskara_normal,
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
    false,
    false,
	false,
	false,
    false
];

dialog_list = [
    "Arghhh!...",
	"Kepalaku sakit",
    "Apa yang sebenarnya terjadi denganku…...?",
	"........",
	"Suara apa itu...??",
	"Makhluk itu lagi...",
	"TU.. TUNGGU!!!!...",
	"DIA BISA BERJALAN SEKARANG...?",
	"Baiklah... Aku harus mengalahkannya sebelum dia menyentuhku..."
];

dialog_index = 0;
already_triggered = true;
global.game_paused = true;
dialog_start_time = current_time;

char_index = 0;
text_speed = 0.5;

draw_set_font(font_dialog);