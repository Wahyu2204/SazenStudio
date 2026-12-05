
// Gambar objek pintu
draw_self();

// Tampilkan indikator hanya setelah dialog selesai
if (
    global.dialog_gate_terkunci_done
    && instance_exists(obj_player)
) {

    if (point_distance(x, y, obj_player.x, obj_player.y) < 120) {

        // =================================
        // POSISI INDIKATOR
        // =================================

        var offset_x = 25;
        var offset_y = 200;

        var indicator_x = x + offset_x;
        var indicator_y = y - offset_y;

        // Teks interaksi
        draw_set_color(c_white);
        draw_set_halign(fa_center);
        draw_set_valign(fa_middle);

        draw_set_font(font_interaksi);

        draw_text(
            indicator_x,
            indicator_y,
            "[E] Periksa Pintu"
        );

        // Segitiga ke bawah
        draw_triangle(
            indicator_x - 8, indicator_y + 18,
            indicator_x + 8, indicator_y + 18,
            indicator_x, indicator_y + 30,
            false
        );

        // Reset
        draw_set_halign(fa_left);
        draw_set_valign(fa_top);
        draw_set_color(c_white);
    }
}
