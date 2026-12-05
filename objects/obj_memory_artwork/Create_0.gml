display_set_gui_size(1920, 1000);

click_delay = 5;

sprite_normal = memory_artwork_normal;

memory_sprites = [
    memory_arc_1,
    memory_arc_2,
    memory_arc_3,
    -1,
    -1
];

ini_open("save.ini");
unlocked = [
    ini_read_real("MemoryArtwork", "arc1", 0) == 1,
    ini_read_real("MemoryArtwork", "arc2", 0) == 1,
    ini_read_real("MemoryArtwork", "arc3", 0) == 1,
    false,   // Arc 4 belum ada
    false    // Arc 5 belum ada
];
ini_close();

// Halaman yang sedang dilihat (0 sampai 4)
index = (variable_global_exists("memory_artwork_selected")) ? global.memory_artwork_selected : 0;
index = clamp(index, 0, 4);

fade = 1;

// Area gambar landscape (koordinat GUI 1920x1000): [x, y, lebar, tinggi]
img_x = 360;
img_y = 270;
img_w = 1200;
img_h = 560;

// Area tombol navigasi di bawah gambar
nav_y = 880;
nav_prev_x = 760;
nav_next_x = 1160;
nav_size = 70;

hover_img = false;
hover_prev = false;
hover_next = false;