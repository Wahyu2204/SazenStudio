depth = -1000;
gui_alpha = 0;
closing = false;
click_delay = 5;      // cegah klik tombol Exit ikut terbaca
hover = -1;           // 0 = Ya, 1 = Tidak

sprite_normal = spr_exit_normal;
sprite_hover = [spr_exit_iya_hover, spr_exit_tidak_hover];

// Koordinat RASIO dari gambar: [x1, y1, x2, y2]
// Dihitung dari gambar 2576 x 1449
buttons = [
    [0.275, 0.572, 0.484, 0.633],   // Ya
    [0.515, 0.572, 0.724, 0.633]    // Tidak
];

debug = false;   // nyalakan dulu untuk cek kotak merah, lalu ubah ke false