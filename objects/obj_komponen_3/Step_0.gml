// Pastikan index valid
if (idx < 0 || idx > 2) {
    show_debug_message("Index komponen salah: " + string(idx));
    instance_destroy();
    exit;
}

// Update sprite berdasarkan idx
sprite_index = sprs[idx];

// Belum boleh muncul sebelum dialog selesai
if (!global.dialog_kotak_rusak_done) {
    exit;
}

// Sudah diambil, hilangkan
if (global.komponen_ambil[idx]) {
    instance_destroy();
    exit;
}

// Ambil komponen
if (mouse_check_button_pressed(mb_left)
    && position_meeting(mouse_x, mouse_y, id)
    && !global.game_paused) {

    global.komponen_ambil[idx] = true;

    show_debug_message(
        "Komponen berhasil diambil: " + string(idx + 1)
    );

    instance_destroy();
}