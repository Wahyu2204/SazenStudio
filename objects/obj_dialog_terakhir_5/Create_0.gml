if (variable_global_exists("dialog_terakhir_5_done") && global.dialog_terakhir_5_done == true) {
    instance_destroy();
    exit;
}

if (!variable_global_exists("guilt_death_start")) global.guilt_death_start = false;

// Pemisah Speaker & Teks agar Nameplate berganti otomatis
dialog_speaker = [
    "Baskara",
    "Baskara",
	"Baskara",
	"Baskara",
	"Baskara",
	"Baskara",
	"Baskara",
	"The Guilt",
	"The Guilt"
];

// masukan foto dan apakah miror atau tidak
dialog_portrait = [
    baskara_marah,
    baskara_marah,
	baskara_marah,
	baskara_marah,
	baskara_marah,
	baskara_marah,
	baskara_sedih,
	the_guilt_normal,
	the_guilt_normal
];

dialog_mirror = [
    false,
    false,
	false,
	false,
	false,
	false,
	false,
    true,
	true
];

dialog_list = [
    "HARGGGGGGGGHHHH!!!!!",
    "IYAA AKU!!!",
    "AKU YANG MENYEBABKAN NADA MATI MALAM ITU",
	"AKU MEMENTINGKAN PEKERJAAN DARIPADA NADA!!",
	"AKU MEMENTINGKAN PEKERJAAN DARIPADA NADA!!",
	"SEMUANYA SALAHKU!!!",
	"AAAARGHHHHHHHH (Menangis)",
	"...",
	"(Tersenyum)"
];

dialog_index = 0;
already_triggered = false;

// Efek Ketik (Typewriter)
char_index = 0;
text_speed = 0.5;

draw_set_font(font_dialog);

wait_timer = room_speed * 1.5;   // jeda setelah The Guilt muncul penuh

// Efek layar goyang: [dari_index, sampai_index], dihitung dari 0
shake_lines = [0, 6];
shake_power = 8;     // kekuatan goyang (px)
shake_time = 0;
last_shake_index = -1;
shaking = false;
cam_base_x = 0;
cam_base_y = 0;