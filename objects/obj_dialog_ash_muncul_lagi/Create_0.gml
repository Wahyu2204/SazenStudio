// Cek apakah dialog Ash sudah pernah diselesaikan sebelumnya secara permanen
if (variable_global_exists("dialog_ash_respawn_done") && global.dialog_ash_respawn_done == true) {
    instance_destroy();
    exit;
}

dialog_speaker = [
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
    baskara_normal
];

dialog_mirror = [
    false,
    false,
    false,
    false
];

dialog_list = [
    "Tidak mungkin... Bukannya tadi dia sudah...", 
	"Aku yakin sudah menghabisinya. Tapi kenapa dia berdiri lagi di sana?",
	"Mungkin dia bukan sesuatu yang bisa benar-benar dikalahkan. Mungkin dia bagian dari tempat ini... atau dari kepalaku.",
	"Apa pun itu, aku harus melewatinya lagi"
];

dialog_index = 0;
already_triggered = true;
global.game_paused = true;
dialog_start_time = current_time;

char_index = 0;
text_speed = 0.5;

draw_set_font(font_dialog);