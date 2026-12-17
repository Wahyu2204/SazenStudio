// Jika Gear 3 sudah dimiliki, hilangkan objek
if (global.gear_3_didapat) {
    instance_destroy();
    exit;
}

// Gear belum bisa diambil sebelum kompartemen terbuka
if (!global.kompartemen_musik_terbuka) {
    exit;
}

// Ambil Gear 3 setelah halaman kotak musik ditutup
if (!global.game_paused
    && mouse_check_button_pressed(mb_left)
    && position_meeting(mouse_x, mouse_y, id)) {

    global.gear_3_didapat = true;

    show_debug_message("Gear 3 berhasil didapat!");

    instance_destroy();
}