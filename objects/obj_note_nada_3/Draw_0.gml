if (!global.makanan_habis) exit;

if (!global.game_paused && !global.dialog_note_3_done && position_meeting(mouse_x, mouse_y, id)) {
    draw_self_outline(c_yellow, 3);
}
draw_self();