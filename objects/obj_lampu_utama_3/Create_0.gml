if (!variable_global_exists("lampu_utama_rusak")) global.lampu_utama_rusak = false;

depth = -50;

// Posisi lampu utama di langit-langit (titik tengah sprite)
lamp_x = room_width / 2;
lamp_y = 130;                 // stel sampai pas dengan lampu di background

// Area klik sakelar (di samping kanan pintu)
sw_x1 = 490;  sw_y1 = 435;
sw_x2 = 520;  sw_y2 = 480;

// 0 = mati, 1 = berkedip, 2 = meledak/rusak
state = global.lampu_utama_rusak ? 2 : 0;
lamp_on = false;

// Lama tiap kedipan (frame): nyala, mati, nyala, mati, ...
flicker_seq = [6, 8, 5, 12, 4, 20, 3];
flicker_i = 0;
flicker_timer = 0;

flash = 0;                    // kilatan putih saat meledak
explode_wait = 0;

// Tingkat gelap ruangan (0 terang, 1 hitam pekat)
dark_base = 0.35;             // sebelum lampu disentuh
dark_after = 0.7;             // setelah lampu meledak
dark_target = (state == 2) ? dark_after : dark_base;
dark_now = dark_target;
global.dark_target = dark_target;
if (global.lampu_meja_nyala) { dark_now = 0.5; global.dark_target = 0.5; }