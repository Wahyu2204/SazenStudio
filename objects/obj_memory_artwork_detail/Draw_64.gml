var _gw = display_get_gui_width();
var _gh = display_get_gui_height();

draw_set_alpha(1);
draw_set_color(c_white);

// =====================================
// BACKGROUND
// =====================================

draw_sprite_stretched(
    bg_main_menu,
    0,
    0,
    0,
    _gw,
    _gh
);

// Overlay gelap
draw_set_alpha(0.85);
draw_set_color(c_black);

draw_rectangle(
    0, 0,
    _gw, _gh,
    false
);

draw_set_alpha(1);
draw_set_color(c_white);

// =====================================
// TAMPILKAN GAMBAR FULL
// =====================================

if (index >= 0 &&
    index < array_length(memory_sprites)) {

    var _spr = memory_sprites[index];

    if (_spr != -1) {

        var _w = sprite_get_width(_spr);
        var _h = sprite_get_height(_spr);

        // Fit seluruh gambar ke area layar
        var _fit = min(
            (_gw * 0.95) / _w,
            (_gh * 0.85) / _h
        );

        // Pusat layar
        var _cx = _gw / 2;
        var _cy = _gh / 2 - 20;

        // Kompensasi origin sprite
        var _draw_x = _cx
            - (_w / 2 - sprite_get_xoffset(_spr)) * _fit;

        var _draw_y = _cy
            - (_h / 2 - sprite_get_yoffset(_spr)) * _fit;

        draw_sprite_ext(
            _spr,
            0,
            _draw_x,
            _draw_y,
            _fit,
            _fit,
            0,
            c_white,
            1
        );
    }
}

// =====================================
// PETUNJUK
// =====================================

draw_set_font(font_interaksi);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

draw_set_color(c_white);

draw_text(
    _gw / 2,
    _gh - 35,
    "[ESC / KLIK KANAN] Kembali    [S] Simpan Gambar"
);

// Notifikasi berhasil menyimpan
if (save_notice > 0) {

    draw_text(
        _gw / 2,
        _gh - 85,
        "Gambar berhasil disimpan!"
    );
}

// Reset
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_alpha(1);
draw_set_color(c_white);