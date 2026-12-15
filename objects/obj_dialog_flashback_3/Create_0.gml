// Dialog gerbang Arc 2 sudah pernah diselesaikan
if (variable_global_exists("dialog_flashback_3_done") && global.dialog_flashback_3_done == true) {
    instance_destroy();
    exit;
}
if (!variable_global_exists("dialog_flashback_3_done")) global.dialog_flashback_3_done = false;

// Pemisah Speaker & Teks
dialog_speaker = [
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
    baskara_normal
];

dialog_mirror = [
    false,
    false,
    false,
    false
];

dialog_list = [
    "Ini ruangan tempatku bekerja?",
	"Meja... lemari... tempat penyimpanan...",
	"Benar!",
	"Semua barang dan tata letaknya.. Ini ruangan tempatku bekerja"
];

dialog_index = 0;
already_triggered = false;
start_delay = room_speed * 1;   // jeda setelah masuk ruangan
if (!global.dialog_flashback_3_done) global.game_paused = true;
//depth = -200;

// Efek Ketik (Typewriter)
char_index = 0;
text_speed = 0.5;

draw_set_font(font_dialog);