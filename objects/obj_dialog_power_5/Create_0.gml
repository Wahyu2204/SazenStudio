if (variable_global_exists("dialog_power_5_done") && global.dialog_power_5_done == true) {
    instance_destroy();
    exit;
}

// Pemisah Speaker & Teks agar Nameplate berganti otomatis
dialog_speaker = [
    "Baskara",
    "Baskara",
    "The Guilt",
	"The Guilt",
	"The Guilt",
	"The Guilt",
	"Baskara",
	"The Guilt",
	"The Guilt",
	"The Guilt",
	"Baskara",
	"Baskara",
	"The Guilt",
	"The Guilt",
	"Baskara",
	"Baskara",
	"The Guilt",
	"The Guilt",
	"The Guilt",
	"The Guilt",
	"The Guilt",
	"The Guilt",
	"Baskara",
	"Baskara",
	"The Guilt",
	"The Guilt",
	"The Guilt",
	"Baskara",
	"Baskara",
	"The Guilt",
	"The Guilt",
	"The Guilt",
	"The Guilt",
	"The Guilt"
];

// masukan foto dan apakah miror atau tidak
dialog_portrait = [
    baskara_marah,
    baskara_marah,
    the_guilt_normal,
    the_guilt_normal,
	the_guilt_normal,
	the_guilt_normal,
	baskara_marah,
	the_guilt_normal,
	the_guilt_normal,
	the_guilt_normal,
	baskara_marah,
	baskara_marah,
	the_guilt_normal,
	the_guilt_normal,
	baskara_marah,
	baskara_marah,
	the_guilt_marah,
	the_guilt_marah,
	the_guilt_marah,
	the_guilt_marah,
	the_guilt_marah,
	the_guilt_marah,
	baskara_sedih,
	baskara_sedih,
	the_guilt_normal,
	the_guilt_normal,
	the_guilt_normal,
	baskara_sedih,
	baskara_marah,
	the_guilt_marah,
	the_guilt_marah,
	the_guilt_marah,
	the_guilt_marah,
	the_guilt_marah
];

dialog_mirror = [
    false,
    false,
    true,
    true,
	true,
	true,
	false,
	true,
	true,
	true,
	false,
	false,
	true,
	true,
	false,
	false,
	true,
	true,
	true,
	true,
	true,
	true,
	false,
	false,
	true,
	true,
	true,
	false,
	false,
	true,
	true,
	true,
	true,
	true
];

dialog_list = [
    "Kau!!!!",
    "Jangan mempermainkanku dengan merubah bentuk seperti itu!!!!",
    "Merubah bentuk katamu?",
	"HAHAHAHA... menyedihkan",
	"Aku adalah Baskara",
	"Dan KAU hanyalah PECUNDANG!!!",
	"Apa yang kau bicarakan!!?",
	"Apa yang ku bicarakan?",
	"HAHAHAHAHA!!",
	"Itu seharusnya menjawab kenapa aku bilang KAU PECUNDANG!!",
	"Berhenti mengatakan hal itu!",
	"Apa yang kau mau dariku!?",
	"HAHAHAHHA",
	"Bahkan kau terlihat lebih menyedihkan dari kata pecundang",
	"BERHENTI!!!!",
	"SEKALI LAGI KAU MENGATAKAN ITU AKAN KUHABISI...",
	"KAAUUUUU!!!",
	"KAU BASKARA!!!!",
	"KAU YANG MENYEBABKAN NADA MATI MALAM ITU!!!",
	"JIKA SAJA KAU MENDENGARKAN APA YANG NADA KATAKAN INI SEMUA TIDAK AKAN PERNAH TERJADI!!!",
	"KAU LEBIH MEMENTINGKAN PEKERJAAN DARIPADA KESELAMATAN NADA!!!!",
	"KAU ADALAH AYAH YANG BURUK!!!!",
	"......",
	"......",
	"Kenapa kau terdiam!",
	"Menyesal..??",
	"Waktu yang sudah berlalu tidak bisa diulang kembali!",
	"A..aku.....",
	"Ini semua tidak benar",
	"KAAUUU!!",
	"KAAAU MASIH MENGELAK!!",
	"LARI BUKANLAH SOLUSI BASKARAA!!!",
	"BERSIAPLAH!!",
	"ARGHHHHHHHH"
];

dialog_index = 0;
already_triggered = false;

// Efek Ketik (Typewriter)
char_index = 0;
text_speed = 0.5;

draw_set_font(font_dialog);

wait_timer = room_speed * 1.5;   // jeda setelah The Guilt muncul penuh

// Efek layar goyang: [dari_index, sampai_index], dihitung dari 0
shake_lines = [16, 33];
shake_power = 8;     // kekuatan goyang (px)
shake_time = 0;
last_shake_index = -1;
shaking = false;
cam_base_x = 0;
cam_base_y = 0;