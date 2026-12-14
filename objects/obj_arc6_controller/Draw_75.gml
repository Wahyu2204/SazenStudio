// ========================================
// ENDING TRANSITION - WHITE FADE
// ========================================

if (ending_transition_active ||
    ending_transition_finished) {

    draw_set_color(c_white);

    draw_set_alpha(
        clamp(ending_transition_alpha, 0, 1)
    );

    draw_rectangle(
        0,
        0,
        display_get_gui_width(),
        display_get_gui_height(),
        false
    );

    // Reset Draw State
    draw_set_alpha(1);
    draw_set_color(c_white);
}