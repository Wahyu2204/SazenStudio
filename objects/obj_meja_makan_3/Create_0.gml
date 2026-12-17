if (!variable_global_exists("piring_diletakkan")) global.piring_diletakkan = false;
if (!variable_global_exists("makanan_habis")) global.makanan_habis = false;
msg = ""; msg_timer = 0;

// Posisi piring di atas meja, relatif ke titik tengah meja (px). Stel manual
plate_ox = 0;
plate_oy = -60;
plate_scale = 0.25;