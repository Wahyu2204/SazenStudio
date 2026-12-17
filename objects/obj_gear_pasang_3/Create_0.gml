depth = -200;
gui_alpha = 0;
zoom = 0.8;
closing = false;
click_delay = 3;
close_timer = -1;
drag = -1;    // gear yang sedang diseret (-1 = tidak ada)
msg = "";
msg_timer = 0;
gear_ang = 0;

gspr = [spr_gear_1, spr_gear_2, spr_gear_3];

// Skala sama untuk semua gear, jadi perbedaan ukuran asli tetap terlihat
// Ukuran tampil tiap gear (px). Gear 1 kecil, 2 sedang, 3 besar, tapi semuanya terlihat jelas
gsize = [110, 150, 200];
gsc = [];
for (var i = 0; i < 3; i++) {
    gsc[i] = gsize[i] / max(sprite_get_width(gspr[i]), sprite_get_height(gspr[i]));
}

slot_fx = [0.25, 0.5, 0.75];
slot_fy = 0.36;