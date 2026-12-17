if (!variable_global_exists("bahan_ambil")) global.bahan_ambil = array_create(6, false);
if (!variable_global_exists("piring_siap")) global.piring_siap = false;

depth = -100;
global.game_paused = true;
gui_alpha = 0;
closing = false;
click_delay = 3;

urut = masak_urutan();
pan = [];                 // bahan yang sudah masuk wajan
state = 0;                // 0 memasak, 1 jadi (belum di piring), 2 sudah di piring
close_timer = -1;
msg = ""; msg_timer = 0;
flash = 0;

// Bahan wajib belum lengkap?
var _kurang = false;
for (var i = 0; i < array_length(urut); i++) if (!global.bahan_ambil[urut[i]] && !DEV_MODE) _kurang = true;
if (_kurang) { msg = "Bahan belum lengkap. Cari di lemari bahan."; msg_timer = room_speed * 3; }

// Daftar bahan yang dimiliki
owned = [];
for (var i = 0; i < 6; i++) if (global.bahan_ambil[i] || DEV_MODE) array_push(owned, i);