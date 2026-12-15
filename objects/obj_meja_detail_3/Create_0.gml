depth = -100;
global.game_paused = true;

gui_alpha = 0;
zoom = 0.8;
closing = false;
click_delay = 3;

meja_size = 0.6;   // porsi layar (0.85 = besar, 0.5 = kecil). Ubah sampai pas

// Posisi lampu di atas meja (0 sampai 1 dari gambar meja)
lamp_fx = 0.75;
lamp_fy = 0;
lamp_w  = 0.16;    // lebar lampu relatif ke lebar meja

pz_init();
global.pz_meja = meja_size;
global.pz_lamp = [lamp_fx, lamp_fy, lamp_w];
puzzle_was_open = false;

// Area laci terkunci di gambar meja (fraksi 0..1 dari gambar meja)
laci_x1 = 0.71; laci_y1 = 0.30;
laci_x2 = 0.92; laci_y2 = 0.45;

laci_msg = ""; 
laci_msg_timer = 0;