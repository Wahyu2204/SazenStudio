// 0 = utuh, 1 = hancur (balok belum diambil), 2 = balok sudah diambil
if (global.block_lingkaran) {
    state = 2;
} else if (global.kotak_kayu_hancur) {
    state = 1;
} else {
    state = 0;
}

msg = "";
msg_timer = 0;
msg_duration = room_speed * 2;

block_size = 60;    // ukuran balok di room (px)
block_ox = 0;       // geser balok dari titik tengah kotak
block_oy = 10;

// Ukuran tampil kotak utuh (px di room), dipakai untuk menyamakan sprite hancur
base_w = sprite_width;
base_h = sprite_height;

// Fungsi ganti ke sprite hancur dengan ukuran sama
set_broken = function() {
    sprite_index = spr_kotak_kayu_hancur;
    image_xscale = base_w / sprite_get_width(sprite_index);
    image_yscale = base_h / sprite_get_height(sprite_index);
};

if (state >= 1) set_broken();