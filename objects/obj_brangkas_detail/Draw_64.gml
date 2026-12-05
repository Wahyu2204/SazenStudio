var _gw = display_get_gui_width();
var _gh = display_get_gui_height();

draw_set_alpha(gui_alpha * 0.85);
draw_set_color(c_black);
draw_rectangle(0, 0, _gw, _gh, false);

draw_set_alpha(gui_alpha);
draw_set_color(c_white);

// Gambar brankas (geser ke kiri saat masih tertutup supaya keypad muat)
var _s = global.brankas_open ? spr_brangkas_terbuka : spr_brangkas;
var _w = sprite_get_width(_s);
var _h = sprite_get_height(_s);
var _fit = min(_gw * 0.6 / _w, _gh * 0.6 / _h);
var _cx = global.brankas_open ? _gw / 2 : _gw * 0.4;
var _left = _cx - _w * _fit / 2;
var _top  = (_gh - 120) / 2 - _h * _fit / 2;

draw_sprite_ext(_s, 0,
    _left + sprite_get_xoffset(_s) * _fit,
    _top + sprite_get_yoffset(_s) * _fit,
    _fit, _fit, 0, c_white, gui_alpha);

draw_set_font(font_interaksi);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

if (!global.brankas_open) {
    var _mx = device_mouse_x_to_gui(0);
    var _my = device_mouse_y_to_gui(0);

    // ===== Kotak kode =====
    var _n = string_length(code);
    var _bw = 80, _gap = 20;
    var _start = _cx - (_n * _bw + (_n - 1) * _gap) / 2;
    var _by = _gh - 190;

    for (var i = 0; i < _n; i++) {
        var _x1 = _start + i * (_bw + _gap);
        draw_set_color(wrong_timer > 0 ? c_red : c_white);
        draw_rectangle(_x1, _by, _x1 + _bw, _by + 90, true);
        if (i < string_length(input)) draw_text(_x1 + _bw / 2, _by + 45, string_char_at(input, i + 1));
    }

    // ===== Keypad =====
    var _kp_cx  = _gw * 0.8;
    var _kp_top = (_gh - 120) / 2 - (4 * btn_h + 3 * btn_gap) / 2;

    for (var i = 0; i < 12; i++) {
        var _col = i mod 3;
        var _row = i div 3;
        var _x1 = _kp_cx - (3 * btn_w + 2 * btn_gap) / 2 + _col * (btn_w + btn_gap);
        var _y1 = _kp_top + _row * (btn_h + btn_gap);
        var _hov = point_in_rectangle(_mx, _my, _x1, _y1, _x1 + btn_w, _y1 + btn_h);

        // isi tombol
        draw_set_alpha(gui_alpha * (_hov ? 0.6 : 0.35));
        draw_set_color(_hov ? c_yellow : c_black);
        draw_rectangle(_x1, _y1, _x1 + btn_w, _y1 + btn_h, false);

        // garis tombol
        draw_set_alpha(gui_alpha);
        draw_set_color(_hov ? c_yellow : c_white);
        draw_rectangle(_x1, _y1, _x1 + btn_w, _y1 + btn_h, true);

        draw_set_color(_hov ? c_black : c_white);
        draw_text(_x1 + btn_w / 2, _y1 + btn_h / 2, btn_label[i]);
    }

    draw_set_color(c_white);
    draw_text(_gw / 2, _gh - 70, "[KLIK] Tekan Angka   [<] Hapus   [OK] Buka   [KLIK KANAN] Tutup");
}
else {
    // ===== Kunci di dalam brankas =====
    if (!global.has_kunci_puzzle3) {
        var _kx = _left + _w * _fit * key_fx;
        var _ky = _top + _h * _fit * key_fy;
        var _kw = sprite_get_width(key_puzzle_3_2);
        var _kh = sprite_get_height(key_puzzle_3_2);
        var _ks = key_size / max(_kw, _kh);

        var _hov = point_distance(device_mouse_x_to_gui(0), device_mouse_y_to_gui(0), _kx, _ky) < key_size / 2;
        draw_sprite_ext(key_puzzle_3_2, 0,
            _kx - (_kw / 2 - sprite_get_xoffset(key_puzzle_3_2)) * _ks * (_hov ? 1.1 : 1),
            _ky - (_kh / 2 - sprite_get_yoffset(key_puzzle_3_2)) * _ks * (_hov ? 1.1 : 1),
            _ks * (_hov ? 1.1 : 1), _ks * (_hov ? 1.1 : 1), 0, c_white, gui_alpha);
    }
    if (msg_timer > 0) draw_text(_gw / 2, _gh - 130, msg);
    draw_text(_gw / 2, _gh - 70, global.has_kunci_puzzle3 ? "[KLIK KANAN] Tutup" : "[KLIK] Ambil Kunci   [KLIK KANAN] Tutup");
}

draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_alpha(1);