if (!variable_global_exists("gear_terpasang")) global.gear_terpasang = [false, false, false];
if (!variable_global_exists("jam_berputar")) global.jam_berputar = false;
if (!variable_global_exists("jam_berdetak")) global.jam_berdetak = false;
if (!variable_global_exists("jam_jam")) global.jam_jam = 12;
if (!variable_global_exists("jam_menit")) global.jam_menit = 0;
if (!variable_global_exists("teralis_3_terbuka")) global.teralis_3_terbuka = false;
if (!variable_global_exists("dialog_jam_done")) global.dialog_jam_done = false;

depth = -100;
global.game_paused = true;

gui_alpha = 0;
zoom = 0.8;
closing = false;
click_delay = 3;
close_timer = -1;
prev_busy = false;
msg = "";
msg_timer = 0;

jam_size = 0.75;
face_fx = 0.5;       // pusat muka jam di gambar (0 sampai 1)
face_fy = 0.30;