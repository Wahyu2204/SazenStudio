// =====================================
// PAUSE MENU INITIALIZATION
// =====================================

// Nonaktifkan semua objek lain kecuali pause menu
instance_deactivate_all(true);

// Pastikan brightness controller tetap aktif
if (object_exists(obj_brightness_controller)) {
    instance_activate_object(obj_brightness_controller);
}

// Status mouse (WAJIB ada, dibaca oleh Draw GUI)
hover_button = -1;

display_set_gui_size(1920, 1000);

// Pastikan brightness tetap tersedia
if (!variable_global_exists("brightness_level")) {
    global.brightness_level = 50;
}

skip_input = 0;   // jeda input setelah menutup settings
debug = true;     // nyalakan dulu untuk cek kotak, lalu ubah ke false

// Urutan tombol: 0 Resume, 1 Restart, 2 Setting, 3 Exit
// Koordinat GUI [x1, y1, x2, y2], perkiraan: cek dengan debug
buttons = [
    [752, 370, 1168, 450],   // Resume
    [752, 470, 1168, 550],   // Restart
    [752, 570, 1168, 650],   // Settings
    [752, 670, 1168, 750]    // Exit
];

sprite_hover = [
    spr_pause_resume_hover,
    spr_pause_restart_hover,
    spr_pause_setting_hover,
    spr_pause_exit_hover
];