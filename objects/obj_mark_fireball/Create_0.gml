// delay & off_x dikirim dari obj_the_guilt
sprite_index = spr_mark_fireball;
image_speed = 0;
image_index = 0;
image_alpha = 0;
visible = false;          // baru tampil setelah delay habis

mark_scale = 0.18;        // sprite punya margin lebar, atur lewat skala
image_xscale = mark_scale;
image_yscale = mark_scale;

hit_rx = 150;             // setengah lebar area kena (px)
warn_time = 60;           // lama peringatan (frame)
t = 0;
placed = false;
dropped = false;
depth = 50;               // di belakang pemain, sesuaikan