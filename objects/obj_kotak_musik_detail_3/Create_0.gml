if (!variable_global_exists("kotak_musik_dicoba")) global.kotak_musik_dicoba = false;
if (!variable_global_exists("kotak_musik_diperbaiki")) global.kotak_musik_diperbaiki = false;
if (!variable_global_exists("dialog_kotak_rusak_done")) global.dialog_kotak_rusak_done = false;

depth = -100;
global.game_paused = true;
gui_alpha = 0;
zoom = 0.8;
closing = false;
click_delay = 3;
kotak_size = 0.6;

// Pemutaran nada pertama: beberapa nada lalu berhenti
play_state = 0;      // 0 diam, 1 memutar, 2 berhenti
play_timer = 0;
note_count = 0;
notes_total = 4;
note_gap = room_speed * 0.6;
note_flash = 0;

msg = ""; msg_timer = 0;

if (!variable_global_exists("tombol_musik_muncul")) global.tombol_musik_muncul = false;
btn_press = -1;
btn_timer = 0;

// SISTEM MELODI TAHAP 4
melodi_input = [];
melodi_benar = melodi_urutan();

melodi_state = 0;
// 0 = menunggu input pemain
// 1 = memainkan melodi otomatis
// 2 = menunggu nada tambahan
// 3 = memainkan nada tambahan
// 4 = suara senandung Nada
// 5 = Baskara menoleh dan dialog
// 6 = dialog sedang berlangsung

melodi_timer = 0;
melodi_play_index = 0;

melodi_flash_symbol = -1;

// 0 = Bintang
// 1 = Bulan
// 2 = Bunga
// 3 = Hati

melodi_sound = [
    //snd_nada_bintang,
    //snd_nada_bulan,
    //snd_nada_bunga,
    //snd_nada_hati
];

// Delay sebelum dialog kotak musik rusak
dialog_delay = -1;

// TRANSISI ZOOM OUT TAHAP 4
zooming_out_for_dialog = false;
dialog_suara_dipicu = false;

// TRANSISI RUANGAN DAN KOTAK MUSIK
room_transition = 0;

// 0 = normal
// 1 = zoom out dan menghilangkan detail
// 2 = dialog di tampilan ruangan
// 3 = zoom in kembali

// TAHAP 5: KOMPATEMEN RAHASIA
if (!variable_global_exists("kompartemen_musik_terbuka")) {
    global.kompartemen_musik_terbuka = false;
}

zooming_in_secret = false;
secret_sprite_visible = global.kompartemen_musik_terbuka;

laci_terbuka = false;
gear_3_didapat = false;

// Posisi area interaksi relatif terhadap sprite
// Nilainya akan kita sesuaikan dengan gambar rahasia.
laci_x1 = 0.30;
laci_x2 = 0.70;
laci_y1 = 0.68;
laci_y2 = 0.95;

gear_x = 0.50;
gear_y = 0.80;

// AUDIO KOTAK MUSIK
audio_musik = -1;

audio_melodi_tambahan = -1;