// 1. Gambar latar belakang hitam semi-transparan
draw_set_color(c_black);
draw_set_alpha(0.85);
draw_rectangle(
    0, 0,
    display_get_gui_width(),
    display_get_gui_height(),
    false
);
draw_set_alpha(1.0);

// 2. Hitung posisi tengah layar GUI
var center_x = display_get_gui_width() / 2;
var center_y = display_get_gui_height() / 2;

// 3. Gambar sprite bingkai
var zoom_scale = 2.5;

draw_sprite_ext(
    puzzle_lukisan_arc_1,
    0,
    center_x,
    center_y,
    zoom_scale,
    zoom_scale,
    0,
    c_white,
    1
);

// 4. Gambar kunci tersembunyi
var key_x = center_x;
var key_y = center_y;

if (!global.has_key) {

    // Gambar sprite kunci
    draw_sprite_ext(
        key,
        0,
        key_x,
        key_y,
        0.5,
        0.5,
        0,
        c_white,
        1
    );

    // Petunjuk pengambilan
    draw_set_color(c_white);
    draw_set_halign(fa_center);
    draw_text(
        center_x,
        center_y + 120,
        "Klik kiri untuk mengambil kunci!"
    );

} else {

    draw_set_color(c_lime);
    draw_set_halign(fa_center);
    draw_text(
        center_x,
        center_y + 120,
        "Kunci Berhasil Diambil!"
    );
}

// Petunjuk keluar
draw_set_color(c_white);
draw_set_halign(fa_center);

draw_text(
    center_x,
    display_get_gui_height() - 60,
    "Tekan [ESC] untuk Keluar"
);

draw_set_halign(fa_left);

// Reset pengaturan gambar
draw_set_halign(fa_left);
draw_set_color(c_white);
draw_set_alpha(1);