// Jangan gambar sebelum dialog selesai
if (!global.dialog_kotak_rusak_done) {
    exit;
}

if (global.komponen_ambil[idx]) {
    exit;
}

if (!global.game_paused
    && position_meeting(mouse_x, mouse_y, id)) {
    draw_self_outline(c_yellow, 3);
}

draw_self();