display_set_gui_size(1920, 1000);

click_delay = 5;

// =====================================
// SPRITE HALAMAN
// =====================================

artworks = [
    character_artwork_baskara,
    character_artwork_nada,
    character_artwork_ash,
    character_artwork_guilt
];

// =====================================
// SPRITE FOTO KARAKTER
// =====================================

character_sprites = [
    baskara_normal,
    -1,
    the_ash_normal,
    the_guilt_normal
];

names = [
    "Baskara",
    "Nada",
    "The Ash",
    "The Guilt"
];

// =====================================
// LOAD STATUS UNLOCK
// =====================================

ini_open("save.ini");

unlocked = [
    ini_read_real("CharacterArtwork", "baskara", 0) == 1,
    ini_read_real("CharacterArtwork", "nada",    0) == 1,
    ini_read_real("CharacterArtwork", "ash",     0) == 1,
    ini_read_real("CharacterArtwork", "guilt",   0) == 1
];

ini_close();

// Default memilih Baskara
index = 0;

// Animasi foto
fade = 1;

// Status notifikasi
locked_notice = 0;