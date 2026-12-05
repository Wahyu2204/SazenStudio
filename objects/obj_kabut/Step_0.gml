// Gerak pelan, berputar kalau keluar room
x += drift;
if (x < -300) x = room_width + 300;
if (x > room_width + 300) x = -300;

// Hilang pelan setelah kabut dibersihkan
if (global.fog_cleared) {
    image_alpha -= fade_speed;
    if (image_alpha <= 0) instance_destroy();
}