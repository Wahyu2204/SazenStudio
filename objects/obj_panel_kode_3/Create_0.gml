if (!variable_global_exists("laci_terbuka")) global.laci_terbuka = false;
if (!variable_global_exists("kode_laci")) global.kode_laci = "4173";

depth = -200;
gui_alpha = 0;
zoom = 0.8;
closing = false;
click_delay = 3;

code = global.kode_laci;
input = "";
wrong_timer = 0;
open_timer = -1;
msg = ""; msg_timer = 0;

btn_label = ["1","2","3","4","5","6","7","8","9","<","0","OK"];
btn_w = 80; btn_h = 64; btn_gap = 10;
panel_cx = 0.30;    // pusat panel (fraksi lebar layar)
keypad_cx = 0.68;   // pusat keypad
panel_size = 0.5;   // tinggi panel relatif layar (kecilkan kalau masih besar)