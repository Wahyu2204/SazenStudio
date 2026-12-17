if (global.kompartemen_musik_terbuka
    && !global.gear_3_didapat) {

    if (position_meeting(mouse_x, mouse_y, id)) {
        draw_self_outline(c_yellow, 3);
    }

    draw_self();
}