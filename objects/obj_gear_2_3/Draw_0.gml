if (!global.dialog_note_3_done) exit;   // belum terlihat sebelum dialog selesai

if (!picked) {
    if (!global.game_paused && position_meeting(mouse_x, mouse_y, id)) draw_self_outline(c_yellow, 3);
    draw_self();
}