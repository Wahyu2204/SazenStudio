// =====================================
// GAMBAR GERBANG TERBUKA
// =====================================

if (gate_open) {

    draw_sprite_ext(
        teralis_terbuka,
        0,
        x + gate_offset_x,
        y + gate_offset_y,
        gate_scale_x,
        gate_scale_y,
        0,
        c_white,
        1
    );

}


// =====================================
// INDIKATOR INTERAKSI
// =====================================

if (instance_exists(obj_player)) {

    var player_near = point_in_rectangle(
        obj_player.x,
        obj_player.y,
        x - interaction_left,
        y - interaction_top,
        x + interaction_right,
        y + interaction_bottom
    );

    if (player_near) {

        var indicator_x = x;
        var indicator_y = y - 350;

        draw_set_font(font_interaksi);
        draw_set_color(c_white);
        draw_set_halign(fa_center);
        draw_set_valign(fa_middle);

        if (!gate_open) {

            if (!global.dialog_gate_terkunci_done) {
                draw_text(indicator_x, indicator_y, "[E] Periksa Pagar");
            }
            else if (global.has_key) {
                draw_text(indicator_x, indicator_y, "[E] Buka Pagar");
            }
            else {
                draw_text(indicator_x, indicator_y, "[E] Periksa Pagar");
            }

        } else {

            draw_text(indicator_x, indicator_y, "[E] Masuk");

        }

        // Segitiga mengarah ke bawah
        draw_triangle(
            indicator_x - 8, indicator_y + 18,
            indicator_x + 8, indicator_y + 18,
            indicator_x, indicator_y + 30,
            false
        );

        draw_set_halign(fa_left);
        draw_set_valign(fa_top);
        draw_set_color(c_white);
    }
}