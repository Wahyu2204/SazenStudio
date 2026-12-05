var _mx_dbg = device_mouse_x_to_gui(0);
var _my_dbg = device_mouse_y_to_gui(0);

var _gw = display_get_gui_width();
var _gh = display_get_gui_height();

draw_set_alpha(1);
draw_set_color(c_white);

// =====================================
// BACKGROUND
// =====================================

if (overlay) {
    // Game di belakang tetap terlihat, hanya digelapkan
    draw_set_alpha(0.85);
    draw_set_color(c_black);
    draw_rectangle(0, 0, _gw, _gh, false);
    draw_set_alpha(1);
    draw_set_color(c_white);
} else {
    draw_sprite_stretched(bg_main_menu, 0, 0, 0, _gw, _gh);
};

// =====================================
// SPRITE SETTINGS
// =====================================

var _page = sprite_normal;

if (hover_index >= 0) {

    _page = sprite_hover[hover_index];

} else {

    // Tab aktif tetap di-highlight
    _page = sprite_hover[tab];
}

draw_sprite_stretched(
    _page,
    0,
    0,
    0,
    _gw,
    _gh
);

// =====================================
// PENGATURAN TEKS
// =====================================

draw_set_font(font_interaksi);
draw_set_halign(fa_left);
draw_set_valign(fa_middle);

draw_set_color(c_white);

// =====================================
// AUDIO TAB
// =====================================

if (tab == 0) {

    var _labels = ["MASTER VOLUME", "MUSIC VOLUME", "SFX VOLUME"];
    var _values = [global.master_volume, global.music_volume, global.sfx_volume];

    // Judul bagian
    draw_set_halign(fa_left);
    draw_set_color(col_text);
    draw_text(slider_x, 300, "AUDIO");
    draw_set_color(col_dim);
    draw_line(slider_x, 322, slider_x + slider_w + 90, 322);

    for (var i = 0; i < 3; i++) {

        var _y = slider_y[i];
        var _value = _values[i];
        var _knob_x = slider_x + slider_w * _value;

        // Label
        draw_set_halign(fa_left);
        draw_set_color(col_text);
        draw_text(slider_x, _y - 40, _labels[i]);

        // Alur
        draw_set_color(col_track);
        draw_rectangle(slider_x, _y - 4, slider_x + slider_w, _y + 4, false);

        // Isi
        draw_set_color(col_fill);
        draw_rectangle(slider_x, _y - 4, _knob_x, _y + 4, false);

        // Gagang: lingkaran emas dengan garis tepi tua
        var _hot = (slider_drag == i);
        draw_set_color(col_text);
        draw_circle(_knob_x, _y, _hot ? 17 : 14, false);
        draw_set_color(col_knob);
        draw_circle(_knob_x, _y, _hot ? 14 : 11, false);

        // Persentase, rata kanan
        draw_set_halign(fa_right);
        draw_set_color(col_text);
        draw_text(slider_x + slider_w + 90, _y - 40, string(round(_value * 100)) + "%");
    }

    // Petunjuk, dipindah ke atas tombol Reset agar tidak bertabrakan
    draw_set_halign(fa_left);
    draw_set_color(col_dim);
    draw_text(slider_x, 740, "Klik kanan + seret untuk mengatur");
}

// =====================================
// DISPLAY TAB
// =====================================

if (tab == 1) {

    var _res = resolutions[global.resolution_index];
    var _resolution_text = string(_res[0]) + " x " + string(_res[1]);

    // Judul bagian
    draw_set_halign(fa_left);
    draw_set_valign(fa_middle);
    draw_set_color(col_text);
    draw_text(900, 300, "DISPLAY");
    draw_set_color(col_dim);
    draw_line(900, 322, 1610, 322);

    // ----- Resolusi -----
    draw_set_color(col_text);
    draw_text(900, 380, "RESOLUTION");

    // Tombol < dan >
    draw_set_halign(fa_center);
    draw_set_color(col_accent);
    draw_text(940, 440, "<");
    draw_text(1480, 440, ">");

    // Nilai resolusi di tengah, dalam kotak
    draw_set_color(col_dim);
    draw_rectangle(990, 415, 1430, 465, true);
    draw_set_color(col_text);
    draw_text(1210, 440, _resolution_text);

    // ----- Mode layar -----
    draw_set_halign(fa_left);
    draw_set_color(col_text);
    draw_text(900, 540, "DISPLAY MODE");

    // Dua pilihan, pilihan aktif diberi kotak aksen
    var _fs = global.display_fullscreen;

    draw_set_halign(fa_center);

    draw_set_color(_fs ? col_accent : col_dim);
    draw_rectangle(900, 575, 1160, 625, !_fs);
    draw_set_color(_fs ? col_knob : col_text);
    draw_text(1030, 600, "FULLSCREEN");

    draw_set_color(!_fs ? col_accent : col_dim);
    draw_rectangle(1200, 575, 1480, 625, _fs);
    draw_set_color(!_fs ? col_knob : col_text);
    draw_text(1340, 600, "WINDOWED");

    draw_set_halign(fa_left);
}

// =====================================
// CONTROL TAB
// =====================================

if (tab == 2) {

    // Judul bagian
    draw_set_halign(fa_left);
    draw_set_valign(fa_middle);
    draw_set_color(col_text);
    draw_text(760, 300, "CONTROL");
    draw_set_color(col_dim);
    draw_line(760, 322, 1610, 322);

    for (var i = 0; i < 6; i++) {

        var _y = 375 + i * 62;

        // Nama aksi
        draw_set_halign(fa_left);
        draw_set_color(col_text);
        draw_text(760, _y, control_names[i]);

        // Kotak tombol
        var _waiting = (waiting_key == i);
        var _over = point_in_rectangle(_mx_dbg, _my_dbg, 1230, _y - 22, 1480, _y + 22);

        draw_set_color(_waiting ? col_accent : (_over ? col_text : col_dim));
        draw_rectangle(1230, _y - 22, 1480, _y + 22, _waiting ? false : true);

        // Teks tombol
        draw_set_halign(fa_center);
        draw_set_color(_waiting ? col_knob : col_text);
        draw_text(1355, _y, _waiting ? "TEKAN TOMBOL..." : key_name(global.control_keys[i]));
    }

    draw_set_halign(fa_left);
    draw_set_color(col_dim);
    draw_text(760, 770, "Klik kotak, lalu tekan tombol baru. ESC untuk batal.");
}

// =====================================
// PETUNJUK
// =====================================

draw_set_color(c_white);
draw_set_halign(fa_center);

draw_text(
    _gw / 2,
    _gh - 50,
    "[ESC] Back"
);

if (debug) {
    draw_set_color(c_red);
    for (var i = 0; i < array_length(menu_rects); i++) {
        var _r = menu_rects[i];
        draw_rectangle(_r[0], _r[1], _r[2], _r[3], true);
    }
    draw_set_color(c_lime);
    draw_set_halign(fa_left);
    draw_text(20, 20, "mouse: " + string(round(_mx_dbg)) + ", " + string(round(_my_dbg)));
    draw_text(20, 45, "hover: " + string(hover_index));
    draw_set_color(c_white);
}

// Reset
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);
draw_set_alpha(1);

