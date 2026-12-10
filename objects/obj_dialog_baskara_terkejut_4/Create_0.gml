// Dialog gerbang Arc 4 sudah pernah diselesaikan
if (variable_global_exists("dialog_baskara_terkejut_4_done") && global.dialog_baskara_terkejut_4_done == true) {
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
	false,
	false,
	false,
	false
];

dialog_list = [
    "Makhluk itu lagi...",
	"Kenapa mereka terus muncul dan seperti memburuku....?",
	"Untung saja mereka masih jauh",
	"Jalannya juga lambat",
	"Aku bisa menyelesaikan ini sebelum mereka mendekat",
	"!!!!!!!",
	"ASTAGA!!",
	"MEREKA BERLARI!!!!",
	"SIAL!!",
	"INI TIDAK AKAN SEMPAT",
	"AKU TIDAK PUNYA PILIHAN LAIN",
	"AKU HARUS MELAWAN MEREKA SEMUA"
];

dialog_index = 0;
already_triggered = false;
start_delay = room_speed * 0.5;   // jeda singkat setelah masuk room

char_index = 0;
text_speed = 0.5;

draw_set_font(font_dialog);