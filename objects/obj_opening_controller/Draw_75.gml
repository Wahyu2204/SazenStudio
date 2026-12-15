
// ========================================
// OPENING - SKIP INDICATOR
// ========================================

if (opening_finished) exit;
if (!video_started) exit;
if (skip_alpha <= 0) exit;

draw_set_font(fnt_cinzel_small);

draw_set_halign(fa_right);
draw_set_valign(fa_middle);

draw_set_alpha(skip_alpha * 0.85);

draw_set_color(
    make_color_rgb(230, 220, 205)
);

draw_text(
    gui_width - 60,
    gui_height - 50,
    "E - SKIP"
);

// RESET DRAW STATE
draw_set_alpha(1);
draw_set_color(c_white);
draw_set_font(-1);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
