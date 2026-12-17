if (!global.game_paused && position_meeting(mouse_x, mouse_y, id)) {
    draw_self_outline(c_yellow, 3);
}
draw_self();

if (msg_timer > 0) {
    draw_set_font(font_interaksi);
    draw_set_color(c_white);
    draw_set_halign(fa_center);
    draw_text(x, bbox_top - 40, msg);
    draw_set_halign(fa_left);
}