// Pilih salah satu dari 4 sprite kabut
var _list = [spr_kabut_1, spr_kabut_2, spr_kabut_3, spr_kabut_4];
sprite_index = _list[irandom(3)];

// Ukuran acak, dihitung dari lebar sprite supaya canvas yang beda tidak masalah
var _target_w = random_range(500, 900);
var _sc = _target_w / sprite_get_width(sprite_index);
image_xscale = _sc * choose(1, -1);   // sebagian dibalik biar variatif
image_yscale = _sc;

image_speed = 0;
depth = -500;                         // di depan Baskara dan background

max_alpha = random_range(0.5, 0.85);  // tebal tipis tiap kabut
image_alpha = global.fog_cleared ? 0 : max_alpha;

drift = random_range(0.1, 0.4) * choose(1, -1);   // gerak pelan kiri/kanan
fade_speed = random_range(0.004, 0.01);           // kecepatan menghilang