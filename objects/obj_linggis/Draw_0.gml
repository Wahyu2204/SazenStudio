if (!picked) {
    if (position_meeting(mouse_x, mouse_y, id)) {
        draw_self_outline(c_yellow, 4);
    }
    draw_self();
}