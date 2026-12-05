// Cek apakah dialog Nada sudah pernah diselesaikan sebelumnya secara permanen
if (variable_global_exists("dialog_baskara_kebingungan_5_done") && global.dialog_baskara_kebingungan_5_done == true) {
    instance_destroy();
    exit;
}

// Pemisah Speaker & Teks agar Nameplate berganti otomatis
dialog_speaker = [
    "???",
    "Baskara",
    "Baskara",
	"???",
	"Baskara",
	"Baskara",
	"Baskara",
	"Baskara"
];

// masukan foto dan apakah miror atau tidak
dialog_portrait = [anonim, baskara_normal, baskara_normal, anonim, baskara_normal, baskara_normal, baskara_normal, baskara_normal];
dialog_mirror   = [true, false, false, true, false, false, false, false];

dialog_list = [
    "HAHAHAHAHA",
    "hah...?",
    "Siapa disana...?",
	"Akhirnya kau sampai juga Baskara",
	"(Apa yang sebenarnya terjadi disini?)",
	"(Kenapa suara dia terdengar seperti suara ku sendiri?)",
	"Si..siiapa kau.?",
	"Jangan mencoba mempermainkanku!"
];

dialog_index = 0;
already_triggered = false;

// Efek Ketik (Typewriter)
char_index = 0;
text_speed = 0.5;

draw_set_font(font_dialog);