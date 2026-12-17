
// ========================================
// CUTSCENE ARC 3 - VIDEO RENDERING
// ========================================

scr_video_render(
    0,
    0,
    display_get_gui_width(),
    display_get_gui_height(),
    false
);


// ========================================
// TULISAN SKIP CUTSCENE
// ========================================

if (cutscene_timer >= skip_delay && show_skip_text) {

    var gui_w = display_get_gui_width();

    draw_set_alpha(1);
    draw_set_color(c_white);
    draw_set_halign(fa_right);
    draw_set_valign(fa_top);

    draw_text(
        gui_w - 40,
        30,
        "[SPACE] Skip Cutscene"
    );

    // Reset pengaturan
    draw_set_alpha(1);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    draw_set_color(c_white);
}
