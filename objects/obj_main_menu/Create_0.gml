game_reset_all();

display_set_gui_size(1920, 1000);

hover_button = -1;

sprite_normal = main_menu_normal;

// Urutan = urutan tombol dari atas ke bawah
sprite_hover = [
    main_menu_start_hover,
    main_menu_load_hover,
    main_menu_gallery_hover,
    main_menu_collection_hover,
    main_menu_setting_hover,
    main_menu_credits_hover,
    main_menu_exit_hover
];

// Koordinat RASIO dari ukuran gambar: [x1, y1, x2, y2] (0 sampai 1)
// Perkiraan dari screenshot, cek dengan debug = true
var _x1 = 0.415;
var _x2 = 0.584;

buttons = [
    [_x1, 0.440, _x2, 0.487],  // 0 START
    [_x1, 0.509, _x2, 0.554],  // 1 LOAD
    [_x1, 0.577, _x2, 0.623],  // 2 GALLERY
    [_x1, 0.646, _x2, 0.692],  // 3 COLLECTION
    [_x1, 0.714, _x2, 0.761],  // 4 SETTINGS
    [_x1, 0.783, _x2, 0.829],  // 5 CREDITS
    [_x1, 0.852, _x2, 0.898]   // 6 EXIT
];

settings_init();

debug = false;   // nyalakan dulu untuk cek kotak merah, lalu ubah ke false