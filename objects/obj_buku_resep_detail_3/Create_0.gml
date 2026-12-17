if (!variable_global_exists("petunjuk_lihat")) global.petunjuk_lihat = [false, false, false];
if (!variable_global_exists("resep_dipilih")) global.resep_dipilih = -1;
if (!variable_global_exists("resep_benar")) global.resep_benar = false;

depth = -100;
global.game_paused = true;
gui_alpha = 0;
zoom = 0.8;
closing = false;
click_delay = 3;

global.petunjuk_lihat[1] = true;   // catatan Nada di buku ikut terbaca
list = resep_list();
msg = ""; msg_timer = 0;