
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

// =====================================
// HALAMAN COLLECTIONS FULLSCREEN
// =====================================

draw_set_alpha(1);
draw_set_color(c_white);

draw_sprite_stretched(
    collections_menu,
    0,
    0,
    0,
    _gw,
    _gh
);

// =====================================
// TAMPILKAN ITEM YANG TERBUKA
// =====================================

for (var i = 0; i < items_per_page; i++) {

    var _item_id = page * items_per_page + i;

    if (_item_id >= array_length(items)) {
        break;
    }

    var _item = items[_item_id];

    if (!_item.unlocked) {
        continue;
    }

    var _r = slot_rects[i];

    var _x = _r[0];
    var _y = _r[1];
    var _w = _r[2];
    var _h = _r[3];

    // =====================================
    // GAMBAR ITEM
    // =====================================

    if (_item.spr != -1) {

    var _spr = _item.spr;

    var _sw = sprite_get_width(_spr);
    var _sh = sprite_get_height(_spr);

    // Skala item agar muat di dalam slot
    var _fit = min(
        (_w * 0.75) / _sw,
        (_h * 0.65) / _sh
    );

    var _cx = _x + _w / 2;
    var _cy = _y + _h * 0.43;

    draw_set_color(c_white);
    draw_set_alpha(1);

    draw_sprite_ext(
        _spr,
        0,
        _cx - (_sw / 2
            - sprite_get_xoffset(_spr)) * _fit,
        _cy - (_sh / 2
            - sprite_get_yoffset(_spr)) * _fit,
        _fit,
        _fit,
        0,
        c_white,
        1
    );
}

    // =====================================
	// NAMA ITEM
	// =====================================

	draw_set_font(font_interaksi);
	draw_set_halign(fa_center);
	draw_set_valign(fa_middle);

	draw_set_color(c_white);

	draw_text_transformed(
	    _x + _w / 2,
	    _y + _h - 30,
	    _item.name,
	    0.9,
	    0.9,
	    0
	);

    // Highlight ketika mouse di atas item
    if (hover_slot == i && selected_item == -1) {

        draw_set_alpha(0.18);
        draw_set_color(c_white);

        draw_rectangle(
            _x,
            _y,
            _x + _w,
            _y + _h,
            false
        );

        draw_set_alpha(1);
    }

    draw_set_color(c_white);
}

// =====================================
// NOMOR HALAMAN
// =====================================

// Tutupi nomor halaman bawaan sprite
draw_set_color(make_color_rgb(222, 183, 148));

draw_rectangle(
    _gw / 2 - 60,
    773,
    _gw / 2 + 60,
    833,
    false
);

draw_set_color(make_color_rgb(55, 30, 25));

draw_set_font(font_interaksi);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

draw_text(
    _gw / 2,
    800,
    string(page + 1) + "/" + string(total_pages)
);

// =====================================
// DETAIL ITEM
// =====================================

if (selected_item != -1) {

    var _item = items[selected_item];

    // Latar gelap transparan
    draw_set_alpha(0.75);
    draw_set_color(c_black);

    draw_rectangle(
        0, 0,
        _gw, _gh,
        false
    );

    draw_set_alpha(1);

    // Panel detail
    draw_set_color(make_color_rgb(66, 39, 31));

    draw_rectangle(
        430, 220,
        1490, 780,
        false
    );

    // Bingkai
    draw_set_color(make_color_rgb(205, 157, 103));

    draw_rectangle(
        430, 220,
        1490, 780,
        true
    );

    draw_set_color(c_white);

    // Nama item
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);

    draw_text(
        _gw / 2,
        300,
        _item.name
    );

    // Foto item
    if (_item.spr != -1) {

        var _spr = _item.spr;

        var _sw = sprite_get_width(_spr);
        var _sh = sprite_get_height(_spr);

        var _fit = min(
            350 / _sw,
            260 / _sh
        );

        draw_sprite_ext(
            _spr,
            0,
            960 - (_sw / 2
                - sprite_get_xoffset(_spr)) * _fit,
            460 - (_sh / 2
                - sprite_get_yoffset(_spr)) * _fit,
            _fit,
            _fit,
            0,
            c_white,
            1
        );
    }

    // Deskripsi item
    draw_text_ext(
        960,
        620,
        _item.description,
        28,
        850
    );

    draw_text(
        960,
        730,
        "[KLIK / ESC] Kembali"
    );
}

// =====================================
// RESET
// =====================================

draw_set_alpha(1);
draw_set_color(c_white);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
