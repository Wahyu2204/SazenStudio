// true kalau dibuka dari pause menu (dikirim lewat struct saat dibuat)
if (!variable_instance_exists(id, "overlay")) overlay = false;

display_set_gui_size(1920, 1000);

settings_init();

click_delay = 5;

// =====================================
// HALAMAN SETTINGS
// =====================================

// 0 = Audio
// 1 = Display
// 2 = Control

tab = 0;
hover_index = -1;

// Sprite halaman
sprite_normal = setting_normal;

sprite_hover = [
    setting_audio_hover,
    setting_display_hover,
    setting_control_hover,
    setting_reset_hover
];

// =====================================
// POSISI MENU SEBELAH KIRI
// Format [x1, y1, x2, y2]
// =====================================

// Format [x1, y1, x2, y2] dalam koordinat GUI (1920 x 1000)
menu_rects = [
    [233, 381, 712, 449],   // Audio
    [233, 493, 712, 560],   // Display
    [233, 605, 712, 672],   // Control
    [744, 803, 1172, 863]   // Reset Settings (di bawah tengah, bukan di kiri)
];
// =====================================
// AUDIO SLIDERS
// =====================================

slider_x = 900;
slider_w = 520;
slider_y = [ 400, 530, 660 ];

slider_drag = -1;

// Palet warna (tema kertas tua + merah darah)
col_text   = make_color_rgb(60, 32, 24);     // cokelat tua, terbaca di kertas
col_dim    = make_color_rgb(110, 80, 65);    // teks sekunder
col_track  = make_color_rgb(120, 85, 65);    // alur slider
col_fill   = make_color_rgb(140, 28, 32);    // isi slider (merah darah)
col_knob   = make_color_rgb(235, 205, 150);  // gagang (emas pucat)
col_accent = make_color_rgb(150, 25, 30);    // pilihan aktif

// =====================================
// DISPLAY
// =====================================

resolutions = [
    [640, 360],
    [960, 540],
    [1280, 720],
    [1600, 900],
    [1920, 1080]
];

// Delay setelah perubahan mode layar
resize_wait = -1;
center_wait = -1;

// =====================================
// CONTROL REBINDING
// =====================================

// -1 = tidak menunggu input
waiting_key = -1;

control_names = [
    "Move Left",
    "Move Right",
    "Move Left (Alt)",
    "Move Right (Alt)",
    "Attack",
    "Interaction"
];

// Mengubah kode keyboard menjadi teks
key_name = function(_key) {

    if (_key == vk_left)  return "LEFT";
    if (_key == vk_right) return "RIGHT";
    if (_key == vk_up)    return "UP";
    if (_key == vk_down)  return "DOWN";

    if (_key == vk_space) return "SPACE";
    if (_key == vk_shift) return "SHIFT";
    if (_key == vk_control) return "CTRL";
    if (_key == vk_enter) return "ENTER";

    if (_key >= 65 && _key <= 90) {
        return chr(_key);
    }

    if (_key >= 48 && _key <= 57) {
        return chr(_key);
    }

    return string(_key);
};

debug = false;