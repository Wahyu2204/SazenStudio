
// ========================================
// ARC 6 ENDING CONTROLLER - DRAW
// ========================================


// ========================================
// BLACK BACKGROUND
// ========================================

draw_set_alpha(1);
draw_set_color(c_black);

draw_rectangle(
    0,
    0,
    room_width,
    room_height,
    false
);

draw_set_color(c_white);


// ========================================
// VIDEO PLAYBACK
// ========================================

if (video_started &&
    !video_failed &&
    !ending_finished)
{
    var _results = video_draw();


// ========================================
// TRUE ENDING - GLOBAL VIDEO RENDERING
// ========================================

if (video_started && !video_failed && !ending_finished) {

    var _frame_rendered = scr_video_render(
        0,
        0,
        room_width,
        room_height,
        true
    );

    // Deteksi frame pertama yang berhasil dirender
    if (_frame_rendered && !video_frame_ready) {

        video_frame_ready = true;

        show_debug_message(
            "[ARC 6 ENDING] First video frame rendered."
        );
    }
}

}


// ========================================
// WHITE FADE TRANSITION
// ========================================

if (!video_failed && ending_fade_alpha > 0)
{
    draw_set_color(c_white);
    draw_set_alpha(ending_fade_alpha);

    draw_rectangle(
        0,
        0,
        room_width,
        room_height,
        false
    );

    draw_set_alpha(1);
    draw_set_color(c_white);
}


// ========================================
// FALLBACK ENDING
// ========================================

if (video_failed)
{
    draw_set_color(c_white);

    draw_set_alpha(
        clamp(
            ending_failure_timer / 1.5,
            0,
            1
        )
    );

    draw_set_font(fnt_garamond_large);

    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);

    draw_text(
        room_width / 2,
        room_height / 2,
        "T H E   E N D"
    );
}


// ========================================
// RESET DRAW STATE
// ========================================

draw_set_alpha(1);
draw_set_color(c_white);

draw_set_halign(fa_left);
draw_set_valign(fa_top);

draw_set_font(-1);
