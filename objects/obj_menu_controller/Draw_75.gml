
// ========================================
// CINEMATIC ROOM TRANSITION
// ========================================

if (transition_active)
{
    draw_set_color(c_black);
    draw_set_alpha(transition_alpha);

    draw_rectangle(
        0, 0,
        gui_width,
        gui_height,
        false
    );

    draw_set_alpha(1);
    draw_set_color(c_white);
}
