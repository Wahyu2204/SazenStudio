// Dialog gerbang Arc 2 sudah pernah diselesaikan
if (variable_global_exists("dialog_gate_3_done") && global.dialog_gate_3_done == true) {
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
    false
];

dialog_list = [
    "ASTAGA!!!",
	"Jam itu besar sekali!",
	"Selama aku bekerja sebagai orang yang tahu tentang jam baru kali ini aku melihat jam sebesar itu",
	"Huh..?",
	"Teralis yang tadi?",
	"Apa ini... OPEN AT 11 PM?",
	"Sepertinya aku harus melakukan sesuatu seperti di lantai sebelumnya",
	"Apa maksud dari OPEN AT 11 PM ini..?",
	"Apa aku harus menunggu sampai jam 11 malam untuk membuka teralis ini?",
	"Tapi… bahkan aku tidak tahu sekarang jam berapa"
];

dialog_index = 0;
already_triggered = false;
depth = -200;

// Efek Ketik (Typewriter)
char_index = 0;
text_speed = 0.5;

draw_set_font(font_dialog);