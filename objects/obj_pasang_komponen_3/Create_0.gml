if (!variable_global_exists("komponen_ambil")) global.komponen_ambil = [false, false, false];
if (!variable_global_exists("komponen_terpasang")) global.komponen_terpasang = -1;
if (!variable_global_exists("kotak_musik_diperbaiki")) global.kotak_musik_diperbaiki = false;

depth = -200;
gui_alpha = 0;
zoom = 0.8;
closing = false;
click_delay = 3;
close_timer = -1;

benar = 1;                  // index komponen yang benar (0..2)
sel = -1;                   // komponen terpilih
kotak_size = 0.55;
slot_fx = 0.5; slot_fy = 0.45; slot_r = 0.12;   // slot relatif ke gambar kotak
sprs = [spr_komponen_kotak_musik_1, spr_komponen_kotak_musik_2, spr_komponen_kotak_musik_3];
msg = ""; msg_timer = 0;

// Sistem drag and drop
dragging = false;
drag_idx = -1;