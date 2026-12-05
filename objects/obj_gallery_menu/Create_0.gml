display_set_gui_size(1920, 1000);

hover = -1;
click_delay = 5;   // cegah klik dari main menu ikut terbaca

sprite_normal = gallery_normal;

// Urutan = urutan tombol dari atas ke bawah
sprite_hover = [
    gallery_character_artwork,   // 0 Character Artwork
    gallery_memory_artwork,      // 1 Memory Artwork
    gallery_special_artwork      // 2 Special Artwork
];

// Koordinat RASIO dari gambar: [x1, y1, x2, y2] (0 sampai 1)
// Perkiraan, cek dengan debug = true
var _x1 = 0.236, _x2 = 0.769;
buttons = [
    [_x1, 0.240, _x2, 0.452],  // Character
    [_x1, 0.470, _x2, 0.658],  // Memory
    [_x1, 0.680, _x2, 0.850]   // Special
];

debug = false;   // nyalakan dulu untuk cek kotak merah, lalu ubah ke false