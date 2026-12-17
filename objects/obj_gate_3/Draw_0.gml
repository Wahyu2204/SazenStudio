// =====================================
// GAMBAR GERBANG TERBUKA (selalu, tidak tergantung jarak pemain)
// =====================================
if (gate_open) {
    draw_sprite_ext(
        spr_teralis_terbuka_3,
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
if (instance_exists(obj_player) && !global.game_paused) {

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

        var _txt = gate_open ? "[E] Masuk" : "[E] Periksa Pagar";

        draw_set_font(font_interaksi);
        draw_set_color(c_white);
        draw_set_halign(fa_center);
        draw_set_valign(fa_middle);

        draw_text(indicator_x, indicator_y, _txt);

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