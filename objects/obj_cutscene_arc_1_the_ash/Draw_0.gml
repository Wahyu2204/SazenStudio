// =====================================
// GAMBAR VIDEO CUTSCENE
// =====================================

var results = video_draw();
var video_status = results[0];

if (video_status == 0) {

    var surface_id = results[1];

    if (surface_exists(surface_id)) {
        draw_surface_stretched(
            surface_id,
            0,
            0,
            display_get_gui_width(),
            display_get_gui_height()
        );
    }
}


// =====================================
// TULISAN SKIP CUTSCENE
// =====================================

if (cutscene_timer >= skip_delay && show_skip_text) {

    var gui_w = display_get_gui_width();

    draw_set_color(c_white);
    draw_set_halign(fa_right);
    draw_set_valign(fa_top);

    draw_text(
        gui_w - 40,
        30,
        "[SPACE] Skip Cutscene"
    );

    // Reset pengaturan
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    draw_set_color(c_white);
}