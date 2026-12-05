// Cek apakah dialog Ash sudah pernah diselesaikan sebelumnya secara permanen
if (variable_global_exists("dialog_ash_done") && global.dialog_ash_done == true) {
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
    baskara_normal
];

dialog_mirror = [
    false,
    false,
    false,
    false,
    false,
    false,
    false
];

dialog_list = [
    "Astaga makhluk apa ini... kenapa badanku terasa terbakar ketika dia menyentuhku?",
	"Sial!... panas sekali! Aku tidak bisa menyentuh makhluk itu secara langsung",
    "Aku tidak punya pilihan lain... aku harus melawannya",
	"Tapi apa yang bisa aku gunakan untuk menyerang dia...",
	"........",
	"Tunggu... sepertinya aku baru saja melewati BANGKU RUSAK sebelumnya, kalau ku lepaskan kaki-kakinya...",
	"Aku bisa menggunakan potongan kayu itu untuk melawannya"
];

dialog_index = 0;
already_triggered = false;

// Efek Ketik (Typewriter)
char_index = 0;
text_speed = 0.5;

// Timer khusus dialog titik-titik
dialog_start_time = 0;

draw_set_font(font_dialog);