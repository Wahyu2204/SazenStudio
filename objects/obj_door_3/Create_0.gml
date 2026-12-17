// Diisi lewat Creation Code tiap instance
target_room = noone;
target_x = 120;     // posisi Baskara saat masuk ruangan puzle
target_y = 350;

interact_range = 120;

needs_linggis = false;     // true untuk pintu yang disegel kayu
needs_kunci = false;
seal_sprite = noone;       // opsional: sprite papan segel (kalau sudah ada)
msg = "";
msg_timer = 0;

open_sprite = noone;
door_scale = 1;   // tinggi pintu yang tampil di room (px), sesuaikan dengan pintu di background
door_top_offset = 260;   // jarak dari titik tengah pintu ke tulisan, naikkan untuk lebih ke atas

ind_ox = 25;     // geser tulisan kiri/kanan dari titik x pintu
ind_oy = -200;   // geser tulisan atas/bawah dari titik y pintu

needs_kunci2 = false;
needs_kunci3 = false;