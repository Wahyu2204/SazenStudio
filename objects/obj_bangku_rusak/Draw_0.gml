// GAMBAR SPRITE BANGKU RUSAK
draw_sprite_ext(
    bangku_rusak,
    0,
    x,
    y,
    image_xscale,
    image_yscale,
    image_angle,
    image_blend,
    image_alpha
);

// INDIKATOR INTERAKSI
if (
    global.ash_encounter_seen
    && !global.has_wood_weapon
    && !wood_taken
    && instance_exists(obj_player)
) {
    var player = instance_nearest(x, y, obj_player);

    if (point_distance(x, y, player.x, player.y) <= 200) {

        // ATUR POSISI INDIKATOR
        var indicator_x = x + 30;
        var indicator_y = y - 180;

        draw_set_font(font_interaksi);
        draw_set_color(c_white);
        draw_set_halign(fa_center);
        draw_set_valign(fa_middle);

        // TULISAN INTERAKSI
        draw_text(indicator_x, indicator_y, "[E] Ambil Kayu");

        // SEGITIGA MENGARAH KE BAWAH
        draw_triangle(
            indicator_x - 8, indicator_y + 15,
            indicator_x + 8, indicator_y + 15,
            indicator_x, indicator_y + 25,
            false
        );

        // RESET DRAW
        draw_set_font(-1);
        draw_set_color(c_white);
        draw_set_halign(fa_left);
        draw_set_valign(fa_top);
    }
}