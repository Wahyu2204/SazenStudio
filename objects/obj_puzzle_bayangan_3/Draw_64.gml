var _gw = display_get_gui_width();
var _gh = display_get_gui_height();
var _t = pz_table(0.74, 1);
var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);

// Dinding (atas)
var _wx = _gw * 0.1, _ww = _gw * 0.8, _wy = _gh * 0.04, _wh = _gh * 0.42;
var _wscale = (_ww * 0.12);   // ukuran bayangan

draw_set_alpha(gui_alpha * 0.92);
draw_set_color(c_black);
draw_rectangle(0, 0, _gw, _gh, false);

draw_set_alpha(gui_alpha);
draw_set_color(make_color_rgb(200, 180, 140));
draw_rectangle(_wx, _wy, _wx + _ww, _wy + _wh, false);

// Angka: samar, hanya muncul kalau ketiga barangnya pas
draw_set_font(font_interaksi);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
var _g = pz_groups();
for (var d = 0; d < 4; d++) {
    if (global.pz_solved || solved_count[d] >= 3) {
        draw_set_color(make_color_rgb(120, 40, 30));
        draw_set_alpha(gui_alpha * 0.3);
        draw_text_transformed(_wx + _ww * _g[d][0][1], _wy + _wh / 2,
                              string_char_at(global.kode_laci, d + 1), 7, 7, 0);
    }
}

// Siluet target (tetap). Barang harus disusun supaya bayangannya menimpa siluet ini
for (var d = 0; d < 4; d++) {
    for (var k = 0; k < 3; k++) {
        var _tg = _g[d][k];
        var _sp = global.pz_spr[_tg[0]];
        var _s = _wscale / max(sprite_get_width(_sp), sprite_get_height(_sp));
        pz_draw_c(_sp, _wx + _tg[1] * _ww, _wy + _wh * (0.25 + _tg[2] * 0.7), _s, _tg[3], c_black, gui_alpha * 0.45);
    }
}

// Bayangan barang yang sedang disusun (bergerak)
for (var i = 0; i < 14; i++) {
    if (!global.pz_on[i]) continue;
    var _sp2 = global.pz_spr[i];
    var _s2 = _wscale / max(sprite_get_width(_sp2), sprite_get_height(_sp2));
    pz_draw_c(_sp2, _wx + global.pz_x[i] * _ww, _wy + _wh * (0.25 + global.pz_y[i] * 0.7),
              _s2, global.pz_a[i], c_black, gui_alpha * 0.5);
}

// Meja (proporsi asli)
draw_set_alpha(gui_alpha);
draw_set_color(c_white);
draw_sprite_ext(spr_meja_kerja_detail, 0,
    _t.x + sprite_get_xoffset(spr_meja_kerja_detail) * _t.s,
    _t.y + sprite_get_yoffset(spr_meja_kerja_detail) * _t.s,
    _t.s, _t.s, 0, c_white, gui_alpha);

// Lampu meja (tetap, tidak bisa digeser)
var _lp = variable_global_exists("pz_lamp") ? global.pz_lamp : [0.25, 0.12, 0.16];
var _lspr = global.lampu_meja_nyala ? spr_lampu_meja_nyala : spr_lampu_meja_mati;
var _ls = (_t.w * _lp[2]) / sprite_get_width(_lspr);
pz_draw_c(_lspr, _t.x + _t.w * _lp[0], _t.y + _t.h * _lp[1], _ls, 0, c_white, gui_alpha);

// Barang di meja
for (var i = 0; i < 14; i++) {
    if (!global.pz_on[i]) continue;
    var _p = pz_item_pos(_t, i);
    var _si = pz_item_scale(_t, i);
    var _sp3 = global.pz_spr[i];

    if (i == drag || (drag < 0 && point_distance(_mx, _my, _p.x, _p.y) < _t.w * 0.045)) {
    pz_draw_outline(_sp3, _p.x, _p.y, _si, global.pz_a[i], c_yellow, gui_alpha, 3);
	}
	pz_draw_c(_sp3, _p.x, _p.y, _si, global.pz_a[i], c_white, gui_alpha);
}

// Teks
draw_set_alpha(gui_alpha);
draw_set_color(c_white);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
if (msg_timer > 0) draw_text(_gw / 2, _gh * 0.49, msg);
if (!closing) draw_text(_gw / 2, _gh - 25, "[TAHAN KLIK] Geser   [RODA MOUSE / Q E] Putar   [KLIK KANAN] Tutup");
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_alpha(1);