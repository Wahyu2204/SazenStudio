// Dialog gerbang Arc 4 sudah pernah diselesaikan
if (variable_global_exists("dialog_gate_4_done") && global.dialog_gate_4_done == true) {
    instance_destroy();
    exit;
}

// Pemisah Speaker & Teks
dialog_speaker = [
    "Baskara",
    "Baskara",
    "Baskara",
    "Baskara",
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
	false
];

dialog_list = [
    "Teralis ini lagi...",
	"Bagaimana cara membukanya sekarang?",
	"Semua pintu dan ruangan disini sudah hangus terbakar",
	"Aku tidak akan menemukan apapun disana",
	".....",
	"..........",
	"Ah iya...",
	"Aku bisa menggunakan Linggis untuk menjebol teralisnya"
];

dialog_index = 0;
already_triggered = false;   // dinyalakan oleh gate, bukan di sini

char_index = 0;
text_speed = 0.5;

draw_set_font(font_dialog);